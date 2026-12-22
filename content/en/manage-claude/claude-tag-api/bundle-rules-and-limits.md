---
title: Claude Tag Bundle rules and limits
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits
description: Rules and limits for a Bundle's attachments, instructions, repositories, and plugins, and the Bundles and organizations for which the API refuses changes.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

These rules apply when you read or change [Claude Tag Bundles](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles). For each error code and its fix, use [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#errors).

For credentials and domain entries, this page covers only [Bundles that the API can’t change](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#claude-ai-only) and [organizations with restricted changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#restricted-organizations). For the rest, see [Claude Tag credential fields and rules](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules) and [Claude Tag domain fields and rules](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules).

## Bundle object

The Bundle object holds a Bundle’s name, description, and instructions. It doesn’t hold the access that the Bundle grants.

(See `beta_claude_tag_bundle` on `beta/organization/claude_tag/bundles` in [the API reference](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles#beta_claude_tag_bundle).)

## Bundle attachments

A Bundle target records one Bundle attached to one Slack channel or Slack workspace.

(See `beta_claude_tag_bundle_target` on `beta/organization/claude_tag/bundles/targets` in [the API reference](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/targets#beta_claude_tag_bundle_target).)

These rules apply when you [attach a Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#attach) or [detach a Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#detach):

* **Target ID:** It’s opaque, and it’s never the channel’s or workspace’s own ID. The same Bundle and channel or workspace always have the same target ID, even after you detach and attach again.
* **Bundle ID:** A Bundle target doesn’t hold its Bundle’s ID, and requests for the target need both IDs.
* **Attaching again:** A Bundle is attached to a channel or workspace at most once. A repeat returns `200` with the existing Bundle target.
* **Detaching again:** A repeat returns `404`.
* **Settings:** Neither request changes the channel’s or workspace’s settings.
* **On-call setup:** Both requests return `400` for the [on-call Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#on-call-bundle) and for a channel or workspace that an [on-call setup](https://claude.com/docs/claude-tag/admins/setup-oncall) manages.

This request reads one Bundle target by its ID and its Bundle’s ID:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/targets/btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:targets retrieve \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --target-id btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH
  ```

  ```python Python
  client = anthropic.Anthropic()

  target = client.beta.organization.claude_tag.bundles.targets.retrieve(
      "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
  )

  print(target.type)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const target = await client.beta.organization.claudeTag.bundles.targets.retrieve(
    "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
    { bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  console.log(target.type);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var target = await client.Beta.Organization.ClaudeTag.Bundles.Targets.Retrieve(
      "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
      new() { BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  Console.WriteLine(target.Type.Raw());
  ```

  ```go Go
  client := anthropic.NewClient()

  target, err := client.Beta.Organization.ClaudeTag.Bundles.Targets.Get(
  	context.Background(),
  	"btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH",
  	anthropic.BetaOrganizationClaudeTagBundleTargetGetParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(target.Type)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.targets.TargetRetrieveParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = TargetRetrieveParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .build();
      var target = client.beta().organization().claudeTag().bundles().targets()
          .retrieve("btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH", params);

      IO.println(target.type().asString());
  }
  ```

  ```php PHP
  $client = new Client();

  $target = $client->beta->organization->claudeTag->bundles->targets->retrieve(
      targetID: 'btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  echo "{$target->type}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  target_id = "btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH"
  target = client.beta.organization.claude_tag.bundles.targets.retrieve(
    target_id,
    bundle_id: bundle_id
  )

  puts target.type
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let params = TargetRetrieveParams::builder()
      .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .target_id("btgt_011CZkZpBv9yQd6wKhAr8MnU1CZkZwPd5fSj8tMxUr3ZcH")
      .build();
  let target = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .targets()
      .retrieve(params)
      .await?;

  println!("{}", target.kind());
  ```
</CodeGroup>

## Bundle instructions

To change a Bundle’s instructions, send `instructions` (csharp, go: `Instructions`) to [Update Bundle](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/update):

| Value in the JSON body | Result |
| ----- | ----- |
| Text | Replaces the instructions with no trimming |
| An empty string or `null` | Clears the instructions |
| Left out | Changes nothing |

To clear the instructions, send an empty string, because some clients leave a `null` field out of the request.

An update returns `400` if the text:

* Is longer than 10,000 bytes (not characters) of UTF-8
* Isn’t empty but has no visible character, such as text with only white space
* Holds hidden characters, such as control characters, directional formatting characters, or runs of invisible characters

Tabs, line feeds, and carriage returns don’t count as hidden.

The API skips the checks for visible and hidden characters when the text is identical to the stored instructions.

[Running sessions](https://claude.com/docs/claude-tag/concepts/glossary#session) keep the instructions that they started with.

A Bundle’s instructions never appear in a channel’s or workspace’s settings, even when you [read what applies in a channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/audit#read-what-applies).

A channel’s or workspace’s instructions have different [accepted values](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#accepted-values). For example, text with no visible character clears them.

## Repository entries

A Bundle’s write access list is in `repositories` (csharp, go: `Repositories`), and its read-only list is in `read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`).

### Connected GitHub organizations

What counts as a connected GitHub organization depends on its host:

* **github.com:** The GitHub organization has Claude’s GitHub App installed and is connected in claude.ai.
* **A GitHub Enterprise host that’s set up in claude.ai:** The GitHub organization has that host’s GitHub App installed.

A personal account or a suspended installation doesn’t count. On either host, the GitHub App reaches the repositories that its installation covers.

### Repository entry forms

| Form | What it names | Lists that take it |
| ----- | ----- | ----- |
| `owner/repo` | One repository on github.com | Both |
| `owner/*` | Every repository that the GitHub App reaches in `owner` | Write access |
| `host/owner/repo`, `host/owner/*` | The same as `owner/repo` or `owner/*`, on a GitHub Enterprise host | Write access |

In these forms, `owner` is a GitHub organization, and `host` is never `github.com`. An `owner/*` entry also covers repositories that the GitHub App reaches in that GitHub organization later.

### Repository reads

[Get Bundle Repositories](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/repositories/retrieve) returns both lists with no pagination. The lists follow these rules:

* A repository with write access appears only in the write access list.
* Entries use the names that GitHub has at the time of the request, so an entry changes when a repository or GitHub organization is renamed.
* Each list is sorted by Unicode code point, ignoring case.

### Repository updates

[Update Bundle Repositories](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/repositories/update) takes one list or both. It removes every entry that you leave out of a list you send, including one added in claude.ai. If you keep your own copy of a list, read the current one first and merge in the entries to keep.

| Value in the JSON body | Result |
| ----- | ----- |
| A list of entries | Replaces the list, ignoring order, letter case, and repeats |
| An empty list or `null` | Clears the list |
| Left out | Changes nothing in that list |

To clear a list, send your client’s empty list:

* **Write access list:** `[]` (go: `[]string{}`; java: `List.of()`; cli: `--repository '[]'`)
* **Read-only list:** `[]` (go: `[]string{}`; java: `List.of()`; cli: `--read-only-repository '[]'`)

Clearing a list doesn’t end [access that a removal leaves](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#access-that-a-removal-leaves). An update also reaches running sessions, but not immediately.

An added entry is one that a current read doesn’t return in the same list. Narrowing `acme/*` to `acme/api` adds an entry. So does sending a name that only an earlier read returned.

If the API refuses any entry, it stores nothing. Entries must follow these rules:

* Each added entry must be in a connected GitHub organization. If it names one repository, the GitHub App must reach that repository.
* The write access list can’t hold both `owner/*` and a repository of the same owner.
* The read-only list can’t name a repository that the write access list covers in the same request.
* If you send only one list, an added entry can’t cover a repository that the Bundle holds in the other list. To move a repository, send both lists.

### Access that a removal leaves

After you remove a repository from a list, Claude can keep access in these ways:

* **Both kinds of access:** A person can give a repository both write and read-only access in claude.ai. If you remove it from the write access list alone, it appears in the read-only list. To remove both kinds, send both lists without it.
* **Other Bundles:** A session can write to a repository if any of its Bundles grants write access, even when another grants only read-only access. That includes [Bundles that Claude Tag manages](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#claude-tag-managed), such as a channel’s own Bundle.
* **Running sessions:** A session keeps what it already copied from the repository.
* **Unlisted access:** The Bundle keeps any [access the lists leave out](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#unlisted-access).

### Access the lists leave out

A read of a Bundle’s repositories leaves out these kinds of access:

| Access | Why it matters |
| ----- | ----- |
| To a personal account’s repositories | Can be write access |
| Through a GitHub Enterprise host that uses a port other than 443 or is set up twice | Can be write access |
| To a GitHub organization that was disconnected | Can work and be listed again if the connection comes back |
| To a repository that the GitHub App stopped reaching | Can work and be listed again if the repository comes back |

This access stays in the Bundle even when you clear both lists, so change it in claude.ai. The one exception is that adding `owner/*` drops access to the repositories that the GitHub App stopped reaching in that GitHub organization.

## Renamed repositories

Your own saved copy of a list can hold a name that has changed on GitHub. The API refuses such a former name, with exceptions if something else has taken the name. [When a former name is accepted](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#old-name-not-refused), it can grant access to a different repository.

The error depends on what changed:

* **A repository was renamed:** The request returns `400` with `repository_renamed`.
* **A repository was transferred to another connected GitHub organization:** The request can return the same error.
* **A GitHub organization was renamed:** Its former `owner/*` entry returns `repository_not_available`.

With `repository_renamed`, the `error.details.current_names` field maps each former name to the current one. Update your list and send it again.

### Stored names

The Bundle stores each repository’s name as of the last change to the list that holds it. That stored name affects [when a former name is accepted](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#old-name-not-refused). These requests don’t update stored names:

* A request that changes nothing
* A request that only removes entries, if your organization stores data outside the US
* A request that only removes entries, if your organization uses, might use, or couldn’t be checked for a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek) (CMEK)

### When another repository takes the name

Suppose the Bundle holds `acme/api`. That repository is renamed `acme/api-v1`, and another repository takes the name `acme/api`. The result depends on the write access list that you send:

| List you send | Result |
| ----- | ----- |
| `["acme/api"]` | Returns `repository_renamed`, with `acme/api` mapped to `acme/api-v1` |
| `["acme/api-v1"]` | Changes nothing |
| `["acme/api", "acme/api-v1"]` | Grants both repositories |

To grant only the repository that took the name, send both entries in one request. Then, send `["acme/api"]` in the next.

### When a former name is accepted

Suppose that another repository or GitHub organization took a former name, and that you’re allowed to add it. The API accepts the name in these cases:

* You also send the renamed repository’s current name.
* The list that holds the repository changed after the rename, so the Bundle stores the new name.
* The repository was renamed twice with no update to its [stored name](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#stored-names) in between, and you send the middle name.
* The repository was deleted or transferred.
* The entry is `owner/*`, and another connected GitHub organization took the name.

The request then has two effects:

* It grants access to whatever took the name.
* It removes a renamed repository or GitHub organization that you left out.

## Plugin entries

A Bundle’s plugins are in `plugin_ids` (java: `pluginIds`; csharp: `PluginIds`; php: `pluginIDs`; go: `PluginIDs`).

The [Plugins API](https://platform.claude.com/docs/en/manage-claude/plugins-api) returns your organization’s plugin IDs as a paginated list. It is not available to organizations with HIPAA readiness enabled.

### Plugin reads

[Get Bundle Plugins](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/plugins/retrieve) returns everything that the Bundle holds, with no pagination. It doesn’t show whether a plugin loads. The list can hold these entries, which you can send back unchanged:

* Plugins that were hidden from members after they were added
* Plugins that stopped loading because they were deleted, withheld by content scanning, or hidden with their marketplace
* Entries stored through claude.ai that aren’t plugin IDs

### Plugin updates

[Update Bundle Plugins](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/plugins/update) removes every plugin that you leave out, and you can’t always add [removed plugins](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#removed-plugins) back.

If you keep your own copy of the list, read the current one first and merge in the plugins added since your last request. The list can change between your requests in cases such as these:

* A person edits it in claude.ai, which [read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode) doesn’t prevent.
* A person connects a credential. For some services, claude.ai then adds Anthropic’s plugin for the service.

The request body accepts only `plugin_ids` (java: `pluginIds`; csharp: `PluginIds`; php: `pluginIDs`; go: `PluginIDs`), and any other field returns `400`.

| Value in the JSON body | Result |
| ----- | ----- |
| A list of IDs | Replaces the list, ignoring repeats |
| An empty list or `null` | Clears the list |
| Left out | Changes nothing |

To clear the list, send `[]` (go: `[]string{}`; java: `List.of()`; cli: `--plugin-id '[]'`).

An update can’t reorder plugins. Those that you keep stay in their existing order, and added plugins follow them in the order that you sent.

Sessions that start after an update use the new list. A session that keeps running doesn’t gain an added plugin, and it might keep a removed one.

### Conditions for adding plugins

An added plugin is one that the Bundle doesn’t already hold. The API checks only added plugins, and it stores nothing if it refuses any of them. [Organizations with restricted changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#restricted-organizations) might be unable to add any plugin.

A request returns `400` with `plugin_not_available` unless each added plugin meets all of these conditions:

* **Owner:** Your organization owns the plugin, or Anthropic publishes it. You can’t add a member’s own plugin.
* **Marketplace:** If the plugin comes from a marketplace that Anthropic publishes, your organization hasn’t hidden that marketplace.
* **Approval:** Some plugins from Anthropic’s marketplaces also need the marketplace added or the plugin approved in claude.ai first.
* **Scanning:** [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning) doesn’t withhold the plugin.
* **Groups:** No group of members has its own [installation setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#installation-settings) for the plugin.
* **Plugin setting:** No administrator has set the plugin to `not_available`.
* **Marketplace default:** If the plugin has no organization-wide setting, no administrator has set its marketplace’s default to `not_available`.
* **Skills:** Your organization hasn’t turned skills off in claude.ai. Plugins that Anthropic publishes for Claude Tag are exempt.

A plugin’s setting can also show `not_available` because nobody chose one. That doesn’t prevent you from adding the plugin.

### Removed plugins

The API can restore a removed plugin only if your organization has no [restriction on changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#restricted-organizations). The plugin must also still meet the [conditions for adding plugins](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#plugins-you-can-add).

To meet them, you might need to clear the plugin’s `not_available` settings or group settings, which can make it available to more members. Note those settings before you clear them, and restore them after the plugin is back in every Bundle.

## Bundle limits

These limits cover repositories and plugins. The rules for [Bundle instructions](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#instructions) include a size limit.

### Repository limits

These limits apply only to [repository updates](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#what-you-can-send) that add an entry. A request over any of them returns `400` with `repository_limit_exceeded`.

| Limit | Value |
| ----- | ----- |
| Distinct entries in a list that you add to | 1,000 |
| GitHub organizations and personal accounts in which the Bundle holds access | 32 |
| Individually named repositories with write access in one GitHub organization or personal account | 5,000 |
| Read-only repositories in one GitHub organization or personal account | 5,000 |

An `owner/*` entry counts once toward the limit of 1,000. The other limits also count [access the lists leave out](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#unlisted-access).

A Bundle filled in claude.ai can hold more than 1,000 entries in a list. You can read such a list, send it back, and remove entries from it. To add an entry, bring the list down to 1,000 in the same request.

### Plugin limits

| Limit | Value | At the limit |
| ----- | ----- | ----- |
| Distinct IDs in a request that adds a plugin | 200 | A request with more returns `400` with `plugin_limit_exceeded`. |
| Plugins that a session loads across all of its Bundles | 200 | The session loads no more. |

You can still send a list longer than 200 back unchanged or shortened.

## Bundles that the API can’t change

A Bundle’s contents are its instructions, repositories, plugins, credentials, and domain entries. You can change some Bundles’ contents only in claude.ai, so ask someone [who can change a Bundle in claude.ai](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#who-can-change).

### The on-call Bundle

The on-call Bundle is the one that claude.ai attaches as part of an [on-call setup](https://claude.com/docs/claude-tag/admins/setup-oncall). You can list and read it. Changing its contents returns `400` with `bundle_on_call`.

### Bundles with an unsupported attachment

The API can change a Bundle attached to channels, group direct messages, workspaces, or your Slack defaults (Claude Tag’s **Slack** page in claude.ai). A [channel rule](https://claude.com/docs/claude-tag/admins/attach-to-scope#attach-a-bundle-to-channels-by-name), which applies the Bundle to channels by name, doesn’t prevent changes either.

Most other attachments are unsupported, such as one to a project or to an Enterprise Grid as a whole. You can delete such a Bundle’s credentials, but any other change to its contents returns `400` with `bundle_attachment_not_supported`.

Most unsupported attachments have no Bundle target, so a list of the Bundle’s targets might not show them.

### Bundles that Claude Tag manages

The API doesn’t list Bundles that Claude Tag manages for itself, and requests for them return `404`. One example is a channel’s own Bundle, which Claude Tag creates for a channel and people change in claude.ai.

### Who can change a Bundle in claude.ai

Organization owners and [Claude Tag admins](https://claude.com/docs/claude-tag/concepts/glossary#claude-tag-admin) create, edit, and delete Bundles. Only an organization owner can delete a Bundle that a channel rule applies. [Channel managers](https://claude.com/docs/claude-tag/concepts/glossary#channel-manager) and on-call members can make limited changes to some Bundles.

## Organizations with restricted changes

Some Claude organizations can’t add repositories, plugins, credentials, or domain entries to a Bundle. They might be unable to add back what they remove. The response depends on your organization and on the request:

* **Replacing repositories or plugins:** Use the following table’s column for whether the request adds or only removes.
* **Adding or updating a credential or domain entry:** Use the column for a request that adds, even if the request narrows or blocks access.
* **Deleting a credential or domain entry:** These restrictions don’t prevent it, although an organization that uses CMEK can get a `403`.

If more than one row describes your Claude organization, the first one determines the response.

| Your organization | A request that adds | A request that only removes |
| ----- | ----- | ----- |
| Has a restricted compliance configuration, such as zero data retention | `403` `compliance_configuration_restricted` | The same `403`, as for every `POST` |
| Uses a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek) (CMEK) | `403` `compliance_configuration_restricted`, `400` `cmek_operation_unsupported`, or `400` `cmek_not_ruled_out` | Can return `403` |
| Is approved for CMEK or has a setup in which Anthropic cannot rule out such a key | `400` `cmek_not_ruled_out` | Allowed |
| Stores its data outside the US | `503` on every try | Allowed |
| Is not enabled to run Claude’s sessions in the cloud | Can return `403` `remote_sessions_not_enabled` | Allowed |

A request that both adds and removes is refused whole. These checks do not apply to reads, but an organization that uses CMEK can get a `403` with no `error_code` on any request. To find out what your organization can change, ask your Anthropic account team.
