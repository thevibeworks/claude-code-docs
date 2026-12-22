---
title: Claude Tag Bundles
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles
description: Find Bundles, attach them to Slack channels or workspaces, change their instructions, and detach them.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

A Bundle is a named set of access, such as connectors, repositories, plugins, credentials, and domains, with optional instructions for Claude. Attach a Bundle to a Slack channel or workspace so that Claude can work with a team’s tools there.

## When to use Bundles

Use Bundles when you:

* Want Claude to have the same access in several channels or across a workspace
* Grant teams their tools from a pipeline
* Need to take back access that you gave a channel or workspace
* Need to update the instructions for a set of tools

To give instructions to one channel or workspace instead, [change Claude Tag settings](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings). If you already use Terraform, [manage Claude Tag with Terraform](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform).

## How Bundles work

If you attach a Bundle named Support tools to your support channel, Claude can use it in that channel. If you attach it to the workspace, Claude can use it across the workspace, in public and private channels. Each attachment is called a Bundle target.

Organization owners and Claude Tag admins can [create a Bundle in claude.ai](https://claude.com/docs/claude-tag/admins/add-connections#create-a-bundle). They can delete one only there.

With the API, you attach or detach a Bundle. You can also change parts of it, including the following:

* [Instructions for Claude](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#instructions)
* [GitHub repositories](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories)
* [Plugins that a Bundle loads](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins)
* [Credentials for outside services](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials)
* [Allowed and blocked domains](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domains)

## Before you begin

In addition to the [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites), you need the following:

* **Scopes:** The Enterprise Admin API key in `ANTHROPIC_API_KEY` needs `read:claude_tag` to read and `write:claude_tag` to make changes.
* **A channel or workspace that’s set up:** Only [channels and workspaces that are set up](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#set-up-and-ownership) have an ID in the API. Attaching never sets a channel up.

## Find a Bundle

List your organization’s Bundles to get a Bundle’s ID, which starts with `capp_`:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles list
  ```

  ```python Python
  client = anthropic.Anthropic()

  bundles = client.beta.organization.claude_tag.bundles.list()

  # Automatically fetches more pages as needed.
  for bundle in bundles:
      print(f"{bundle.id}: {bundle.display_name}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const bundles = await client.beta.organization.claudeTag.bundles.list();

  for await (const bundle of bundles) {
    console.log(`${bundle.id}: ${bundle.display_name}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.Organization.ClaudeTag.Bundles.List();

  await foreach (var bundle in page.Paginate())
  {
      Console.WriteLine($"{bundle.ID}: {bundle.DisplayName}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  bundles := client.Beta.Organization.ClaudeTag.Bundles.ListAutoPaging(
  	context.Background(),
  	anthropic.BetaOrganizationClaudeTagBundleListParams{},
  )

  for bundles.Next() {
  	bundle := bundles.Current()
  	fmt.Printf("%s: %s\n", bundle.ID, bundle.DisplayName)
  }
  if err := bundles.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var bundles = client.beta().organization().claudeTag().bundles().list();

  for (var bundle : bundles.autoPager()) {
      IO.println(bundle.id() + ": " + bundle.displayName());
  }
  ```

  ```php PHP
  $client = new Client();

  $bundles = $client->beta->organization->claudeTag->bundles->list();

  // Automatically fetches more pages as needed.
  foreach ($bundles->pagingEachItem() as $bundle) {
      echo "{$bundle->id}: {$bundle->displayName}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  page = client.beta.organization.claude_tag.bundles.list

  page.auto_paging_each do |bundle|
    puts "#{bundle.id}: #{bundle.display_name}"
  end
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let params = BundleListParams::new();
  let mut bundles = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(bundle) = bundles.try_next().await? {
      println!("{}: {}", bundle.id, bundle.display_name);
  }
  ```
</CodeGroup>

The response is a [paginated list](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#pagination), newest first:

```json Response
{
  "data": [
    {
      "type": "bundle",
      "id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
      "display_name": "Support tools",
      "description": "Issue tracker and the support runbooks repository.",
      "instructions": "Check the support runbooks before you answer a customer question.",
      "created_at": "2026-09-12T08:15:30Z",
      "updated_at": "2026-09-30T13:02:47Z"
    }
  ],
  "next_page": null
}
```

To read one Bundle, send its ID:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles retrieve \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq
  ```

  ```python Python
  client = anthropic.Anthropic()

  bundle = client.beta.organization.claude_tag.bundles.retrieve(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  )

  print(bundle.display_name)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const bundle = await client.beta.organization.claudeTag.bundles.retrieve(
    "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  console.log(bundle.display_name);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var bundle = await client.Beta.Organization.ClaudeTag.Bundles.Retrieve(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  Console.WriteLine(bundle.DisplayName);
  ```

  ```go Go
  client := anthropic.NewClient()

  bundle, err := client.Beta.Organization.ClaudeTag.Bundles.Get(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(bundle.DisplayName)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var bundle = client.beta().organization().claudeTag().bundles()
      .retrieve("capp_011CZkZjLP1cWxj5EtMmdgbq");

  IO.println(bundle.displayName());
  ```

  ```php PHP
  $client = new Client();

  $bundle = $client->beta->organization->claudeTag->bundles->retrieve(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  echo "{$bundle->displayName}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  bundle = client.beta.organization.claude_tag.bundles.retrieve(bundle_id)

  puts bundle.display_name
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let bundle = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .retrieve("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .await?;

  println!("{}", bundle.display_name);
  ```
</CodeGroup>

## Attach a Bundle

A channel’s members can use its Bundles through Claude, so attach sensitive ones only to private channels.

To attach a Bundle to a channel, first [find the channel’s `slch_` ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#change-a-channel), which isn’t Slack’s own ID. Send it as a Slack channel target:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/targets" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "type": "slack_channel",
      "slack_channel_id": "slch_011CZkZmRt4vNq8sHbYw2KdX"
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:targets create \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --target '{type: slack_channel, slack_channel_id: slch_011CZkZmRt4vNq8sHbYw2KdX}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  target = client.beta.organization.claude_tag.bundles.targets.create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      target={
          "type": "slack_channel",
          "slack_channel_id": "slch_011CZkZmRt4vNq8sHbYw2KdX",
      },
  )

  print(target.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const target = await client.beta.organization.claudeTag.bundles.targets.create(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    { target: { type: "slack_channel", slack_channel_id: "slch_011CZkZmRt4vNq8sHbYw2KdX" } }
  );

  console.log(target.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Targets;

  AnthropicClient client = new();

  var target = await client.Beta.Organization.ClaudeTag.Bundles.Targets.Create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          Target = new BetaClaudeTagSlackChannelBundleTargetCreate
          {
              SlackChannelID = "slch_011CZkZmRt4vNq8sHbYw2KdX",
          },
      }
  );

  Console.WriteLine(target.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  target, err := client.Beta.Organization.ClaudeTag.Bundles.Targets.New(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleTargetNewParams{
  		Target: anthropic.BetaClaudeTagBundleTargetCreateUnionParam{
  			OfSlackChannel: &anthropic.BetaClaudeTagSlackChannelBundleTargetCreateParam{
  				SlackChannelID: "slch_011CZkZmRt4vNq8sHbYw2KdX",
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(target.ID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.targets.TargetCreateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = TargetCreateParams.builder()
          .slackChannelTarget("slch_011CZkZmRt4vNq8sHbYw2KdX")
          .build();
      var target = client.beta().organization().claudeTag().bundles().targets()
          .create("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(target.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $target = $client->beta->organization->claudeTag->bundles->targets->create(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      target: [
          'type' => 'slack_channel',
          'slackChannelID' => 'slch_011CZkZmRt4vNq8sHbYw2KdX',
      ],
  );

  echo "{$target->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  target = client.beta.organization.claude_tag.bundles.targets.create(
    bundle_id,
    target: {
      type: :slack_channel,
      slack_channel_id: "slch_011CZkZmRt4vNq8sHbYw2KdX"
    }
  )

  puts target.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::targets::{
          BetaClaudeTagBundleTargetCreate, TargetCreateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let channel = BetaClaudeTagBundleTargetCreate::slack_channel("slch_011CZkZmRt4vNq8sHbYw2KdX");
      let params = TargetCreateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .target(channel)
          .build();
      let target = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .targets()
          .create(params)
          .await?;

      if let Some(id) = target.id() {
          println!("{id}");
      }
      Ok(())
  }
  ```
</CodeGroup>

The response is the Bundle target. To detach the Bundle later, you need the target’s ID and the Bundle’s:

```json Response
{
  "type": "slack_channel",
  "id": "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
  "slack_channel_id": "slch_011CZkZmRt4vNq8sHbYw2KdX",
  "created_at": "2026-10-19T16:21:44Z"
}
```

A Bundle attached to a workspace also reaches its channels, including public ones. To attach one there, get the workspace’s `slws_` ID from [List Slack Workspaces](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces/list). Send it as a Slack workspace target:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/targets" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "type": "slack_workspace",
      "slack_workspace_id": "slws_011CZkZnWa7xPc3uJfZe5LgT"
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:targets create \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --target '{type: slack_workspace, slack_workspace_id: slws_011CZkZnWa7xPc3uJfZe5LgT}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  target = client.beta.organization.claude_tag.bundles.targets.create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      target={
          "type": "slack_workspace",
          "slack_workspace_id": "slws_011CZkZnWa7xPc3uJfZe5LgT",
      },
  )

  print(target.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const target = await client.beta.organization.claudeTag.bundles.targets.create(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    { target: { type: "slack_workspace", slack_workspace_id: "slws_011CZkZnWa7xPc3uJfZe5LgT" } }
  );

  console.log(target.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Targets;

  AnthropicClient client = new();

  var target = await client.Beta.Organization.ClaudeTag.Bundles.Targets.Create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          Target = new BetaClaudeTagSlackWorkspaceBundleTargetCreate
          {
              SlackWorkspaceID = "slws_011CZkZnWa7xPc3uJfZe5LgT",
          },
      }
  );

  Console.WriteLine(target.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  target, err := client.Beta.Organization.ClaudeTag.Bundles.Targets.New(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleTargetNewParams{
  		Target: anthropic.BetaClaudeTagBundleTargetCreateUnionParam{
  			OfSlackWorkspace: &anthropic.BetaClaudeTagSlackWorkspaceBundleTargetCreateParam{
  				SlackWorkspaceID: "slws_011CZkZnWa7xPc3uJfZe5LgT",
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(target.ID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.targets.TargetCreateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = TargetCreateParams.builder()
          .slackWorkspaceTarget("slws_011CZkZnWa7xPc3uJfZe5LgT")
          .build();
      var target = client.beta().organization().claudeTag().bundles().targets()
          .create("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(target.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $target = $client->beta->organization->claudeTag->bundles->targets->create(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      target: [
          'type' => 'slack_workspace',
          'slackWorkspaceID' => 'slws_011CZkZnWa7xPc3uJfZe5LgT',
      ],
  );

  echo "{$target->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  target = client.beta.organization.claude_tag.bundles.targets.create(
    bundle_id,
    target: {
      type: :slack_workspace,
      slack_workspace_id: "slws_011CZkZnWa7xPc3uJfZe5LgT"
    }
  )

  puts target.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::targets::{
          BetaClaudeTagBundleTargetCreate, TargetCreateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let workspace =
          BetaClaudeTagBundleTargetCreate::slack_workspace("slws_011CZkZnWa7xPc3uJfZe5LgT");
      let params = TargetCreateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .target(workspace)
          .build();
      let target = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .targets()
          .create(params)
          .await?;

      if let Some(id) = target.id() {
          println!("{id}");
      }
      Ok(())
  }
  ```
</CodeGroup>

After either request, Claude Tag tells [running sessions](https://claude.com/docs/claude-tag/concepts/glossary#session) in the channel or workspace that their access changed.

[Attaching a Bundle again](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#attachments) in the same place returns the existing Bundle target. If a request fails, find the fix in [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting).

## Change a Bundle’s instructions

A Bundle’s instructions are separate from a channel’s or workspace’s own. Every place where the Bundle is attached shares the same text.

To replace the instructions, send text that follows the [rules for Bundle instructions](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#instructions):

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{"instructions": "Look for an open issue before you file one."}'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles update \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --instructions "Look for an open issue before you file one."
  ```

  ```python Python
  client = anthropic.Anthropic()

  bundle = client.beta.organization.claude_tag.bundles.update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      instructions="Look for an open issue before you file one.",
  )

  print(bundle.instructions)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const bundle = await client.beta.organization.claudeTag.bundles.update(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    { instructions: "Look for an open issue before you file one." }
  );

  console.log(bundle.instructions);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var bundle = await client.Beta.Organization.ClaudeTag.Bundles.Update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new() { Instructions = "Look for an open issue before you file one." }
  );

  Console.WriteLine(bundle.Instructions);
  ```

  ```go Go
  client := anthropic.NewClient()

  bundle, err := client.Beta.Organization.ClaudeTag.Bundles.Update(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleUpdateParams{
  		Instructions: anthropic.String("Look for an open issue before you file one."),
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(bundle.Instructions)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.BundleUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = BundleUpdateParams.builder()
          .instructions("Look for an open issue before you file one.")
          .build();
      var bundle = client.beta().organization().claudeTag().bundles()
          .update("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(bundle.instructions().orElse(""));
  }
  ```

  ```php PHP
  $client = new Client();

  // To clear the instructions, pass an empty string. This method leaves out null, which changes nothing.
  $bundle = $client->beta->organization->claudeTag->bundles->update(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      instructions: 'Look for an open issue before you file one.',
  );

  echo "{$bundle->instructions}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  bundle = client.beta.organization.claude_tag.bundles.update(
    bundle_id,
    instructions: "Look for an open issue before you file one."
  )

  puts bundle.instructions
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = BundleUpdateParams::new("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .instructions("Look for an open issue before you file one.");
  let bundle = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .update(params)
      .await?;

  println!("{}", bundle.instructions.as_deref().unwrap_or("none"));
  ```
</CodeGroup>

Only sessions that start after the update get the new text.

To clear the instructions, send an empty string.

## Detach a Bundle

Detaching removes one attachment. Claude keeps the Bundle’s access through any other attachment, such as one on the channel’s workspace. Running sessions might also keep the Bundle’s plugins and instructions.

To check for other attachments and get the Bundle target’s ID, [see where a Bundle is attached](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#bundle-attachments). Send that ID with the Bundle’s ID:

<CodeGroup>
  ```bash cURL
  curl -X DELETE "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/targets/btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:targets delete \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --target-id btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH
  ```

  ```python Python
  client = anthropic.Anthropic()

  deleted_target = client.beta.organization.claude_tag.bundles.targets.delete(
      "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
  )

  print(deleted_target.bundle_target_id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const deletedTarget = await client.beta.organization.claudeTag.bundles.targets.delete(
    "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
    { bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  console.log(deletedTarget.bundle_target_id);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var deletedTarget = await client.Beta.Organization.ClaudeTag.Bundles.Targets.Delete(
      "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
      new() { BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  Console.WriteLine(deletedTarget.BundleTargetID);
  ```

  ```go Go
  client := anthropic.NewClient()

  deletedTarget, err := client.Beta.Organization.ClaudeTag.Bundles.Targets.Delete(
  	context.Background(),
  	"btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
  	anthropic.BetaOrganizationClaudeTagBundleTargetDeleteParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(deletedTarget.BundleTargetID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.targets.TargetDeleteParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = TargetDeleteParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .build();
      var deletedTarget = client.beta().organization().claudeTag().bundles().targets()
          .delete("btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH", params);

      IO.println(deletedTarget.bundleTargetId());
  }
  ```

  ```php PHP
  $client = new Client();

  $deletedTarget = $client->beta->organization->claudeTag->bundles->targets->delete(
      targetID: 'btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  echo "{$deletedTarget->bundleTargetID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  target_id = "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH"
  deleted_target = client.beta.organization.claude_tag.bundles.targets.delete(
    target_id,
    bundle_id: bundle_id
  )

  puts deleted_target.bundle_target_id
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = TargetDeleteParams::builder()
      .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .target_id("btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH")
      .build();
  let deleted_target = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .targets()
      .delete(params)
      .await?;

  if let Some(id) = &deleted_target.bundle_target_id {
      println!("{id}");
  }
  ```
</CodeGroup>

The response confirms that the Bundle target is deleted:

```json Response
{
  "type": "bundle_target_deleted",
  "bundle_target_id": "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
  "id": "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH"
}
```

Claude Tag tells running sessions in the channel or workspace that their access changed.

## Considerations

Plan for the following:

* **Shared channels differ:** Sharing a channel with another workspace [changes which Bundles apply there](https://claude.com/docs/claude-tag/admins/attach-to-scope#attach-to-a-channel).
* **You can’t read a Bundle’s secrets:** No endpoint returns a credential’s secret.
* **Some Bundles change only in claude.ai:** Edit the contents of [Bundles that the API can’t change](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#claude-ai-only) there.
* **On-call attachments can’t change:** The API can’t attach or detach the Bundle of an [on-call setup](https://claude.com/docs/claude-tag/admins/setup-oncall). It also can’t change attachments where that setup manages the channel or workspace.

## Reference

<CardGroup cols={2}>
  <Card title="Bundle endpoints" icon="code-brackets" href="https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles">
    List, get, update, attach, and detach Bundles
  </Card>

  <Card title="Claude Tag Bundle rules and limits" icon="stack" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits">
    Look up attachment rules, text rules, and Bundles that you can’t change
  </Card>

  <Card title="Claude Tag Activity Feed events" icon="clock" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/activity-feed-events">
    Look up the events that a Bundle change records
  </Card>
</CardGroup>
