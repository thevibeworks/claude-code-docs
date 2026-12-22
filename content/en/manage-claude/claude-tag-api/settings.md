---
title: Change Claude Tag settings
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings
description: Change or clear Claude Tag settings on Slack channels and workspaces, turn Claude on only in approved channels, and sync settings from version control.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

Claude Tag settings control whether Claude is on in Slack and how it behaves, such as its instructions and model. Change them with the [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api) to fit Claude to each team without editing each channel in claude.ai.

## When to adjust Claude Tag settings

Adjust Claude Tag settings when you:

* Need Claude on or off in one channel
* Want the same behavior across a workspace’s channels
* Must approve each channel before Claude answers there
* Keep your Slack configuration in a repository

By default, a channel [inherits its settings](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#inheritance) from its workspace and your organization’s Slack defaults, which an organization owner sets in claude.ai. Leave a setting alone when the channel should follow them.

If you already use Terraform, [manage Claude Tag with Terraform](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform) instead.

## Change a channel’s settings

Find the channel’s `slch_` ID and send only the settings to change. The samples need the Enterprise Admin API key from the [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites) in `ANTHROPIC_API_KEY`.

<Steps>
  <Step title="Find the channel">
    List channels, filtered by Slack’s own IDs for the workspace and the channel:

    <CodeGroup>
      ```bash cURL
      curl "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels?slack_workspace_id=T01ABCD2EFG&slack_channel_id=C05HJKL6MNP" \
        -H "x-api-key: $ANTHROPIC_API_KEY" \
        -H "anthropic-version: 2026-10-21" \
        -H "anthropic-beta: experimental-claude-tag-2026-10-21"
      ```

      ```bash CLI
      ant beta:organization:claude-tag:slack-channels list \
        --slack-workspace-id T01ABCD2EFG \
        --slack-channel-id C05HJKL6MNP
      ```

      ```python Python
      client = anthropic.Anthropic()

      page = client.beta.organization.claude_tag.slack_channels.list(
          slack_workspace_id="T01ABCD2EFG",
          slack_channel_id="C05HJKL6MNP",
      )

      for channel in page.data:
          print(channel.id)
      ```

      ```typescript TypeScript
      const client = new Anthropic();

      const page = await client.beta.organization.claudeTag.slackChannels.list({
        slack_workspace_id: "T01ABCD2EFG",
        slack_channel_id: "C05HJKL6MNP"
      });

      for (const channel of page.data) {
        console.log(channel.id);
      }
      ```

      ```csharp C#
      AnthropicClient client = new();

      var page = await client.Beta.Organization.ClaudeTag.SlackChannels.List(
          new() { SlackWorkspaceID = "T01ABCD2EFG", SlackChannelID = "C05HJKL6MNP" }
      );

      foreach (var channel in page.Items)
      {
          Console.WriteLine(channel.ID);
      }
      ```

      ```go Go
      client := anthropic.NewClient()

      page, err := client.Beta.Organization.ClaudeTag.SlackChannels.List(
      	context.Background(),
      	anthropic.BetaOrganizationClaudeTagSlackChannelListParams{
      		SlackWorkspaceID: "T01ABCD2EFG",
      		SlackChannelID:   anthropic.String("C05HJKL6MNP"),
      	},
      )
      if err != nil {
      	log.Fatal(err)
      }

      for _, channel := range page.Data {
      	fmt.Println(channel.ID)
      }
      ```

      ```java Java
      import com.anthropic.models.beta.organization.claudetag.slackchannels.SlackChannelListParams;

      void main() {
          AnthropicClient client = AnthropicOkHttpClient.fromEnv();

          var params = SlackChannelListParams.builder()
              .slackWorkspaceId("T01ABCD2EFG")
              .slackChannelId("C05HJKL6MNP")
              .build();
          var page = client.beta().organization().claudeTag().slackChannels().list(params);

          for (var channel : page.items()) {
              IO.println(channel.id());
          }
      }
      ```

      ```php PHP
      $client = new Client();

      $channels = $client->beta->organization->claudeTag->slackChannels->list(
          slackWorkspaceID: 'T01ABCD2EFG',
          slackChannelID: 'C05HJKL6MNP',
      );

      foreach ($channels->getItems() as $channel) {
          echo "{$channel->id}\n";
      }
      ```

      ```ruby Ruby
      client = Anthropic::Client.new

      page = client.beta.organization.claude_tag.slack_channels.list(
        slack_workspace_id: "T01ABCD2EFG",
        slack_channel_id: "C05HJKL6MNP"
      )

      page.data&.each do |channel|
        puts channel.id
      end
      ```

      ```rust Rust
      // cargo add anthropic --features admin
      let client = Client::from_env()?;

      let params = SlackChannelListParams::new("T01ABCD2EFG").slack_channel_id("C05HJKL6MNP");
      let page = client
          .beta()
          .organization()
          .claude_tag()
          .slack_channels()
          .list(params)
          .await?;

      for channel in page {
          println!("{}", channel.id);
      }
      ```
    </CodeGroup>

    Store the returned channel’s ID, which starts with `slch_`.

    If the list is empty, [set up the channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#basic-usage) to give it an ID. In a Slack Enterprise Grid, first look for the channel [under the Grid’s ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#grid-channels). For a `404`, see [Lookups by Slack ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#lookups).
  </Step>

  <Step title="Update the channel">
    <Warning>
      Changing a channel’s [guest policy](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#guest-policy), which sets what Claude does while a Slack guest is present, can end Claude’s [running sessions](https://claude.com/docs/claude-tag/concepts/glossary#session) there.
    </Warning>

    Send the `slch_` ID and the settings to change. This request sets `enabled` (csharp, go: `Enabled`) to `false`, which turns Claude off, and leaves the other settings as they are:

    <CodeGroup>
      ```bash cURL
      curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels/slch_011CZkZmRt4vNq8sHbYw2KdX" \
        -H "content-type: application/json" \
        -H "x-api-key: $ANTHROPIC_API_KEY" \
        -H "anthropic-version: 2026-10-21" \
        -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
        -d '{"settings": {"enabled": false}}'
      ```

      ```bash CLI
      ant beta:organization:claude-tag:slack-channels update \
        --id slch_011CZkZmRt4vNq8sHbYw2KdX \
        --settings '{enabled: false}'
      ```

      ```python Python
      client = anthropic.Anthropic()

      channel = client.beta.organization.claude_tag.slack_channels.update(
          "slch_011CZkZmRt4vNq8sHbYw2KdX",
          settings={"enabled": False},
      )

      print(channel.settings.enabled)
      ```

      ```typescript TypeScript
      const client = new Anthropic();

      const channel = await client.beta.organization.claudeTag.slackChannels.update(
        "slch_011CZkZmRt4vNq8sHbYw2KdX",
        { settings: { enabled: false } }
      );

      console.log(channel.settings.enabled);
      ```

      ```csharp C#
      AnthropicClient client = new();

      var channel = await client.Beta.Organization.ClaudeTag.SlackChannels.Update(
          "slch_011CZkZmRt4vNq8sHbYw2KdX",
          new() { Settings = new() { Enabled = false } }
      );

      Console.WriteLine(channel.Settings.Enabled);
      ```

      ```go Go
      client := anthropic.NewClient()

      channel, err := client.Beta.Organization.ClaudeTag.SlackChannels.Update(
      	context.Background(),
      	"slch_011CZkZmRt4vNq8sHbYw2KdX",
      	anthropic.BetaOrganizationClaudeTagSlackChannelUpdateParams{
      		Settings: anthropic.BetaClaudeTagSettingsUpdateParam{
      			Enabled: anthropic.Bool(false),
      		},
      	},
      )
      if err != nil {
      	log.Fatal(err)
      }

      fmt.Println(channel.Settings.Enabled)
      ```

      ```java Java
      import com.anthropic.models.beta.organization.claudetag.BetaClaudeTagSettingsUpdate;
      import com.anthropic.models.beta.organization.claudetag.slackchannels.SlackChannelUpdateParams;

      void main() {
          AnthropicClient client = AnthropicOkHttpClient.fromEnv();

          var params = SlackChannelUpdateParams.builder()
              .settings(BetaClaudeTagSettingsUpdate.builder()
                  .enabled(false)
                  .build())
              .build();
          var channel = client.beta().organization().claudeTag().slackChannels()
              .update("slch_011CZkZmRt4vNq8sHbYw2KdX", params);

          IO.println(channel.settings().enabled().orElse(null));
      }
      ```

      ```php PHP
      $client = new Client();

      $channel = $client->beta->organization->claudeTag->slackChannels->update(
          id: 'slch_011CZkZmRt4vNq8sHbYw2KdX',
          settings: ['enabled' => false],
      );

      echo json_encode($channel->settings->enabled) . "\n";
      ```

      ```ruby Ruby
      client = Anthropic::Client.new

      channel_id = "slch_011CZkZmRt4vNq8sHbYw2KdX"
      channel = client.beta.organization.claude_tag.slack_channels.update(
        channel_id,
        settings: { enabled: false }
      )

      puts channel.settings.enabled
      ```

      ```rust Rust
      let client = Client::from_env()?;

      let params = SlackChannelUpdateParams::builder()
          .id("slch_011CZkZmRt4vNq8sHbYw2KdX")
          .settings(BetaClaudeTagSettingsUpdate::new().enabled(false))
          .build();
      let channel = client
          .beta()
          .organization()
          .claude_tag()
          .slack_channels()
          .update(params)
          .await?;

      if let Some(enabled) = channel.settings.enabled {
          println!("{enabled}");
      }
      ```
    </CodeGroup>

    The response is the channel, with the settings that it stores but not the ones that it inherits.
  </Step>
</Steps>

If the API rejects one setting for a channel or workspace, it stores none of them. Find the fix in [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting).

## Change a workspace’s settings

Change a workspace’s setting to apply it in every channel that doesn’t set its own. Instructions are the exception: a channel adds its own to the workspace’s.

<Warning>
  Changing a workspace’s [guest policy](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#guest-policy) can end Claude’s running sessions in the channels that inherit it.
</Warning>

Send the workspace’s `slws_` ID, which [List Slack Workspaces](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces/list) returns. This request sets the guest policy to `restrict`, so Claude doesn’t answer while a guest is in a channel:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/slack_workspaces/slws_011CZkZnWa7xPc3uJfZe5LgT" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{"settings": {"guest_policy": {"type": "restrict"}}}'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:slack-workspaces update \
    --id slws_011CZkZnWa7xPc3uJfZe5LgT \
    --settings '{guest_policy: {type: restrict}}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  workspace = client.beta.organization.claude_tag.slack_workspaces.update(
      "slws_011CZkZnWa7xPc3uJfZe5LgT",
      settings={"guest_policy": {"type": "restrict"}},
  )

  print(workspace.settings.guest_policy)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const workspace = await client.beta.organization.claudeTag.slackWorkspaces.update(
    "slws_011CZkZnWa7xPc3uJfZe5LgT",
    { settings: { guest_policy: { type: "restrict" } } }
  );

  console.log(workspace.settings.guest_policy?.type);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag;

  AnthropicClient client = new();

  var workspace = await client.Beta.Organization.ClaudeTag.SlackWorkspaces.Update(
      "slws_011CZkZnWa7xPc3uJfZe5LgT",
      new() { Settings = new() { GuestPolicy = new BetaClaudeTagGuestPolicyRestrict() } }
  );

  Console.WriteLine(workspace.Settings.GuestPolicy?.Type.Raw());
  ```

  ```go Go
  client := anthropic.NewClient()

  workspace, err := client.Beta.Organization.ClaudeTag.SlackWorkspaces.Update(
  	context.Background(),
  	"slws_011CZkZnWa7xPc3uJfZe5LgT",
  	anthropic.BetaOrganizationClaudeTagSlackWorkspaceUpdateParams{
  		Settings: anthropic.BetaClaudeTagSettingsUpdateParam{
  			GuestPolicy: anthropic.BetaClaudeTagGuestPolicyUnionParam{
  				OfRestrict: &anthropic.BetaClaudeTagGuestPolicyRestrictParam{},
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(workspace.Settings.GuestPolicy.Type)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.BetaClaudeTagGuestPolicyRestrict;
  import com.anthropic.models.beta.organization.claudetag.BetaClaudeTagSettingsUpdate;
  import com.anthropic.models.beta.organization.claudetag.slackworkspaces.SlackWorkspaceUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = SlackWorkspaceUpdateParams.builder()
          .settings(BetaClaudeTagSettingsUpdate.builder()
              .guestPolicy(BetaClaudeTagGuestPolicyRestrict.builder().build())
              .build())
          .build();
      var workspace = client.beta().organization().claudeTag().slackWorkspaces()
          .update("slws_011CZkZnWa7xPc3uJfZe5LgT", params);

      IO.println(workspace.settings().guestPolicy().map(policy -> policy.type().asString()).orElse(null));
  }
  ```

  ```php PHP
  $client = new Client();

  $workspace = $client->beta->organization->claudeTag->slackWorkspaces->update(
      id: 'slws_011CZkZnWa7xPc3uJfZe5LgT',
      settings: ['guestPolicy' => ['type' => 'restrict']],
  );

  echo "{$workspace->settings->guestPolicy?->type}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  workspace_id = "slws_011CZkZnWa7xPc3uJfZe5LgT"
  workspace = client.beta.organization.claude_tag.slack_workspaces.update(
    workspace_id,
    settings: { guest_policy: { type: :restrict } }
  )

  puts workspace.settings.guest_policy&.type
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::{
          BetaClaudeTagGuestPolicy, BetaClaudeTagSettingsUpdate,
          slack_workspaces::SlackWorkspaceUpdateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let settings =
          BetaClaudeTagSettingsUpdate::new().guest_policy(BetaClaudeTagGuestPolicy::restrict());
      let params = SlackWorkspaceUpdateParams::builder()
          .id("slws_011CZkZnWa7xPc3uJfZe5LgT")
          .settings(settings)
          .build();
      let workspace = client
          .beta()
          .organization()
          .claude_tag()
          .slack_workspaces()
          .update(params)
          .await?;

      if let Some(guest_policy) = &workspace.settings.guest_policy {
          println!("{guest_policy:?}");
      }
      Ok(())
  }
  ```
</CodeGroup>

## Clear a setting

To make a channel or workspace inherit a setting again, set it to `null`. A setting that you leave out keeps its value. Clearing a stored `false` can turn Claude on. Clearing a guest policy of `restrict` can let Claude answer while a Slack guest is in the channel.

This request clears a channel’s instructions:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels/slch_011CZkZmRt4vNq8sHbYw2KdX" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{"settings": {"instructions": null}}'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:slack-channels update \
    --id slch_011CZkZmRt4vNq8sHbYw2KdX \
    --settings '{instructions: null}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  channel = client.beta.organization.claude_tag.slack_channels.update(
      "slch_011CZkZmRt4vNq8sHbYw2KdX",
      settings={"instructions": None},
  )

  print(channel.settings.instructions)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const channel = await client.beta.organization.claudeTag.slackChannels.update(
    "slch_011CZkZmRt4vNq8sHbYw2KdX",
    { settings: { instructions: null } }
  );

  console.log(channel.settings.instructions);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var channel = await client.Beta.Organization.ClaudeTag.SlackChannels.Update(
      "slch_011CZkZmRt4vNq8sHbYw2KdX",
      new() { Settings = new() { Instructions = null } }
  );

  Console.WriteLine(channel.Settings.Instructions);
  ```

  ```go Go
  import (
  	"context"
  	"fmt"
  	"log"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/packages/param"
  )

  func main() {
  	client := anthropic.NewClient()

  	channel, err := client.Beta.Organization.ClaudeTag.SlackChannels.Update(
  		context.Background(),
  		"slch_011CZkZmRt4vNq8sHbYw2KdX",
  		anthropic.BetaOrganizationClaudeTagSlackChannelUpdateParams{
  			Settings: anthropic.BetaClaudeTagSettingsUpdateParam{
  				Instructions: param.Null[string](),
  			},
  		},
  	)
  	if err != nil {
  		log.Fatal(err)
  	}

  	fmt.Println(channel.Settings.Instructions)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.BetaClaudeTagSettingsUpdate;
  import com.anthropic.models.beta.organization.claudetag.slackchannels.SlackChannelUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = SlackChannelUpdateParams.builder()
          .settings(BetaClaudeTagSettingsUpdate.builder()
              .instructions(Optional.empty())
              .build())
          .build();
      var channel = client.beta().organization().claudeTag().slackChannels()
          .update("slch_011CZkZmRt4vNq8sHbYw2KdX", params);

      IO.println(channel.settings().instructions().orElse(null));
  }
  ```

  ```php PHP
  use Anthropic\Beta\Organization\ClaudeTag\ClaudeTagSettingsUpdate;
  // ...

  $client = new Client();

  $channel = $client->beta->organization->claudeTag->slackChannels->update(
      id: 'slch_011CZkZmRt4vNq8sHbYw2KdX',
      settings: (new ClaudeTagSettingsUpdate())->withInstructions(null),
  );

  echo "{$channel->settings->instructions}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  channel_id = "slch_011CZkZmRt4vNq8sHbYw2KdX"
  channel = client.beta.organization.claude_tag.slack_channels.update(
    channel_id,
    settings: { instructions: nil }
  )

  puts channel.settings.instructions
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = SlackChannelUpdateParams::builder()
      .id("slch_011CZkZmRt4vNq8sHbYw2KdX")
      .settings(BetaClaudeTagSettingsUpdate::new().instructions(Nullable::Null))
      .build();
  let channel = client
      .beta()
      .organization()
      .claude_tag()
      .slack_channels()
      .update(params)
      .await?;

  println!("{:?}", channel.settings.instructions);
  ```
</CodeGroup>

The response has no instructions, and only the inherited ones apply.

A request that clears either of these stored values returns `400`:

* The [reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#reply-mode), which sets how Claude takes part in a channel
* An environment that’s a [restricted runner pool](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#restricted-pools), which only some members may use and an organization owner chooses in claude.ai

## Turn Claude on only in approved channels

Any member can invite Claude to a public channel. To limit Claude to approved channels, turn it on in each of them and off by default.

### Turn Claude on in a channel

To turn Claude on in an approved channel, follow these steps:

1. [Set up the channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#basic-usage) with `enabled` (csharp, go: `Enabled`) set to `true`. If it’s already set up, it keeps its other settings.
2. Right after that, [attach each Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#attach) (a named set of access) that the channel needs, so its first session has its tools.

### Turn Claude off by default

<Warning>
  These steps turn Claude off in channels that are in use, so turn it on in your approved channels first.
</Warning>

These steps also turn Claude off in group direct messages. They might turn it off in an approved channel that’s shared across an Enterprise Grid.

To turn Claude off in all other channels, follow these steps once:

1. If [Claude Tag read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode) is on, ask an organization owner to turn it off.
2. Ask the owner to turn off the default, **Enable Claude Tag in Slack**, on the [**Slack** page of Claude Tag settings](https://claude.ai/admin-settings/claude-tag/channels/slack) in claude.ai.
3. To stop people from turning Claude on by hand, ask the owner to [turn on read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode#turn-on), which doesn’t block API requests.
4. [Audit every channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#audit-every-channel) and workspace. [Clear the setting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#clear-a-setting) `enabled` (csharp, go: `Enabled`) on each workspace and unapproved channel that stores `true`.

A channel that Claude is invited to later inherits the default, so Claude stays off there.

These steps don’t cover one-to-one direct messages. To limit those or a Grid’s shared channels, see [Limit Claude Tag to specific channels](https://claude.com/docs/claude-tag/admins/restrict-access#limit-claude-tag-to-specific-channels) in the Claude Tag documentation.

## Sync settings from version control

<Warning>
  A sync can end running sessions or let Claude answer where it didn’t before.
</Warning>

Before you sync, check for these changes:

* Changing a guest policy can end running sessions.
* Clearing a stored `false` can turn Claude on.
* Clearing a guest policy of `restrict` can let Claude answer while a Slack guest is in the channel.

To make your channels match your configuration, follow these steps:

1. Key your configuration by Slack’s own IDs and [find each channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#change-a-channel) by them. Set up any that’s missing.
2. Compare each returned channel’s [stored values](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#stored-and-inherited) with your configuration.
3. Send the settings that differ, and clear the ones that your configuration doesn’t declare.

Step 3 has two exceptions:

* **Reply mode:** You can’t clear it, so leave it out unless your configuration declares one.
* **Restricted runner pool:** If the API refuses the environment with `runner_pool_restricted`, resend the other settings and report the difference to an organization owner.

To stop most manual changes between runs, ask an organization owner to [turn on read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode#turn-on).

## Reference

<CardGroup cols={2}>
  <Card title="Slack channel endpoints" icon="code-brackets" href="https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels">
    Look up the requests for a channel
  </Card>

  <Card title="Slack workspace endpoints" icon="code-brackets" href="https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces">
    Look up the requests for a workspace
  </Card>

  <Card title="Claude Tag setting values and inheritance" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values">
    Look up each setting’s values, limits, and inheritance rule
  </Card>

  <Card title="Claude Tag channel and workspace rules" icon="book" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules">
    Look up setup, removal, and Enterprise Grid rules
  </Card>
</CardGroup>
