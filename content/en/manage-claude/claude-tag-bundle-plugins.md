---
title: Manage a Claude Tag Bundle's plugins
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins
description: Find plugin IDs, then read and replace the plugins that a Claude Tag Bundle loads.
---

[Claude Tag](https://claude.com/docs/claude-tag/overview) is Claude working as a teammate in Slack. A Bundle, which claude.ai calls an [Access bundle](https://claude.com/docs/claude-tag/admins/add-connections), is a named set of access that Claude can use there. A Bundle can load plugins into Claude’s sessions. For what a plugin holds, see [Plugins and components](https://platform.claude.com/docs/en/manage-claude/plugins-api#plugins-and-components).

The endpoints on this page are part of the [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api), which is in beta and available to Claude Enterprise organizations only. Its scopes, required headers, rate limits, and error format apply here too.

## Before you begin

To call these endpoints, you need the following:

* **A key:** Use an Enterprise Admin API key with `read:claude_tag` to read and `write:claude_tag` to replace. To find plugin IDs, add `read:plugins`. See [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites). The samples read the key from `ANTHROPIC_API_KEY`.
* **A Bundle ID:** It starts with `capp_`. To find it, see [List Bundles](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#list-bundles).

## Find plugin IDs

A Bundle names each plugin by its ID, which starts with `plugin_`. Where you find the ID depends on who published the plugin:

* **Your organization’s plugins:** List them with the Plugins API, using `GET /v1/organizations/plugins?owner_type=organization`, and take each plugin’s `id`. That request needs the `read:plugins` scope. The list is paginated, and the Plugins API is not available to organizations with HIPAA readiness enabled. For samples, see [List plugins](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-plugins).
* **Plugins that Anthropic publishes:** The Plugins API does not list them. Add the plugin to a Bundle in claude.ai, then [read that Bundle’s plugins](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#read-a-bundles-plugins) to get its ID. You can then use the ID with other Bundles.

Not every plugin that you find can be added. See [Which plugins you can add](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#which-plugins-you-can-add).

## Read a Bundle’s plugins

`GET /v1/organizations/claude_tag/bundles/{bundle_id}/plugins` returns the whole list in one response. There is no pagination.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/plugins" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:plugins retrieve \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq
  ```

  ```python Python
  client = anthropic.Anthropic()

  result = client.beta.organization.claude_tag.bundles.plugins.retrieve(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  )

  for plugin_id in result.plugin_ids:
      print(plugin_id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const result = await client.beta.organization.claudeTag.bundles.plugins.retrieve(
    "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  for (const pluginId of result.plugin_ids) {
    console.log(pluginId);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var result = await client.Beta.Organization.ClaudeTag.Bundles.Plugins.Retrieve(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  foreach (var pluginId in result.PluginIds)
  {
      Console.WriteLine(pluginId);
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  result, err := client.Beta.Organization.ClaudeTag.Bundles.Plugins.Get(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundlePluginGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for _, pluginID := range result.PluginIDs {
  	fmt.Println(pluginID)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var result = client.beta().organization().claudeTag().bundles().plugins()
      .retrieve("capp_011CZkZjLP1cWxj5EtMmdgbq");

  result.pluginIds().forEach(IO::println);
  ```

  ```php PHP
  $client = new Client();

  $result = $client->beta->organization->claudeTag->bundles->plugins->retrieve(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  foreach ($result->pluginIDs as $pluginID) {
      echo "{$pluginID}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  result = client.beta.organization.claude_tag.bundles.plugins.retrieve(bundle_id)

  puts result.plugin_ids
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let result = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .plugins()
      .retrieve("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .await?;

  for plugin_id in result.plugin_ids {
      println!("{plugin_id}");
  }
  ```
</CodeGroup>

```json Response
{
  "type": "bundle_plugins",
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "plugin_ids": ["plugin_01Hq3vX8kZcN2mB7pR4tY9wL"]
}
```

`plugin_ids` (java: `pluginIds`; csharp: `PluginIds`; php: `pluginIDs`; go: `PluginIDs`) holds everything that the Bundle holds, including plugins that were deleted or hidden from members after they were added. It does not say whether a plugin loads. An entry that was stored in claude.ai might not be a plugin ID. You can send any of these entries back unchanged.

## Replace a Bundle’s plugins

`POST /v1/organizations/claude_tag/bundles/{bundle_id}/plugins` replaces the list with the one you send and returns the new list. The change can end a running session in a channel that uses the Bundle and start a new one in its place. An added plugin’s hooks and MCP servers run in the sessions that use the Bundle, and a key needs only the `write:claude_tag` scope to add one.

<Warning>
  The request removes every plugin that you leave out, including one that was added in claude.ai after you read the list. You can add a removed plugin back through this API only if your organization [can add plugins](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#organizations-with-restricted-changes) and the plugin meets the conditions in [Which plugins you can add](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#which-plugins-you-can-add).
</Warning>

To add one plugin, read the list and send it back with the new ID. This request adds a second plugin to the list in the previous response:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/plugins" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "plugin_ids": [
        "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
        "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"
      ]
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:plugins update \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --plugin-id plugin_01Mr2wP7sU3aJ8vX5cY6nS9t
  ```

  ```python Python
  client = anthropic.Anthropic()

  result = client.beta.organization.claude_tag.bundles.plugins.update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      plugin_ids=["plugin_01Hq3vX8kZcN2mB7pR4tY9wL", "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"],
  )

  for plugin_id in result.plugin_ids:
      print(plugin_id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const result = await client.beta.organization.claudeTag.bundles.plugins.update(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    { plugin_ids: ["plugin_01Hq3vX8kZcN2mB7pR4tY9wL", "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"] }
  );

  for (const pluginId of result.plugin_ids) {
    console.log(pluginId);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var result = await client.Beta.Organization.ClaudeTag.Bundles.Plugins.Update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new() { PluginIds = ["plugin_01Hq3vX8kZcN2mB7pR4tY9wL", "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"] }
  );

  foreach (var pluginId in result.PluginIds)
  {
      Console.WriteLine(pluginId);
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  result, err := client.Beta.Organization.ClaudeTag.Bundles.Plugins.Update(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundlePluginUpdateParams{
  		// To clear the list, use []string{}. A nil slice is left out, which changes nothing.
  		PluginIDs: []string{"plugin_01Hq3vX8kZcN2mB7pR4tY9wL", "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for _, pluginID := range result.PluginIDs {
  	fmt.Println(pluginID)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.plugins.PluginUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = PluginUpdateParams.builder()
          .pluginIds(List.of("plugin_01Hq3vX8kZcN2mB7pR4tY9wL", "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"))
          .build();
      var result = client.beta().organization().claudeTag().bundles().plugins()
          .update("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      result.pluginIds().forEach(IO::println);
  }
  ```

  ```php PHP
  $client = new Client();

  $result = $client->beta->organization->claudeTag->bundles->plugins->update(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      pluginIDs: ['plugin_01Hq3vX8kZcN2mB7pR4tY9wL', 'plugin_01Mr2wP7sU3aJ8vX5cY6nS9t'],
  );

  foreach ($result->pluginIDs as $pluginID) {
      echo "{$pluginID}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  result = client.beta.organization.claude_tag.bundles.plugins.update(
    bundle_id,
    plugin_ids: ["plugin_01Hq3vX8kZcN2mB7pR4tY9wL", "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"]
  )

  puts result.plugin_ids
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = PluginUpdateParams::new("capp_011CZkZjLP1cWxj5EtMmdgbq").plugin_ids([
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t",
  ]);
  let result = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .plugins()
      .update(params)
      .await?;

  for plugin_id in result.plugin_ids {
      println!("{plugin_id}");
  }
  ```
</CodeGroup>

```json Response
{
  "type": "bundle_plugins",
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "plugin_ids": ["plugin_01Hq3vX8kZcN2mB7pR4tY9wL", "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"]
}
```

`plugin_ids` (java: `pluginIds`; csharp: `PluginIds`; php: `pluginIDs`; go: `PluginIDs`) is the only field that the body takes. What you send in it determines the result:

| Value | Result |
| ----- | ----- |
| A list of IDs | Replaces the list. An ID sent twice counts once. Kept plugins stay in their order, and added ones follow in the order sent. |
| An empty list or a `null` in the request body | Clears the list. |
| Left out | Leaves the list unchanged. |

To clear the list, send an empty one: `[]` (go: `[]string{}`; java: `List.of()`; cli: `--plugin-id '[]'`).

An **added** plugin is one that the Bundle does not hold yet. These rules apply:

* Only added plugins are checked against [the conditions for adding one](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#which-plugins-you-can-add). If any is refused, nothing is stored.
* A request that adds a plugin can hold at most 200 distinct IDs. A longer list can still be sent back or shortened.

A session loads at most 200 plugins across all of its Bundles.

Sessions that start after the change use the new list. A running session that continues does not gain an added plugin, and it might keep a removed one.

Some changes are refused:

* **In some Claude organizations:** They cannot add plugins or cannot change the list. See [Organizations with restricted changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#organizations-with-restricted-changes).
* **For some Bundles:** They can be changed only in claude.ai. See `bundle_on_call` and `bundle_attachment_not_supported` in [Error responses](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#error-responses).

### Send a list that you store

Before you send a list that you store, read the current one. Merge in the plugins that were added in claude.ai since your last request, or your request removes them. For example, the list changes in claude.ai when one of the following happens:

* A person edits it, which [read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#read-only-mode) does not prevent.
* A person connects a credential for some services, and claude.ai adds Anthropic’s plugin for that service.

## Stop a plugin from loading

Remove the plugin everywhere it was added:

1. [List your Bundles](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#list-bundles) and [read each Bundle’s plugins](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#read-a-bundles-plugins). Note which Bundles hold the plugin.
2. [Replace the list](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#replace-a-bundles-plugins) of each of those Bundles with one that leaves the plugin out. Some Bundles can be changed only in claude.ai, so remove the plugin from those there.
3. In claude.ai, remove the plugin from the other places where it was added, such as to all of Slack, to a workspace, or by a channel member. This API does not list all of these places. See [Attach plugins to Claude Tag](https://claude.com/docs/claude-tag/admins/add-connections#attach-plugins).

A session that is already running might keep the plugin. Setting the plugin to `not_available` or limiting it to a group is not enough: a plugin that is already in a Bundle can keep loading.

A plugin that is later deleted, withheld by content scanning, or hidden with its marketplace stops loading but stays in the list.

You can add the plugin back later if it then meets the conditions in [Which plugins you can add](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#which-plugins-you-can-add).

## Which plugins you can add

A plugin must meet all of the following conditions:

* Your organization owns it, or Anthropic publishes it. A member’s own plugin cannot be added.
* If it comes from a marketplace that Anthropic publishes, your organization has not hidden that marketplace. Some of these plugins also need the marketplace added or the plugin approved in claude.ai first.
* [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning) does not withhold it.
* It has no [installation setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#installation-settings) for a group.
* No administrator has set it to `not_available`. If it has no organization-wide setting, the same applies to its marketplace’s default. A plugin that reads `not_available` only because nobody chose a setting can be added.
* Your organization has not turned skills off in claude.ai. Plugins that Anthropic publishes for Claude Tag are exempt.

## Organizations with restricted changes

If more than one row describes your Claude organization, the first one determines the response.

| Your organization | A request that adds | A request that only removes |
| ----- | ----- | ----- |
| Has a restricted compliance configuration, such as zero data retention | `403` `compliance_configuration_restricted` | The same `403`, as for every `POST` |
| Uses a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek) (CMEK) | `403` `compliance_configuration_restricted`, `400` `cmek_operation_unsupported`, or `400` `cmek_not_ruled_out` | Can return `403` |
| Is approved for CMEK or has a setup in which Anthropic cannot rule out such a key | `400` `cmek_not_ruled_out` | Allowed |
| Stores its data outside the US | `503` on every try | Allowed |
| Is not enabled to run Claude’s sessions in the cloud | Can return `403` `remote_sessions_not_enabled` | Allowed |

A request that both adds and removes is refused whole. These checks do not apply to reads, but an organization that uses CMEK can get a `403` with no `error_code` on any request. To find out what your organization can change, ask your Anthropic account team.

## Troubleshooting

The Claude Tag API’s [Error responses](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#error-responses) apply. A replace request can also return `400` with one of these values in `error.details.error_code`:

| `error_code` | Meaning | What to do |
| ----- | ----- | ----- |
| `plugin_not_available` | An added ID names no plugin that you can add. | Check each ID in `error.details.plugin_ids` against [Which plugins you can add](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#which-plugins-you-can-add). If you just uploaded it, retry after its content scan completes. |
| `plugin_limit_exceeded` | The request adds a plugin and holds more than 200 distinct IDs. | Send 200 or fewer. |

These responses carry no `error_code`:

| Status | Meaning | What to do |
| ----- | ----- | ----- |
| 400 | The request is malformed, such as an unknown field or an added entry that is not a plugin ID. | Correct what the message names. |
| 409 | Another change overlapped your request while it ran, and nothing was stored. A change made between your read and your replace request does not cause it. | Read the list again and resend the change if it is still needed. |
| 503 | Anthropic could not read the list or complete a check. A replace request might have been stored. | Read the list again, then retry with exponential backoff. If the request adds many plugins, add a few at a time, sending the whole list each time. |

If a request that adds a plugin returns `503` every time, your organization might [store data outside the US](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#organizations-with-restricted-changes). Stop retrying. If that does not apply, contact support.

## Technical details

### What the Activity Feed records

A change records a `ccr_agent_proxy_profile_updated` event on the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#activity-feed-events). The event holds the Bundle’s `id` in `profile_id` and lists `plugin_ids` in `updated_fields`. A request that changes nothing records no event, and a change that was stored despite a `503` might not record one.

`plugin_ids_added` and `plugin_ids_removed` list the plugins that changed, up to 100 each. `plugin_ids_incomplete` is `true` when the lists might leave some out:

* A list was cut at 100 plugins.
* A removed entry was not a valid plugin ID.
* Your organization uses CMEK or could not be checked for CMEK. Both lists can then be empty.

An event with no `plugin_ids_incomplete` value does not name plugins.
