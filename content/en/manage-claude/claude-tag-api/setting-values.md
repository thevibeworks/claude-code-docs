---
title: Claude Tag setting values and inheritance
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values
description: Each Claude Tag setting's values, name in claude.ai, rules for changes, inheritance, and sources.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

## Settings

The [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api) has six settings. Each is optional in a request, and a response always holds all six.

(See `update.settings` on `beta/organization/claude_tag/slack_channels/update` in [the API reference](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/update#update.settings).)

An organization owner changes the same settings in [Claude Tag settings](https://claude.ai/admin-settings/claude-tag), at **Organization settings > Claude Tag** in claude.ai. A channel’s page there uses these names:

| Setting | Name in claude.ai | Controls |
| ----- | ----- | ----- |
| `enabled` (csharp, go: `Enabled`) | **Enable Claude Tag in this channel** | Whether Claude is on |
| `instructions` (csharp, go: `Instructions`) | **Channel instructions** | Standing guidance that Claude reads in every session |
| `model` (csharp, go: `Model`) | **Model** | The default model for new and running sessions |
| `environment_id` (java: `environmentId`; php: `environmentID`; csharp, go: `EnvironmentID`) | **Environment** | Where sessions run |
| `guest_policy` (java, php: `guestPolicy`; csharp, go: `GuestPolicy`) | **How should Claude work in channels with guests** | What Claude does while a Slack guest is in the channel |
| `reply_mode` (java, php: `replyMode`; csharp, go: `ReplyMode`) | **How Claude participates** | How Claude takes part in the channel |

A [Bundle’s instructions](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#instructions) (**Instructions** in claude.ai) are separate from these settings.

### Accepted values

| Setting | Accepts |
| ----- | ----- |
| `enabled` (csharp, go: `Enabled`) | A boolean |
| `instructions` (csharp, go: `Instructions`) | Text of at most 8,192 characters, after leading and trailing white space is trimmed |
| `model` (csharp, go: `Model`) | A [model ID](https://platform.claude.com/docs/en/models/overview) or a model line (such as `opus`) that your organization can use with Claude Tag, of at most 128 characters |
| `environment_id` (java: `environmentId`; php: `environmentID`; csharp, go: `EnvironmentID`) | The ID of an active environment (`env_`) or a self-hosted runner pool (`ccpool_`) |
| `guest_policy` (java, php: `guestPolicy`; csharp, go: `GuestPolicy`) | A [guest policy](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#guest-policy) object |
| `reply_mode` (java, php: `replyMode`; csharp, go: `ReplyMode`) | A [reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#reply-mode) object |

An environment or pool that your organization doesn’t have returns `404`, and an archived environment returns `400`. Separate rules apply to a [restricted pool](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#restricted-pools).

The API checks the model and the environment only when you write them. If either one changes later, responses keep returning the stored value.

### Rules for changes

[Update Slack Channel](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/update) and [Update Slack Workspace](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces/update) require a `settings` (csharp, go: `Settings`) object, and [Set Up Slack Channel](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/create) accepts one. These rules apply to it:

* **Left out:** The setting is unchanged.
* **Sent as `null`:** The API clears the setting, so the channel or workspace inherits it again. The [reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#reply-mode) and a [restricted pool](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#restricted-pools) have their own rules.
* **Blank instructions:** The API clears them.
* **Any value refused:** The API stores no setting in that request. A channel that the request set up stays set up.
* **Another change made while your request runs:** The API can return a [`409` conflict error](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#409), which usually means that it stored no setting.

For fixes, see [Settings and channel errors](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#settings-errors) in Claude Tag API troubleshooting.

## How each setting is inherited

Settings exist at these three levels, from nearest to broadest:

* The channel
* Its workspace
* Your organization’s Slack defaults, which an organization owner changes in claude.ai (mostly on the [**Slack** page](https://claude.ai/admin-settings/claude-tag/channels/slack)), not through the API

A [code channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#code-channels) or a [channel shared across an Enterprise Grid](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#grid-inheritance) can have one more level. The Claude Tag documentation calls a level a [Claude Tag scope](https://claude.com/docs/claude-tag/admins/customize).

Each setting is inherited on its own. For example, a channel can turn Claude on in a workspace that turns it off and still inherit the workspace’s model.

| Setting | Value that applies | If no level sets it |
| ----- | ----- | ----- |
| `enabled` | The nearest level’s | `true` |
| `instructions` | Every level’s text, joined broadest first with a blank line between | `null` |
| `model` | The nearest level’s | `null` (the product’s default model) |
| `environment_id` | The nearest level’s | `null` |
| `guest_policy` | The nearest level’s | `{"type": "restrict"}` |
| `reply_mode` | Only the channel’s own | `null` (see [When a channel stores no reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#no-reply-mode)) |

### Code channels

A code channel is one that was started from another channel, its parent. While the parent is a public channel in the same workspace, it’s a level between the code channel and the workspace. It contributes only the instructions and the environment.

### Channels shared across an Enterprise Grid

The same Slack channel can be set up under another workspace of its [Enterprise Grid](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#enterprise-grid). If neither the channel nor its own workspace sets `enabled` (csharp, go: `Enabled`), a `true` stored for the channel under that other workspace overrides your Slack defaults. No other setting is inherited this way.

A read with inherited values returns that `true`. But in [channels shared across workspaces](https://claude.com/docs/claude-tag/admins/restrict-access#channels-shared-across-workspaces-in-your-enterprise-grid), Claude might follow your Slack defaults alone, which no response shows.

## Stored and inherited values

Every `GET` request that returns channels or workspaces takes the `include_inherited` (java, php: `includeInherited`; csharp, go: `IncludeInherited`) query parameter. Its value determines what the JSON response holds in `settings`:

| Value | Response holds |
| ----- | ----- |
| `false` (default) | What the channel or workspace stores, with `null` for each setting that it doesn’t |
| `true` | The [values that apply after inheritance](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#read-what-applies), so `enabled` and `guest_policy` are never `null` |

The response to a setup or an update always holds stored values. The parameter can cause these errors:

* **`400`:** Its value isn’t a boolean, or you sent it with a setup or an update.
* **`503`:** It’s `true` and the API can’t read a level. Send the request again.

## Sources

A channel or workspace object always holds `sources` (csharp, go: `Sources`), which names the level that each setting’s value comes from. [Audit Claude Tag settings](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#read-what-applies) shows a full response.

For every setting except instructions, the source depends on the read:

| Read | Source of a setting that’s set | Source of one that isn’t |
| ----- | ----- | ----- |
| Stored values | The channel or workspace itself | `null` |
| What applies | The level that sets it | `{"type": "default"}` |

### Source types

A source is an object such as `{"type": "slack_workspace", "slack_workspace_id": "slws_011CZkZnWa7xPc3uJfZe5LgT"}`. Where a type has an ID field, that field is never `null`.

| `type` | Value comes from | ID field |
| ----- | ----- | ----- |
| `slack_channel` | The channel | `slack_channel_id` |
| `slack_workspace` | The workspace or [settings stored on its Grid](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#grid-settings) | `slack_workspace_id` |
| `slack_parent_channel` | The parent of a [code channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#code-channels) | `slack_channel_id` |
| `slack_grid_channel` | The same channel [under another Grid workspace](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#grid-inheritance) | `slack`, with Slack’s own `workspace_id` and `channel_id` |
| `slack_default` | Your Slack defaults | None |
| `default` | The built-in default | None |

### Instruction sources

The source for instructions is a list of every level that contributes text, broadest first. It’s empty when none does. In a read of stored values, it can name only the channel or workspace itself.

The list shows whose text comes first, not where one level’s text ends. To get one level’s own text, read its stored values. For the Slack defaults, look in claude.ai.

## Guest policy

The guest policy applies for everyone in the channel while a Slack guest is in it.

| Value | Name in claude.ai | What Claude does |
| ----- | ----- | ----- |
| `{"type": "allow"}` | **Full access** | Answers |
| `{"type": "restrict"}` | **Restrict** | Doesn’t answer |
| `{"type": "channel_only"}` | **Channel only** | Answers with only the Bundles attached to the channel itself |

These rules apply:

* **A change on a channel:** It can end the channel’s running sessions, even when Set Up Slack Channel makes the change. They end in the background, and the response doesn’t wait for them.
* **A change on a workspace:** It ends no session right away. In a channel that inherits the policy, a session can end when it next receives a message.
* **Availability:** If `channel_only` isn’t available to your organization, a request that sets it returns `400`.
* **Shared channels:** In channels shared through Slack Connect or across an Enterprise Grid, the policy’s [guest restrictions](https://claude.com/docs/claude-tag/admins/restrict-access#restrict-guest-channels) can apply even with no guest.

## Reply mode

The reply mode is an object such as `{"type": "mention_only"}`. [Control when Claude Tag responds](https://claude.com/docs/claude-tag/users/when-claude-responds) has the details of each mode.

| `type` | Name in claude.ai | What Claude does |
| ----- | ----- | ----- |
| `automatic` | **Respond automatically** | Reads the channel and replies when it can help, but can stop reading a quiet or busy channel on its own |
| `mention_only` | **Only when @-mentioned** | Replies when a person @-mentions it |
| `always_awake` | **Always awake** | Acts as under `automatic` but doesn’t stop reading the channel on its own |
| `thread` | **Start a thread session for every top-level message** | Starts a session in a thread under each new top-level message from a workspace member |

Two modes have exceptions:

* **`mention_only`:** Claude can reply with no mention in a thread that it’s already part of. In a [code channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#code-channels), it also replies to a person’s messages with no mention.
* **`thread`:** Some messages don’t start a session.

### Reply mode availability

The `always_awake` mode might not be available in a channel.

The `thread` mode might not be available to your organization, and it’s never available in these channels:

* A channel in which Claude hasn’t been used, even one that your request sets up
* A code channel
* A channel shared with another organization or across workspaces

Some channels can’t store any reply mode, which can include a [channel stored under a Grid’s ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#grid-channels). They keep the mode that people choose in Slack.

### How reply mode differs from other settings

Reply mode differs in three ways:

* **Only a channel stores it:** It’s always `null` in a workspace’s JSON.
* **You can’t clear it:** To restore Claude’s default behavior, store `automatic`.
* **People also change it:** A mode that a person chooses in Slack or claude.ai replaces the stored one, even in [Claude Tag read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode).

### When a channel stores no reply mode

A channel that stores no reply mode has `null` in its JSON, with the source `default` in a read of what applies. Claude’s behavior then depends on what people did:

* **A person chose a mode in Slack that isn’t stored, such as before the channel was set up:** That mode still applies, and a later read can return it in place of `null`.
* **A person attached the channel to an [on-call setup](https://claude.com/docs/claude-tag/admins/setup-oncall) before Claude’s first use:** It can start at `always_awake`, and that person can pick another mode.
* **Neither:** Claude uses `automatic`.

### What a reply mode request returns

| You send | To | Result |
| ----- | ----- | ----- |
| `null` | A workspace or a channel that stores no reply mode | No change |
| `null` | A channel that stores a reply mode | `400` |
| A value other than `null` | A workspace or a channel that can’t store a reply mode | `400` |
| A string, or an object with no `type` or an unknown `type` | A channel or workspace | `400` |
| `always_awake` or `thread` | A channel where that mode isn’t available | `400`, unless the channel already stores that mode |

If the refused request also set the channel up, its `error_code` is [`slack_channel_set_up_settings_refused`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#slack-channel-set-up-settings-refused). Otherwise, the `400` response has no `error_code`.

## Restricted runner pools

A restricted pool is a self-hosted runner pool that only some members may use. An organization owner moves a channel or workspace onto or off one in claude.ai.

| Request | Result |
| ----- | ----- |
| Read a level that’s on a restricted pool | The pool’s `ccpool_` ID, like any other |
| Resend that ID to the level that stores it | No change to the environment |
| Put a level on a pool that every member may use | Allowed |
| Put a level on a restricted pool | `400` with `runner_pool_restricted` |
| Change or clear the environment of a level on a restricted pool | `400` with `runner_pool_restricted` |

If a refused request also set the channel up, its `error_code` is `slack_channel_set_up_settings_refused` instead.
