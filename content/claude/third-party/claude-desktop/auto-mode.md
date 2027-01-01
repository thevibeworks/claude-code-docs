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

# Configure Auto mode

> Turn Auto mode on or off in Claude Desktop on 3P, add allow and block rules, choose the classifier model, and run vetted tools without review

In [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), a safety classifier reviews Claude's actions and blocks the ones it judges risky.

> [!NOTE]
>
> For who reviews actions on a gateway deployment, see [Auto mode checks](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md).

## Turn Auto mode on or off

[`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) controls **Auto mode**, which needs a [model that supports it](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode).

* **Not set**: Code sessions offer **Auto mode** and new sessions start in it unless the user has already chosen another mode or a Claude Code `permissions.defaultMode` applies. On Claude Opus 4.6 and Claude Sonnet 4.6, users can pick **Auto mode**, but it isn't the default.
* **`true`**: also offers the mode in tasks in the Claude tab
* **`false`**: removes **Auto mode** from both tabs

While **Auto mode** is available, its safety classifier also decides shell commands in **Plan** mode. In Claude Desktop 20.12914.0 or later, the classifier also decides, in Code sessions in **Plan** mode, calls to tools of your MCP servers and built-in connectors that the server marks as read-only. If the classifier allows the call, Claude uses the tool without asking the user, unless your configuration sets the tool to `ask`. In Code sessions, a separately deployed Claude Code [managed-settings file](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) that sets `disableAutoMode` to `"disable"` also turns **Auto mode** off, whatever `autoModeEnabled` is set to.

## Tune the Auto mode classifier

To tell the Auto mode safety classifier what your organization trusts, or to add block and allow rules, use [`autoModeRules`](https://claude.com/docs/third-party/claude-desktop/configuration#automoderules). The key takes the value of Claude Code's [`autoMode` settings](https://code.claude.com/docs/en/auto-mode-config), and applies to tasks and to Code sessions, including those on an SSH host.

**1. Write the rules**

For example, describe an internal service, add one allow rule, and add one block rule:

```json theme={null}
{
  "autoModeRules": {
    "environment": [
      "$defaults",
      "Key internal services: the ticket tracker at tickets.example.corp"
    ],
    "allow": [
      "$defaults",
      "Creating and updating tickets in the ticket tracker is allowed: routine support work"
    ],
    "hard_deny": [
      "$defaults",
      "Never publish a package"
    ]
  }
}
```

* **Start each list with `"$defaults"`** to keep the built-in rules. An `environment`, `allow`, or `hard_deny` list without it can [replace them](https://code.claude.com/docs/en/auto-mode-config#override-the-block-and-allow-rules).
* **Use [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) to block a tool for certain.** A model applies these rules, and an `allow` rule can overrule a `soft_deny` rule.
* **Use `hard_deny` for what a user shouldn't allow after one block.** In Claude Desktop 19.39161.1 or later, after the classifier blocks a command in a Code session, Claude Code usually asks the user, who can allow it, also where your `soft_deny` rule blocked it. It doesn't ask about a command that your `hard_deny` rule blocked, except after [repeated blocks](https://code.claude.com/docs/en/permission-modes#repeated-block-thresholds), when it asks about any blocked call.
* **A value that Claude Desktop can't read turns Auto mode off** until you correct it, for example one with a misspelled member or more than 16,384 characters of JSON.

**2. Set the key**

Set `autoModeRules` where your devices [get their configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device). A device on the [Enterprise Admin Console's configuration](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#which-settings-apply-on-a-device-with-a-managed-profile) ignores the key from the other sources. For those devices, set `autoModeRules` in the [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#what-you-can-configure).

**3. Confirm that the rules apply**

Add a `hard_deny` rule for a harmless shell command on one device, such as `"Never run the logger command"`. Quit and reopen Claude Desktop, and start a session in **Auto mode**. Ask Claude to run that command, and check that the classifier blocks it.

## Set Auto mode rules in Claude Code managed settings

You can also deploy Claude Code's [`autoMode` settings](https://code.claude.com/docs/en/auto-mode-config) in [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) on each device. Use them for a `claude` command that runs in a terminal or in a session's shell, which doesn't get `autoModeRules`. A session that gets both combines the lists.

**1. Check which sessions read the settings**

* **Tasks** read the managed settings on the device, and never read [server-managed settings](https://code.claude.com/docs/en/server-managed-settings).
* **Local Code sessions** read the managed settings on the device too, unless server-managed settings or [a Claude apps gateway's `code` settings](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab) [take priority](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources). They also read `autoMode` entries from the user's own `~/.claude/settings.json`, which tasks don't read. To draft those entries, the user can run `/auto-mode-setup` in a local Code session.
* **For Code sessions on an SSH host**, see [Managed configuration on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host).

**2. Write the settings**

For example, on a device with no other Claude Code managed settings, use this file to describe an internal service:

```json managed-settings.json theme={null}
{
  "parentSettingsBehavior": "merge",
  "autoMode": {
    "environment": [
      "$defaults",
      "Key internal services: the ticket tracker at tickets.example.corp"
    ]
  }
}
```

* **Keep `parentSettingsBehavior`.** Without it, Claude Code ignores the [managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy) values that Claude Desktop supplies to tasks and Code sessions, except [in a Code session that gets `code` settings from a Claude apps gateway](https://claude.com/docs/third-party/claude-desktop/code#interaction-with-claude-code%E2%80%99s-own-managed-settings).
* **If the device already has a Claude Code managed-settings file, profile, or `HKLM` registry policy, add the `autoMode` block to it.** By default, Claude Code [reads most keys from one managed source](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources), so a second source is either ignored or hides the first.
* **Leaving `"$defaults"` out removes the built-in rules from some lists only.** In tasks and local Code sessions, Claude Code combines your lists with the `environment`, `allow`, and `soft_deny` lists that Claude Desktop sends, which start with `"$defaults"`.
  * **`allow` or `environment`**: if your list has entries but leaves out `"$defaults"`, Claude Desktop's list doesn't restore the built-in entries for that list. Claude Desktop's own entries in that list still apply. Before Claude Desktop 6.6395.0, Claude Desktop's list restored the built-in `environment` entries.
  * **`soft_deny`**: a list without `"$defaults"` keeps the built-in `soft_deny` rules, because Claude Desktop's list restores them
  * **`hard_deny`**: a list without `"$defaults"` can replace the built-in `hard_deny` rules

**3. Deploy the settings**

Follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md) on each device.

* **In a macOS configuration profile for Claude Code**: use the same keys as in `managed-settings.json`, with nested settings as dictionaries and lists as arrays
* **In a Windows registry policy**: put the file's JSON in the `Settings` value under `HKLM\SOFTWARE\Policies\ClaudeCode`

**4. Check the entries**

On a device that has the Claude Code CLI, run `claude auto-mode config` in a terminal to check that the CLI reads your entries. It lists your entries among the built-in rules, and any from the user's `~/.claude/settings.json`. It doesn't list the entries that Claude Desktop adds to tasks and local Code sessions.

## Choose the Auto mode classifier model

In **Auto mode**, sessions [ask your model provider for a review first](https://code.claude.com/docs/en/permission-modes#server-side-classifier-review), except on a gateway where [server-side Auto mode checks](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md) are off. When the provider doesn't review the session, Claude Code's built-in safety check does.

The built-in safety check uses Claude Sonnet 5 by default, and [some sessions use a different model](https://code.claude.com/docs/en/permission-modes#default-classifier-model). The check sends Claude Code's ID for Sonnet 5, such as `claude-sonnet-5` on a gateway or `us.anthropic.claude-sonnet-5` with your region's prefix on Amazon Bedrock.

If you set [`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels) without that exact ID, or if the check's first request in a session fails, the check can use the session's own model. To keep the check on one model, choose a model that your provider serves, such as Claude Sonnet 5. The model you choose doesn't affect your provider's reviews.

> [!NOTE]
>
> The built-in safety check [ends for all organizations](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#keep-auto-mode-working-after-the-built-in-safety-check-ends). Choosing a model doesn't bring the check back once it has [ended](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#what-users-see-after-the-built-in-safety-check-ends).
>
> After the check ends for all organizations, `autoModeClassifierModel` has no effect in Claude Desktop 19.9903.1 or later. Claude Desktop then asks the provider for the review even where server-side Auto mode checks are off. Remove `autoModeClassifierModel` once the built-in safety check has ended and you have updated every device.

**1. Pick the model ID**

This example sets Claude Sonnet 4.6. Replace the IDs with your provider's:

```json theme={null}
{
  "inferenceModels": ["claude-sonnet-5", "claude-sonnet-4-6"],
  "autoModeClassifierModel": "claude-sonnet-4-6"
}
```

* **Use [your provider's ID](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model) for an Anthropic model that it serves.** Claude Desktop ignores a value that it can tell is something else, such as the Claude API's ID on Amazon Bedrock. If the provider refuses the ID, every action that the built-in safety check reviews is [blocked](https://code.claude.com/docs/en/errors#auto-mode-cannot-determine-the-safety-of-an-action).
* **If you set [`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels), also list the ID there and in any [permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) that sets the model list.** A model that isn't listed doesn't take effect.
* **Don't use Claude Opus 5, Sonnet 5.5, or Opus 5.5.** Claude Code [ignores an ID that names one of these models](https://code.claude.com/docs/en/permission-modes#classifier-model-not-reviewing) and chooses the model as if you hadn't set this key.
* **A weaker model may allow actions that the default would block**

**2. Set the classifier model**

To choose the model for tasks and Code sessions, set [`autoModeClassifierModel`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeclassifiermodel) where your devices [get their configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device):

* **MDM profile or bootstrap server**: add the key to the profile or to the server's response
* **[In-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md)**: enter the model's ID in the **Auto mode classifier model** field under **Capabilities**
* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#what-you-can-configure)**: open **Organization settings**, go to the **Capabilities** page under **Desktop 3P**, enter the model's ID in the **Auto mode classifier model** field, and click **Save changes**. A device on the [console's configuration](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#which-settings-apply-on-a-device-with-a-managed-profile) ignores the key from the other sources.

**3. Check for a model set in Claude Code**

Check where your devices also set [`CLAUDE_CODE_AUTO_MODE_MODEL`](https://code.claude.com/docs/en/permission-modes#choose-the-classifier-model), Claude Code's environment variable for this model:

* **In [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) on the device**: tasks and local Code sessions use the value in place of `autoModeClassifierModel`. Use the same ID in both. Otherwise, a device switches to the managed value without warning when it updates to Claude Desktop 5.11492.5 or later. Earlier versions ignore the value. To deploy these settings, see [Set Auto mode rules in Claude Code managed settings](#set-auto-mode-rules-in-claude-code-managed-settings).
* **In a user's `~/.claude/settings.json`**: tasks and Code sessions ignore the value
* **In a user's shell profile, the device's environment variables, or [the variables that a user saves in Code](https://code.claude.com/docs/en/desktop#environment-variables-in-local-sessions)**: tasks and Code sessions ignore the value. Before Claude Desktop 5.11492.0, Code sessions could use it.

**4. Confirm the model on one device**

1. Quit and reopen Claude Desktop
2. Start a session in **Auto mode** on a model other than the one you set
3. Have Claude call a connector tool. If Code shows a card with **Stop** and **Continue**, select **Continue**.
4. Check your provider's or gateway's logs for requests to the model you set

If these requests don't appear, open `cli-diagnostics-log.txt` in the [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation.md#verifying-the-deployment). A [`verdict` line](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode#auto-mode-check-results-in-the-diagnostic-report) from your test means that your provider reviewed the action, which is expected. Without one, see [When your model doesn't review](https://code.claude.com/docs/en/permission-modes#classifier-model-not-reviewing).

## Run vetted connector tools without classifier review

In [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled) in the Claude tab, the safety classifier reviews Claude's calls to a connector tool whose [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#tool-permissions-for-managed-mcp-servers) in `managedMcpServers` is `"allow"`, and can block them. To run a tool without that review, add a `permissions.allow` rule for it to your Claude Code managed settings, beside any `autoMode` block:

```json managed-settings.json theme={null}
{
  "parentSettingsBehavior": "merge",
  "permissions": {
    "allow": ["mcp__tickets__create_ticket"]
  }
}
```

Write the rule as [`mcp__<server>__<tool>`](https://code.claude.com/docs/en/permissions#mcp), from the `name` of the server's `managedMcpServers` entry and the tool's name. In both names, replace each character that isn't an ASCII letter or digit, `_`, or `-` with `_`. For example, a server named `Ticket Tracker` becomes `Ticket_Tracker`. The rule doesn't cover the server's other tools.

> [!WARNING]
>
> Claude runs a connector tool named in `permissions.allow` with no classifier review, whatever the call's arguments and even if the server marks the tool as destructive. A `permissions.ask` or `permissions.deny` rule for the same tool still applies. Keep `parentSettingsBehavior` set to `"merge"` in that file, so that a `toolPolicy` of `"ask"` for the tool goes on asking.
>
> In a Code session, an allow rule for a [Claude in Chrome](https://claude.com/docs/third-party/claude-desktop/browser.md#claude-in-chrome) tool doesn't end the review: the safety classifier still reviews calls such as a navigation, typing, or running a script, and where the classifier can't run, Claude Code asks the user. After the built-in safety check ends, Claude Desktop 19.9903.1 or later runs Claude in Chrome calls without a review when the session is in bypass permissions mode.
>
> List only tools that you would let run unattended, and leave destructive ones out. The rule matches by name. If a user's own MCP server has the same server name, the rule also covers a tool of the same name on it.
