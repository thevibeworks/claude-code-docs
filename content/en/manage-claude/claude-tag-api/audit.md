---
title: Audit Claude Tag settings
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit
description: See which settings apply in each channel, where each comes from, and where Bundles are attached.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

A channel’s settings can come from the channel, its workspace, or your Slack defaults (the organization-wide values set in claude.ai). The [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api) combines those levels and names where each value comes from, so you can check that Claude follows your policy. It also shows where each [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles), a named set of access such as connectors and repositories, is attached.

## When to audit Claude Tag settings

Audit Claude Tag settings when you:

* Can’t tell why Claude behaves as it does in one channel
* Need to know where access to a sensitive system is attached
* Must report how Claude is configured in every channel

To check channels against configuration that you keep, [sync settings from version control](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#sync). To find out who changed a setting, use [Claude Tag Activity Feed events](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/activity-feed-events).

## Read what applies in a channel

Read a channel with `include_inherited` (java, php: `includeInherited`; csharp, go: `IncludeInherited`) set to `true` to get the settings that apply in it.

The samples need the Enterprise Admin API key from the [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites) in `ANTHROPIC_API_KEY`. An audit needs only the `read:claude_tag` scope.

Get the channel’s `slch_` ID from a [lookup by Slack ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#lookups). In an Enterprise Grid, also try the Grid’s ID. If nothing is found, [read the workspace](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#workspace-object) with inherited values instead. This request reads a channel:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels/slch_011CZkZmRt4vNq8sHbYw2KdX?include_inherited=true" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:slack-channels retrieve \
    --id slch_011CZkZmRt4vNq8sHbYw2KdX \
    --include-inherited
  ```

  ```python Python
  client = anthropic.Anthropic()

  channel = client.beta.organization.claude_tag.slack_channels.retrieve(
      "slch_011CZkZmRt4vNq8sHbYw2KdX",
      include_inherited=True,
  )

  print(channel.settings.instructions)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const channel = await client.beta.organization.claudeTag.slackChannels.retrieve(
    "slch_011CZkZmRt4vNq8sHbYw2KdX",
    { include_inherited: true }
  );

  console.log(channel.settings.instructions);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var channel = await client.Beta.Organization.ClaudeTag.SlackChannels.Retrieve(
      "slch_011CZkZmRt4vNq8sHbYw2KdX",
      new() { IncludeInherited = true }
  );

  Console.WriteLine(channel.Settings.Instructions);
  ```

  ```go Go
  client := anthropic.NewClient()

  channel, err := client.Beta.Organization.ClaudeTag.SlackChannels.Get(
  	context.Background(),
  	"slch_011CZkZmRt4vNq8sHbYw2KdX",
  	anthropic.BetaOrganizationClaudeTagSlackChannelGetParams{
  		IncludeInherited: anthropic.Bool(true),
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(channel.Settings.Instructions)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.slackchannels.SlackChannelRetrieveParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = SlackChannelRetrieveParams.builder()
          .includeInherited(true)
          .build();
      var channel = client.beta().organization().claudeTag().slackChannels()
          .retrieve("slch_011CZkZmRt4vNq8sHbYw2KdX", params);

      IO.println(channel.settings().instructions().orElse(null));
  }
  ```

  ```php PHP
  $client = new Client();

  $channel = $client->beta->organization->claudeTag->slackChannels->retrieve(
      id: 'slch_011CZkZmRt4vNq8sHbYw2KdX',
      includeInherited: true,
  );

  echo "{$channel->settings->instructions}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  channel_id = "slch_011CZkZmRt4vNq8sHbYw2KdX"
  channel = client.beta.organization.claude_tag.slack_channels.retrieve(channel_id, include_inherited: true)

  puts channel.settings.instructions
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let params =
      SlackChannelRetrieveParams::new("slch_011CZkZmRt4vNq8sHbYw2KdX").include_inherited(true);
  let channel = client
      .beta()
      .organization()
      .claude_tag()
      .slack_channels()
      .retrieve(params)
      .await?;

  println!(
      "{}",
      channel.settings.instructions.as_deref().unwrap_or("none")
  );
  ```
</CodeGroup>

In this response, the Slack defaults set instructions, the workspace turns Claude off, and the channel sets a model:

```json Response
{
  "type": "slack_channel",
  "id": "slch_011CZkZmRt4vNq8sHbYw2KdX",
  "slack": {
    "workspace_id": "T01ABCD2EFG",
    "channel_id": "C05HJKL6MNP"
  },
  "settings": {
    "enabled": false,
    "instructions": "Be brief.",
    "model": "claude-opus-5-6",
    "environment_id": null,
    "guest_policy": { "type": "restrict" },
    "reply_mode": null
  },
  "sources": {
    "enabled": {
      "type": "slack_workspace",
      "slack_workspace_id": "slws_011CZkZnWa7xPc3uJfZe5LgT"
    },
    "instructions": [{ "type": "slack_default" }],
    "model": {
      "type": "slack_channel",
      "slack_channel_id": "slch_011CZkZmRt4vNq8sHbYw2KdX"
    },
    "environment_id": { "type": "default" },
    "guest_policy": { "type": "default" },
    "reply_mode": { "type": "default" }
  },
  "created_at": "2026-10-19T16:20:05Z",
  "updated_at": "2026-10-19T16:24:38Z"
}
```

To tell a channel’s own value from an inherited one, check its [source type](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#source-types) in `sources`. The type `slack_default` means your Slack defaults, and `default` means the built-in value, because no level sets one. Instructions join every level’s text, so their source is a list.

No endpoint lists the Bundles of one channel or workspace, so also [see where a Bundle is attached](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#bundle-attachments).

## See where a Bundle is attached

A Bundle’s targets are its attachments to channels and workspaces. To list them, send the ID that you get when you [find a Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#list-bundles):

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/targets" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:targets list \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq
  ```

  ```python Python
  client = anthropic.Anthropic()

  targets = client.beta.organization.claude_tag.bundles.targets.list(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  )

  # Automatically fetches more pages as needed.
  for target in targets:
      print(f"{target.id}: {target.type}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const targets = await client.beta.organization.claudeTag.bundles.targets.list(
    "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  for await (const target of targets) {
    console.log(`${target.id}: ${target.type}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.Organization.ClaudeTag.Bundles.Targets.List(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  await foreach (var target in page.Paginate())
  {
      Console.WriteLine($"{target.ID}: {target.Type.Raw()}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  targets := client.Beta.Organization.ClaudeTag.Bundles.Targets.ListAutoPaging(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleTargetListParams{},
  )

  for targets.Next() {
  	target := targets.Current()
  	fmt.Printf("%s: %s\n", target.ID, target.Type)
  }
  if err := targets.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var targets = client.beta().organization().claudeTag().bundles().targets()
      .list("capp_011CZkZjLP1cWxj5EtMmdgbq");

  for (var target : targets.autoPager()) {
      IO.println(target.id() + ": " + target.type().asString());
  }
  ```

  ```php PHP
  $client = new Client();

  $targets = $client->beta->organization->claudeTag->bundles->targets->list(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  // Automatically fetches more pages as needed.
  foreach ($targets->pagingEachItem() as $target) {
      echo "{$target->id}: {$target->type}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  page = client.beta.organization.claude_tag.bundles.targets.list(bundle_id)

  page.auto_paging_each do |target|
    puts "#{target.id}: #{target.type}"
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let mut targets = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .targets()
      .list("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(target) = targets.try_next().await? {
      println!("{}: {}", target.id().unwrap_or("none"), target.kind());
  }
  ```
</CodeGroup>

In the response, a workspace target also covers the workspace’s channels:

```json Response
{
  "data": [
    {
      "type": "slack_channel",
      "id": "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
      "slack_channel_id": "slch_011CZkZmRt4vNq8sHbYw2KdX",
      "created_at": "2026-10-19T16:21:44Z"
    },
    {
      "type": "slack_workspace",
      "id": "btgt_011CZkZuMc3dVk7xQpGw9StZ1CZkZxRe6gTk9uNyVs4adJ",
      "slack_workspace_id": "slws_011CZkZnWa7xPc3uJfZe5LgT",
      "created_at": "2026-09-12T08:17:02Z"
    }
  ],
  "next_page": null
}
```

The [list is paginated](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#pagination). Targets don’t show [all of Claude’s access](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#considerations).

## Audit every channel

To check your organization against your policy, follow these steps and read [every page of each list](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#pagination):

1. Call [List Slack Workspaces](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces/list) with `include_inherited` (java, php: `includeInherited`; csharp, go: `IncludeInherited`) set to `true`.
2. For each workspace, call [List Slack Channels](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_channels/list) the same way. Send Slack’s own ID for the workspace from its `slack.workspace_id` (java: `slack.workspaceId`; php: `slack.workspaceID`; csharp, go: `Slack.WorkspaceID`), not its `slws_` ID.
3. If your organization connected a Slack Enterprise Grid, also list the [channels stored under the Grid’s ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#grid-channels).
4. Call [List Bundles](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/list) and list each Bundle’s targets.
5. Match each target’s `slch_` ID to a channel, or its `slws_` ID to a workspace and that workspace’s channels.
6. Check claude.ai for [access and channels that the lists leave out](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#considerations).
7. Flag the settings and access that your policy forbids. For example, flag an unapproved channel where Claude is on or a [guest policy](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#guest-policy) of `allow`.

If any request fails, find the fix in [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting).

## Considerations

An audit through the Claude Tag API has these gaps:

* **Targets show only channels and workspaces:** Check claude.ai for Bundles attached to anything else, such as your Slack defaults or a [rule that covers many channels](https://claude.com/docs/claude-tag/admins/attach-to-scope#attach-a-bundle-to-channels-by-name).
* **Some Bundles aren’t listed:** The API leaves out [Bundles that Claude Tag manages](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#claude-tag-managed), such as one that it creates for a channel.
* **Some channels aren’t listed:** Lists hold only [channels that are set up](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#set-up-and-ownership). Any other channel stores no settings, so it follows its workspace.
* **Some Grid workspaces aren’t listed:** Check claude.ai for any that [aren’t set up](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#grid-workspaces-not-set-up).
* **Shared channels can differ:** In a [channel shared across Grid workspaces](https://claude.com/docs/claude-tag/admins/restrict-access#channels-shared-across-workspaces-in-your-enterprise-grid), Claude might use only your Slack defaults, whatever the API returns. Claude can also be on because it’s turned on for [the same channel under another workspace](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#grid-inheritance). Sharing a channel with another workspace also [changes which Bundles apply there](https://claude.com/docs/claude-tag/admins/attach-to-scope#attach-to-a-channel).

## Reference

<CardGroup cols={2}>
  <Card title="Claude Tag endpoints" icon="code-brackets" href="https://platform.claude.com/docs/en/api/beta/organization/claude_tag">
    Look up each endpoint’s parameters and responses
  </Card>

  <Card title="Claude Tag setting values and inheritance" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values">
    Look up each setting’s values, limits, and inheritance rule
  </Card>

  <Card title="Claude Tag channel and workspace rules" icon="book" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules">
    Look up setup, removal, and Enterprise Grid rules
  </Card>

  <Card title="Claude Tag API rules and limits" icon="list" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits">
    Look up scopes, IDs, pagination, and rate limits
  </Card>
</CardGroup>
