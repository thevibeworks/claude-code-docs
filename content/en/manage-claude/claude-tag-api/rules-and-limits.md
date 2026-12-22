---
title: Claude Tag API rules and limits
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits
description: "Rules that apply across Claude Tag API endpoints: scopes, headers, tasks that stay in claude.ai, IDs, repeated changes, pagination, rate limits, and unrecognized values."
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

## Keys and scopes

The [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api) takes an [Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization) with one or both of these scopes. No other scope grants access. The samples read the key from `ANTHROPIC_API_KEY`.

| Scope | Grants |
| ----- | ----- |
| `read:claude_tag` | Every `GET` endpoint |
| `write:claude_tag` | Every `POST` and `DELETE` endpoint |

The `write:claude_tag` scope doesn’t grant reads. The response to a change still holds the changed resource, even for a key with only that scope.

Your primary owner creates the key on the [API settings](https://claude.ai/admin-settings/api-access) page, at **Organization settings > API** in claude.ai. A key created in the Claude Console doesn’t work.

The key must belong to your Claude Enterprise organization as a whole. Every request acts on the key’s organization, and no request names one.

## Clients and headers

The SDK exposes the endpoints under `client.beta.organization.claude_tag` (typescript: `client.beta.organization.claudeTag`; csharp, go: `client.Beta.Organization.ClaudeTag`; java: `client.beta().organization().claudeTag()`; php: `$client->beta->organization->claudeTag`; rust: `client.beta().organization().claude_tag()`). The [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart) exposes them under `ant beta:organization:claude-tag`. Both send the `anthropic-version` and `anthropic-beta` headers for you.

A cURL request carries these headers:

| Header | Value | Sent on |
| ----- | ----- | ----- |
| `x-api-key` | Your key | Every request |
| `anthropic-version` | `2026-10-21` | Every request |
| `anthropic-beta` | `experimental-claude-tag-2026-10-21` | Every request |
| `content-type` | `application/json` | A request with a JSON body |

Without the beta header, [every request returns `404`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#every-request-404), as if the endpoint didn’t exist. For the values that `anthropic-version` takes, see [API versions](https://platform.claude.com/docs/en/api/versioning).

The API ignores the `anthropic-workspace-id` header, because nothing in Claude Tag belongs to a Claude Platform workspace.

## What stays in claude.ai

Claude Tag is a claude.ai product, unrelated to the Claude Console and to Claude Platform organizations, workspaces, and API usage.

The Claude Tag API manages Claude Tag in Slack. Some tasks stay in claude.ai, including these:

* Connect or disconnect a Slack workspace or [Enterprise Grid](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#enterprise-grid)
* Change your organization’s Slack defaults (the **Slack** page in Claude Tag settings)
* Delete a [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles)
* Manage Claude Tag spend limits
* Change a Claude Tag setting that isn’t one of the [API’s six settings](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#settings)

## IDs

`slack_channel_id` (java: `slackChannelId`; php: `slackChannelID`; csharp, go: `SlackChannelID`) and `slack_workspace_id` (java: `slackWorkspaceId`; php: `slackWorkspaceID`; csharp, go: `SlackWorkspaceID`) each have two meanings:

* **In a query parameter:** It’s Slack’s own ID.
* **In a request body or a response:** It’s the `id` that this API issues.

In a body or a response, Slack’s own IDs are always under `slack`. Slack’s API calls a workspace a team, so its workspace ID is the team ID. A Claude Platform workspace’s ID, which starts with `wrkspc_`, is unrelated.

| ID | Starts with | Appears in |
| ----- | ----- | ----- |
| This API’s channel ID | `slch_` | `id` on a channel, `slack_channel_id` in bodies and responses |
| This API’s workspace ID | `slws_` | `id` on a workspace, `slack_workspace_id` in bodies and responses |
| Bundle | `capp_` | `id` on a Bundle, `{bundle_id}` in paths |
| [Bundle target](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#how) | `btgt_` | `id` on a Bundle target, `{target_id}` in paths |
| [Bundle credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials) | `apc_` | `id` on a credential, `{credential_id}` in paths |
| [Domain entry](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domains) | `apr_` | `id` on a domain entry, `{domain_id}` in paths |
| Slack’s own workspace ID | `T`, or `E` for a Grid | `slack.workspace_id`, the `slack_workspace_id` query parameter |
| Slack’s own channel ID | `C` or `G` | `slack.channel_id`, the `slack_channel_id` query parameter |

### Invalid and unknown IDs

An `id` that isn’t a valid identifier of its kind returns `400`. A valid one returns `404` in these cases:

* **Channel or workspace:** It names none of your organization’s.
* **Bundle:** It doesn’t exist or belongs to another organization. A well-formed request gets this `404` even if it has other errors.
* **Bundle target:** It belongs to another Bundle, was detached, or names a channel or workspace that isn’t [set up in Claude Tag](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#set-up-and-ownership) anymore.
* **Credential or domain entry:** The Bundle in the path doesn’t hold it.

Slack’s own ID in a query parameter or under `slack` in a request body returns `400` in these cases:

* It starts with the wrong letter, as a `slch_` or `slws_` ID does.
* It has anything other than capital letters and digits after its first letter.
* It’s longer than 32 characters.

## Repeated and overlapping changes

No endpoint takes an `Idempotency-Key`. Repeating a request to create a Bundle creates a second Bundle. If that request times out or returns a `5xx` error, wait briefly and [list your Bundles](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#list-bundles) before you resend it.

Every other change is safe to repeat:

* A repeated request leaves the resource as the first one left it. For example, attaching a Bundle again returns `200` with the existing Bundle target.
* Adding the same credential or domain entry again adds no duplicate. It returns `409` with [`credential_already_exists`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#credential-already-exists) or [`domain_already_exists`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#domain-already-exists).
* A request that alters nothing writes nothing, unless it sends a credential’s secret. That request always moves the credential’s `updated_at` (java, php: `updatedAt`; csharp, go: `UpdatedAt`).
* A repeated `DELETE` returns `404` because the resource is already gone. A [credential’s ID also returns `404`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#credential-id-404) after a person replaces its secret in claude.ai.

When two callers change the same setting or the same [Bundle’s instructions](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#instructions), the result depends on timing:

* **One after the other:** The last write wins. No request takes a precondition, so your write replaces a change made since your read.
* **While your request runs:** Your request can return a [`409` conflict error](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#409).

## Pagination

Every list is ordered newest first by `created_at` (java, php: `createdAt`; csharp, go: `CreatedAt`), and no other order is available.

`limit` (csharp, go: `Limit`) sets the page size. It defaults to 20, and a value outside 1–100 returns `400` on every list.

While more pages remain, a response has a cursor, which is `next_page` in the JSON. To get the rest, follow these rules:

* Pass the cursor unchanged as `page` (csharp, go: `Page`) on the next request.
* Keep the other query parameters unchanged. Changing `include_inherited` (java, php: `includeInherited`; csharp, go: `IncludeInherited`), which selects [stored or inherited values](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#stored-and-inherited), returns `400`.
* Repeat until a response has no cursor, which is `"next_page": null` in the JSON.
* Don’t stop at a short page. A page of channels can hold fewer channels than the limit, or none, and still have a cursor.
* Don’t parse, modify, or construct cursors.

The SDK’s [auto-paginating iterator](https://platform.claude.com/docs/en/api/overview#pagination) and the CLI request more pages for you, so the limit doesn’t cap the total. With cURL or the CLI’s `--format raw`, request each page yourself.

This sample pages through a workspace’s channels, using Slack’s own ID for the workspace:

<CodeGroup>
  ```bash cURL
  # First page
  curl "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels?slack_workspace_id=T01ABCD2EFG" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"

  # Next page: set page to the previous response's next_page
  curl "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels?slack_workspace_id=T01ABCD2EFG&page=page_xK9f2LqT7vNw3pRzBd8sHy" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:slack-channels list \
    --slack-workspace-id T01ABCD2EFG
  ```

  ```python Python
  client = anthropic.Anthropic()

  channels = client.beta.organization.claude_tag.slack_channels.list(
      slack_workspace_id="T01ABCD2EFG"
  )

  # Automatically fetches more pages as needed.
  for channel in channels:
      print(f"{channel.id}: {channel.slack.channel_id}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const channels = await client.beta.organization.claudeTag.slackChannels.list({
    slack_workspace_id: "T01ABCD2EFG"
  });

  for await (const channel of channels) {
    console.log(`${channel.id}: ${channel.slack.channel_id}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.Organization.ClaudeTag.SlackChannels.List(
      new() { SlackWorkspaceID = "T01ABCD2EFG" }
  );

  await foreach (var channel in page.Paginate())
  {
      Console.WriteLine($"{channel.ID}: {channel.Slack.ChannelID}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  channels := client.Beta.Organization.ClaudeTag.SlackChannels.ListAutoPaging(
  	context.Background(),
  	anthropic.BetaOrganizationClaudeTagSlackChannelListParams{
  		SlackWorkspaceID: "T01ABCD2EFG",
  	},
  )

  for channels.Next() {
  	channel := channels.Current()
  	fmt.Printf("%s: %s\n", channel.ID, channel.Slack.ChannelID)
  }
  if err := channels.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.slackchannels.SlackChannelListParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = SlackChannelListParams.builder()
          .slackWorkspaceId("T01ABCD2EFG")
          .build();
      var channels = client.beta().organization().claudeTag().slackChannels().list(params);

      for (var channel : channels.autoPager()) {
          IO.println(channel.id() + ": " + channel.slack().channelId());
      }
  }
  ```

  ```php PHP
  $client = new Client();

  $channels = $client->beta->organization->claudeTag->slackChannels->list(
      slackWorkspaceID: 'T01ABCD2EFG',
  );

  // Automatically fetches more pages as needed.
  foreach ($channels->pagingEachItem() as $channel) {
      echo "{$channel->id}: {$channel->slack->channelID}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  page = client.beta.organization.claude_tag.slack_channels.list(slack_workspace_id: "T01ABCD2EFG")

  page.auto_paging_each do |channel|
    puts "#{channel.id}: #{channel.slack.channel_id}"
  end
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let params = SlackChannelListParams::new("T01ABCD2EFG");
  let mut channels = client
      .beta()
      .organization()
      .claude_tag()
      .slack_channels()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(channel) = channels.try_next().await? {
      println!("{}: {}", channel.id, channel.slack.channel_id);
  }
  ```
</CodeGroup>

With `slack_channel_id` (java: `slackChannelId`; php: `slackChannelID`; csharp, go: `SlackChannelID`) added, the list request [looks up one channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#lookups) and doesn’t page. It ignores the cursor and any valid limit, and its response has no cursor.

## Rate limits

Each organization has two budgets, and all of its keys share both. They’re separate from the organization’s other Admin API limits. Each budget allows a burst, then refills at a steady rate.

| Limit | Value | At the limit |
| ----- | ----- | ----- |
| Reads (every `GET`) | Burst of 120, then 2 per second | `429 Too Many Requests` |
| Changes (every `POST` and `DELETE`) | Burst of 60, then 1 per second | `429 Too Many Requests` |

A request to set up a channel can also return `429` because of Slack’s own rate limits. After any `429`, wait for the number of seconds in the `retry-after` header and then resend the request.

Once the API checks a request against its budget, the response has these headers for that budget, whatever its status:

* `anthropic-ratelimit-requests-limit`
* `anthropic-ratelimit-requests-remaining`
* `anthropic-ratelimit-requests-reset`

A request refused before that check gets none of them, as in these cases:

* Its key, scope, or headers are wrong.
* Your organization doesn’t have the API, so [every request returns `404`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#every-request-404).
* Your organization isn’t enabled for changes or has a restricted compliance configuration, so it gets an [access error](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#access-errors).

## Unrecognized values

These fields might gain values at any time:

* The `type` of a [guest policy](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#guest-policy) or a [reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#reply-mode)
* The `type` of a [setting’s source](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#source-types) or a Bundle target
* The `type` of a credential’s authentication or a domain entry’s action
* An error’s `error.details.error_code`

Write your code to accept an unrecognized value as a plain string instead of failing on it. For an unrecognized `error_code`, handle the response by its HTTP status.
