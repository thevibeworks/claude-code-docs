---
title: Claude Tag channel and workspace rules
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules
description: "Rules for Slack channels and workspaces in the Claude Tag API: setup, lookups, objects, ID changes, channel removal, Enterprise Grid, and group direct messages."
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

## Setup and ownership

A channel or workspace is set up when Claude Tag holds a settings record for it. Only then does it have an ID in the [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api) and appear in the API’s lists. Slack, not this API, holds the full list of a workspace’s channels.

An organization owner connects a Slack workspace to your organization in claude.ai. While that connection is active, your organization owns the workspace and its channels. A channel or workspace that you don’t own returns the same `404` as one that doesn’t exist.

### Workspace setup

A workspace is set up when an owner connects it. When an owner connects an [Enterprise Grid](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#enterprise-grid), up to 200 of its workspaces are set up shortly afterward.

Either of these sets up a workspace that you own but that isn’t set up:

* Claude’s first use in it
* Your first [Set Up Slack Channel](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/create) request for a channel in it

No other endpoint sets up a workspace, and no endpoint removes one.

### Channel setup

A channel is set up in one of these ways:

* A person sets it up in claude.ai.
* Claude is first used in it, which usually happens when a person adds Claude to the channel in Slack.
* You call Set Up Slack Channel, which requires Slack’s own workspace and channel IDs.

For a channel that’s already set up, that request returns the channel and applies any settings that you send, leaving the others unchanged. It returns `200`, as a new setup does.

## Lookups by Slack ID

To find a channel’s or workspace’s ID in this API, filter a list by Slack’s own IDs:

| Request | Query parameters |
| ----- | ----- |
| [List Slack Workspaces](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces/list) | `slack_workspace_id` (java: `slackWorkspaceId`; php: `slackWorkspaceID`; csharp, go: `SlackWorkspaceID`) |
| [List Slack Channels](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/list) | `slack_workspace_id` (java: `slackWorkspaceId`; php: `slackWorkspaceID`; csharp, go: `SlackWorkspaceID`) (required) and `slack_channel_id` (java: `slackChannelId`; php: `slackChannelID`; csharp, go: `SlackChannelID`) |

With every listed parameter, either request gives one of these results:

* **One item:** The channel or workspace is set up.
* **An empty list:** It isn’t set up under those IDs. A channel shared with a whole Grid might be [stored under the Grid’s ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#grid-channels).
* **A `404` error:** The workspace isn’t yours or is one of the [Grid workspaces that aren’t set up](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#grid-workspaces-not-set-up).

## Channel object

A channel object holds its IDs, its [settings and their sources](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#stored-and-inherited), and when it was set up and last changed. In its JSON, `type` is `slack_channel`, and `slack` holds Slack’s own `workspace_id` and `channel_id`.

(See `beta_claude_tag_slack_channel` on `beta/organization/claude_tag/slack_channels` in [the API reference](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels#beta_claude_tag_slack_channel).)

[Get Slack Channel](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/retrieve) takes the `slch_` ID from a lookup. Without `include_inherited` (java, php: `includeInherited`; csharp, go: `IncludeInherited`), it returns stored values, so an inherited setting is `null` in the JSON. To learn whether Claude is on, [read what applies in a channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#read-what-applies).

This request reads a channel’s stored values with the [Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites) in `ANTHROPIC_API_KEY`:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels/slch_011CZkZmRt4vNq8sHbYw2KdX" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:slack-channels retrieve \
    --id slch_011CZkZmRt4vNq8sHbYw2KdX
  ```

  ```python Python
  client = anthropic.Anthropic()

  channel = client.beta.organization.claude_tag.slack_channels.retrieve(
      "slch_011CZkZmRt4vNq8sHbYw2KdX"
  )

  print(channel.settings.enabled)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const channel = await client.beta.organization.claudeTag.slackChannels.retrieve(
    "slch_011CZkZmRt4vNq8sHbYw2KdX"
  );

  console.log(channel.settings.enabled);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var channel = await client.Beta.Organization.ClaudeTag.SlackChannels.Retrieve(
      "slch_011CZkZmRt4vNq8sHbYw2KdX"
  );

  Console.WriteLine(channel.Settings.Enabled);
  ```

  ```go Go
  client := anthropic.NewClient()

  channel, err := client.Beta.Organization.ClaudeTag.SlackChannels.Get(
  	context.Background(),
  	"slch_011CZkZmRt4vNq8sHbYw2KdX",
  	anthropic.BetaOrganizationClaudeTagSlackChannelGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(channel.Settings.Enabled)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var channel = client.beta().organization().claudeTag().slackChannels()
      .retrieve("slch_011CZkZmRt4vNq8sHbYw2KdX");

  IO.println(channel.settings().enabled().orElse(null));
  ```

  ```php PHP
  $client = new Client();

  $channel = $client->beta->organization->claudeTag->slackChannels->retrieve(
      id: 'slch_011CZkZmRt4vNq8sHbYw2KdX',
  );

  echo json_encode($channel->settings->enabled) . "\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  channel_id = "slch_011CZkZmRt4vNq8sHbYw2KdX"
  channel = client.beta.organization.claude_tag.slack_channels.retrieve(channel_id)

  puts channel.settings.enabled
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let channel = client
      .beta()
      .organization()
      .claude_tag()
      .slack_channels()
      .retrieve("slch_011CZkZmRt4vNq8sHbYw2KdX")
      .await?;

  match channel.settings.enabled {
      Some(enabled) => println!("{enabled}"),
      None => println!("not set"),
  }
  ```
</CodeGroup>

### When `updated_at` moves

A channel’s `updated_at` (java, php: `updatedAt`; csharp, go: `UpdatedAt`) moves when a setting changes through this API, in claude.ai, or in Slack. It can also move for a change that no response shows. Treat a later value as a reason to read the channel again, not as proof that a setting changed.

Two changes can leave it unchanged:

* **Bundle attachment:** Attaching or detaching a [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles) doesn’t move it by itself. To track attachments, [see where a Bundle is attached](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#bundle-attachments).
* **Reply mode:** It might not move when a person changes the [reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#reply-mode) of a channel shared across workspaces of an Enterprise Grid.

## Workspace object

A workspace object has the same fields as a channel object. In its JSON, `type` is `slack_workspace`, and `slack` holds only `workspace_id`.

(See `beta_claude_tag_slack_workspace` on `beta/organization/claude_tag/slack_workspaces` in [the API reference](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces#beta_claude_tag_slack_workspace).)

[Get Slack Workspace](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces/retrieve) takes the `slws_` ID from a lookup:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/slack_workspaces/slws_011CZkZnWa7xPc3uJfZe5LgT" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:slack-workspaces retrieve \
    --id slws_011CZkZnWa7xPc3uJfZe5LgT
  ```

  ```python Python
  client = anthropic.Anthropic()

  workspace = client.beta.organization.claude_tag.slack_workspaces.retrieve(
      "slws_011CZkZnWa7xPc3uJfZe5LgT"
  )

  print(workspace.settings.instructions)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const workspace = await client.beta.organization.claudeTag.slackWorkspaces.retrieve(
    "slws_011CZkZnWa7xPc3uJfZe5LgT"
  );

  console.log(workspace.settings.instructions);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var workspace = await client.Beta.Organization.ClaudeTag.SlackWorkspaces.Retrieve(
      "slws_011CZkZnWa7xPc3uJfZe5LgT"
  );

  Console.WriteLine(workspace.Settings.Instructions);
  ```

  ```go Go
  client := anthropic.NewClient()

  workspace, err := client.Beta.Organization.ClaudeTag.SlackWorkspaces.Get(
  	context.Background(),
  	"slws_011CZkZnWa7xPc3uJfZe5LgT",
  	anthropic.BetaOrganizationClaudeTagSlackWorkspaceGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(workspace.Settings.Instructions)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var workspace = client.beta().organization().claudeTag().slackWorkspaces()
      .retrieve("slws_011CZkZnWa7xPc3uJfZe5LgT");

  IO.println(workspace.settings().instructions().orElse(null));
  ```

  ```php PHP
  $client = new Client();

  $workspace = $client->beta->organization->claudeTag->slackWorkspaces->retrieve(
      id: 'slws_011CZkZnWa7xPc3uJfZe5LgT',
  );

  echo "{$workspace->settings->instructions}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  workspace_id = "slws_011CZkZnWa7xPc3uJfZe5LgT"
  workspace = client.beta.organization.claude_tag.slack_workspaces.retrieve(workspace_id)

  puts workspace.settings.instructions
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let workspace = client
      .beta()
      .organization()
      .claude_tag()
      .slack_workspaces()
      .retrieve("slws_011CZkZnWa7xPc3uJfZe5LgT")
      .await?;

  println!(
      "{}",
      workspace.settings.instructions.as_deref().unwrap_or("none")
  );
  ```
</CodeGroup>

## When an ID changes

Only two events change a `slch_` or `slws_` ID, and the old one then returns `404`:

* **Removal:** The channel or workspace is removed and set up again.
* **Replacement:** Someone sets a channel up again in claude.ai while [read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode) is off, which can replace its record.

Only a channel that meets both of these conditions can be replaced:

* **Set up with no settings:** For example, it was set up by Claude’s first use, by adding Claude in Slack, or by a request with no settings.
* **Nothing stored since:** Nobody has since stored a setting on it or attached a Bundle to it. The model that a [code channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#code-channels) starts with doesn’t count as stored. Neither does a reply mode that a person chose in Slack, even when a read returns it.

Key your records by Slack’s own IDs so that you can look a channel up again. To check an old ID, see [A stored channel or workspace ID returns `404`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#stored-id-404) in Claude Tag API troubleshooting.

## Channel removal rules

A request to [remove a channel from Claude Tag](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/remove-a-channel) usually needs Claude off. An organization with a [restricted compliance configuration](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#compliance-configuration-restricted), such as zero data retention, can’t turn Claude off through the API. Its request removes the channel even while Claude is on.

A request removes nothing in these cases:

| Case | Result | What to do |
| ----- | ----- | ----- |
| The channel is a [group direct message](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#group-direct-messages). | `400` with no `error_code` | Skip it. |
| The channel has certain settings that an organization owner manages in claude.ai, such as a [restricted runner pool](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#restricted-pools). | `400` with no `error_code` | Ask an organization owner to remove the channel in claude.ai. |
| Claude is on by the channel’s own setting or an inherited one. | `400` with `slack_channel_enabled` | Turn Claude off on the channel itself, not its workspace. |
| The API can’t read the settings that it needs to check whether Claude is on. | `503` | Send the request again. |

Both `400` cases with no `error_code` apply to every organization, whether Claude is on or off.

A channel’s plugins, skills, and channel managers don’t stop a removal. See [what a removal deletes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/remove-a-channel#after-removal).

### Channel reset

To reset a channel but keep its sessions and memory, [clear each setting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#clear-a-setting) except a [reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#reply-mode), which you can’t clear. If the request returns `runner_pool_restricted`, resend it without the environment setting. After a reset, the channel inherits whether Claude is on. To also remove its own Bundle attachments, [detach each Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#detach).

## Enterprise Grid

A Slack Enterprise Grid groups several workspaces under one company. The Grid itself isn’t a resource of this API and has no ID in it.

While your organization has an active connection to a Grid, it also owns every workspace in the Grid that no other organization has connected. Once such a workspace is set up, the API treats it like any other.

### Workspaces that aren’t set up

Until it’s set up, a workspace that you own only through a Grid returns `404` when you:

* Filter List Slack Workspaces by [Slack’s own ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#ids) for it
* List its channels
* Look up a channel in it that isn’t set up

You can still set up a channel in that workspace. Doing so also sets the workspace up with no settings.

### Channels stored under the Grid’s ID

A channel shared with a whole Grid can be stored under the Grid’s own Slack ID instead of a workspace’s ID. A Grid’s ID is its [Slack org ID](https://slack.com/help/articles/221769328-Locate-your-Slack-URL-or-ID), which starts with `E`. It’s the `slack.workspace_id` (java: `slack.workspaceId`; php: `slack.workspaceID`; csharp, go: `Slack.WorkspaceID`) of such a channel. To get those channels, call [List Slack Channels](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/list) with the Grid’s ID as `slack_workspace_id` (java: `slackWorkspaceId`; php: `slackWorkspaceID`; csharp, go: `SlackWorkspaceID`).

### Settings stored on a Grid

A channel stored under the Grid’s ID inherits any settings that an owner stored on the Grid itself. A [setting’s source](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#sources) names them as a `slack_workspace`, but Get Slack Workspace returns `404` for that source’s ID. Look in claude.ai for those settings.

## Group direct messages

A group direct message’s Slack ID has the same form as a channel’s. Claude’s use in one sets it up like a channel: it has an ID, is listed, and can be read. No field marks it as a group direct message, but a rejected change’s error message does.

| Request | Result |
| ----- | ----- |
| Send a setup request for one that isn’t set up | `400` |
| Send a setup request with no settings object for one that’s already set up | `200`, as for a read |
| Send settings in a setup request or an update | `400` |
| Attach a Bundle | `400` |
| Detach a Bundle that a person attached | Allowed |
| Remove it | `400` |
