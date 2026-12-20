---
title: Classify Claude Enterprise usage and cost with project tags
url: https://platform.claude.com/docs/en/manage-claude/project-tags
description: Track spend by cost center or any other category. Tag claude.ai projects through the Admin API, and reports group your Claude Enterprise usage and cost by project tag.
featureMetadata:
  status: beta
  betaHeader: ce-project-tags-2026-10-09
---

Suppose your finance team asks which cost center each project’s spend belongs to. A project tag is a label that your organization puts on a claude.ai project, such as `cost_code` set to `CC-4410`. Project tags let you classify Claude Enterprise usage and cost by the codes that your organization already uses. The Admin API lets your own systems set them.

## When to use project tags

Use project tags when you:

* Need to charge Claude spend back to a cost center, a client-matter number, or another code
* Want one total for a group of projects
* Keep your codes in another system and want claude.ai to match it
* Have too many projects to tag by hand in claude.ai

Use something else when you:

* Want to set a spend limit on each member: [Spend Limits API](https://platform.claude.com/docs/en/manage-claude/spend-limits-api)
* Want to change Claude’s settings in Slack, which aren’t related to project tags: [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api)

Project tags are for Claude Enterprise organizations. In a Claude Console organization, break down cost by workspace with the [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api).

## How project tags work

A project tag has two parts:

* **Tag key:** The category that you report on, such as `cost_code`. In claude.ai, a tag key is called a tag.
* **Value:** The code itself, such as `CC-4410`. A tag key takes either any valid value or only the values on a list that it keeps.

A project can have several project tags, with one value for each tag key.

<Frame>
  ![An owner creates tag keys, your system sets each project's values, and a report adds up usage and cost by value](https://platform.claude.com/docs/images/project-tags-how-they-work.svg)

  The diagram runs from left to right in three columns. In the first column, an organization owner creates the tag keys cost\_code and team in claude.ai. An arrow leads down to your system, which sets each project's values through the Admin API. Arrows lead from your system to three projects in the second column. Market analysis has cost\_code CC-4410 and team research. Contract review has cost\_code CC-4410 and team legal. Hiring plans has cost\_code CC-2075 and team people. The third column is a report grouped by cost\_code. Arrows from Market analysis and Contract review lead to one total, CC-4410. An arrow from Hiring plans leads to a second total, CC-2075.
</Frame>

Usage in a project counts toward the value that the project had when the usage occurred. For the tasks that the Admin API can’t do, see [What stays in claude.ai](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#what-stays-in-claude-ai).

## Before you begin

You need the following:

* **Access to project tags:** See [Project tags availability](https://platform.claude.com/docs/en/manage-claude/project-tags#availability).

* **A tag key:** An organization owner creates it on the [tags page](https://claude.ai/admin-settings/tags) under **Organization settings** in claude.ai.

* **An Enterprise Admin API key:** Your primary owner creates it in claude.ai in the organization that holds the projects. See [Create a key for a Claude Enterprise organization](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization). You can’t add a scope to an Admin API key later, so ask for every scope that you need:

  * `read:project_tags` for `GET` requests and `write:project_tags` for `POST` requests
  * `read:analytics` if you plan to get project IDs from the Analytics API (see [Sources of project IDs](https://platform.claude.com/docs/en/manage-claude/project-tags/project-ids#sources-of-project-ids))

* **The `ce-project-tags-2026-10-09` beta:** Send it in the [beta header](https://platform.claude.com/docs/en/api/beta-headers) of every request to these endpoints. The SDK and the `ant` CLI send it for you.

* **The latest SDK or `ant` CLI, if you use one:** See [Client SDKs](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#client-sdks) or [CLI installation](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation).

The samples read the Admin API key from the `ANTHROPIC_API_KEY` environment variable.

## Tag a project

Look up the tag key, add your value if the tag key needs it, find the project’s ID, and then set the tag. Reports then count the project’s usage under that value.

### List your tag keys

This request lists your organization’s active tag keys, newest first:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/apps/project_tag_keys" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: ce-project-tags-2026-10-09"
  ```

  ```bash CLI
  ant beta:organization:apps:project-tag-keys list
  ```

  ```python Python
  client = anthropic.Anthropic()

  for tag_key in client.beta.organization.apps.project_tag_keys.list():
      print(f"{tag_key.key}: {tag_key.id}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  for await (const tagKey of client.beta.organization.apps.projectTagKeys.list()) {
    console.log(`${tagKey.key}: ${tagKey.id}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.Organization.Apps.ProjectTagKeys.List();

  await foreach (var tagKey in page.Paginate())
  {
      Console.WriteLine($"{tagKey.Key}: {tagKey.ID}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  tagKeys := client.Beta.Organization.Apps.ProjectTagKeys.ListAutoPaging(
  	context.Background(),
  	anthropic.BetaOrganizationAppProjectTagKeyListParams{},
  )

  for tagKeys.Next() {
  	tagKey := tagKeys.Current()
  	fmt.Printf("%s: %s\n", tagKey.Key, tagKey.ID)
  }
  if err := tagKeys.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var tagKeys = client.beta().organization().apps().projectTagKeys().list();

  for (var tagKey : tagKeys.autoPager()) {
      IO.println(tagKey.key() + ": " + tagKey.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $tagKeys = $client->beta->organization->apps->projectTagKeys->list();

  foreach ($tagKeys->pagingEachItem() as $tagKey) {
      echo "{$tagKey->key}: {$tagKey->id}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  tag_keys = client.beta.organization.apps.project_tag_keys.list

  tag_keys.auto_paging_each do |tag_key|
    puts "#{tag_key.key}: #{tag_key.id}"
  end
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let params = ProjectTagKeyListParams::new();
  let mut tag_keys = client
      .beta()
      .organization()
      .apps()
      .project_tag_keys()
      .list(params)
      .auto_pager();

  while let Some(tag_key) = tag_keys.try_next().await? {
      println!("{}: {}", tag_key.key, tag_key.id);
  }
  ```
</CodeGroup>

The response has one object for each tag key:

```json
{
  "data": [
    {
      "type": "project_tag_key",
      "id": "tkey_011CBw5RtN2mKq8sHbYx3LdZ",
      "key": "team",
      "allow_any_value": true,
      "created_at": "2026-11-12T16:40:09Z",
      "archived_at": null
    },
    {
      "type": "project_tag_key",
      "id": "tkey_011CApj74oBi3YEPAowfXi4W",
      "key": "cost_code",
      "allow_any_value": false,
      "created_at": "2026-11-06T18:02:00Z",
      "archived_at": null
    }
  ],
  "next_page": null
}
```

You use three of these fields in the other tasks:

* **`key`:** The name that you send when you set or remove a project’s tags.
* **`id`:** The ID that you send when you add a value to the tag key’s list.
* **`allow_any_value`:** The values that a project can take. `false` allows only those on the tag key’s list (**Predefined values only** in claude.ai). `true` allows any valid value except [archived values](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#if-a-tag-key-or-a-value-is-archived) (**Any value** in claude.ai).

A response holds up to 20 tag keys unless you ask for more. See [List Project Tag Keys](https://platform.claude.com/docs/en/api/beta/organization/apps/project_tag_keys/list).

### Add a value to a tag key’s list

<Warning>
  Everyone in your organization can see tag key names and values, so keep sensitive information out of them.
</Warning>

Add a value when a tag key takes only the values on its list and yours isn’t there yet. Send it with the tag key’s ID:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/apps/project_tag_keys/tkey_011CApj74oBi3YEPAowfXi4W/values" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: ce-project-tags-2026-10-09" \
    -d '{"value": "CC-4410"}'
  ```

  ```bash CLI
  ant beta:organization:apps:project-tag-keys:values create \
    --project-tag-key-id tkey_011CApj74oBi3YEPAowfXi4W \
    --value CC-4410
  ```

  ```python Python
  client = anthropic.Anthropic()

  tag_value = client.beta.organization.apps.project_tag_keys.values.create(
      "tkey_011CApj74oBi3YEPAowfXi4W",
      value="CC-4410",
  )

  print(tag_value.value)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const tagValue = await client.beta.organization.apps.projectTagKeys.values.create(
    "tkey_011CApj74oBi3YEPAowfXi4W",
    { value: "CC-4410" }
  );

  console.log(tagValue.value);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var tagValue = await client.Beta.Organization.Apps.ProjectTagKeys.Values.Create(
      "tkey_011CApj74oBi3YEPAowfXi4W",
      new() { Value = "CC-4410" }
  );

  Console.WriteLine(tagValue.Value);
  ```

  ```go Go
  client := anthropic.NewClient()

  tagValue, err := client.Beta.Organization.Apps.ProjectTagKeys.Values.New(
  	context.Background(),
  	"tkey_011CApj74oBi3YEPAowfXi4W",
  	anthropic.BetaOrganizationAppProjectTagKeyValueNewParams{
  		Value: "CC-4410",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(tagValue.Value)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.apps.projecttagkeys.values.ValueCreateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = ValueCreateParams.builder()
          .projectTagKeyId("tkey_011CApj74oBi3YEPAowfXi4W")
          .value("CC-4410")
          .build();
      var tagValue = client.beta().organization().apps().projectTagKeys().values().create(params);

      IO.println(tagValue.value());
  }
  ```

  ```php PHP
  $client = new Client();

  $tagValue = $client->beta->organization->apps->projectTagKeys->values->create(
      projectTagKeyID: 'tkey_011CApj74oBi3YEPAowfXi4W',
      value: 'CC-4410',
  );

  echo "{$tagValue->value}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  tag_value = client.beta.organization.apps.project_tag_keys.values.create(
    "tkey_011CApj74oBi3YEPAowfXi4W",
    value: "CC-4410"
  )

  puts tag_value.value
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = ValueCreateParams::builder()
      .project_tag_key_id("tkey_011CApj74oBi3YEPAowfXi4W")
      .value("CC-4410")
      .build();
  let tag_value = client
      .beta()
      .organization()
      .apps()
      .project_tag_keys()
      .values()
      .create(params)
      .await?;

  println!("{}", tag_value.value);
  ```
</CodeGroup>

The response is the value as it stands on the list:

```json
{
  "type": "project_tag_value",
  "project_tag_key_id": "tkey_011CApj74oBi3YEPAowfXi4W",
  "value": "CC-4410",
  "created_at": "2026-12-01T17:15:42Z",
  "archived_at": null
}
```

The request is safe to repeat. A value that’s already on the list comes back unchanged. If `archived_at` holds a timestamp, [the value is archived](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#if-a-tag-key-or-a-value-is-archived).

Each request adds one value. To add many values at once, an owner can import a CSV file from the [tags page](https://claude.ai/admin-settings/tags) in claude.ai.

### Find a project’s ID

The project tag endpoints don’t list projects. Where you find an ID depends on which of two kinds of project you have:

* **A project in the [new projects experience](https://code.claude.com/docs/en/claude-projects):** The project is one ongoing conversation in which Claude coordinates related work. Its ID starts with `chan_`. Anyone who can open the project can copy the ID from its claude.ai URL after `/project/` and before any question mark. Send it where the samples show a `claude_proj_` ID.
* **A classic project:** The project bundles chats. Its ID starts with `claude_proj_` and isn’t the ID in the project’s claude.ai URL. Get it from a CSV export in claude.ai, the Analytics API, or the Compliance API.

For what each source needs and lists, and for many IDs at once, see [Sources of project IDs](https://platform.claude.com/docs/en/manage-claude/project-tags/project-ids#sources-of-project-ids).

### Set a project’s tags

A project tag counts in reports only from the time that you set it. Tag a project before work starts in it.

Send the tag key name and the value of each tag that you want to set or change:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/apps/projects/claude_proj_01KGp4eZNug9ri4kE35RSppq/tags" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: ce-project-tags-2026-10-09" \
    -d '{"tags": {"cost_code": "CC-4410", "team": "research"}}'
  ```

  ```bash CLI
  ant beta:organization:apps:projects:tags update \
    --claude-project-id claude_proj_01KGp4eZNug9ri4kE35RSppq \
    --tags '{cost_code: CC-4410, team: research}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  project_tags = client.beta.organization.apps.projects.tags.update(
      "claude_proj_01KGp4eZNug9ri4kE35RSppq",
      tags={"cost_code": "CC-4410", "team": "research"},
  )

  for key, value in project_tags.tags.items():
      print(f"{key}: {value}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const projectTags = await client.beta.organization.apps.projects.tags.update(
    "claude_proj_01KGp4eZNug9ri4kE35RSppq",
    { tags: { cost_code: "CC-4410", team: "research" } }
  );

  for (const [key, value] of Object.entries(projectTags.tags)) {
    console.log(`${key}: ${value}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var projectTags = await client.Beta.Organization.Apps.Projects.Tags.Update(
      "claude_proj_01KGp4eZNug9ri4kE35RSppq",
      new()
      {
          Tags = new Dictionary<string, string?>
          {
              ["cost_code"] = "CC-4410",
              ["team"] = "research",
          },
      }
  );

  foreach (var (key, value) in projectTags.Tags)
  {
      Console.WriteLine($"{key}: {value}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  projectTags, err := client.Beta.Organization.Apps.Projects.Tags.Update(
  	context.Background(),
  	"claude_proj_01KGp4eZNug9ri4kE35RSppq",
  	anthropic.BetaOrganizationAppProjectTagUpdateParams{
  		Tags: map[string]string{
  			"cost_code": "CC-4410",
  			"team":      "research",
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for key, value := range projectTags.Tags {
  	fmt.Printf("%s: %s\n", key, value)
  }
  ```

  ```java Java
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.beta.organization.apps.projects.tags.TagUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = TagUpdateParams.builder()
          .claudeProjectId("claude_proj_01KGp4eZNug9ri4kE35RSppq")
          .tags(TagUpdateParams.Tags.builder()
              .putAdditionalProperty("cost_code", JsonValue.from("CC-4410"))
              .putAdditionalProperty("team", JsonValue.from("research"))
              .build())
          .build();
      var projectTags = client.beta().organization().apps().projects().tags().update(params);

      projectTags.tags()._additionalProperties().forEach((key, value) ->
          IO.println(key + ": " + value.asStringOrThrow())
      );
  }
  ```

  ```php PHP
  $client = new Client();

  $projectTags = $client->beta->organization->apps->projects->tags->update(
      claudeProjectID: 'claude_proj_01KGp4eZNug9ri4kE35RSppq',
      tags: ['cost_code' => 'CC-4410', 'team' => 'research'],
  );

  foreach ($projectTags->tags as $key => $value) {
      echo "{$key}: {$value}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  project_tags = client.beta.organization.apps.projects.tags.update(
    "claude_proj_01KGp4eZNug9ri4kE35RSppq",
    tags: { cost_code: "CC-4410", team: "research" }
  )

  project_tags.tags.each do |key, value|
    puts "#{key}: #{value}"
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = TagUpdateParams::builder()
      .claude_project_id("claude_proj_01KGp4eZNug9ri4kE35RSppq")
      .tags([("cost_code", "CC-4410"), ("team", "research")])
      .build();
  let project_tags = client
      .beta()
      .organization()
      .apps()
      .projects()
      .tags()
      .update(params)
      .await?;

  for (key, value) in project_tags.tags {
      println!("{key}: {value}");
  }
  ```
</CodeGroup>

The response has all of the project’s tags after the change:

```json
{
  "type": "project_tags",
  "claude_project_id": "claude_proj_01KGp4eZNug9ri4kE35RSppq",
  "tags": {
    "cost_code": "CC-4410",
    "team": "research"
  }
}
```

The request changes only the tags that it names. If the API refuses any one of the tags, it changes nothing.

## Read a project’s tags

To check a change or to see what a project has before you change it, read its tags:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/apps/projects/claude_proj_01KGp4eZNug9ri4kE35RSppq/tags" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: ce-project-tags-2026-10-09"
  ```

  ```bash CLI
  ant beta:organization:apps:projects:tags retrieve \
    --claude-project-id claude_proj_01KGp4eZNug9ri4kE35RSppq
  ```

  ```python Python
  client = anthropic.Anthropic()

  project_tags = client.beta.organization.apps.projects.tags.retrieve(
      "claude_proj_01KGp4eZNug9ri4kE35RSppq"
  )

  for key, value in project_tags.tags.items():
      print(f"{key}: {value}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const projectTags = await client.beta.organization.apps.projects.tags.retrieve(
    "claude_proj_01KGp4eZNug9ri4kE35RSppq"
  );

  for (const [key, value] of Object.entries(projectTags.tags)) {
    console.log(`${key}: ${value}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var projectTags = await client.Beta.Organization.Apps.Projects.Tags.Retrieve(
      "claude_proj_01KGp4eZNug9ri4kE35RSppq"
  );

  foreach (var (key, value) in projectTags.Tags)
  {
      Console.WriteLine($"{key}: {value}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  projectTags, err := client.Beta.Organization.Apps.Projects.Tags.Get(
  	context.Background(),
  	"claude_proj_01KGp4eZNug9ri4kE35RSppq",
  	anthropic.BetaOrganizationAppProjectTagGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for key, value := range projectTags.Tags {
  	fmt.Printf("%s: %s\n", key, value)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var projectTags = client.beta().organization().apps().projects().tags()
      .retrieve("claude_proj_01KGp4eZNug9ri4kE35RSppq");

  projectTags.tags()._additionalProperties().forEach((key, value) ->
      IO.println(key + ": " + value.asStringOrThrow())
  );
  ```

  ```php PHP
  $client = new Client();

  $projectTags = $client->beta->organization->apps->projects->tags->retrieve(
      claudeProjectID: 'claude_proj_01KGp4eZNug9ri4kE35RSppq',
  );

  foreach ($projectTags->tags as $key => $value) {
      echo "{$key}: {$value}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  project_tags = client.beta.organization.apps.projects.tags.retrieve(
    "claude_proj_01KGp4eZNug9ri4kE35RSppq"
  )

  project_tags.tags.each do |key, value|
    puts "#{key}: #{value}"
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let project_tags = client
      .beta()
      .organization()
      .apps()
      .projects()
      .tags()
      .retrieve("claude_proj_01KGp4eZNug9ri4kE35RSppq")
      .await?;

  for (key, value) in project_tags.tags {
      println!("{key}: {value}");
  }
  ```
</CodeGroup>

The response has the same form as when you set tags. For a project with no tags, `tags` is `{}`.

## Remove a tag from a project

<Warning>
  Usage that occurs while a project has no value for a tag key stays untagged in reports, even after you set the tag again.
</Warning>

If the tag key or the value is archived, [you can’t set the tag again](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#if-a-tag-key-or-a-value-is-archived).

To remove a tag, set its tag key to `null`:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/apps/projects/claude_proj_01KGp4eZNug9ri4kE35RSppq/tags" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: ce-project-tags-2026-10-09" \
    -d '{"tags": {"team": null}}'
  ```

  ```bash CLI
  ant beta:organization:apps:projects:tags update \
    --claude-project-id claude_proj_01KGp4eZNug9ri4kE35RSppq \
    --tags '{team: null}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  project_tags = client.beta.organization.apps.projects.tags.update(
      "claude_proj_01KGp4eZNug9ri4kE35RSppq",
      tags={"team": None},
  )

  for key, value in project_tags.tags.items():
      print(f"{key}: {value}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const projectTags = await client.beta.organization.apps.projects.tags.update(
    "claude_proj_01KGp4eZNug9ri4kE35RSppq",
    { tags: { team: null } }
  );

  for (const [key, value] of Object.entries(projectTags.tags)) {
    console.log(`${key}: ${value}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var projectTags = await client.Beta.Organization.Apps.Projects.Tags.Update(
      "claude_proj_01KGp4eZNug9ri4kE35RSppq",
      new() { Tags = new Dictionary<string, string?> { ["team"] = null } }
  );

  foreach (var (key, value) in projectTags.Tags)
  {
      Console.WriteLine($"{key}: {value}");
  }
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

  	// The Tags field can't hold a null, so this sends the whole request body as a map.
  	projectTags, err := client.Beta.Organization.Apps.Projects.Tags.Update(
  		context.Background(),
  		"claude_proj_01KGp4eZNug9ri4kE35RSppq",
  		param.Override[anthropic.BetaOrganizationAppProjectTagUpdateParams](map[string]any{
  			"tags": map[string]any{"team": nil},
  		}),
  	)
  	if err != nil {
  		log.Fatal(err)
  	}

  	for key, value := range projectTags.Tags {
  		fmt.Printf("%s: %s\n", key, value)
  	}
  }
  ```

  ```java Java
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.beta.organization.apps.projects.tags.TagUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = TagUpdateParams.builder()
          .claudeProjectId("claude_proj_01KGp4eZNug9ri4kE35RSppq")
          .tags(TagUpdateParams.Tags.builder()
              .putAdditionalProperty("team", JsonValue.from(null))
              .build())
          .build();
      var projectTags = client.beta().organization().apps().projects().tags().update(params);

      projectTags.tags()._additionalProperties().forEach((key, value) ->
          IO.println(key + ": " + value.asStringOrThrow())
      );
  }
  ```

  ```php PHP
  $client = new Client();

  $projectTags = $client->beta->organization->apps->projects->tags->update(
      claudeProjectID: 'claude_proj_01KGp4eZNug9ri4kE35RSppq',
      tags: ['team' => null],
  );

  foreach ($projectTags->tags as $key => $value) {
      echo "{$key}: {$value}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  project_tags = client.beta.organization.apps.projects.tags.update(
    "claude_proj_01KGp4eZNug9ri4kE35RSppq",
    tags: { team: nil }
  )

  project_tags.tags.each do |key, value|
    puts "#{key}: #{value}"
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = TagUpdateParams::builder()
      .claude_project_id("claude_proj_01KGp4eZNug9ri4kE35RSppq")
      .tags([("team", None)])
      .build();
  let project_tags = client
      .beta()
      .organization()
      .apps()
      .projects()
      .tags()
      .update(params)
      .await?;

  for (key, value) in project_tags.tags {
      println!("{key}: {value}");
  }
  ```
</CodeGroup>

The response holds the tags that are left.

## See usage and cost by project tag

To see the totals, open the [spend by project or tag](https://claude.ai/admin-settings/usage/projects) page under **Organization settings** in claude.ai and group by your tag key. To get usage and cost by project tag from your own systems, see [Report usage and cost by project and project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags).

The spend page’s totals include tags on chats and sessions. To include them in your own reports, see [Include chat and session tags in a report](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/chat-and-session-tags).

## Considerations

Before you build on project tags, plan for the following:

* **An Admin API key reaches further than a person:** It reads and sets project tags on private projects too. See [What an Admin API key can change](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#what-an-admin-api-key-can-change).
* **Changes take time to appear:** A change can take some hours to reach reports. See [When reports show a project tag](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#when-reports-show-a-tag).
* **Some usage has no project:** A project’s tags count only for usage inside that project, and only in [some Claude products](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags).
* **An upgrade moves new work:** After a classic project is upgraded to the new projects experience, new work runs in the upgraded project, which has its own ID. See [Upgraded projects](https://platform.claude.com/docs/en/manage-claude/project-tags/project-ids#upgraded-projects).

## Availability

The Admin API for project tags is in beta for eligible Claude Enterprise organizations. Eligible organizations have access with nothing to turn on. To find out whether your organization is eligible, see [Track spend by cost code with project tags](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags) in the Claude Help Center.

### Which projects can have tags

The project tag endpoints work with [both kinds of project](https://platform.claude.com/docs/en/manage-claude/project-tags#find-a-projects-id): classic projects and projects in the new projects experience. You can read and set an archived project’s tags like any other project’s.

Requests for these projects, among others, return a `404` error:

* [Projects protected with trusted devices](https://platform.claude.com/docs/en/manage-claude/project-tags/project-ids#projects-protected-with-trusted-devices)
* Deleted projects and other organizations’ projects
* Projects that claude.ai creates for a feature of its own

For what to do about the error, see [A request for one project or tag key returns a `404` error](https://platform.claude.com/docs/en/manage-claude/project-tags/troubleshooting#one-request-returns-404).

## More on project tags

<CardGroup cols={2}>
  <Card title="Project IDs for project tags" icon="key" href="https://platform.claude.com/docs/en/manage-claude/project-tags/project-ids">
    Get project IDs in bulk, and handle protected and upgraded projects
  </Card>

  <Card title="Project tags troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/project-tags/troubleshooting">
    Match an error or an unexpected report to its fix
  </Card>

  <Card title="Project tag rules and limits" icon="list" href="https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits">
    Look up limits, value rules, archiving, and report timing
  </Card>

  <Card title="Enterprise Admin API key scopes" icon="lock" href="https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes">
    See what each scope allows and who can select it
  </Card>
</CardGroup>
