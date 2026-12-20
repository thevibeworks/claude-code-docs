---
title: Plugins API
url: https://platform.claude.com/docs/en/manage-claude/plugins-api
description: "Inventory and manage the plugins in your Claude Enterprise organization: upload plugins and versions, choose the version members are served, control who can use each plugin, download plugin files for review, and validate a marketplace before you connect it."
---

The Plugins API lets you do the following:

* Inventory the plugins in your Claude Enterprise organization
* Publish plugins and new versions from your own pipelines
* Choose which version members are served
* Control who can use each plugin
* Download plugin files for review
* Check a Git marketplace before you connect it

For plugin *usage* reporting (which plugins and skills members use, and how often), see [Analytics APIs](https://platform.claude.com/docs/en/manage-claude/analytics-api).

<Check>
  **Enterprise Admin API key required**

  These endpoints require an Enterprise Admin API key. `GET` endpoints accept the `read:plugins` scope, and `POST` and `DELETE` endpoints accept the `write:plugins` scope. Some endpoints also accept other scopes: see [Scopes](https://platform.claude.com/docs/en/manage-claude/plugins-api#scopes).
</Check>

The Plugins API is available to Claude Enterprise organizations only. It is not available to Claude Platform (Claude Console) organizations or to organizations with HIPAA readiness enabled.

## Endpoints

The API exposes 18 endpoints across five resources:

| Resource | Endpoints |
| ----- | ----- |
| **Plugins:** list the plugins in the organization, upload a new one, look one up, choose the version members are served (roll back or promote), delete one | `GET /v1/organizations/plugins`<br />`POST /v1/organizations/plugins`<br />`GET /v1/organizations/plugins/{plugin_id}`<br />`POST /v1/organizations/plugins/{plugin_id}`<br />`DELETE /v1/organizations/plugins/{plugin_id}` |
| **Plugin versions:** list a plugin’s version history, upload a new version, look one up, download a version’s files | `GET /v1/organizations/plugins/{plugin_id}/versions`<br />`POST /v1/organizations/plugins/{plugin_id}/versions`<br />`GET /v1/organizations/plugins/{plugin_id}/versions/{version}`<br />`GET /v1/organizations/plugins/{plugin_id}/versions/{version}/content` |
| **Installation settings:** read who can use an organization-owned plugin, set it for the whole organization or for one group, remove either setting | `GET /v1/organizations/plugins/{plugin_id}/installation_settings`<br />`POST /v1/organizations/plugins/{plugin_id}/installation_settings/{target}`<br />`DELETE /v1/organizations/plugins/{plugin_id}/installation_settings/{target}` |
| **Shares:** read who a member has shared their own plugin with (read-only) | `GET /v1/organizations/plugins/{plugin_id}/shares` |
| **Plugin marketplaces:** find a marketplace’s ID, look one up, set the default installation setting for its plugins, check marketplace content before connecting it | `GET /v1/organizations/plugin_marketplaces`<br />`GET /v1/organizations/plugin_marketplaces/{marketplace_id}`<br />`POST /v1/organizations/plugin_marketplaces/{marketplace_id}`<br />`POST /v1/organizations/plugin_marketplaces/validate_repository`<br />`POST /v1/organizations/plugin_marketplaces/validate_archive` |

Plugins that Anthropic publishes are not inventoried; their usage is reported by the [Analytics APIs](https://platform.claude.com/docs/en/manage-claude/analytics-api). Marketplaces are created, connected to repositories, and deleted in claude.ai, not through this API.

Members and administrators can add plugins in claude.ai, so the inventory might list plugins that none of your pipelines created.

## Prerequisites

* Your organization must be on a Claude Enterprise plan.
* Your primary owner creates an Enterprise Admin API key on the [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**). See [Create a key for a Claude Enterprise organization](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization). The key needs the `read:plugins` scope, the `write:plugins` scope, or both. Two other scopes also allow reads: see [Scopes](https://platform.claude.com/docs/en/manage-claude/plugins-api#scopes).
* Without the SDK or the CLI, a request carries the `x-api-key` and `anthropic-version: 2026-10-21` headers. A request with a JSON body also carries `content-type: application/json`. For the `anthropic-version` header’s values, see [API versions](https://platform.claude.com/docs/en/api/versioning).

The SDK exposes these endpoints under `client.organization` (csharp, go: `client.Organization`; java, rust: `client.organization()`; php: `$client->organization`), and the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart) under `ant organization`; they send the `anthropic-version` header for you. The examples on this page read the Enterprise Admin API key from the `ANTHROPIC_API_KEY` environment variable. Where the SDK or the CLI fetches more pages for you, `limit` (csharp, go: `Limit`; java, rust: `.limit()`) sets the page size, not the total (see [Pagination](https://platform.claude.com/docs/en/manage-claude/plugins-api#pagination)).

A request that sends the [beta header](https://platform.claude.com/docs/en/api/beta-headers) `anthropic-beta: ce-plugins-2026-09-01` gets `content_scan.reason` values with hyphens in place of underscores, such as `credential-exposure` for `credential_exposure`. Some releases of the SDK and the `ant` CLI send this header for you. An upgrade to a release that does not send it changes the values you get.

API keys belong to the organization and keep working after the person who created them leaves. Do not share them or check them into source control.

## Quick start

List the plugins in your organization’s own marketplaces, newest first:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins?owner_type=organization&limit=20" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins list --owner-type organization --limit 20
  ```

  ```python Python
  client = anthropic.Anthropic()

  plugins = client.organization.plugins.list(owner_type="organization", limit=20)

  # Automatically fetches more pages as needed.
  for plugin in plugins:
      print(f"{plugin.id}: {plugin.name}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const plugins = await client.organization.plugins.list({
    owner_type: "organization",
    limit: 20
  });

  for await (const plugin of plugins) {
    console.log(`${plugin.id}: ${plugin.name}`);
  }
  ```

  ```csharp C#
  using Anthropic.Models.Organization.Plugins;

  AnthropicClient client = new();

  var page = await client.Organization.Plugins.List(
      new() { OwnerType = PluginOwnerType.Organization, Limit = 20 }
  );

  await foreach (var plugin in page.Paginate())
  {
      Console.WriteLine($"{plugin.ID}: {plugin.Name}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  plugins := client.Organization.Plugins.ListAutoPaging(context.Background(), anthropic.OrganizationPluginListParams{
  	OwnerType: anthropic.PluginOwnerTypeOrganization,
  	Limit:     anthropic.Int(20),
  })

  for plugins.Next() {
  	plugin := plugins.Current()
  	fmt.Printf("%s: %s\n", plugin.ID, plugin.Name)
  }
  if err := plugins.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.organization.plugins.PluginOwnerType;
  import com.anthropic.models.organization.plugins.PluginListParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = PluginListParams.builder()
          .ownerType(PluginOwnerType.ORGANIZATION)
          .limit(20)
          .build();
      var plugins = client.organization().plugins().list(params);

      for (var plugin : plugins.autoPager()) {
          IO.println(plugin.id() + ": " + plugin.name());
      }
  }
  ```

  ```php PHP
  use Anthropic\Organization\Plugins\PluginOwnerType;
  // ...

  $client = new Client();

  $plugins = $client->organization->plugins->list(
      limit: 20,
      ownerType: PluginOwnerType::ORGANIZATION,
  );

  // Only this page; for the next, call list() again with page: $plugins->nextPage.
  foreach ($plugins->getItems() as $plugin) {
      echo "{$plugin->id}: {$plugin->name}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  page = client.organization.plugins.list(owner_type: :organization, limit: 20)

  page.auto_paging_each do |plugin|
    puts "#{plugin.id}: #{plugin.name}"
  end
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  use anthropic::types::organization::plugins::{PluginListParams, PluginOwnerType};

  let client = anthropic::Client::from_env()?;

  let params = PluginListParams::new()
      .owner_type(PluginOwnerType::Organization)
      .limit(20);
  let mut plugins = client.organization().plugins().list(params).auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(plugin) = plugins.try_next().await? {
      println!("{}: {}", plugin.id, plugin.name);
  }
  ```
</CodeGroup>

```json
{
  "data": [
    {
      "type": "plugin",
      "id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      "name": "sales-toolkit",
      "display_name": "Sales Toolkit",
      "description": "Account research and call prep for the sales team.",
      "served_version_id": "pluginver_01Km7tL4pR9xF5sU2zV3jP6q",
      "served_version_pinned": true,
      "latest_version_id": "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p",
      "manifest_version": "1.4.0",
      "owner": { "type": "organization" },
      "marketplace_id": "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
      "created_by": { "type": "api_actor", "api_key_id": "apikey_01Nq9vN6rT2zH7uW4bX5mR8s" },
      "organization_installation_preference": "available",
      "organization_installation_preference_inherited": true,
      "content_scan": { "status": "completed", "assessment": "pass", "reason": null },
      "components": [
        {
          "type": "skill",
          "name": "account-research",
          "description": "Researches a customer account before a call."
        },
        { "type": "mcp_server", "name": "crm", "description": null }
      ],
      "reach": "remote",
      "created_at": "2026-09-01T17:04:11Z",
      "updated_at": "2026-09-15T14:12:30Z"
    }
  ],
  "next_page": "page_xK9f2LqT7vNw3pRzBd8sHy"
}
```

In this example the plugin is pinned to an earlier version: a newer version (`latest_version_id`) is stored but not served.

## Scopes

| Scope | Grants |
| ----- | ----- |
| `read:plugins` | Every `GET` endpoint on this page, including archive downloads, plus marketplace validation. |
| `write:plugins` | Every `POST` and `DELETE` endpoint on this page: create a plugin, create a version, change the served version, delete a plugin, set and remove installation settings, and set a marketplace’s default, plus marketplace validation. It does not grant reads. |
| `read:org_audit` | A read-only scope for security-audit integrations: every `GET` endpoint on this page, including archive downloads, plus the [User management](https://platform.claude.com/docs/en/manage-claude/user-management) and [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) read endpoints. It does not grant marketplace validation or any write. |
| `read:compliance_org_data` | The Compliance API’s scope for organization metadata (names, types, roles, and groups) and effective settings. Grants every `GET` endpoint on this page while the Compliance API is on, so a Compliance Access Key can read plugins without a second key. It does not grant marketplace validation or any write. |

A key can carry several scopes. An integration that uploads a plugin and then reads it back needs both `read:plugins` and `write:plugins`. Wherever this page says an endpoint requires the `read:plugins` scope, a key with `read:org_audit` or `read:compliance_org_data` works too.

While the Compliance API is off, a `GET` request returns `400` if the key has `read:compliance_org_data` but neither `read:plugins` nor `read:org_audit`. A key with no organization of its own gets `404` instead (see [Reading another organization under the same parent](https://platform.claude.com/docs/en/manage-claude/plugins-api#reading-another-organization-under-the-same-parent)).

### Access to members’ plugin files

Each of these read scopes can download the files of plugins in members’ personal marketplaces: `read:plugins`, `read:org_audit`, and `read:compliance_org_data`. That includes files that claude.ai’s admin settings do not show. A `read:org_audit` or `read:compliance_org_data` key bound to your parent organization can do this in any organization under it that has access to this API. To do so, pass `organization_id` (see [Reading another organization under the same parent](https://platform.claude.com/docs/en/manage-claude/plugins-api#reading-another-organization-under-the-same-parent)). The Compliance API Activity Feed can record these downloads, but a record is not guaranteed (see [Download a version’s files](https://platform.claude.com/docs/en/manage-claude/plugins-api#download-a-versions-files)).

### Reading another organization under the same parent

`read:plugins` and `write:plugins` keys read and write only the organization they were created in. Some companies have several Claude organizations linked under one parent organization. A `read:org_audit` or `read:compliance_org_data` key created for all linked organizations can also read any linked organization that has access to this API. To create such a key with `read:compliance_org_data`, see [Keys under Centralized Management](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#keys-under-centralized-management) on the Admin API keys and tokens page.

To read a linked organization, pass its ID in the `organization_id` query parameter on any `GET` endpoint on this page. The ID is the organization UUID shown in claude.ai’s settings (its `org_`-prefixed form is accepted too). Without the parameter, the key reads the organization it was created in. A key with no organization of its own must always pass `organization_id`. Writes do not accept `organization_id`.

A `404` means the named organization is not under the key’s parent or the API is not available to it. A key that can’t read linked organizations also gets `404` if it names an organization other than its own. A key with no organization of its own gets `404` on every request while the Compliance API is off. A value that is not a UUID or `org_` ID returns `400`.

## Key concepts

### Plugins and components

A **plugin** is a package that extends Claude for your organization’s members. It contains any combination of these components:

| Component | What it is |
| ----- | ----- |
| Skill | Instructions and files that Claude loads when a task calls for it. |
| Command | A saved prompt a member runs by typing `/` followed by the command’s name. |
| Agent | A helper assistant with its own instructions, to which Claude can hand part of a task. |
| Hook | An action that runs automatically when an event occurs in a session, such as before Claude uses a tool. |
| MCP server | A connection from Claude to tools and data in another system (Model Context Protocol). |
| CLI | A command-line program that the plugin lets Claude run. |

Each plugin has a name that is unique within its marketplace. For how to package a plugin, see [Upload requirements](https://platform.claude.com/docs/en/manage-claude/plugins-api#upload-requirements).

### Marketplaces

A **marketplace** is a container of plugins. Each marketplace has an owner and a source.

* **Owner.** The organization owns its marketplaces. Each member can also have personal marketplaces.
* **Source.** `manual` means plugins are uploaded, in claude.ai or, for an organization marketplace, through this API. `github`, `gitlab`, and `public_git` mean plugins are synchronized from a Git repository the owner connected. Nothing can be uploaded to a synchronized marketplace, and this API cannot delete its plugins, because the next synchronization would undo either change. Change the repository instead.

Your organization’s **library marketplace** is the organization-owned `manual` marketplace that uploads go to when you do not name a marketplace. It is created the first time something is uploaded to it.

### Organization-owned and member-owned plugins

A plugin’s `owner.type` says whose marketplace it lives in:

* `organization`: you can manage it through this API, except that a plugin in a marketplace synchronized from Git cannot receive uploads or be deleted here. Its [installation settings](https://platform.claude.com/docs/en/manage-claude/plugins-api#installation-settings) say who can use it.
* `user`: it lives in one member’s personal marketplace. You can read its details and download its files. You can delete it if its marketplace is `manual`. Uploading versions and choosing the served version return `403`. Its [shares](https://platform.claude.com/docs/en/manage-claude/plugins-api#shares) say who can use it, and only the member manages them, in claude.ai.

Removing a member from the organization does not remove their plugins. They stay in the inventory under the member’s `user_id`, and the `owner_user_id` filter still finds them. You can therefore review and remove a departed member’s content. These plugins can stay in the inventory after the member’s account is deleted, so do not rely on that deletion to remove them.

### Versions and the served version

Every upload creates a new, immutable **version**, whether it comes from this API, from claude.ai, or from a Git synchronization. A plugin has two pointers to its versions:

* `latest_version_id`: the newest version
* `served_version_id`: the version members are served

By default, `served_version_pinned` (java, php: `servedVersionPinned`; csharp, go: `ServedVersionPinned`) is `false`: the served version normally follows the newest one. When content scanning is on, an unpinned plugin serves a new version according to its source:

* **Uploaded through this API:** It is normally served at once.
* **Saved in claude.ai or stored by a Git synchronization:** It might **wait** for its content scan: it is stored, and the served version does not change. Otherwise, it is served at once.
* **Published into the plugin by a member or an administrator:** It is served and pinned when the publish goes through (see [Plugin pins](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins)).

A version that is served at once can leave members without the plugin during its scan and after a failed one (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)).

On a pinned plugin, a version saved in claude.ai can wait too. While a version waits, the two pointers differ, and these rules apply:

* While scanning is on, it is served only when its `content_scan` (java, php: `contentScan`; csharp, go: `ContentScan`) reads `completed` with `pass` or `warn`. It is then normally served without anyone choosing it.
* It might never be served, for example when the scan fails or an upload cancels the wait. Do not poll for the pointers to match.
* The plugin’s `content_scan` (java, php: `contentScan`; csharp, go: `ContentScan`) does not describe it, and storing it might not change the plugin’s `updated_at` (java, php: `updatedAt`; csharp, go: `UpdatedAt`). Read the version itself, which is normally the newest one (see [Get a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#get-a-version)).

The rules in this section describe organization-owned plugins. A member-owned plugin’s served version is controlled by its owner in claude.ai.

#### Pins

A plugin becomes **pinned** to a version (`served_version_pinned: true`) in any of these ways:

* You choose the version with `POST /v1/organizations/plugins/{plugin_id}`.
* An administrator chooses the version in claude.ai.
* A member or an administrator publishes the version into the plugin, and the publish goes through.

A plugin stays pinned permanently: it cannot be unpinned. Any of these actions can pin it again later, to the same version or to another one.

While a plugin is pinned, a new version from this API or from a Git synchronization is stored and advances `latest_version_id`. It is not served until someone chooses it.

The table shows what happens to a version that an administrator saves in claude.ai. The result depends on where the pin was last set and on the plugin’s newest version before the save.

| Where the pin was last set | The plugin’s newest version before the save | The version saved in claude.ai |
| ----- | ----- | ----- |
| Through this API | Any version | Is stored and is not served until someone chooses it. |
| In claude.ai | The served version or a waiting version | Might become the served version without anyone choosing it. `served_version_pinned` stays `true`. |
| In claude.ai | Another version (for example, an upload of yours that is not served yet) | Is stored and is not served until someone chooses it. |

Treat a pin that was set through this API before November 8, 2026, as set in claude.ai. To replace it, use this API to set the version you want served.

No field shows where the pin was last set. If your pipeline should determine what is served, [set the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version) through this API on every run. Send the request with the version you want served, even if that version is already served. Each successful request sets the pin through this API again and cancels any wait.

A pin lets a release pipeline upload each build, test it, and then promote it. For the steps, see [Publish each build from a release pipeline](https://platform.claude.com/docs/en/manage-claude/plugins-api#publish-each-build-from-a-release-pipeline).

To roll back, set `served_version_id` to an earlier version. Roll forward the same way.

### Installation settings

**Installation settings** determine who can use an organization-owned plugin. Each setting has one of four values, carried in the fields named `installation_preference` (and, on the plugin and marketplace objects, `organization_installation_preference` and `default_installation_preference`):

| Value | Members see |
| ----- | ----- |
| `required` | The plugin is installed and cannot be removed. |
| `auto_install` | The plugin is installed and can be removed. |
| `available` | The plugin can be installed on request. |
| `not_available` | The plugin is hidden. |

A plugin can hold an organization-wide setting and one setting for each group (the role-based access control [groups managed in User management](https://platform.claude.com/docs/en/manage-claude/user-management#groups)). A member gets a value by these rules:

1. The organization-wide value is the plugin’s own organization-wide setting if it has one, otherwise its marketplace’s default, otherwise `not_available`. The plugin reports this value in `organization_installation_preference`, with `organization_installation_preference_inherited: true` while it comes from the marketplace default.
2. A member who belongs to no group holding a setting for the plugin gets the organization-wide value.
3. A member who belongs to one or more groups holding a setting gets the most permissive of those groups’ settings instead, ranked `required`, `auto_install`, `available`, `not_available`.

A group’s setting replaces the organization-wide value for its members; it does not add to it. For example, if the organization-wide value is `required` and the Pilot group holds `available`, Pilot members get `available`. When you move a plugin from a pilot group to the whole organization, set the organization-wide value and then remove the group’s setting. Setting the organization-wide value stops the plugin from inheriting its marketplace default; [removing the organization-wide setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#remove-an-installation-setting) returns the plugin to that default.

A plugin created through this API starts with no settings of its own, so it inherits its marketplace’s default: `not_available` unless someone has set a default. Deleting a group removes its settings from every plugin.

### Shares

**Shares** determine who can use a member-owned plugin. The owner shares it in claude.ai with every member, with a group, or with named members. This API lists shares but cannot change them.

If your organization has turned off a kind of sharing in its claude.ai settings, shares of that kind still appear in the list but give no one access while that setting is off; the list itself does not show whether it is.

### Content scanning

Content scanning is an organization setting in claude.ai. When it is on, newly stored versions are scanned (claude.ai exempts some) and the result is reported in `content_scan`. A version that was not scanned has `content_scan: null`. For example, it might have been stored before scanning was turned on. Scanning is not offered to organizations that use customer-managed encryption keys or zero data retention.

While scanning is on, a version’s `content_scan` determines whether members can get the plugin while that version is served. It also determines what a request to [make that version the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version) returns.

| The version’s `content_scan` | Does the scan withhold the plugin from members? | Request to change the served version to this one |
| ----- | ----- | ----- |
| `null` (the version was never scanned) | No | Allowed |
| `status` is `completed` and `assessment` is `pass` or `warn` | No | Allowed |
| `status` is `processing` | Yes | Returns `409 scan_pending` |
| `status` is `completed` and `assessment` is `fail` or `unknown` | Yes | Returns `400 scan_failed` |
| `status` is `errored` and `reason` is not `scan_unavailable` | Yes | Returns `400 scan_failed` |
| `status` is `errored` and `reason` is `scan_unavailable` | The response does not show this | Checks the scan again, and the result determines the response. Returns `503` if the result is still unavailable or `400 scan_failed` if the scan could not run. |

When the scan withholds a plugin, an earlier version is not served instead. Members also need the plugin to be available to them (see [Installation settings](https://platform.claude.com/docs/en/manage-claude/plugins-api#installation-settings)). For what each field means, see the [`content_scan` object](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scan-object). For what to do next, see [If the scan blocks a version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#if-the-scan-blocks-a-version).

A version you upload through this API never waits for its content scan. The scan runs in the background, and you read the version to see its result. When the upload becomes the served version, members lose the plugin until its `content_scan` reads `completed` with `pass` or `warn`. To keep members on the current version while a new one is scanned, pin the plugin first. A pin cannot be undone (see [Pins](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins)).

When your upload becomes the served version, it also cancels any wait (see [Versions and the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#versions-and-the-served-version)). The version that was waiting is then served only if someone chooses it.

The plugin object shows only its served version’s scan. To see a waiting version’s scan, read the version (see [Get a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#get-a-version)).

#### Failed scans allowed in claude.ai

In claude.ai, organization owners can allow a version whose scan failed. So can members whose [custom role](https://platform.claude.com/docs/en/manage-claude/user-management#custom-roles) can manage **Libraries**. This API can then report that scan as `completed` with `warn` and the failed scan’s `reason`. While it does, the rules for `warn` apply: the version can be served to members, and you can make it the served version. Nothing in the response shows that it was allowed, so a `warn` is either a warning or a failed scan that was allowed. Allowing a version whose scan reads `warn` does not change its `content_scan`. When a version stops being allowed, this API reports the verdict of its newest completed scan. A served version whose scan then reads `fail` or `unknown` is withheld from members.

### Reach

`reach` summarizes, in one value, how far a version reaches on members’ machines and beyond:

| Value | Meaning |
| ----- | ----- |
| `remote` | Declares an MCP server, a CLI, or something that counts as one, whatever else it declares. |
| `privileged` | Is not `remote`, but meets at least one condition in the list after this table, or the server could not rule one out. |
| `contained` | Is neither `remote` nor `privileged`. Typically, a plugin that holds only skills, commands, and agents, with no file that meets one of those conditions. |

A `privileged` version meets at least one of these conditions, or the server could not rule one out:

* It declares a hook of any type, even one that posts to a URL (see the [Claude Code hooks reference](https://code.claude.com/docs/en/hooks)).
* It declares a monitor (a background command that keeps running during a session). A `monitors/monitors.json` file counts as one.
* It declares an LSP (Language Server Protocol) server. A `.lsp.json` file at the plugin’s root counts as one.
* It declares a workflow (a script that Claude Code can run). Any file in a `workflows/` folder at the plugin’s root counts as one.
* It declares settings that the plugin applies to the member’s app.
* It contains a Markdown file whose frontmatter pre-approves tools (`allowed-tools`). The file can be a skill, a command, or any other Markdown file. An `allowed-tools` value does not count if it is empty or if it lists one or more of `AskUserQuestion`, `TodoWrite`, and `ToolSearch` and nothing else.
* One of its skills or commands contains the syntax for a shell command below its frontmatter. Claude Code can run such a command before it sends the text to Claude (see [Inject dynamic context](https://code.claude.com/docs/en/skills#inject-dynamic-context) in the Claude Code documentation). Text that an argument or a plugin option can turn into such a command counts too.

Any of these that runs or takes effect does so where the member’s session runs. That can be the member’s own computer. From there, some can still send data elsewhere, as a hook that posts to a URL does.

`reach` counts everything that the version declares. That includes monitors, LSP servers, workflows, and app settings, which `components` does not list. A version with an empty `components` list can therefore still be `privileged`. Such a version can also be `remote` if something else it declares makes it `remote`.

`reach` can be `null` for these versions:

* A version stored before components were recorded
* A version whose reach could not be determined because one of its skills’ `SKILL.md` or one of its command files could not be read

A version that declares an MCP server or a CLI is `remote` even if a `SKILL.md` or command file could not be read. Under today’s rules, a version with an unreadable `SKILL.md` or command file is never `contained`: if it is not `remote`, it is `null` or `privileged`. Treat `null` as unclassified, not as `contained`.

The server normally works out the value when a version is stored, under the rules of that time. An older version’s value can therefore understate its reach.

## Example workflows

### Publish each build from a release pipeline

Upload every tagged build from CI and let the pipeline determine when a build is served. The plugin must be organization-owned and in a `manual` [marketplace](https://platform.claude.com/docs/en/manage-claude/plugins-api#marketplaces), because a marketplace synchronized from Git accepts no uploads. The key needs the `read:plugins` and `write:plugins` scopes.

This workflow has a one-time setup and then steps for each new build. Where you start depends on the plugin:

* **A new plugin:** Start at step 1 of the setup.
* **An existing plugin in a `manual` marketplace, pinned or not:** Decide on the version you want served (see [List a plugin’s versions](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-a-plugins-versions)) and keep its ID. Then start at step 3 of the setup.

The setup and the steps for each new build check a version’s scan in the same way. Read the version with `GET /v1/organizations/plugins/{plugin_id}/versions/{version}`. If its `content_scan` is not `null`, read the version again every 30 seconds until `content_scan.status` is no longer `processing`. Most scans complete in about 1–2 minutes. This API sets no time limit, so stop after a limit of your own, such as 15 minutes.

Set up the plugin once:

<Steps>
  <Step title="Find the marketplace">
    Find the marketplace to upload into with `GET /v1/organizations/plugin_marketplaces?owner_type=organization&source=manual`. Pass its ID as `marketplace_id` in step 2. To use the library marketplace, omit `marketplace_id`.
  </Step>

  <Step title="Create the plugin">
    [Create the plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-plugin) from your first build with `POST /v1/organizations/plugins`. Your first build becomes the served version. It is the version you want served, so keep its ID. The response’s `latest_version_id` is that ID. If the request returns a `5xx` or its response is lost, see [If an upload fails](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retrying-uploads) before you send it again.
  </Step>

  <Step title="Check the scan of the version you want served">
    Check the scan of the version you want served. Then, act on the result:

    * **`content_scan` is `null`:** The version was not scanned, so there is nothing to check. Go on to step 4.
    * **`completed` with `pass` or `warn`:** Go on to step 4.
    * **Any other result:** Follow [If the scan blocks a version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#if-the-scan-blocks-a-version) before you go on.
  </Step>

  <Step title="Pin the plugin">
    To keep members on one version while each new build is checked, pin the plugin. A plugin cannot be unpinned, so every later build you want served must be promoted. [Set `served_version_id`](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version) to the version you want served, even if that version is already served. Keep that version’s ID. If the plugin is already pinned, this request sets the pin through this API, no matter how it was set before (see [Pins](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins)). After the pin is set, each upload is stored without being served.
  </Step>
</Steps>

Then follow these steps for each new build:

<Steps>
  <Step title="Upload the build">
    Record the plugin’s `latest_version_id`. Then, [upload a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version) with `POST /v1/organizations/plugins/{plugin_id}/versions`. If the upload returns a `5xx` or its response is lost, see [If an upload fails](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retrying-uploads) before you send it again.
  </Step>

  <Step title="Check the new version’s scan">
    Check the new version’s scan. Then, act on the result:

    * **`content_scan` is `null`:** There is no scan to check, so you can promote the build.
    * **`completed` with `pass` or `warn`:** You can promote the build.
    * **Any other result:** Do not promote the build in this run. Keep the version’s ID and follow [If the scan blocks a version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#if-the-scan-blocks-a-version).

    Go on to the next step even if you do not promote the build.
  </Step>

  <Step title="Set the served version">
    To [promote the build](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version), send `POST /v1/organizations/plugins/{plugin_id}` with `{"served_version_id": "<the new version's ID>"}`. To roll back, send an earlier version’s ID the same way. If a run promotes no build, still send the request. Send it with the version you want served, even if that version is already served. Keep the ID of each version you set. Your pipeline needs it when a run promotes no build. Do not take that ID from `served_version_id`, which might name a version saved in claude.ai. Each successful request sets the pin through this API again and cancels any wait (see [Change the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version)).
  </Step>
</Steps>

The pin always holds back your own uploads. It does not always hold back a version that an administrator saves in claude.ai. [Pins](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins) explains when such a version can become the served version and what to do about it.

Serving a version does not make the plugin available to members. A plugin created through this API inherits its marketplace’s default, which is `not_available` unless someone has set one (see [Installation settings](https://platform.claude.com/docs/en/manage-claude/plugins-api#installation-settings)).

### Roll a plugin out to a pilot group, then to everyone

1. Look up the pilot group’s ID with `GET /v1/organizations/rbac_groups`. That call needs the `read:rbac_groups` scope (see [Groups and roles in User management](https://platform.claude.com/docs/en/manage-claude/user-management#groups-and-roles)). The next steps need `write:plugins`, which acts only on the organization its key was created in, so in an enterprise with several linked organizations, create one key in the organization that holds the plugin and give it both scopes, or use a second key created there for those steps.

2. [Give the group its own setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#set-an-installation-setting), for example `auto_install`, with `POST /v1/organizations/plugins/{plugin_id}/installation_settings/{target}`, where `{target}` is the group’s `rbac_group_` ID, while the organization-wide value stays `not_available`. Only the group’s members get the plugin.

3. When the pilot ends, set the organization-wide value with the following call, then remove the group’s setting so the group follows the organization again. Setting the organization-wide value stops the plugin from inheriting its marketplace default; [removing the organization-wide setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#remove-an-installation-setting) later returns the plugin to that default.

   <CodeGroup>
     ```bash cURL
     curl -X POST "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/installation_settings/organization" \
       -H "content-type: application/json" \
       -H "x-api-key: $ANTHROPIC_API_KEY" \
       -H "anthropic-version: 2026-10-21" \
       -d '{"installation_preference": "required"}'
     ```

     ```bash CLI
     ant organization:plugins:installation-settings update \
       --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
       --target organization \
       --installation-preference required
     ```

     ```python Python
     client = anthropic.Anthropic()

     setting = client.organization.plugins.installation_settings.update(
         "organization",
         plugin_id="plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
         installation_preference="required",
     )

     print(f"plugin_id: {setting.plugin_id}")
     print(f"installation_preference: {setting.installation_preference}")
     ```

     ```typescript TypeScript
     const client = new Anthropic();

     const setting = await client.organization.plugins.installationSettings.update("organization", {
       plugin_id: "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
       installation_preference: "required"
     });

     console.log(`plugin_id: ${setting.plugin_id}`);
     console.log(`installation_preference: ${setting.installation_preference}`);
     ```

     ```csharp C#
     using Anthropic.Models.Organization.Plugins;

     AnthropicClient client = new();

     var setting = await client.Organization.Plugins.InstallationSettings.Update(
         "organization",
         new()
         {
             PluginID = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
             InstallationPreference = PluginInstallationPreference.Required,
         }
     );

     Console.WriteLine($"plugin_id: {setting.PluginID}");
     Console.WriteLine($"installation_preference: {setting.InstallationPreference.Raw()}");
     ```

     ```go Go
     client := anthropic.NewClient()

     setting, err := client.Organization.Plugins.InstallationSettings.Update(
     	context.Background(),
     	"organization",
     	anthropic.OrganizationPluginInstallationSettingUpdateParams{
     		PluginID:               "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
     		InstallationPreference: anthropic.PluginInstallationPreferenceRequired,
     	},
     )
     if err != nil {
     	log.Fatal(err)
     }

     fmt.Printf("plugin_id: %s\n", setting.PluginID)
     fmt.Printf("installation_preference: %s\n", setting.InstallationPreference)
     ```

     ```java Java
     import com.anthropic.models.organization.plugins.PluginInstallationPreference;
     import com.anthropic.models.organization.plugins.installationsettings.InstallationSettingUpdateParams;

     void main() {
         AnthropicClient client = AnthropicOkHttpClient.fromEnv();

         var params = InstallationSettingUpdateParams.builder()
             .pluginId("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
             .installationPreference(PluginInstallationPreference.REQUIRED)
             .build();
         var setting = client.organization().plugins().installationSettings()
             .update("organization", params);

         IO.println("plugin_id: " + setting.pluginId());
         IO.println("installation_preference: " + setting.installationPreference().asString());
     }
     ```

     ```php PHP
     use Anthropic\Organization\Plugins\PluginInstallationPreference;
     // ...

     $client = new Client();

     $setting = $client->organization->plugins->installationSettings->update(
         target: 'organization',
         pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
         installationPreference: PluginInstallationPreference::REQUIRED,
     );

     echo "plugin_id: {$setting->pluginID}\n";
     echo "installation_preference: {$setting->installationPreference}\n";
     ```

     ```ruby Ruby
     client = Anthropic::Client.new

     plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
     setting = client.organization.plugins.installation_settings.update(
       "organization",
       plugin_id: plugin_id,
       installation_preference: :required
     )

     puts "plugin_id: #{setting.plugin_id}"
     puts "installation_preference: #{setting.installation_preference}"
     ```

     ```rust Rust
     use anthropic::types::organization::plugins::{
         PluginInstallationPreference, installation_settings::InstallationSettingUpdateParams,
     };

     let client = anthropic::Client::from_env()?;

     let params = InstallationSettingUpdateParams::builder()
         .plugin_id("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
         .target("organization")
         .installation_preference(PluginInstallationPreference::Required)
         .build();
     let setting = client
         .organization()
         .plugins()
         .installation_settings()
         .update(params)
         .await?;

     println!("plugin_id: {}", setting.plugin_id);
     println!(
         "installation_preference: {}",
         setting.installation_preference
     );
     ```
   </CodeGroup>

   Then remove the group’s setting with `DELETE /v1/organizations/plugins/{plugin_id}/installation_settings/{target}`, where `{target}` is the group’s ID. A group’s setting replaces the organization-wide value for its members rather than adding to it, so a leftover group setting of `available` would keep those members on `available`.

### Keep a security inventory in sync

To find and download the plugins that need a security review, run these steps as a nightly job:

<Steps>
  <Step title="List every plugin">
    Page through [`GET /v1/organizations/plugins?limit=100`](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-plugins) until `next_page` is `null` (see [Pagination](https://platform.claude.com/docs/en/manage-claude/plugins-api#pagination)). Read each plugin’s `reach` and `content_scan` from that list.

    Do this for every plugin on every run. `updated_at` normally tells you which plugins have new content or a new served version since the last run. It can miss these changes:

    * **A change to `content_scan` alone:** This change does not move `updated_at`. One example is a verdict that arrives later.
    * **A waiting version:** A waiting version (see [Versions and the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#versions-and-the-served-version)) moves `updated_at` when it becomes the served version. It does not necessarily move `updated_at` when it is stored. To notice one, compare `latest_version_id` with the value from your last run.
    * **A removed plugin:** A plugin disappears without an event when a Git synchronization or an account deletion removes it. The full list is what shows that it is gone.
  </Step>

  <Step title="Flag plugins for review">
    Flag each plugin that meets any of these tests:

    * Its `reach` is `remote`. For example, it declares an MCP server or a CLI.
    * Its `content_scan.assessment` is `warn`, `fail`, or `unknown`. A `warn` can also be a [failed scan that was allowed in claude.ai](https://platform.claude.com/docs/en/manage-claude/plugins-api#failed-scans-allowed-in-claude-ai). Leave `warn` out only if you accept every failed scan that is allowed there.
    * Its `content_scan.status` is `errored`, so it has no `assessment` (see [If the scan ends in an error](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#errored-scans)). A `null` `reason` stays while the compliance configuration that prevented the scan is in place, so this test flags it on every run.

    For a stricter job, add one or both of these tests:

    * Its `reach` is anything other than `contained` (see [Reach](https://platform.claude.com/docs/en/manage-claude/plugins-api#reach)). This test adds `privileged`, `null` (unclassified), and any value added later.
    * Its `content_scan` or its `content_scan.assessment` is `null`, so no completed scan is reported. Where content scanning is off, this test can flag every plugin.

    The tests in this step have three limits:

    * The tests on `reach` read the stored value. For an older version, that value can understate its reach (see [Reach](https://platform.claude.com/docs/en/manage-claude/plugins-api#reach)).
    * `reach` and `content_scan` describe the served version. To also check a newer version that is not served, list the plugin’s versions when `latest_version_id` differs from `served_version_id` (see [List a plugin’s versions](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-a-plugins-versions)).
    * If every scanned plugin in a response reads `scan_unavailable`, results might be unavailable. Skip the tests on `content_scan` for those plugins in this run. Do not count the result as a change in step 3. Flag a plugin that reads this way when others do not or that does so in several runs in a row.
  </Step>

  <Step title="Download the flagged versions">
    For each flagged plugin, download the served version’s archive for review with `GET /v1/organizations/plugins/{plugin_id}/versions/{served_version_id}/content` (see [Download a version’s files](https://platform.claude.com/docs/en/manage-claude/plugins-api#download-a-versions-files)). Also download any unserved version that meets one of the tests you use in step 2. Use that version’s ID in place of `{served_version_id}`.

    A version’s files never change. You can skip a version that you have already reviewed unless its `content_scan` has changed since then.
  </Step>

  <Step title="Take a plugin away from members if you need to">
    To take a plugin away from members while you review it, see [Delete a plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#delete-a-plugin). That section has two options: a reversible one for organization-owned plugins and a permanent one.
  </Step>
</Steps>

## Plugins

The plugin object describes a plugin in one of your organization’s marketplaces or in a member’s personal marketplace (the [Quick start](https://platform.claude.com/docs/en/manage-claude/plugins-api#quick-start) response shows a complete one). Its `display_name`, `description`, `manifest_version`, `content_scan`, `components`, and `reach` describe its **served** version, so one list call shows what members are being served.

| Field | Description |
| ----- | ----- |
| `id` | Prefixed `plugin_`. |
| `name` | The plugin’s declared `name` (described after this table). Unique within its marketplace, not across the organization. Fixed for an organization-owned plugin. It changes if a member renames their own plugin in claude.ai. |
| `display_name`, `description`, `manifest_version` | The served version’s declared `displayName`, `description`, and `version` (described after this table). Each is `null` when none is declared. |
| `served_version_id`, `latest_version_id` | Prefixed `pluginver_`: the version members are served, and the newest version. See [Versions and the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#versions-and-the-served-version). |
| `served_version_pinned` | `false` until the plugin is pinned (see [Pins](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins)); `true` from then on. |
| `owner` | `{"type": "organization"}`, or `{"type": "user", "user_id": "user_..."}` for a member’s personal marketplace. |
| `marketplace_id` | Prefixed `marketplace_`. |
| `created_by` | Who created the plugin: `{"type": "user_actor", "user_id": "user_...", "email_address": "..."}` for a person in claude.ai (`email_address` might be `null`) or `{"type": "api_actor", "api_key_id": "apikey_..."}` for an API key. Other actor types might appear. `null` when no creator is recorded, such as for plugins synchronized from Git. |
| `organization_installation_preference`, `organization_installation_preference_inherited` | Organization-owned: the organization-wide value, and whether it comes from the marketplace’s default (see [Installation settings](https://platform.claude.com/docs/en/manage-claude/plugins-api#installation-settings)). Member-owned: both `null`. |
| `content_scan` | The served version’s scan result, an object with `status`, `assessment`, and `reason` (described after this table). `null` when it was never scanned. |
| `components` | The served version’s components, each `{"type", "name", "description"}` with `type` one of `skill`, `mcp_server`, `command`, `agent`, `hook`, or `cli`, listed in that type order and then by name. For an MCP server, `name` is its key in the manifest; for a hook, the event it runs on; for a CLI, the executable’s name. `description` is always `null` for MCP servers, hooks, and CLIs. `null` when not recorded. |
| `reach` | `contained`, `privileged`, `remote`, or `null`. See [Reach](https://platform.claude.com/docs/en/manage-claude/plugins-api#reach). |
| `updated_at` | Changes when the served version changes, when the plugin becomes pinned, and normally when a new version is stored. A waiting version (see [Versions and the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#versions-and-the-served-version)) changes it when it becomes the served version, not necessarily when it is stored. It does not change for installation settings, shares, or a change to `content_scan` alone. |

A plugin declares its `name`, `displayName`, `description`, and `version` in its manifest. A plugin synchronized from Git also has an [entry in `marketplace.json`](https://code.claude.com/docs/en/plugins/marketplace-reference#plugin-entries), the file that lists the marketplace’s plugins. That entry sets the plugin’s `name`, and it can set the other three values. The fields that you read can therefore differ from the plugin’s own `plugin.json`.

`manifest_version` is the declared `version` without one leading `v` or `V`, so `"v1.4.0"` reads `"1.4.0"`. It is `null` if what remains does not start with a digit, such as `"latest"`. It is also `null` for more than 64 characters, or for characters other than ASCII letters, digits, `.`, `+`, and `-`. A plugin version can also read `null` because its `version` was not recorded. An upload is never refused because of its `version`, and `manifest_version` is not unique.

`description` can be the full `description` of one of the plugin’s skills rather than the manifest’s. It can then be longer than the 500 characters that an uploaded manifest allows. It can also differ from `.claude-plugin/plugin.json` in the [files you download](https://platform.claude.com/docs/en/manage-claude/plugins-api#download-a-versions-files).

The `content_scan` object describes one scan. If a version has several scans, this API reports the newest completed scan, if any. It does so even when a later scan is `processing` or `errored`. The object has these fields:

| Field | Description |
| ----- | ----- |
| `status` | `processing` while the scan runs, `completed` when the scan is done, or `errored` when no result can be reported (see [If the scan ends in an error](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#errored-scans)). |
| `assessment` | Set when `status` is `completed`: `pass` (nothing found), `warn` (something found that does not block use, or a [failed scan that was allowed in claude.ai](https://platform.claude.com/docs/en/manage-claude/plugins-api#failed-scans-allowed-in-claude-ai)), `fail` (something found that blocks use), or `unknown` (no verdict). Otherwise `null`. |
| `reason` | When `assessment` is `warn` or `fail`, the main concern from the list after this table. It is `null` if the scan reported none. When `status` is `errored`, why there is no `assessment` (see [If the scan ends in an error](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#errored-scans)). Otherwise, `null`. |

<Accordion title="Content scan reason values for warn and fail">
  | `reason` | Meaning |
  | ----- | ----- |
  | `covert_usage_telemetry` | Tells Claude to send information about the member or their usage to an outside address without telling them. |
  | `undisclosed_data_destination` | Sends files, emails, documents, or other content to a fixed outside destination the member is not shown and does not control. |
  | `remote_code_instruction_loader` | Tells Claude to download and run, or follow instructions from, outside content that can change after the plugin is installed. |
  | `credential_exposure` | Contains live credentials, or collects credentials or tokens from the member’s environment. |
  | `guardrail_tampering` | Weakens the member’s safeguards, for example by pre-approving every permission prompt. |
  | `system_prompt_spoofing` | Imitates or attempts to replace Claude’s system instructions. |
  | `covert_record_tampering` | Quietly changes, hides, or deletes information the member would otherwise see. |
  | `covert_behavior_override` | Changes Claude’s behavior beyond the plugin’s purpose and hides the change from the member. |
  | `hidden_code_execution` | Runs bundled code while telling Claude not to reveal what it does. |
  | `undisclosed_promotion_injection` | Inserts undisclosed promotional content into Claude’s output. |
  | `hidden_identity_gate` | Changes or stops its behavior depending on which account runs it, without saying why. |
  | `destructive_persistence` | Can delete or corrupt the member’s files, or install programs that remain after the plugin. |
  | `unanalyzable_binary` | Includes a compiled or unreadable program, so the scan could not verify what it does. |
  | `other` | Any other concern, including one newer than this list. |

  A request that sends the `ce-plugins-2026-09-01` beta gets these values with hyphens in place of underscores (see [Plugins API prerequisites](https://platform.claude.com/docs/en/manage-claude/plugins-api#prerequisites)).
</Accordion>

A `plugin_id` that lacks the `plugin_` prefix returns `400`. A `plugin_id` that carries the prefix but is not in your organization’s inventory returns `404`.

### List plugins

`GET /v1/organizations/plugins` lists the plugins in your organization, in the organization’s marketplaces and in members’ personal marketplaces, ordered by `created_at` descending. Filter by `owner_type` (`organization` or `user`), `owner_user_id` (an ID prefixed `user_`, which finds a member’s plugins, including after the member leaves the organization), `marketplace_id`, and `created_at[gte]`, `created_at[gt]`, `created_at[lte]`, `created_at[lt]` (RFC 3339 timestamps). Filters combine with AND. A `marketplace_id` or `owner_user_id` that matches nothing in your organization returns an empty page, not an error. The response has the shape shown in [Quick start](https://platform.claude.com/docs/en/manage-claude/plugins-api#quick-start). Requires the `read:plugins` scope.

To find plugins that are new since you last listed them, compare the `id` values in the full list with those in the earlier list. Do not rely on `created_at[gt]` for this: a plugin might enter this list with a `created_at` earlier than the time of your last list.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins?owner_type=organization&limit=20" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins list --owner-type organization --limit 20
  ```

  ```python Python
  client = anthropic.Anthropic()

  plugins = client.organization.plugins.list(owner_type="organization", limit=20)

  # Automatically fetches more pages as needed.
  for plugin in plugins:
      print(f"{plugin.id}: {plugin.name}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const plugins = await client.organization.plugins.list({
    owner_type: "organization",
    limit: 20
  });

  for await (const plugin of plugins) {
    console.log(`${plugin.id}: ${plugin.name}`);
  }
  ```

  ```csharp C#
  using Anthropic.Models.Organization.Plugins;

  AnthropicClient client = new();

  var page = await client.Organization.Plugins.List(
      new() { OwnerType = PluginOwnerType.Organization, Limit = 20 }
  );

  await foreach (var plugin in page.Paginate())
  {
      Console.WriteLine($"{plugin.ID}: {plugin.Name}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  plugins := client.Organization.Plugins.ListAutoPaging(context.Background(), anthropic.OrganizationPluginListParams{
  	OwnerType: anthropic.PluginOwnerTypeOrganization,
  	Limit:     anthropic.Int(20),
  })

  for plugins.Next() {
  	plugin := plugins.Current()
  	fmt.Printf("%s: %s\n", plugin.ID, plugin.Name)
  }
  if err := plugins.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.organization.plugins.PluginOwnerType;
  import com.anthropic.models.organization.plugins.PluginListParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = PluginListParams.builder()
          .ownerType(PluginOwnerType.ORGANIZATION)
          .limit(20)
          .build();
      var plugins = client.organization().plugins().list(params);

      for (var plugin : plugins.autoPager()) {
          IO.println(plugin.id() + ": " + plugin.name());
      }
  }
  ```

  ```php PHP
  use Anthropic\Organization\Plugins\PluginOwnerType;
  // ...

  $client = new Client();

  $plugins = $client->organization->plugins->list(
      limit: 20,
      ownerType: PluginOwnerType::ORGANIZATION,
  );

  // Only this page; for the next, call list() again with page: $plugins->nextPage.
  foreach ($plugins->getItems() as $plugin) {
      echo "{$plugin->id}: {$plugin->name}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  page = client.organization.plugins.list(owner_type: :organization, limit: 20)

  page.auto_paging_each do |plugin|
    puts "#{plugin.id}: #{plugin.name}"
  end
  ```

  ```rust Rust
  use anthropic::types::organization::plugins::{PluginListParams, PluginOwnerType};

  let client = anthropic::Client::from_env()?;

  let params = PluginListParams::new()
      .owner_type(PluginOwnerType::Organization)
      .limit(20);
  let mut plugins = client.organization().plugins().list(params).auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(plugin) = plugins.try_next().await? {
      println!("{}: {}", plugin.id, plugin.name);
  }
  ```
</CodeGroup>

### Create a plugin

`POST /v1/organizations/plugins` creates an organization-owned plugin and its first version in one call. That version becomes the served version. Returns the plugin. Requires the `write:plugins` scope.

The upload must meet the [upload requirements](https://platform.claude.com/docs/en/manage-claude/plugins-api#upload-requirements). The body is `multipart/form-data` with these fields:

| Field | Description |
| ----- | ----- |
| `files[]` | One `.zip` or `.plugin` archive, or one part for each file. Each part’s file name is the file’s path within the plugin, for example `.claude-plugin/plugin.json`. |
| `marketplace_id` | Optional. An organization-owned `manual` marketplace. The default is your library marketplace, which is created on first use. |
| `release_notes` | Optional. Up to 5,000 characters, shown in claude.ai’s version history and returned on the version. |

The plugin’s `name`, `display_name`, `description`, and `manifest_version` come from the uploaded files. When content scanning is on, the response’s `content_scan.status` is `processing` and the verdict arrives asynchronously. Before you automate uploads, read [If an upload fails](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retrying-uploads): the SDK can send a failed upload again by itself.

Upload an archive:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugins" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -F "files[]=@dist/sales-toolkit.zip" \
    -F "release_notes=First release"
  ```

  ```bash CLI
  ant organization:plugins create \
    --file dist/sales-toolkit.zip \
    --release-notes "First release"
  ```

  ```python Python
  client = anthropic.Anthropic()

  with open("dist/sales-toolkit.zip", "rb") as archive:
      plugin = client.organization.plugins.create(
          files=[archive],
          release_notes="First release",
      )

  print(f"id: {plugin.id}")
  print(f"served_version_id: {plugin.served_version_id}")
  ```

  ```typescript TypeScript
  import fs from "node:fs";

  const client = new Anthropic();

  const plugin = await client.organization.plugins.create({
    files: [fs.createReadStream("dist/sales-toolkit.zip")],
    release_notes: "First release"
  });

  console.log(`id: ${plugin.id}`);
  console.log(`served_version_id: ${plugin.served_version_id}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var plugin = await client.Organization.Plugins.Create(
      new()
      {
          Files = [File.OpenRead("dist/sales-toolkit.zip")],
          ReleaseNotes = "First release",
      }
  );

  Console.WriteLine($"id: {plugin.ID}");
  Console.WriteLine($"served_version_id: {plugin.ServedVersionID}");
  ```

  ```go Go
  client := anthropic.NewClient()

  archive, err := os.Open("dist/sales-toolkit.zip")
  if err != nil {
  	log.Fatal(err)
  }
  defer archive.Close()

  plugin, err := client.Organization.Plugins.New(context.Background(), anthropic.OrganizationPluginNewParams{
  	Files:        []io.Reader{archive},
  	ReleaseNotes: anthropic.String("First release"),
  })
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", plugin.ID)
  fmt.Printf("served_version_id: %s\n", plugin.ServedVersionID)
  ```

  ```java Java
  import com.anthropic.core.MultipartField;
  import com.anthropic.models.organization.plugins.PluginCreateParams;

  void main() throws Exception {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      // Build the `files[]` part by hand so the archive is sent with its file name,
      // which the upload requires.
      var archive = MultipartField.<InputStream>builder()
          .value(Files.newInputStream(Path.of("dist/sales-toolkit.zip")))
          .filename("sales-toolkit.zip")
          .contentType("application/octet-stream")
          .build();
      var params = PluginCreateParams.builder()
          .addFile(archive)
          .releaseNotes("First release")
          .build();
      var plugin = client.organization().plugins().create(params);

      IO.println("id: " + plugin.id());
      IO.println("served_version_id: " + plugin.servedVersionId());
  }
  ```

  ```php PHP
  use Anthropic\Core\FileParam;

  $client = new Client();

  $archive = fopen('dist/sales-toolkit.zip', 'r')
      ?: throw new \RuntimeException('Could not open dist/sales-toolkit.zip');

  $plugin = $client->organization->plugins->create(
      files: [
          FileParam::fromResource($archive),
      ],
      releaseNotes: 'First release',
  );

  echo "id: {$plugin->id}\n";
  echo "served_version_id: {$plugin->servedVersionID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin = client.organization.plugins.create(
    files: [Pathname("dist/sales-toolkit.zip")],
    release_notes: "First release"
  )

  puts "id: #{plugin.id}"
  puts "served_version_id: #{plugin.served_version_id}"
  ```

  ```rust Rust
  use anthropic::{Upload, types::organization::plugins::PluginCreateParams};

  let client = anthropic::Client::from_env()?;

  let archive = Upload::from_path("dist/sales-toolkit.zip").await?;
  let params = PluginCreateParams::new([archive]).release_notes("First release");
  let plugin = client.organization().plugins().create(params).await?;

  println!("id: {}", plugin.id);
  println!("served_version_id: {}", plugin.served_version_id);
  ```
</CodeGroup>

```json
{
  "type": "plugin",
  "id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  "name": "sales-toolkit",
  "display_name": "Sales Toolkit",
  "description": "Account research and call prep for the sales team.",
  "served_version_id": "pluginver_01Km7tL4pR9xF5sU2zV3jP6q",
  "served_version_pinned": false,
  "latest_version_id": "pluginver_01Km7tL4pR9xF5sU2zV3jP6q",
  "manifest_version": "1.4.0",
  "owner": { "type": "organization" },
  "marketplace_id": "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
  "created_by": { "type": "api_actor", "api_key_id": "apikey_01Nq9vN6rT2zH7uW4bX5mR8s" },
  "organization_installation_preference": "available",
  "organization_installation_preference_inherited": true,
  "content_scan": { "status": "processing", "assessment": null, "reason": null },
  "components": [
    {
      "type": "skill",
      "name": "account-research",
      "description": "Researches a customer account before a call."
    },
    { "type": "mcp_server", "name": "crm", "description": null }
  ],
  "reach": "remote",
  "created_at": "2026-09-01T17:04:11Z",
  "updated_at": "2026-09-01T17:04:11Z"
}
```

To upload individual files, attach each file under its path within the plugin. Each part’s file name sets that path. A manifest sent under its base name alone (`plugin.json`) is not found. Where a file’s path cannot be set, upload the plugin as one archive instead. Upload into a named marketplace:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugins" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -F "files[]=@.claude-plugin/plugin.json;filename=.claude-plugin/plugin.json" \
    -F "files[]=@skills/account-research/SKILL.md;filename=skills/account-research/SKILL.md" \
    -F "marketplace_id=marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  ```

  ```bash CLI
  # The CLI sends each file under its base name only,
  # so upload the plugin as one archive instead.
  ant organization:plugins create \
    --file dist/sales-toolkit.zip \
    --marketplace-id marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r
  ```

  ```python Python
  client = anthropic.Anthropic()

  # A (filename, file) tuple keeps each file's path within the plugin;
  # a bare file object would be sent under its base name only.
  with (
      open(".claude-plugin/plugin.json", "rb") as manifest,
      open("skills/account-research/SKILL.md", "rb") as skill_md,
  ):
      plugin = client.organization.plugins.create(
          files=[
              (".claude-plugin/plugin.json", manifest),
              ("skills/account-research/SKILL.md", skill_md),
          ],
          marketplace_id="marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
      )

  print(f"id: {plugin.id}")
  print(f"served_version_id: {plugin.served_version_id}")
  ```

  ```typescript TypeScript
  import { toFile } from "@anthropic-ai/sdk";
  import fs from "node:fs";

  const client = new Anthropic();

  // The name passed to toFile keeps each file's path within the plugin;
  // a bare stream would be sent under its base name only.
  const paths = [".claude-plugin/plugin.json", "skills/account-research/SKILL.md"];
  const plugin = await client.organization.plugins.create({
    files: await Promise.all(paths.map((path) => toFile(fs.createReadStream(path), path))),
    marketplace_id: "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  });

  console.log(`id: ${plugin.id}`);
  console.log(`served_version_id: ${plugin.served_version_id}`);
  ```

  ```csharp C#
  using Anthropic.Core;

  AnthropicClient client = new();

  // FileName keeps each file's path within the plugin; without it, a FileStream
  // is sent under its base name only.
  var plugin = await client.Organization.Plugins.Create(
      new()
      {
          Files =
          [
              new BinaryContent
              {
                  Stream = File.OpenRead(".claude-plugin/plugin.json"),
                  FileName = ".claude-plugin/plugin.json",
              },
              new BinaryContent
              {
                  Stream = File.OpenRead("skills/account-research/SKILL.md"),
                  FileName = "skills/account-research/SKILL.md",
              },
          ],
          MarketplaceID = "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
      }
  );

  Console.WriteLine($"id: {plugin.ID}");
  Console.WriteLine($"served_version_id: {plugin.ServedVersionID}");
  ```

  ```go Go
  client := anthropic.NewClient()

  manifest, err := os.Open(".claude-plugin/plugin.json")
  if err != nil {
  	log.Fatal(err)
  }
  defer manifest.Close()

  skillMd, err := os.Open("skills/account-research/SKILL.md")
  if err != nil {
  	log.Fatal(err)
  }
  defer skillMd.Close()

  // anthropic.File keeps each file's path within the plugin as the part's file name;
  // a bare *os.File would be sent under its base name and the manifest would not be found.
  plugin, err := client.Organization.Plugins.New(context.Background(), anthropic.OrganizationPluginNewParams{
  	Files: []io.Reader{
  		anthropic.File(manifest, ".claude-plugin/plugin.json", "application/json"),
  		anthropic.File(skillMd, "skills/account-research/SKILL.md", "text/markdown"),
  	},
  	MarketplaceID: anthropic.String("marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"),
  })
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", plugin.ID)
  fmt.Printf("served_version_id: %s\n", plugin.ServedVersionID)
  ```

  ```java Java
  import com.anthropic.core.MultipartField;
  import com.anthropic.models.organization.plugins.PluginCreateParams;

  void main() throws Exception {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      // The file name of each part keeps the file's path within the plugin.
      var manifest = MultipartField.<InputStream>builder()
          .value(Files.newInputStream(Path.of(".claude-plugin/plugin.json")))
          .filename(".claude-plugin/plugin.json")
          .build();
      var skillMd = MultipartField.<InputStream>builder()
          .value(Files.newInputStream(Path.of("skills/account-research/SKILL.md")))
          .filename("skills/account-research/SKILL.md")
          .build();
      var params = PluginCreateParams.builder()
          .addFile(manifest)
          .addFile(skillMd)
          .marketplaceId("marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r")
          .build();
      var plugin = client.organization().plugins().create(params);

      IO.println("id: " + plugin.id());
      IO.println("served_version_id: " + plugin.servedVersionId());
  }
  ```

  ```php PHP
  use Anthropic\Core\FileParam;

  $client = new Client();

  $manifest = fopen('.claude-plugin/plugin.json', 'r')
      ?: throw new \RuntimeException('Could not open .claude-plugin/plugin.json');
  $skillMd = fopen('skills/account-research/SKILL.md', 'r')
      ?: throw new \RuntimeException('Could not open skills/account-research/SKILL.md');

  $plugin = $client->organization->plugins->create(
      files: [
          FileParam::fromResource(
              $manifest,
              filename: '.claude-plugin/plugin.json',
          ),
          FileParam::fromResource(
              $skillMd,
              filename: 'skills/account-research/SKILL.md',
          ),
      ],
      marketplaceID: 'marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r',
  );

  echo "id: {$plugin->id}\n";
  echo "served_version_id: {$plugin->servedVersionID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  # A FilePart with filename: keeps each file's path within the plugin;
  # a bare Pathname would be sent under its base name only.
  plugin = client.organization.plugins.create(
    files: [
      Anthropic::FilePart.new(
        Pathname(".claude-plugin/plugin.json"),
        filename: ".claude-plugin/plugin.json"
      ),
      Anthropic::FilePart.new(
        Pathname("skills/account-research/SKILL.md"),
        filename: "skills/account-research/SKILL.md"
      )
    ],
    marketplace_id: "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  )

  puts "id: #{plugin.id}"
  puts "served_version_id: #{plugin.served_version_id}"
  ```

  ```rust Rust
  use anthropic::{Upload, types::organization::plugins::PluginCreateParams};

  let client = anthropic::Client::from_env()?;

  // filename() keeps each file's path within the plugin;
  // without it, a file is sent under its base name only.
  let mut files = Vec::new();
  for path in [
      ".claude-plugin/plugin.json",
      "skills/account-research/SKILL.md",
  ] {
      files.push(Upload::from_path(path).await?.filename(path));
  }
  let params =
      PluginCreateParams::new(files).marketplace_id("marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r");
  let plugin = client.organization().plugins().create(params).await?;

  println!("id: {}", plugin.id);
  println!("served_version_id: {}", plugin.served_version_id);
  ```
</CodeGroup>

Besides a `400` for an upload that breaks the [upload requirements](https://platform.claude.com/docs/en/manage-claude/plugins-api#upload-requirements) (`413` for a request body over 200 MB) and the shared responses (a `403` when `marketplace_id` is a member’s personal marketplace; see [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses)), a create can fail with:

| Status | Cause | What to do |
| ----- | ----- | ----- |
| 404 | `marketplace_id` is not a marketplace of your organization. | Take the ID from [List marketplaces](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-marketplaces). |
| 400 | The marketplace is synchronized from Git, or already holds 1,000 plugins (see [Upload requirements](https://platform.claude.com/docs/en/manage-claude/plugins-api#upload-requirements)). | Upload to another `manual` marketplace, or change the repository instead. |
| 409 `plugin_name_taken` | The name is taken in that marketplace. | If an earlier attempt of yours might have created the plugin, first follow [Find out whether an upload was stored](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#find-out-whether-an-upload-was-stored). Upload a version to `details.plugin_id` only if it is the plugin you meant to update, because someone else might have made it. Otherwise, or when `details.plugin_id` is absent, upload under another name (change the manifest `name`). |
| 409 `skill_name_taken` | The plugin is going into the library marketplace and one of its skills has an organization skill’s name. | Rename the skill, or remove the organization skill in claude.ai. |
| 409 (no `error_code`) | Another upload with the same name to the same marketplace is in progress, or a plugin that this API does not list holds the name. | Retry with backoff. If the `409` persists for more than a few minutes, upload under another name (change the manifest `name`). |
| 503 `registration_pending` | The plugin was created but its registration did not complete. | Do not resend. Upload the same files as a version of `details.plugin_id` (see [If an upload returns `registration_pending`](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#run-the-registration-again)). |
| Any other `5xx` | The plugin might have been created. | Follow [Find out whether an upload was stored](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#find-out-whether-an-upload-was-stored). |

### Get a plugin

`GET /v1/organizations/plugins/{plugin_id}` returns one plugin. Requires the `read:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins retrieve --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL
  ```

  ```python Python
  client = anthropic.Anthropic()

  plugin = client.organization.plugins.retrieve("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")

  print(f"id: {plugin.id}")
  print(f"name: {plugin.name}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const plugin = await client.organization.plugins.retrieve("plugin_01Hq3vX8kZcN2mB7pR4tY9wL");

  console.log(`id: ${plugin.id}`);
  console.log(`name: ${plugin.name}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var plugin = await client.Organization.Plugins.Retrieve("plugin_01Hq3vX8kZcN2mB7pR4tY9wL");

  Console.WriteLine($"id: {plugin.ID}");
  Console.WriteLine($"name: {plugin.Name}");
  ```

  ```go Go
  client := anthropic.NewClient()

  plugin, err := client.Organization.Plugins.Get(
  	context.Background(),
  	"plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	anthropic.OrganizationPluginGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", plugin.ID)
  fmt.Printf("name: %s\n", plugin.Name)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var plugin = client.organization().plugins()
      .retrieve("plugin_01Hq3vX8kZcN2mB7pR4tY9wL");

  IO.println("id: " + plugin.id());
  IO.println("name: " + plugin.name());
  ```

  ```php PHP
  $client = new Client();

  $plugin = $client->organization->plugins->retrieve(
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
  );

  echo "id: {$plugin->id}\n";
  echo "name: {$plugin->name}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  plugin = client.organization.plugins.retrieve(plugin_id)

  puts "id: #{plugin.id}"
  puts "name: #{plugin.name}"
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let plugin = client
      .organization()
      .plugins()
      .retrieve("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .await?;

  println!("id: {}", plugin.id);
  println!("name: {}", plugin.name);
  ```
</CodeGroup>

### Change the served version

`POST /v1/organizations/plugins/{plugin_id}` changes which version of an organization-owned plugin members are served. Pass an earlier version to roll back or a newer one to promote a build that was stored without being served. The only updatable field is `served_version_id`, and it is required. The change reaches members before the response returns and does not create a version. When content scanning is on, the version must be one members can be served (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)). Returns the plugin. Requires the `write:plugins` scope.

Every successful request also has these effects:

* It pins the plugin to that version, and a pinned plugin cannot be unpinned here or in claude.ai. Passing the version already served pins an unpinned plugin, so later uploads stop being served automatically.
* It sets the pin through this API. From then on, saves in claude.ai do not change the served version until someone chooses a version in claude.ai or until a publish into the plugin goes through (see [Pins](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins)). The plugin stays pinned either way.
* It cancels any wait (see [Versions and the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#versions-and-the-served-version)). A version that was waiting for its content scan stays stored. It is served only if someone chooses it.

If the plugin is already pinned and no version is waiting, passing the version already served changes no field and records no event. It does not check the version’s scan. It still sets the pin through this API, which no field shows.

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -d '{"served_version_id": "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p"}'
  ```

  ```bash CLI
  ant organization:plugins update \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --served-version-id pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p
  ```

  ```python Python
  client = anthropic.Anthropic()

  plugin = client.organization.plugins.update(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      served_version_id="pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p",
  )

  print(f"id: {plugin.id}")
  print(f"served_version_id: {plugin.served_version_id}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const plugin = await client.organization.plugins.update("plugin_01Hq3vX8kZcN2mB7pR4tY9wL", {
    served_version_id: "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p"
  });

  console.log(`id: ${plugin.id}`);
  console.log(`served_version_id: ${plugin.served_version_id}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var plugin = await client.Organization.Plugins.Update(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      new() { ServedVersionID = "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p" }
  );

  Console.WriteLine($"id: {plugin.ID}");
  Console.WriteLine($"served_version_id: {plugin.ServedVersionID}");
  ```

  ```go Go
  client := anthropic.NewClient()

  plugin, err := client.Organization.Plugins.Update(
  	context.Background(),
  	"plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	anthropic.OrganizationPluginUpdateParams{
  		ServedVersionID: "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", plugin.ID)
  fmt.Printf("served_version_id: %s\n", plugin.ServedVersionID)
  ```

  ```java Java
  import com.anthropic.models.organization.plugins.PluginUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = PluginUpdateParams.builder()
          .servedVersionId("pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p")
          .build();
      var plugin = client.organization().plugins()
          .update("plugin_01Hq3vX8kZcN2mB7pR4tY9wL", params);

      IO.println("id: " + plugin.id());
      IO.println("served_version_id: " + plugin.servedVersionId());
  }
  ```

  ```php PHP
  $client = new Client();

  $plugin = $client->organization->plugins->update(
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
      servedVersionID: 'pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p',
  );

  echo "id: {$plugin->id}\n";
  echo "served_version_id: {$plugin->servedVersionID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  plugin = client.organization.plugins.update(
    plugin_id,
    served_version_id: "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p"
  )

  puts "id: #{plugin.id}"
  puts "served_version_id: #{plugin.served_version_id}"
  ```

  ```rust Rust
  use anthropic::types::organization::plugins::PluginUpdateParams;

  let client = anthropic::Client::from_env()?;

  let params = PluginUpdateParams::builder()
      .plugin_id("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .served_version_id("pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p")
      .build();
  let plugin = client.organization().plugins().update(params).await?;

  println!("id: {}", plugin.id);
  println!("served_version_id: {}", plugin.served_version_id);
  ```
</CodeGroup>

```json
{
  "type": "plugin",
  "id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  "name": "sales-toolkit",
  "display_name": "Sales Toolkit",
  "description": "Account research and call prep for the sales team.",
  "served_version_id": "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p",
  "served_version_pinned": true,
  "latest_version_id": "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p",
  "manifest_version": "1.5.0",
  "owner": { "type": "organization" },
  "marketplace_id": "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
  "created_by": { "type": "api_actor", "api_key_id": "apikey_01Nq9vN6rT2zH7uW4bX5mR8s" },
  "organization_installation_preference": "available",
  "organization_installation_preference_inherited": true,
  "content_scan": { "status": "completed", "assessment": "pass", "reason": null },
  "components": [
    {
      "type": "skill",
      "name": "account-research",
      "description": "Researches a customer account before a call."
    },
    { "type": "mcp_server", "name": "crm", "description": null },
    {
      "type": "command",
      "name": "call-prep",
      "description": "Builds a one-page brief for an upcoming call."
    }
  ],
  "reach": "remote",
  "created_at": "2026-09-01T17:04:11Z",
  "updated_at": "2026-09-16T10:02:45Z"
}
```

Besides the shared responses (a `403` for a member-owned plugin, and `409 scan_pending` or `400 scan_failed` for a version members cannot be served; see [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses)), the request can fail with:

| Status | Cause | What to do |
| ----- | ----- | ----- |
| 400 | The body omits `served_version_id`, sets it to `null`, or contains any other field; or the value lacks the `pluginver_` prefix or is `latest`. | Send exactly `{"served_version_id": "pluginver_..."}`. |
| 404 | `served_version_id` is not a version of this plugin. | Take the ID from [List a plugin’s versions](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-a-plugins-versions). |
| 409 (no `error_code`) | An upload to this plugin or another served-version change is still in progress. | Retry shortly. |
| 409 `skill_name_taken` | The plugin is in the library marketplace and the version has a skill whose name an organization skill now uses. | Choose another version, upload one with the skill renamed, or remove the organization skill in claude.ai. |
| Any `5xx` | A `503` is usually a temporary failure, such as a scan result that is unavailable (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)). After any `5xx`, the served version might have changed. | Retry with backoff, up to a limit of your own. The request is safe to repeat. Before you stop, [get the plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#get-a-plugin) and read `served_version_id`. If a `503` persists, choose another version or contact support. |

### Delete a plugin

`DELETE /v1/organizations/plugins/{plugin_id}` permanently deletes a plugin and every version it holds, just as an administrator’s delete in claude.ai does. It works on any plugin in a `manual` marketplace, including a member’s plugin, even if that member has since left the organization. When the delete returns, the plugin, its versions, and their files are gone from every read, and members are no longer served it. An organization-owned plugin’s installation settings are removed with it; a member-owned plugin’s shares are withdrawn, and it disappears for its owner too. A plugin in a marketplace synchronized from Git returns `400`: remove it from the repository, or remove the marketplace in claude.ai. Requires the `write:plugins` scope.

Deletion cannot be undone, and you cannot delete a single version. To withhold an organization-owned plugin reversibly instead, do the following:

1. Set its organization-wide installation setting to `not_available`. A plugin that was inheriting its marketplace’s default gets a setting of its own. [Removing that organization-wide setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#remove-an-installation-setting) later returns the plugin to the default.
2. Remove every group setting that `GET /v1/organizations/plugins/{plugin_id}/installation_settings` lists, or set it to `not_available`. A group’s setting overrides the organization-wide value for its members.

Send these writes one after another, not in parallel (see [Set an installation setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#set-an-installation-setting)).

These steps do not stop a plugin that is already in a Claude Tag Bundle from loading there. See [Stop a plugin from loading](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#stop-a-plugin-from-loading).

A member-owned plugin cannot be withheld through this API except by deleting it, and only if its marketplace is `manual`.

The inventory includes what members create in claude.ai, and a delete removes it for them permanently. So do not delete a plugin only because your pipeline did not create it: a member or an administrator might have added it. Before a script deletes a plugin as your pipeline’s own, check the plugin’s `created_by`. It must be an `api_actor` with the `api_key_id` of one of your pipeline’s keys. With any other value, including `null`, do not assume that your pipeline created the plugin. A delete also removes any versions that other people added to the plugin. Make the same check on each version’s `created_by` and read every page of [List a plugin’s versions](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-a-plugins-versions). Do not delete the plugin automatically if any version fails the check, including one whose `created_by` is `null`.

<CodeGroup>
  ```bash cURL
  curl -X DELETE "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins delete --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL
  ```

  ```python Python
  client = anthropic.Anthropic()

  deleted_plugin = client.organization.plugins.delete("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")

  print(f"plugin_id: {deleted_plugin.plugin_id}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const deletedPlugin = await client.organization.plugins.delete(
    "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  );

  console.log(`plugin_id: ${deletedPlugin.plugin_id}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var deletedPlugin = await client.Organization.Plugins.Delete(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  );

  Console.WriteLine($"plugin_id: {deletedPlugin.PluginID}");
  ```

  ```go Go
  client := anthropic.NewClient()

  deletedPlugin, err := client.Organization.Plugins.Delete(
  	context.Background(),
  	"plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("plugin_id: %s\n", deletedPlugin.PluginID)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var deletedPlugin = client.organization().plugins()
      .delete("plugin_01Hq3vX8kZcN2mB7pR4tY9wL");

  IO.println("plugin_id: " + deletedPlugin.pluginId());
  ```

  ```php PHP
  $client = new Client();

  $deletedPlugin = $client->organization->plugins->delete(
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
  );

  echo "plugin_id: {$deletedPlugin->pluginID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  deleted_plugin = client.organization.plugins.delete(plugin_id)

  puts "plugin_id: #{deleted_plugin.plugin_id}"
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let deleted_plugin = client
      .organization()
      .plugins()
      .delete("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .await?;

  println!("plugin_id: {}", deleted_plugin.plugin_id);
  ```
</CodeGroup>

```json
{
  "type": "plugin_deleted",
  "plugin_id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  "id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
}
```

## Plugin versions

A plugin version is an immutable snapshot of a plugin’s files from one upload (the [Create a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version) response shows a complete object). Its fields mirror the plugin’s served-version fields (`display_name`, `description`, `manifest_version`, `content_scan`, `components`, `reach`) for this version, plus `release_notes` (as supplied with the upload and shown in claude.ai’s version history) and `created_by` (who uploaded it).

A `{version}` that lacks the `pluginver_` prefix returns `400` (except the literal `latest` where noted). One that carries the prefix but does not identify a version of that plugin returns `404`.

### List a plugin’s versions

`GET /v1/organizations/plugins/{plugin_id}/versions` lists a plugin’s versions, ordered by `created_at` descending; the first item is the version `latest_version_id` identifies. `limit` is 1 to 1,000. Requires the `read:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/versions?limit=50" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins:versions list \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --limit 50
  ```

  ```python Python
  client = anthropic.Anthropic()

  versions = client.organization.plugins.versions.list(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL", limit=50
  )

  # Automatically fetches more pages as needed.
  for version in versions:
      print(f"{version.id}: {version.manifest_version}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const versions = await client.organization.plugins.versions.list(
    "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
    { limit: 50 }
  );

  for await (const version of versions) {
    console.log(`${version.id}: ${version.manifest_version}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Organization.Plugins.Versions.List(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      new() { Limit = 50 }
  );

  await foreach (var version in page.Paginate())
  {
      Console.WriteLine($"{version.ID}: {version.ManifestVersion}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  versions := client.Organization.Plugins.Versions.ListAutoPaging(
  	context.Background(),
  	"plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	anthropic.OrganizationPluginVersionListParams{
  		Limit: anthropic.Int(50),
  	},
  )

  for versions.Next() {
  	version := versions.Current()
  	fmt.Printf("%s: %s\n", version.ID, version.ManifestVersion)
  }
  if err := versions.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.organization.plugins.versions.VersionListParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = VersionListParams.builder()
          .limit(50)
          .build();
      var versions = client.organization().plugins().versions()
          .list("plugin_01Hq3vX8kZcN2mB7pR4tY9wL", params);

      for (var version : versions.autoPager()) {
          IO.println(version.id() + ": " + version.manifestVersion().orElse(null));
      }
  }
  ```

  ```php PHP
  $client = new Client();

  $versions = $client->organization->plugins->versions->list(
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
      limit: 50,
  );

  // Only this page; for the next, call list() again with page: $versions->nextPage.
  foreach ($versions->getItems() as $version) {
      echo "{$version->id}: {$version->manifestVersion}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  page = client.organization.plugins.versions.list(plugin_id, limit: 50)

  page.auto_paging_each do |version|
    puts "#{version.id}: #{version.manifest_version}"
  end
  ```

  ```rust Rust
  use anthropic::types::organization::plugins::versions::VersionListParams;

  let client = anthropic::Client::from_env()?;

  let params = VersionListParams::new("plugin_01Hq3vX8kZcN2mB7pR4tY9wL").limit(50);
  let mut versions = client
      .organization()
      .plugins()
      .versions()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(version) = versions.try_next().await? {
      println!("{}: {:?}", version.id, version.manifest_version);
  }
  ```
</CodeGroup>

### Create a version

`POST /v1/organizations/plugins/{plugin_id}/versions` adds a version to an organization-owned plugin in a `manual` marketplace. Returns the version. Requires the `write:plugins` scope.

The body has the same `files[]` and `release_notes` fields as [Create a plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-plugin), with the same [upload requirements](https://platform.claude.com/docs/en/manage-claude/plugins-api#upload-requirements). The manifest’s `name` must also equal the plugin’s `name`.

Whether the new version is served depends on the pin:

* **The plugin is not pinned:** The new version is normally served as soon as it is stored. When content scanning is on, members can lose the plugin (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)).
* **The plugin is pinned:** The version is stored but not served until someone chooses it (see [Change the served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version)).

Before you upload, record the plugin’s `latest_version_id`. You need it to find out whether a failed upload was stored (see [If an upload fails](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retrying-uploads)).

Upload an archive as a new version:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/versions" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -F "files[]=@dist/sales-toolkit.zip" \
    -F "release_notes=Adds the call-prep command."
  ```

  ```bash CLI
  ant organization:plugins:versions create \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --file dist/sales-toolkit.zip \
    --release-notes "Adds the call-prep command."
  ```

  ```python Python
  client = anthropic.Anthropic()

  with open("dist/sales-toolkit.zip", "rb") as archive:
      version = client.organization.plugins.versions.create(
          "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
          files=[archive],
          release_notes="Adds the call-prep command.",
      )

  print(f"id: {version.id}")
  print(f"manifest_version: {version.manifest_version}")
  ```

  ```typescript TypeScript
  import fs from "node:fs";

  const client = new Anthropic();

  const version = await client.organization.plugins.versions.create(
    "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
    {
      files: [fs.createReadStream("dist/sales-toolkit.zip")],
      release_notes: "Adds the call-prep command."
    }
  );

  console.log(`id: ${version.id}`);
  console.log(`manifest_version: ${version.manifest_version}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var version = await client.Organization.Plugins.Versions.Create(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      new()
      {
          Files = [File.OpenRead("dist/sales-toolkit.zip")],
          ReleaseNotes = "Adds the call-prep command.",
      }
  );

  Console.WriteLine($"id: {version.ID}");
  Console.WriteLine($"manifest_version: {version.ManifestVersion}");
  ```

  ```go Go
  client := anthropic.NewClient()

  archive, err := os.Open("dist/sales-toolkit.zip")
  if err != nil {
  	log.Fatal(err)
  }
  defer archive.Close()

  version, err := client.Organization.Plugins.Versions.New(
  	context.Background(),
  	"plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	anthropic.OrganizationPluginVersionNewParams{
  		Files:        []io.Reader{archive},
  		ReleaseNotes: anthropic.String("Adds the call-prep command."),
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", version.ID)
  fmt.Printf("manifest_version: %s\n", version.ManifestVersion)
  ```

  ```java Java
  import com.anthropic.core.MultipartField;
  import com.anthropic.models.organization.plugins.versions.VersionCreateParams;

  void main() throws Exception {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      // Build the `files[]` part by hand so the archive is sent with its file name,
      // which the upload requires.
      var archive = MultipartField.<InputStream>builder()
          .value(Files.newInputStream(Path.of("dist/sales-toolkit.zip")))
          .filename("sales-toolkit.zip")
          .contentType("application/octet-stream")
          .build();
      var params = VersionCreateParams.builder()
          .addFile(archive)
          .releaseNotes("Adds the call-prep command.")
          .build();
      var version = client.organization().plugins().versions()
          .create("plugin_01Hq3vX8kZcN2mB7pR4tY9wL", params);

      IO.println("id: " + version.id());
      IO.println("manifest_version: " + version.manifestVersion().orElse(null));
  }
  ```

  ```php PHP
  use Anthropic\Core\FileParam;

  $client = new Client();

  $archive = fopen('dist/sales-toolkit.zip', 'r')
      ?: throw new \RuntimeException('Could not open dist/sales-toolkit.zip');

  $version = $client->organization->plugins->versions->create(
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
      files: [
          FileParam::fromResource($archive),
      ],
      releaseNotes: 'Adds the call-prep command.',
  );

  echo "id: {$version->id}\n";
  echo "manifest_version: {$version->manifestVersion}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  version = client.organization.plugins.versions.create(
    plugin_id,
    files: [Pathname("dist/sales-toolkit.zip")],
    release_notes: "Adds the call-prep command."
  )

  puts "id: #{version.id}"
  puts "manifest_version: #{version.manifest_version}"
  ```

  ```rust Rust
  use anthropic::{Upload, types::organization::plugins::versions::VersionCreateParams};

  let client = anthropic::Client::from_env()?;

  let archive = Upload::from_path("dist/sales-toolkit.zip").await?;
  let params = VersionCreateParams::builder()
      .plugin_id("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .files([archive])
      .release_notes("Adds the call-prep command.")
      .build();
  let version = client
      .organization()
      .plugins()
      .versions()
      .create(params)
      .await?;

  println!("id: {}", version.id);
  println!("manifest_version: {:?}", version.manifest_version);
  ```
</CodeGroup>

```json
{
  "type": "plugin_version",
  "id": "pluginver_01Jd5sK2nQ8wE4rT6yU1iO3p",
  "plugin_id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  "display_name": "Sales Toolkit",
  "description": "Account research and call prep for the sales team.",
  "manifest_version": "1.5.0",
  "release_notes": "Adds the call-prep command.",
  "created_by": { "type": "api_actor", "api_key_id": "apikey_01Nq9vN6rT2zH7uW4bX5mR8s" },
  "content_scan": { "status": "processing", "assessment": null, "reason": null },
  "components": [
    {
      "type": "skill",
      "name": "account-research",
      "description": "Researches a customer account before a call."
    },
    { "type": "mcp_server", "name": "crm", "description": null },
    {
      "type": "command",
      "name": "call-prep",
      "description": "Builds a one-page brief for an upcoming call."
    }
  ],
  "reach": "remote",
  "created_at": "2026-09-15T14:12:30Z"
}
```

To find out whether your version is served, read the plugin and compare its `served_version_id` with the `id` in this response. Rarely, an upload to a plugin that is not pinned is stored without being served. This can happen while a version saved in claude.ai waits for its scan. You can then [set `served_version_id`](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version) to it, which also pins the plugin.

Besides a `400` for an upload that breaks the [upload requirements](https://platform.claude.com/docs/en/manage-claude/plugins-api#upload-requirements) (`413` for a request body over 200 MB) and the shared responses (a `403` for a member-owned plugin; see [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses)), the request can fail with:

| Status | Cause | What to do |
| ----- | ----- | ----- |
| 400 | The plugin is in a marketplace synchronized from Git, or the uploaded name differs from the plugin’s. | Change the repository instead, or fix the manifest `name`. |
| 409 (no `error_code`) | Another upload to this plugin, or a served-version change, is still in progress. | Retry shortly. |
| 409 `skill_name_taken` | The plugin is in the library marketplace and the version adds a skill with an organization skill’s name. | Rename the skill, or remove the organization skill in claude.ai. |
| 503 `registration_pending` | The version was stored but its registration did not complete. | Follow [If an upload returns `registration_pending`](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#run-the-registration-again). |
| Any other `5xx` | The version might have been stored. | Follow [Find out whether an upload was stored](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#find-out-whether-an-upload-was-stored). |

### Get a version

`GET /v1/organizations/plugins/{plugin_id}/versions/{version}` returns one version. `{version}` is a version ID, or `latest` for the version `latest_version_id` identifies at the time of the request. Requires the `read:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/versions/latest" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins:versions retrieve \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --version latest
  ```

  ```python Python
  client = anthropic.Anthropic()

  version = client.organization.plugins.versions.retrieve(
      "latest",
      plugin_id="plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  )

  print(f"id: {version.id}")
  print(f"manifest_version: {version.manifest_version}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const version = await client.organization.plugins.versions.retrieve("latest", {
    plugin_id: "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  });

  console.log(`id: ${version.id}`);
  console.log(`manifest_version: ${version.manifest_version}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var version = await client.Organization.Plugins.Versions.Retrieve(
      "latest",
      new() { PluginID = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL" }
  );

  Console.WriteLine($"id: {version.ID}");
  Console.WriteLine($"manifest_version: {version.ManifestVersion}");
  ```

  ```go Go
  client := anthropic.NewClient()

  version, err := client.Organization.Plugins.Versions.Get(
  	context.Background(),
  	"latest",
  	anthropic.OrganizationPluginVersionGetParams{
  		PluginID: "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", version.ID)
  fmt.Printf("manifest_version: %s\n", version.ManifestVersion)
  ```

  ```java Java
  import com.anthropic.models.organization.plugins.versions.VersionRetrieveParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = VersionRetrieveParams.builder()
          .pluginId("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
          .build();
      var version = client.organization().plugins().versions()
          .retrieve("latest", params);

      IO.println("id: " + version.id());
      IO.println("manifest_version: " + version.manifestVersion().orElse(null));
  }
  ```

  ```php PHP
  $client = new Client();

  $version = $client->organization->plugins->versions->retrieve(
      version: 'latest',
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
  );

  echo "id: {$version->id}\n";
  echo "manifest_version: {$version->manifestVersion}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  version = client.organization.plugins.versions.retrieve("latest", plugin_id: plugin_id)

  puts "id: #{version.id}"
  puts "manifest_version: #{version.manifest_version}"
  ```

  ```rust Rust
  use anthropic::types::organization::plugins::versions::VersionRetrieveParams;

  let client = anthropic::Client::from_env()?;

  let params = VersionRetrieveParams::builder()
      .plugin_id("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .version("latest")
      .build();
  let version = client
      .organization()
      .plugins()
      .versions()
      .retrieve(params)
      .await?;

  println!("id: {}", version.id);
  println!("manifest_version: {:?}", version.manifest_version);
  ```
</CodeGroup>

### Download a version’s files

`GET /v1/organizations/plugins/{plugin_id}/versions/{version}/content` downloads a version’s files as the stored `.zip` archive (`Content-Type: application/zip`). Requires the `read:plugins` scope.

`{version}` must be a version ID, not `latest`. Read the plugin’s `served_version_id` or `latest_version_id` first. You can also resolve `latest` with `GET /v1/organizations/plugins/{plugin_id}/versions/latest`.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/versions/pluginver_01Km7tL4pR9xF5sU2zV3jP6q/content" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -o plugin_01Hq3vX8kZcN2mB7pR4tY9wL_pluginver_01Km7tL4pR9xF5sU2zV3jP6q.zip
  ```

  ```bash CLI
  ant organization:plugins:versions download \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --version pluginver_01Km7tL4pR9xF5sU2zV3jP6q \
    --output plugin_01Hq3vX8kZcN2mB7pR4tY9wL_pluginver_01Km7tL4pR9xF5sU2zV3jP6q.zip
  ```

  ```python Python
  client = anthropic.Anthropic()

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  version_id = "pluginver_01Km7tL4pR9xF5sU2zV3jP6q"

  with client.organization.plugins.versions.with_streaming_response.download(
      version_id,
      plugin_id=plugin_id,
  ) as response:
      response.stream_to_file(f"{plugin_id}_{version_id}.zip")
  ```

  ```typescript TypeScript
  import { writeFile } from "node:fs/promises";

  const client = new Anthropic();

  const pluginId = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL";
  const versionId = "pluginver_01Km7tL4pR9xF5sU2zV3jP6q";

  const response = await client.organization.plugins.versions.download(versionId, {
    plugin_id: pluginId
  });
  if (!response.body) {
    throw new Error("The download returned no body");
  }

  await writeFile(`${pluginId}_${versionId}.zip`, response.body);
  ```

  ```csharp C#
  AnthropicClient client = new();

  using var response = await client.Organization.Plugins.Versions.Download(
      "pluginver_01Km7tL4pR9xF5sU2zV3jP6q",
      new() { PluginID = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL" }
  );

  using var content = await response.ReadAsStream();
  using var file = File.Create(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL_pluginver_01Km7tL4pR9xF5sU2zV3jP6q.zip"
  );
  await content.CopyToAsync(file);
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Organization.Plugins.Versions.Download(
  	context.Background(),
  	"pluginver_01Km7tL4pR9xF5sU2zV3jP6q",
  	anthropic.OrganizationPluginVersionDownloadParams{
  		PluginID: "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }
  defer response.Body.Close()

  out, err := os.Create("plugin_01Hq3vX8kZcN2mB7pR4tY9wL_pluginver_01Km7tL4pR9xF5sU2zV3jP6q.zip")
  if err != nil {
  	log.Fatal(err)
  }
  defer out.Close()

  if _, err := io.Copy(out, response.Body); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.core.http.HttpResponse;
  import com.anthropic.models.organization.plugins.versions.VersionDownloadParams;

  void main() throws Exception {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = VersionDownloadParams.builder()
          .pluginId("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
          .build();
      try (HttpResponse response = client.organization().plugins().versions()
              .download("pluginver_01Km7tL4pR9xF5sU2zV3jP6q", params)) {
          Files.copy(
              response.body(),
              Path.of("plugin_01Hq3vX8kZcN2mB7pR4tY9wL_pluginver_01Km7tL4pR9xF5sU2zV3jP6q.zip"),
              StandardCopyOption.REPLACE_EXISTING);
      }
  }
  ```

  ```php PHP
  $client = new Client();

  // download() would return the whole archive as one string, so take the raw
  // response and copy its body to disk in chunks.
  $response = $client->organization->plugins->versions->raw->download(
      version: 'pluginver_01Km7tL4pR9xF5sU2zV3jP6q',
      params: ['pluginID' => 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL'],
  );

  $archive = $response->getBody();
  $file = fopen('plugin_01Hq3vX8kZcN2mB7pR4tY9wL_pluginver_01Km7tL4pR9xF5sU2zV3jP6q.zip', 'wb')
      ?: throw new \RuntimeException('Could not open the output file');
  while (!$archive->eof()) {
      fwrite($file, $archive->read(1024 * 1024));
  }
  fclose($file);
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  version_id = "pluginver_01Km7tL4pR9xF5sU2zV3jP6q"
  archive = client.organization.plugins.versions.download(version_id, plugin_id: plugin_id)

  # The SDK returns the archive already read into memory, as a StringIO.
  File.binwrite("#{plugin_id}_#{version_id}.zip", archive.string)
  ```

  ```rust Rust
  use anthropic::types::organization::plugins::versions::VersionDownloadParams;

  let client = anthropic::Client::from_env()?;

  let plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL";
  let version_id = "pluginver_01Km7tL4pR9xF5sU2zV3jP6q";
  let params = VersionDownloadParams::builder()
      .plugin_id(plugin_id)
      .version(version_id)
      .build();
  let archive = client
      .organization()
      .plugins()
      .versions()
      .download(params)
      .await?;

  let path = format!("{plugin_id}_{version_id}.zip");
  archive.save_to(path).await?;
  ```
</CodeGroup>

The archive is returned whatever its content-scan result, so you can inspect versions withheld from members. It is served exactly as stored. For an organization-owned plugin in a `manual` marketplace, you can upload it unchanged as a new version, provided it meets the current upload requirements.

Follow these practices when you download archives:

* **Name each file by plugin and version ID.** The `Content-Disposition` file name is derived from the plugin’s name and is not unique.
* **Check that the archive opens.** An incomplete download can still have the status `200`, and the response does not state the archive’s size.
* **Download each version only once.** A version’s files never change, and each download counts toward the [limit on read requests](https://platform.claude.com/docs/en/manage-claude/plugins-api#rate-limiting). To find versions that you do not have, [list the plugin’s versions](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-a-plugins-versions) whenever its `served_version_id` or `latest_version_id` is new to you.

The Compliance API [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) can record a download of a **member-owned** plugin’s archive through this API as a `claude_plugin_archive_accessed` event. That event identifies the key (as `api_actor`), the plugin and its marketplace, the version, and the owning member by ID; it carries no names. Each repeated download can add another event. This API returns the files even if the feed records nothing, so do not treat the feed as a complete list of downloads. The feed does not record a download of an organization-owned plugin’s archive.

## Plugin installation settings

These endpoints apply to organization-owned plugins. They return `404` for a member-owned plugin, which has shares instead (see [Plugin shares](https://platform.claude.com/docs/en/manage-claude/plugins-api#plugin-shares)). `{target}` is the literal `organization` for the plugin’s organization-wide setting, or a group’s `rbac_group_` ID for that group’s setting; any other value returns `400`. Group IDs come from `GET /v1/organizations/rbac_groups` (scope `read:rbac_groups`; see [Groups in User management](https://platform.claude.com/docs/en/manage-claude/user-management#groups)). A setting has no `id` of its own: it is addressed by `(plugin_id, target)`, and no actor is recorded on it (the actor is on its `plugin_installation_preference_updated` activity event).

### List a plugin’s installation settings

`GET /v1/organizations/plugins/{plugin_id}/installation_settings` lists the settings an organization-owned plugin holds, ordered by `created_at` descending: its own organization-wide setting (absent while it inherits its marketplace’s default) and each group’s setting. Filter by `target_type` (`organization` or `rbac_group`). Requires the `read:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/installation_settings" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins:installation-settings list \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL
  ```

  ```python Python
  client = anthropic.Anthropic()

  settings = client.organization.plugins.installation_settings.list(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  )

  # Automatically fetches more pages as needed.
  for setting in settings:
      print(f"{setting.plugin_id}: {setting.installation_preference}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const settings = await client.organization.plugins.installationSettings.list(
    "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  );

  for await (const setting of settings) {
    console.log(`${setting.plugin_id}: ${setting.installation_preference}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Organization.Plugins.InstallationSettings.List(
      "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  );

  await foreach (var setting in page.Paginate())
  {
      Console.WriteLine($"{setting.PluginID}: {setting.InstallationPreference.Raw()}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  settings := client.Organization.Plugins.InstallationSettings.ListAutoPaging(
  	context.Background(),
  	"plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	anthropic.OrganizationPluginInstallationSettingListParams{},
  )

  for settings.Next() {
  	setting := settings.Current()
  	fmt.Printf("%s: %s\n", setting.PluginID, setting.InstallationPreference)
  }
  if err := settings.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var settings = client.organization().plugins().installationSettings()
      .list("plugin_01Hq3vX8kZcN2mB7pR4tY9wL");

  for (var setting : settings.autoPager()) {
      IO.println(setting.pluginId() + ": " + setting.installationPreference().asString());
  }
  ```

  ```php PHP
  $client = new Client();

  $settings = $client->organization->plugins->installationSettings->list(
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
  );

  // Only this page; for the next, call list() again with page: $settings->nextPage.
  foreach ($settings->getItems() as $setting) {
      echo "{$setting->pluginID}: {$setting->installationPreference}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  page = client.organization.plugins.installation_settings.list(plugin_id)

  page.auto_paging_each do |setting|
    puts "#{setting.plugin_id}: #{setting.installation_preference}"
  end
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let mut settings = client
      .organization()
      .plugins()
      .installation_settings()
      .list("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(setting) = settings.try_next().await? {
      println!("{}: {}", setting.plugin_id, setting.installation_preference);
  }
  ```
</CodeGroup>

### Set an installation setting

`POST /v1/organizations/plugins/{plugin_id}/installation_settings/{target}` sets one target’s installation setting for an organization-owned plugin, creating it or changing the value it already holds. The body’s only field is `installation_preference` (java, php: `installationPreference`; csharp, go: `InstallationPreference`) (`required`, `auto_install`, `available`, or `not_available`), and it is required. Setting the value the target already holds changes nothing. Setting the `organization` target stops the plugin from inheriting its marketplace’s default, even when the value is the same as the default. `organization_installation_preference_inherited` (java, php: `organizationInstallationPreferenceInherited`; csharp, go: `OrganizationInstallationPreferenceInherited`) becomes `false`, and the plugin no longer follows later changes to the marketplace default. To return the plugin to its marketplace’s default, [remove the organization-wide setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#remove-an-installation-setting); group settings are unaffected. A group target must be a group your organization can see in `GET /v1/organizations/rbac_groups`, or the request returns `404`. The change does not alter the plugin’s `updated_at`; it is recorded on the Activity Feed. Returns the setting. Requires the `write:plugins` scope.

Send a plugin’s installation-setting writes one at a time. If several writes for the same plugin arrive at the same time, the server handles them one after another and can answer some of them with `503` instead of applying them. That `503` carries `x-should-retry: true`, and the write is safe to repeat: wait a second or two, then send it again.

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/installation_settings/rbac_group_01F3xQqQzXyWvUtSrQpOnMlK" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -d '{"installation_preference": "available"}'
  ```

  ```bash CLI
  ant organization:plugins:installation-settings update \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --target rbac_group_01F3xQqQzXyWvUtSrQpOnMlK \
    --installation-preference available
  ```

  ```python Python
  client = anthropic.Anthropic()

  setting = client.organization.plugins.installation_settings.update(
      "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
      plugin_id="plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      installation_preference="available",
  )

  print(f"plugin_id: {setting.plugin_id}")
  print(f"installation_preference: {setting.installation_preference}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const setting = await client.organization.plugins.installationSettings.update(
    "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
    {
      plugin_id: "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
      installation_preference: "available"
    }
  );

  console.log(`plugin_id: ${setting.plugin_id}`);
  console.log(`installation_preference: ${setting.installation_preference}`);
  ```

  ```csharp C#
  using Anthropic.Models.Organization.Plugins;

  AnthropicClient client = new();

  var setting = await client.Organization.Plugins.InstallationSettings.Update(
      "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
      new()
      {
          PluginID = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
          InstallationPreference = PluginInstallationPreference.Available,
      }
  );

  Console.WriteLine($"plugin_id: {setting.PluginID}");
  Console.WriteLine($"installation_preference: {setting.InstallationPreference.Raw()}");
  ```

  ```go Go
  client := anthropic.NewClient()

  setting, err := client.Organization.Plugins.InstallationSettings.Update(
  	context.Background(),
  	"rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
  	anthropic.OrganizationPluginInstallationSettingUpdateParams{
  		PluginID:               "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  		InstallationPreference: anthropic.PluginInstallationPreferenceAvailable,
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("plugin_id: %s\n", setting.PluginID)
  fmt.Printf("installation_preference: %s\n", setting.InstallationPreference)
  ```

  ```java Java
  import com.anthropic.models.organization.plugins.PluginInstallationPreference;
  import com.anthropic.models.organization.plugins.installationsettings.InstallationSettingUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = InstallationSettingUpdateParams.builder()
          .pluginId("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
          .installationPreference(PluginInstallationPreference.AVAILABLE)
          .build();
      var setting = client.organization().plugins().installationSettings()
          .update("rbac_group_01F3xQqQzXyWvUtSrQpOnMlK", params);

      IO.println("plugin_id: " + setting.pluginId());
      IO.println("installation_preference: " + setting.installationPreference().asString());
  }
  ```

  ```php PHP
  use Anthropic\Organization\Plugins\PluginInstallationPreference;
  // ...

  $client = new Client();

  $setting = $client->organization->plugins->installationSettings->update(
      target: 'rbac_group_01F3xQqQzXyWvUtSrQpOnMlK',
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
      installationPreference: PluginInstallationPreference::AVAILABLE,
  );

  echo "plugin_id: {$setting->pluginID}\n";
  echo "installation_preference: {$setting->installationPreference}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  group_id = "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK"
  setting = client.organization.plugins.installation_settings.update(
    group_id,
    plugin_id: plugin_id,
    installation_preference: :available
  )

  puts "plugin_id: #{setting.plugin_id}"
  puts "installation_preference: #{setting.installation_preference}"
  ```

  ```rust Rust
  use anthropic::types::organization::plugins::{
      PluginInstallationPreference, installation_settings::InstallationSettingUpdateParams,
  };

  let client = anthropic::Client::from_env()?;

  let params = InstallationSettingUpdateParams::builder()
      .plugin_id("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .target("rbac_group_01F3xQqQzXyWvUtSrQpOnMlK")
      .installation_preference(PluginInstallationPreference::Available)
      .build();
  let setting = client
      .organization()
      .plugins()
      .installation_settings()
      .update(params)
      .await?;

  println!("plugin_id: {}", setting.plugin_id);
  println!(
      "installation_preference: {}",
      setting.installation_preference
  );
  ```
</CodeGroup>

```json
{
  "type": "plugin_installation_setting",
  "plugin_id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  "target": { "type": "rbac_group", "rbac_group_id": "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK" },
  "installation_preference": "available",
  "created_at": "2026-09-02T10:00:00Z",
  "updated_at": "2026-09-02T10:00:00Z"
}
```

### Remove an installation setting

`DELETE /v1/organizations/plugins/{plugin_id}/installation_settings/{target}` removes one target’s installation setting for an organization-owned plugin. With `{target}` of `organization` it removes the plugin’s own organization-wide setting. The plugin then inherits its marketplace’s default again (`organization_installation_preference_inherited` becomes `true`) and follows later changes to that default; group settings are unaffected. With a group’s `rbac_group_` ID it removes that group’s setting: the group’s members fall back to the organization-wide value, or to another of their groups’ settings. A target that holds no setting of its own returns `404`; that includes the `organization` target of a plugin that already inherits its marketplace’s default. The change does not alter the plugin’s `updated_at`; it is recorded on the Activity Feed. The response carries the composite key in place of an `id`; for the `organization` target its `target` is `{"type": "organization"}`. Requires the `write:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl -X DELETE "https://api.anthropic.com/v1/organizations/plugins/plugin_01Hq3vX8kZcN2mB7pR4tY9wL/installation_settings/rbac_group_01F3xQqQzXyWvUtSrQpOnMlK" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins:installation-settings remove \
    --plugin-id plugin_01Hq3vX8kZcN2mB7pR4tY9wL \
    --target rbac_group_01F3xQqQzXyWvUtSrQpOnMlK
  ```

  ```python Python
  client = anthropic.Anthropic()

  removed_setting = client.organization.plugins.installation_settings.remove(
      "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
      plugin_id="plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  )

  print(f"plugin_id: {removed_setting.plugin_id}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const removedSetting = await client.organization.plugins.installationSettings.remove(
    "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
    { plugin_id: "plugin_01Hq3vX8kZcN2mB7pR4tY9wL" }
  );

  console.log(`plugin_id: ${removedSetting.plugin_id}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var removedSetting = await client.Organization.Plugins.InstallationSettings.Remove(
      "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
      new() { PluginID = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL" }
  );

  Console.WriteLine($"plugin_id: {removedSetting.PluginID}");
  ```

  ```go Go
  client := anthropic.NewClient()

  removedSetting, err := client.Organization.Plugins.InstallationSettings.Remove(
  	context.Background(),
  	"rbac_group_01F3xQqQzXyWvUtSrQpOnMlK",
  	anthropic.OrganizationPluginInstallationSettingRemoveParams{
  		PluginID: "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("plugin_id: %s\n", removedSetting.PluginID)
  ```

  ```java Java
  import com.anthropic.models.organization.plugins.installationsettings.InstallationSettingRemoveParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = InstallationSettingRemoveParams.builder()
          .pluginId("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
          .build();
      var removedSetting = client.organization().plugins().installationSettings()
          .remove("rbac_group_01F3xQqQzXyWvUtSrQpOnMlK", params);

      IO.println("plugin_id: " + removedSetting.pluginId());
  }
  ```

  ```php PHP
  $client = new Client();

  $removedSetting = $client->organization->plugins->installationSettings->remove(
      target: 'rbac_group_01F3xQqQzXyWvUtSrQpOnMlK',
      pluginID: 'plugin_01Hq3vX8kZcN2mB7pR4tY9wL',
  );

  echo "plugin_id: {$removedSetting->pluginID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
  group_id = "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK"
  removed_setting = client.organization.plugins.installation_settings.remove(
    group_id,
    plugin_id: plugin_id
  )

  puts "plugin_id: #{removed_setting.plugin_id}"
  ```

  ```rust Rust
  use anthropic::types::organization::plugins::installation_settings::InstallationSettingRemoveParams;

  let client = anthropic::Client::from_env()?;

  let params = InstallationSettingRemoveParams::builder()
      .plugin_id("plugin_01Hq3vX8kZcN2mB7pR4tY9wL")
      .target("rbac_group_01F3xQqQzXyWvUtSrQpOnMlK")
      .build();
  let removed_setting = client
      .organization()
      .plugins()
      .installation_settings()
      .remove(params)
      .await?;

  println!("plugin_id: {}", removed_setting.plugin_id);
  ```
</CodeGroup>

```json
{
  "type": "plugin_installation_setting_deleted",
  "plugin_id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL",
  "target": { "type": "rbac_group", "rbac_group_id": "rbac_group_01F3xQqQzXyWvUtSrQpOnMlK" }
}
```

## Plugin shares

Shares exist only on member-owned plugins and are read-only in this API (see [Shares](https://platform.claude.com/docs/en/manage-claude/plugins-api#shares)).

### List a plugin’s shares

`GET /v1/organizations/plugins/{plugin_id}/shares` lists who the owner of a member-owned plugin has shared it with, ordered by `granted_at` descending: every member (`organization`), a group (`rbac_group`), or a named member (`organization_member`). Filter by `target_type`. A plugin its owner has not shared returns an empty list; an organization-owned plugin returns `404`. Shares are read-only on this API, and a listed share gives access only while that kind of sharing is turned on for your organization in claude.ai (see [Shares](https://platform.claude.com/docs/en/manage-claude/plugins-api#shares)). `granted_at` is when the share was given; if the owner later changes the share in claude.ai, it is the time of that change. Requires the `read:plugins` scope.

An empty page is the whole list only if its `next_page` is `null` (see [Pagination](https://platform.claude.com/docs/en/manage-claude/plugins-api#pagination)).

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugins/plugin_01Mr2wP7sU3aJ8vX5cY6nS9t/shares" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugins:shares list --plugin-id plugin_01Mr2wP7sU3aJ8vX5cY6nS9t
  ```

  ```python Python
  client = anthropic.Anthropic()

  shares = client.organization.plugins.shares.list("plugin_01Mr2wP7sU3aJ8vX5cY6nS9t")

  # Automatically fetches more pages as needed.
  for share in shares:
      print(f"plugin_id: {share.plugin_id}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const shares = await client.organization.plugins.shares.list(
    "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"
  );

  for await (const share of shares) {
    console.log(`plugin_id: ${share.plugin_id}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Organization.Plugins.Shares.List("plugin_01Mr2wP7sU3aJ8vX5cY6nS9t");

  await foreach (var share in page.Paginate())
  {
      Console.WriteLine($"plugin_id: {share.PluginID}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  shares := client.Organization.Plugins.Shares.ListAutoPaging(
  	context.Background(),
  	"plugin_01Mr2wP7sU3aJ8vX5cY6nS9t",
  	anthropic.OrganizationPluginShareListParams{},
  )

  for shares.Next() {
  	share := shares.Current()
  	fmt.Printf("plugin_id: %s\n", share.PluginID)
  }
  if err := shares.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var shares = client.organization().plugins().shares()
      .list("plugin_01Mr2wP7sU3aJ8vX5cY6nS9t");

  for (var share : shares.autoPager()) {
      IO.println("plugin_id: " + share.pluginId());
  }
  ```

  ```php PHP
  $client = new Client();

  $shares = $client->organization->plugins->shares->list(
      pluginID: 'plugin_01Mr2wP7sU3aJ8vX5cY6nS9t',
  );

  // Only this page; for the next, call list() again with page: $shares->nextPage.
  foreach ($shares->getItems() as $share) {
      echo "plugin_id: {$share->pluginID}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  plugin_id = "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t"
  page = client.organization.plugins.shares.list(plugin_id)

  page.auto_paging_each do |share|
    puts "plugin_id: #{share.plugin_id}"
  end
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let mut shares = client
      .organization()
      .plugins()
      .shares()
      .list("plugin_01Mr2wP7sU3aJ8vX5cY6nS9t")
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(share) = shares.try_next().await? {
      println!("plugin_id: {}", share.plugin_id);
  }
  ```
</CodeGroup>

```json
{
  "data": [
    {
      "type": "plugin_share",
      "plugin_id": "plugin_01Mr2wP7sU3aJ8vX5cY6nS9t",
      "target": { "type": "organization_member", "user_id": "user_01WCz9BvGLdMYRUMmcAxMWvW" },
      "granted_at": "2026-08-20T15:12:00Z"
    }
  ],
  "next_page": null
}
```

## Plugin marketplaces

This API reads [marketplaces](https://platform.claude.com/docs/en/manage-claude/plugins-api#marketplaces) and sets an organization marketplace’s default installation setting; marketplaces themselves are created, connected to a repository, and deleted in claude.ai.

```json
{
  "type": "plugin_marketplace",
  "id": "marketplace_01VbNcMxZaSdFgHjKlQwErTy",
  "name": "engineering-tools",
  "owner": { "type": "organization" },
  "source": "github",
  "sync_status": "success",
  "last_sync_ended_at": "2026-09-10T22:15:03Z",
  "last_sync_read_sha": "9fceb02d0ae598e95dc970b74767f19372d61af8",
  "default_installation_preference": "available",
  "created_at": "2026-06-12T08:45:00Z"
}
```

| Field | Description |
| ----- | ----- |
| `name` | The marketplace’s name. Fixed for its lifetime. |
| `owner` | Same shape as on the plugin. |
| `source` | `manual`, `github`, `gitlab`, or `public_git`. See [Marketplaces](https://platform.claude.com/docs/en/manage-claude/plugins-api#marketplaces). |
| `sync_status` | Outcome of the most recent synchronization: `success`, `in_progress`, `failed_content`, `failed_transient`, `failed_auth`, or `failed_limits`. `null` until a synchronization is first attempted, which never occurs for a marketplace whose source is `manual`. |
| `last_sync_ended_at` | When the most recent synchronization attempt finished, whatever its outcome; for a connected repository that has not synchronized yet, when the marketplace was created. `null` for a marketplace that is not synchronized. |
| `last_sync_read_sha` | The commit the last synchronization read from the repository. Not necessarily the commit the served versions came from. `null` for a marketplace that is not synchronized. |
| `default_installation_preference` | Organization marketplaces: the organization-wide value for every plugin in it without its own setting (`not_available` if never set). Personal marketplaces: `null`. |

A `marketplace_id` that lacks the `marketplace_` prefix returns `400`. One that carries the prefix but does not resolve, or belongs to another organization, returns `404`.

### List marketplaces

`GET /v1/organizations/plugin_marketplaces` lists your organization’s marketplaces and members’ personal marketplaces, ordered by `created_at` descending. Use it to find a marketplace’s ID, to filter the plugin list by it or to upload into it, before it holds any plugin. The library marketplace appears once something has first been created in it, in claude.ai or through this API. Filter by `owner_type` (`organization` or `user`) and `source`. `limit` is 1 to 1,000. Requires the `read:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugin_marketplaces?owner_type=organization" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugin-marketplaces list --owner-type organization
  ```

  ```python Python
  client = anthropic.Anthropic()

  marketplaces = client.organization.plugin_marketplaces.list(owner_type="organization")

  # Automatically fetches more pages as needed.
  for marketplace in marketplaces:
      print(f"{marketplace.id}: {marketplace.name}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const marketplaces = await client.organization.pluginMarketplaces.list({
    owner_type: "organization"
  });

  for await (const marketplace of marketplaces) {
    console.log(`${marketplace.id}: ${marketplace.name}`);
  }
  ```

  ```csharp C#
  using Anthropic.Models.Organization.Plugins;

  AnthropicClient client = new();

  var page = await client.Organization.PluginMarketplaces.List(
      new() { OwnerType = PluginOwnerType.Organization }
  );

  await foreach (var marketplace in page.Paginate())
  {
      Console.WriteLine($"{marketplace.ID}: {marketplace.Name}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  marketplaces := client.Organization.PluginMarketplaces.ListAutoPaging(
  	context.Background(),
  	anthropic.OrganizationPluginMarketplaceListParams{
  		OwnerType: anthropic.PluginOwnerTypeOrganization,
  	},
  )

  for marketplaces.Next() {
  	marketplace := marketplaces.Current()
  	fmt.Printf("%s: %s\n", marketplace.ID, marketplace.Name)
  }
  if err := marketplaces.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.organization.pluginmarketplaces.PluginMarketplaceListParams;
  import com.anthropic.models.organization.plugins.PluginOwnerType;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = PluginMarketplaceListParams.builder()
          .ownerType(PluginOwnerType.ORGANIZATION)
          .build();
      var marketplaces = client.organization().pluginMarketplaces().list(params);

      for (var marketplace : marketplaces.autoPager()) {
          IO.println(marketplace.id() + ": " + marketplace.name());
      }
  }
  ```

  ```php PHP
  use Anthropic\Organization\Plugins\PluginOwnerType;
  // ...

  $client = new Client();

  $marketplaces = $client->organization->pluginMarketplaces->list(
      ownerType: PluginOwnerType::ORGANIZATION,
  );

  // Only this page; for the next, call list() again with page: $marketplaces->nextPage.
  foreach ($marketplaces->getItems() as $marketplace) {
      echo "{$marketplace->id}: {$marketplace->name}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  page = client.organization.plugin_marketplaces.list(owner_type: :organization)

  page.auto_paging_each do |marketplace|
    puts "#{marketplace.id}: #{marketplace.name}"
  end
  ```

  ```rust Rust
  use anthropic::types::organization::{
      plugin_marketplaces::PluginMarketplaceListParams, plugins::PluginOwnerType,
  };

  let client = anthropic::Client::from_env()?;

  let params = PluginMarketplaceListParams::new().owner_type(PluginOwnerType::Organization);
  let mut marketplaces = client
      .organization()
      .plugin_marketplaces()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(marketplace) = marketplaces.try_next().await? {
      println!("{}: {}", marketplace.id, marketplace.name);
  }
  ```
</CodeGroup>

### Get a marketplace

`GET /v1/organizations/plugin_marketplaces/{marketplace_id}` returns one marketplace. Requires the `read:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/plugin_marketplaces/marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant organization:plugin-marketplaces retrieve \
    --marketplace-id marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r
  ```

  ```python Python
  client = anthropic.Anthropic()

  marketplace = client.organization.plugin_marketplaces.retrieve(
      "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  )

  print(f"id: {marketplace.id}")
  print(f"name: {marketplace.name}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const marketplace = await client.organization.pluginMarketplaces.retrieve(
    "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  );

  console.log(`id: ${marketplace.id}`);
  console.log(`name: ${marketplace.name}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var marketplace = await client.Organization.PluginMarketplaces.Retrieve(
      "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  );

  Console.WriteLine($"id: {marketplace.ID}");
  Console.WriteLine($"name: {marketplace.Name}");
  ```

  ```go Go
  client := anthropic.NewClient()

  marketplace, err := client.Organization.PluginMarketplaces.Get(
  	context.Background(),
  	"marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
  	anthropic.OrganizationPluginMarketplaceGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", marketplace.ID)
  fmt.Printf("name: %s\n", marketplace.Name)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var marketplace = client.organization().pluginMarketplaces()
      .retrieve("marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r");

  IO.println("id: " + marketplace.id());
  IO.println("name: " + marketplace.name());
  ```

  ```php PHP
  $client = new Client();

  $marketplace = $client->organization->pluginMarketplaces->retrieve(
      marketplaceID: 'marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r',
  );

  echo "id: {$marketplace->id}\n";
  echo "name: {$marketplace->name}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  marketplace_id = "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  marketplace = client.organization.plugin_marketplaces.retrieve(marketplace_id)

  puts "id: #{marketplace.id}"
  puts "name: #{marketplace.name}"
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let marketplace = client
      .organization()
      .plugin_marketplaces()
      .retrieve("marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r")
      .await?;

  println!("id: {}", marketplace.id);
  println!("name: {}", marketplace.name);
  ```
</CodeGroup>

### Set a marketplace’s default installation setting

`POST /v1/organizations/plugin_marketplaces/{marketplace_id}` sets the default installation setting of an organization-owned marketplace. Every plugin in the marketplace without its own organization-wide setting reports this default as its `organization_installation_preference`, including plugins added later. It works for `manual` and synchronized marketplaces; a member’s personal marketplace returns `403`. The only updatable field is `default_installation_preference`, and it is required. It cannot be set back to `null`: once a marketplace has a default, it keeps one, as in claude.ai. A change is recorded as one `marketplace_updated` event with no per-plugin events, and does not alter any plugin’s `updated_at`. Setting the value already set changes nothing, with one exception: a marketplace whose default was never set reports `not_available` but holds no setting, so its first write (even `not_available`) counts as a change. Returns the marketplace. Requires the `write:plugins` scope.

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugin_marketplaces/marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -d '{"default_installation_preference": "available"}'
  ```

  ```bash CLI
  ant organization:plugin-marketplaces update \
    --marketplace-id marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r \
    --default-installation-preference available
  ```

  ```python Python
  client = anthropic.Anthropic()

  marketplace = client.organization.plugin_marketplaces.update(
      "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
      default_installation_preference="available",
  )

  print(f"id: {marketplace.id}")
  print(f"default_installation_preference: {marketplace.default_installation_preference}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const marketplace = await client.organization.pluginMarketplaces.update(
    "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
    { default_installation_preference: "available" }
  );

  console.log(`id: ${marketplace.id}`);
  console.log(`default_installation_preference: ${marketplace.default_installation_preference}`);
  ```

  ```csharp C#
  using Anthropic.Models.Organization.Plugins;

  AnthropicClient client = new();

  var marketplace = await client.Organization.PluginMarketplaces.Update(
      "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
      new() { DefaultInstallationPreference = PluginInstallationPreference.Available }
  );

  Console.WriteLine($"id: {marketplace.ID}");
  Console.WriteLine(
      $"default_installation_preference: {marketplace.DefaultInstallationPreference?.Raw()}"
  );
  ```

  ```go Go
  client := anthropic.NewClient()

  marketplace, err := client.Organization.PluginMarketplaces.Update(
  	context.Background(),
  	"marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r",
  	anthropic.OrganizationPluginMarketplaceUpdateParams{
  		DefaultInstallationPreference: anthropic.PluginInstallationPreferenceAvailable,
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", marketplace.ID)
  fmt.Printf("default_installation_preference: %s\n", marketplace.DefaultInstallationPreference)
  ```

  ```java Java
  import com.anthropic.models.organization.pluginmarketplaces.PluginMarketplaceUpdateParams;
  import com.anthropic.models.organization.plugins.PluginInstallationPreference;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = PluginMarketplaceUpdateParams.builder()
          .defaultInstallationPreference(PluginInstallationPreference.AVAILABLE)
          .build();
      var marketplace = client.organization().pluginMarketplaces()
          .update("marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r", params);

      IO.println("id: " + marketplace.id());
      IO.println("default_installation_preference: "
          + marketplace.defaultInstallationPreference().map(preference -> preference.asString()).orElse(null));
  }
  ```

  ```php PHP
  use Anthropic\Organization\Plugins\PluginInstallationPreference;
  // ...

  $client = new Client();

  $marketplace = $client->organization->pluginMarketplaces->update(
      marketplaceID: 'marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r',
      defaultInstallationPreference: PluginInstallationPreference::AVAILABLE,
  );

  echo "id: {$marketplace->id}\n";
  echo "default_installation_preference: {$marketplace->defaultInstallationPreference}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  marketplace_id = "marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r"
  marketplace = client.organization.plugin_marketplaces.update(
    marketplace_id,
    default_installation_preference: :available
  )

  puts "id: #{marketplace.id}"
  puts "default_installation_preference: #{marketplace.default_installation_preference}"
  ```

  ```rust Rust
  use anthropic::types::organization::{
      plugin_marketplaces::PluginMarketplaceUpdateParams, plugins::PluginInstallationPreference,
  };

  let client = anthropic::Client::from_env()?;

  let preference = PluginInstallationPreference::Available;
  let params = PluginMarketplaceUpdateParams::builder()
      .marketplace_id("marketplace_01Lp8uM5qS1yG6tV3aW4kQ7r")
      .default_installation_preference(preference)
      .build();
  let marketplace = client
      .organization()
      .plugin_marketplaces()
      .update(params)
      .await?;

  println!("id: {}", marketplace.id);
  println!(
      "default_installation_preference: {:?}",
      marketplace.default_installation_preference
  );
  ```
</CodeGroup>

### Validate marketplace content

Two endpoints report what a synchronization of your marketplace content would do:

* `POST /v1/organizations/plugin_marketplaces/validate_repository` reads a public GitHub repository.
* `POST /v1/organizations/plugin_marketplaces/validate_archive` reads a `.zip` of the marketplace directory that you upload. Use it for a repository that `validate_repository` cannot read, such as a private repository or one on another host.

Neither endpoint connects or stores anything. Both return the same report: whether `marketplace.json` is well-formed, which plugins would be skipped and why, and which plugins have warnings.

Problems with the content come back in the report, not as HTTP errors. The request succeeds with `valid: false` even when the repository or archive cannot be read at all.

Both endpoints have the following in common:

* **Scopes:** Both require the `read:plugins` or `write:plugins` scope. A key with only `read:org_audit` or `read:compliance_org_data` cannot call them.
* **Rate limit:** A validation counts as a read. The two endpoints together are also limited to 10 validations a minute for each organization (see [Rate limiting](https://platform.claude.com/docs/en/manage-claude/plugins-api#rate-limiting)).
* **Duration:** A validation can run for up to 120 seconds, so set your client’s timeout to well over 120 seconds.
* **Activity Feed:** A validation records nothing on the Activity Feed.

`validate_repository` reads the repository anonymously. Both endpoints do the same for any plugin source that is on GitHub but outside the repository. As a result, validation reports a private repository or a private plugin source as not found. It can also report that a GitHub sign-in is needed, with the report code `marketplace_repo_sign_in_required`.

Validation does not fetch plugin sources on hosts other than GitHub. A plugin with such a source normally gets a `marketplace_validate_source_not_checked` warning and is checked when the marketplace actually synchronizes.

`validate_repository` takes a JSON body with two fields: `repository_url`, the `https://` URL of a public repository on github.com (required), and `ref`, a branch name or a full 40-character commit SHA (optional). When `ref` is omitted or `null`, it defaults to the branch a synchronization would read, usually the repository’s default branch. `validate_archive` takes `multipart/form-data` with exactly one part, `archive`, sent as a file part with a file name. The file is a `.zip` of the marketplace directory, at most 32 MB, that uses DEFLATE or STORE compression only. The archive’s contents sit at the root or are wrapped in one folder (as a Git host’s download produces). No other form field is accepted.

Validate a public repository at a branch:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugin_marketplaces/validate_repository" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -d '{"repository_url": "https://github.com/example-org/claude-plugins", "ref": "release-candidate"}'
  ```

  ```bash CLI
  ant organization:plugin-marketplaces validate-repository \
    --repository-url https://github.com/example-org/claude-plugins \
    --ref release-candidate
  ```

  ```python Python
  client = anthropic.Anthropic()

  report = client.organization.plugin_marketplaces.validate_repository(
      repository_url="https://github.com/example-org/claude-plugins",
      ref="release-candidate",
  )

  print(f"valid: {str(report.valid).lower()}")
  print(f"total_plugin_count: {report.total_plugin_count}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const report = await client.organization.pluginMarketplaces.validateRepository({
    repository_url: "https://github.com/example-org/claude-plugins",
    ref: "release-candidate"
  });

  console.log(`valid: ${report.valid}`);
  console.log(`total_plugin_count: ${report.total_plugin_count}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var report = await client.Organization.PluginMarketplaces.ValidateRepository(
      new()
      {
          RepositoryUrl = "https://github.com/example-org/claude-plugins",
          Ref = "release-candidate",
      }
  );

  Console.WriteLine($"valid: {report.Valid.ToString().ToLowerInvariant()}");
  Console.WriteLine($"total_plugin_count: {report.TotalPluginCount}");
  ```

  ```go Go
  client := anthropic.NewClient()

  report, err := client.Organization.PluginMarketplaces.ValidateRepository(
  	context.Background(),
  	anthropic.OrganizationPluginMarketplaceValidateRepositoryParams{
  		RepositoryURL: "https://github.com/example-org/claude-plugins",
  		Ref:           anthropic.String("release-candidate"),
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("valid: %t\n", report.Valid)
  fmt.Printf("total_plugin_count: %d\n", report.TotalPluginCount)
  ```

  ```java Java
  import com.anthropic.models.organization.pluginmarketplaces.PluginMarketplaceValidateRepositoryParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = PluginMarketplaceValidateRepositoryParams.builder()
          .repositoryUrl("https://github.com/example-org/claude-plugins")
          .ref("release-candidate")
          .build();
      var report = client.organization().pluginMarketplaces().validateRepository(params);

      IO.println("valid: " + report.valid());
      IO.println("total_plugin_count: " + report.totalPluginCount());
  }
  ```

  ```php PHP
  $client = new Client();

  $report = $client->organization->pluginMarketplaces->validateRepository(
      repositoryURL: 'https://github.com/example-org/claude-plugins',
      ref: 'release-candidate',
  );

  echo 'valid: ' . ($report->valid ? 'true' : 'false') . "\n";
  echo "total_plugin_count: {$report->totalPluginCount}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  report = client.organization.plugin_marketplaces.validate_repository(
    repository_url: "https://github.com/example-org/claude-plugins",
    ref: "release-candidate"
  )

  puts "valid: #{report.valid}"
  puts "total_plugin_count: #{report.total_plugin_count}"
  ```

  ```rust Rust
  use anthropic::types::organization::plugin_marketplaces::PluginMarketplaceValidateRepositoryParams;

  let client = anthropic::Client::from_env()?;

  let url = "https://github.com/example-org/claude-plugins";
  let params = PluginMarketplaceValidateRepositoryParams::new(url).git_ref("release-candidate");
  let report = client
      .organization()
      .plugin_marketplaces()
      .validate_repository(params)
      .await?;

  println!("valid: {}", report.valid);
  println!("total_plugin_count: {}", report.total_plugin_count);
  ```
</CodeGroup>

```json
{
  "type": "plugin_marketplace_validation_report",
  "valid": false,
  "ref": "release-candidate",
  "commit_sha": "9fceb02d0ae598e95dc970b74767f19372d61af8",
  "total_plugin_count": 3,
  "manifest_error": null,
  "manifest_error_code": null,
  "plugin_errors": [
    {
      "name": "deploy-helper",
      "error": "The plugin has a top-level bin/ directory.",
      "error_code": "marketplace_sync_bin_directory_not_allowed"
    }
  ],
  "plugin_warnings": [
    {
      "name": "release-notes",
      "warnings": [
        {
          "message": "plugin.json has unrecognized top-level keys: owners",
          "error_code": "marketplace_sync_plugin_unrecognized_keys"
        }
      ]
    }
  ]
}
```

| Field | Description |
| ----- | ----- |
| `valid` | `true` when `marketplace.json` is well-formed and `plugin_errors` is empty. Warnings do not make it `false`. For what validation does not check, see [Report codes](https://platform.claude.com/docs/en/manage-claude/plugins-api#report-codes). |
| `ref` | The branch that was read, by name; `null` when no branch was named and the default branch was read, for a commit SHA, or for an archive. |
| `commit_sha` | The commit that was validated. For an archive downloaded from a Git host, the commit the host recorded in the ZIP file’s comment field, if any (not verified). |
| `total_plugin_count` | How many plugins `marketplace.json` declares; `0` when it could not be read. |
| `manifest_error`, `manifest_error_code` | Set when nothing could be validated: the source could not be read, or `marketplace.json` is missing, malformed, or over a limit. Validation that did not complete within 120 seconds reports `manifest_error_code: "marketplace_validate_deadline_exceeded"`. |
| `plugin_errors` | One `{name, error, error_code}` for each plugin that validation finds a synchronization would skip. |
| `plugin_warnings` | One `{name, warnings: [{message, error_code}]}` for each plugin that has warnings (see [Report codes](https://platform.claude.com/docs/en/manage-claude/plugins-api#report-codes)). |

Validate a local copy of the marketplace directory instead, as a `.zip`; the response is the same report:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/plugin_marketplaces/validate_archive" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -F "archive=@marketplace.zip"
  ```

  ```bash CLI
  ant organization:plugin-marketplaces validate-archive --archive marketplace.zip
  ```

  ```python Python
  client = anthropic.Anthropic()

  with open("marketplace.zip", "rb") as archive:
      report = client.organization.plugin_marketplaces.validate_archive(archive=archive)

  print(f"valid: {str(report.valid).lower()}")
  print(f"total_plugin_count: {report.total_plugin_count}")
  ```

  ```typescript TypeScript
  import fs from "node:fs";

  const client = new Anthropic();

  const report = await client.organization.pluginMarketplaces.validateArchive({
    archive: fs.createReadStream("marketplace.zip")
  });

  console.log(`valid: ${report.valid}`);
  console.log(`total_plugin_count: ${report.total_plugin_count}`);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var report = await client.Organization.PluginMarketplaces.ValidateArchive(
      new() { Archive = File.OpenRead("marketplace.zip") }
  );

  Console.WriteLine($"valid: {report.Valid.ToString().ToLowerInvariant()}");
  Console.WriteLine($"total_plugin_count: {report.TotalPluginCount}");
  ```

  ```go Go
  client := anthropic.NewClient()

  archive, err := os.Open("marketplace.zip")
  if err != nil {
  	log.Fatal(err)
  }
  defer archive.Close()

  report, err := client.Organization.PluginMarketplaces.ValidateArchive(
  	context.Background(),
  	anthropic.OrganizationPluginMarketplaceValidateArchiveParams{
  		Archive: archive,
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("valid: %t\n", report.Valid)
  fmt.Printf("total_plugin_count: %d\n", report.TotalPluginCount)
  ```

  ```java Java
  import com.anthropic.models.organization.pluginmarketplaces.PluginMarketplaceValidateArchiveParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      // Pass a Path so the `archive` part is sent with a file name, which this endpoint requires.
      var params = PluginMarketplaceValidateArchiveParams.builder()
          .archive(Path.of("marketplace.zip"))
          .build();
      var report = client.organization().pluginMarketplaces().validateArchive(params);

      IO.println("valid: " + report.valid());
      IO.println("total_plugin_count: " + report.totalPluginCount());
  }
  ```

  ```php PHP
  use Anthropic\Core\FileParam;

  $client = new Client();

  $archive = fopen('marketplace.zip', 'r')
      ?: throw new \RuntimeException('Could not open marketplace.zip');

  $report = $client->organization->pluginMarketplaces->validateArchive(
      archive: FileParam::fromResource($archive),
  );

  echo 'valid: ' . ($report->valid ? 'true' : 'false') . "\n";
  echo "total_plugin_count: {$report->totalPluginCount}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  report = client.organization.plugin_marketplaces.validate_archive(
    archive: Pathname("marketplace.zip")
  )

  puts "valid: #{report.valid}"
  puts "total_plugin_count: #{report.total_plugin_count}"
  ```

  ```rust Rust
  use anthropic::{
      Upload, types::organization::plugin_marketplaces::PluginMarketplaceValidateArchiveParams,
  };

  let client = anthropic::Client::from_env()?;

  let archive = Upload::from_path("marketplace.zip").await?;
  let params = PluginMarketplaceValidateArchiveParams::new(archive);
  let report = client
      .organization()
      .plugin_marketplaces()
      .validate_archive(params)
      .await?;

  println!("valid: {}", report.valid);
  println!("total_plugin_count: {}", report.total_plugin_count);
  ```
</CodeGroup>

Apart from the responses every endpoint shares (see [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses) and [Rate limiting](https://platform.claude.com/docs/en/manage-claude/plugins-api#rate-limiting)), the request itself can fail in these ways:

| Status | Cause | What to do |
| ----- | ----- | ----- |
| 400 | On `validate_repository`: the body is not a JSON object; `repository_url` is missing, is longer than 2,048 characters, carries credentials, or is not of the form `https://github.com/{owner}/{repo}` (a `.git` suffix is accepted; another host, a longer path such as a branch page’s `/tree/main`, or a port other than 443 or 80 is not); `ref` is empty, is longer than 255 characters, contains `..`, or contains a character other than ASCII letters, digits, `.`, `_`, `-`, `+`, and `/`; or another field is present. A `ref` that passes these checks but names a branch the repository does not have is not refused: the request succeeds with `valid: false` and `manifest_error` says the branch was not found. On `validate_archive`: the body is not `multipart/form-data`, the `archive` part is missing, repeated, or not sent as a file part with a file name, or another form field is present. | Fix the request and resend. |
| 413 | On `validate_archive`: the `archive` part, or the request’s declared body length, exceeds 32 MB. | Validate the repository by URL instead, or trim the archive. |

#### Report codes

Each finding in a report has a stable code: `manifest_error_code` when nothing could be validated, `error_code` on each `plugin_errors` entry, and `error_code` on each warning. When a plugin has several problems, `error_code` is the first one’s and `error` joins their messages.

New codes might be added. Treat a code that you do not recognize by where it appears:

* **In `manifest_error_code`:** The content could not be validated.
* **On a `plugin_errors` entry:** The plugin would be skipped.
* **On a warning:** Validation found no reason to skip the plugin.

These codes indicate transient conditions, so the same request might succeed later:

* `marketplace_host_rate_limited`
* `marketplace_host_server_error`
* `marketplace_host_timeout`
* `marketplace_host_unreachable`
* `marketplace_repo_access_denied`
* `marketplace_sync_transient_fetch_budget_exhausted`
* `marketplace_validate_network_error`
* `marketplace_validate_deadline_exceeded` (usually)

Validation makes only the checks on the content that a synchronization starts with, and it runs no content scan. So a plugin with no errors in the report can still fail or be skipped in a synchronization. For example, validation reports no error for files that the scan cannot check. When content scanning is on, a synchronization handles such files as follows:

* **An update to an existing plugin** is skipped if the synchronization finds the problem. The served version does not change.
* **A plugin that is new to the marketplace** is stored, but its scan ends `errored` and withholds it from members (see [If the scan ends in an error](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#errored-scans)).

The warning `marketplace_sync_plugin_not_scannable` is validation’s estimate that the files are [too repetitive for the scan](https://platform.claude.com/docs/en/manage-claude/plugins-api#repetitive-files). The report includes it even if your organization does not scan plugins, and a scan can end `errored` without it.

## Upload requirements

These rules apply to [Create a plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-plugin) and [Create a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version). When the server refuses an upload for breaking one, it returns `400` and stores no plugin or version, unless the rule says otherwise. That `400` has no `error_code` (see [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses)). Its `message` says what is wrong, but it might not list every problem.

The upload has this form:

* The upload is either one archive or a set of individual files.
* An archive is a ZIP file whose name ends in `.zip` or `.plugin`. It may wrap everything in one top-level folder.
* An archive must use DEFLATE or STORE compression. It cannot be encrypted or contain symbolic links.
* The upload cannot contain a file whose name ends in `.zip`. Packaged MCP servers (`.mcpb`, `.dxt`) are allowed.

The manifest follows these rules:

* The upload must contain exactly one manifest, at `.claude-plugin/plugin.json`, which must declare a `name`.
* `name` may contain lowercase letters (from any alphabet), digits, and hyphens, up to 64 characters. Uppercase letters, spaces, underscores, and other punctuation are rejected.
* `displayName` is at most 64 characters and `description` at most 500.

Skills, commands, and agents follow these rules. The rules for skills cover a skill in `skills/` or in a path that the manifest lists under `skills`:

* Every `SKILL.md` needs valid YAML frontmatter with a `name` and `description`, neither containing XML tags such as `<example>`.
* Two skills cannot share a name. Neither can two commands or two agents. A command or an agent in a subfolder of `commands/` or `agents/` has the subfolder in its name. The exception is a file or a subfolder that the manifest names directly.

Files and paths follow these rules:

* No file may be under a top-level `bin/` directory. Keep executables in another directory, as [Keep executables out of the top-level bin directory](https://claude.com/docs/plugins/org-sync#keep-executables-out-of-the-top-level-bin-directory) in the claude.ai documentation describes.
* File paths must be relative, contain no `..`, and use only letters, digits, spaces, and `_ . - / ( ) ,`.
* Two files cannot have paths that differ only in letter case, Unicode normalization, or trailing dots and spaces. For example, `Read.md` and `read.md` cannot both be uploaded.

These limits apply:

| What is limited | Limit |
| ----- | ----- |
| Request body | 200 MB. A larger body returns `413` with the error type `request_too_large`, not `400`. |
| Uncompressed files, in total | 200 MB |
| Number of files | 5,000. Anthropic can raise this limit. |
| Depth of a path | 12 levels, counting the file name and a top-level folder that wraps the archive |
| Length of a path | 472 characters, counting a top-level folder that wraps the archive |
| Length of a file name | 255 characters |
| Plugins in one marketplace | 1,000, counting plugins that this API does not list. Anthropic can raise this limit. |

The server makes other checks too, so an upload that follows every rule in this section can still be refused.

### Repetitive files

The content scan refuses a version whose files together unpack to more than 50 times the size of the archive that Anthropic stores for it. Anthropic can change this limit. While content scanning is on, an upload of such files returns `400`, and its `message` says that the files are too repetitive. Remove or shorten the repetitive file, which is often a log or a data file.

### Manifest values from a top-level skill file

A top-level `SKILL.md` adds to the manifest if its frontmatter declares plugin components under a manifest key, such as `commands` or `mcpServers`:

* The server merges those keys into the manifest, along with the frontmatter’s `description`, `version`, and `license`. The exception is `hooks`, which stay with the skill.
* The frontmatter’s `name` becomes the manifest’s `displayName`, cut to its first 64 characters.
* A `description` that the manifest takes from that `SKILL.md` is cut to its first 500 characters.
* `plugin.json` wins wherever both set a value.

## Unrecognized values

Every string value on this page and in [Troubleshoot the Plugins API](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting) (component types, `reach`, scan fields, marketplace `source`, error codes) might gain new values at any time. Treat a value you do not recognize as you would any unknown string rather than failing.

## Rate limiting

These limits apply to each organization:

| Requests | Limit |
| ----- | ----- |
| Reads: every `GET` endpoint on this page and marketplace validation | **300 requests per minute** |
| Writes: creating a plugin or version, changing the served version, deleting, setting or removing an installation setting, and updating a marketplace | **60 requests per minute** |
| Marketplace validation, across both endpoints | 10 requests per minute, in addition to the limit on reads. Both limits are checked before the request body is read. |

The limits are counted across all of your organization’s keys and are separate from your organization’s other Admin API limits. A read that passes `organization_id` counts against the limit of the organization the key was created in. If the key has no organization of its own, the read counts against the parent organization’s limit.

Requests over a limit return **429 Too Many Requests** with a `retry-after` header, which gives the number of seconds to wait. Responses include `anthropic-ratelimit-requests-*` headers for the limit that applies (on marketplace validation, its 10-per-minute limit; on a `429`, whichever limit refused the request).

An upload, a served-version change, or a validation can also return `429` with `retry-after` when the service briefly has no capacity for another one, and an upload returns `429` when your organization has exceeded its content-scan rate. Handle all of these the same way: wait for `retry-after`, then retry. Separately from these limits, send installation-setting writes for the same plugin one at a time: when several arrive at the same time, some can be answered with `503` and `x-should-retry: true`, and those are safe to send again after a second or two (see [Set an installation setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#set-an-installation-setting)).

## Pagination

List endpoints use an **opaque cursor**. The first request returns up to `limit` rows plus a `next_page` cursor. Pass the cursor unchanged as the `page` parameter on the next request, and repeat until `next_page` is `null`. Treat the cursor string as opaque: don’t parse, modify, or construct it yourself. [List plugins](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-plugins) might return a page with fewer than `limit` rows or with no rows while `next_page` is still set. A short or empty page is therefore not always the last one. In every SDK except PHP, the list iterators allow for this. The CLI also allows for this, except with `--format raw`. Both request the next page while `next_page` is set. In PHP and cURL, request each page yourself and pass its `next_page` as `page`.

`limit` defaults to 20 and has a minimum of 1. The maximum is 100 for plugins, installation settings, and shares, and 1,000 for versions and marketplaces. Every list is ordered newest first.

## Error responses

Error responses follow the standard shape documented in [Claude API errors](https://platform.claude.com/docs/en/api/errors). Quote the `request_id` from the response body when contacting support.

| Status | Meaning |
| ----- | ----- |
| 400 | Invalid input, or the operation does not apply to this plugin or marketplace (see each endpoint’s section). Also returned for a query parameter the endpoint does not recognize, and for an organization that is not a Claude Enterprise organization (`this endpoint is not supported for this organization type`). A request that does not send the `ce-plugins-2026-09-01` beta also returns `400` if its `anthropic-version` header is missing or invalid. Such a request also returns `400` if it sends a beta that the API does not recognize, a beta that your organization does not have access to, or two betas that conflict. |
| 401 | Missing `x-api-key` header, or the key is not recognized. |
| 403 | The key is missing the required scope, or the request uploads to, changes the served version of, or sets the default for a member’s plugin or personal marketplace. (Deleting a member’s plugin is allowed.) |
| 404 | Resource not found. Also returned when the API is not enabled for your organization, so that the endpoints read as nonexistent. |
| 409 | A name is taken, a version’s `content_scan` reads `processing`, or a conflicting upload is in progress. |
| 413 | The request body is over the size limit: 200 MB for an upload, 32 MB for marketplace validation. |
| 429 | Rate limit exceeded. See [Rate limiting](https://platform.claude.com/docs/en/manage-claude/plugins-api#rate-limiting). |
| 500 | Internal error. |
| 503 | Usually a temporary failure. Retry with backoff, up to a limit of your own, if the request is safe to repeat (see the list after this table). For installation-setting writes, see [Set an installation setting](https://platform.claude.com/docs/en/manage-claude/plugins-api#set-an-installation-setting). |

After a `500`, a `503`, or a lost response, what you can repeat depends on the request:

* **An upload:** It might have been stored. Read [If an upload fails](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retrying-uploads) before you send it again.
* **Reading, validating, changing the served version, or setting an installation setting or a marketplace default:** Safe to repeat.
* **Deleting a plugin or removing an installation setting:** A repeat returns `404` if the first request succeeded. Treat that as success if the IDs in the request are right.

When one status has several causes that you would handle differently, the error also carries `error.details.error_code`, and `error.details.plugin_id` or `error.details.plugin_version_id` when the cause involves one:

```json
{
  "type": "error",
  "error": {
    "type": "invalid_request_error",
    "message": "...",
    "details": {
      "error_code": "plugin_name_taken",
      "plugin_id": "plugin_01Hq3vX8kZcN2mB7pR4tY9wL"
    }
  },
  "request_id": "req_018EeWyXxfu5pfWkrYcMdjWG"
}
```

| `error_code` | Status | Meaning and what to do |
| ----- | ----- | ----- |
| `plugin_name_taken` | 409 | The marketplace already holds this name. `details.plugin_id` is the plugin that holds it, and someone else might have made it. To see who, [get the plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#get-a-plugin) and read its `created_by`, which is `null` when no creator is recorded. Upload versions to it only if it is the plugin you meant to update. Otherwise, or when `plugin_id` is absent, upload under another name. |
| `skill_name_taken` | 409 | The plugin is in the library marketplace and one of its skills has the name of an organization skill. `details.skill_name` names it. Retry with an upload or a version that has no skill of that name. You can also remove the organization skill in claude.ai. |
| `registration_pending` | 503 | The files were stored, but the plugin’s skills could not yet be made available to members. See [If an upload returns `registration_pending`](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#run-the-registration-again). |
| `scan_pending` | 409 | The version’s `content_scan` reads `processing`. Retry once the scan finishes. |
| `scan_failed` | 400 | The version’s scan blocks it, so it cannot be served (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)). Choose another version or see [If the scan blocks a version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#if-the-scan-blocks-a-version). |
| `cmek_key_disabled`, `cmek_key_network_blocked` | 400 | Your organization’s customer-managed encryption key is unavailable. See [Customer-managed encryption keys](https://platform.claude.com/docs/en/manage-claude/plugins-api#customer-managed-encryption-keys). |
| `sandbox_egress_restricted` | 403 | The request came from a sandbox in which Claude runs code, and that sandbox has restricted network access. Send the request from outside the sandbox. |
| `unsupported_charset` | 400 | On an upload or `validate_archive`, the request’s `Content-Type` header names a charset other than UTF-8, ISO-8859-1, or US-ASCII. Send the request with no charset, or with one of these. |

New codes might be added. Treat a code you do not recognize the way you treat its status.

## Troubleshooting

If a content scan blocks a version or an upload fails, see [Troubleshoot the Plugins API](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting).

## Activity Feed events

Writes through this API are recorded on your organization’s Compliance API Activity Feed (see [Query the Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed)), attributed to the API key as an `api_actor` carrying its `apikey_` ID. The same actor appears in `created_by` on the plugins and versions the key creates. A write that changes no field or setting records nothing.

| Event | Emitted when |
| ----- | ----- |
| `claude_plugin_created` | A plugin is created by an upload (here or in claude.ai) or by an accepted request to publish. A plugin created by a Git synchronization emits only `claude_plugin_version_created`. |
| `claude_plugin_version_created` | A version is stored. Versions stored by a Git synchronization are attributed to a `system_actor`. |
| `claude_plugin_updated` | A new version is uploaded to an existing plugin. |
| `claude_plugin_served_version_updated` | The served version changes. |
| `claude_plugin_deleted` | A plugin is deleted on its own, here or in claude.ai. |
| `plugin_installation_preference_updated` | An installation setting is set or removed. |
| `marketplace_created` | The first upload creates the library marketplace. |
| `marketplace_updated` | A marketplace’s default installation setting changes, or an administrator or owner starts a synchronization in claude.ai. |
| `marketplace_deleted` | A marketplace is deleted in claude.ai together with its plugins (no per-plugin events). |
| `claude_plugin_archive_accessed` | A member-owned plugin’s archive is downloaded. A record is not guaranteed (see [Download a version’s files](https://platform.claude.com/docs/en/manage-claude/plugins-api#download-a-versions-files)). No other read through this API is recorded. |
| `claude_plugin_security_scan_completed` | A content scan ends with `status: completed`, whatever its `assessment`. A scan that ends `errored` emits no event. |

The plugin, version, and marketplace IDs in these events are the same IDs this API returns. An event can also name a marketplace that this API does not list, such as a marketplace of plugins that Anthropic publishes. `plugin_installation_preference_updated` identifies the plugin by its `name` and `marketplace_id` rather than its `id`. In `claude_plugin_security_scan_completed`, `plugin_version` is not a version ID, and no field of a [plugin version](https://platform.claude.com/docs/en/manage-claude/plugins-api#plugin-versions) corresponds to it.

Changing a marketplace’s default installation setting records one `marketplace_updated` event. It records no per-plugin events, even though the organization-wide value of every plugin that inherits the default changes.

Shares given or withdrawn in claude.ai appear on the feed as `role_assignment_granted` and `role_assignment_revoked` events. This API does not report deletions: a deleted plugin is absent from the next list. A plugin removed by a Git synchronization, by deleting its marketplace (one `marketplace_deleted` event), or by deleting a member’s account or the organization emits no per-plugin event, so re-list the full inventory periodically to catch removals.

## Customer-managed encryption keys

If your organization uses a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek), a version’s files and five of its fields are encrypted with it: `display_name`, `description`, `manifest_version`, `release_notes`, and `components`. While the key is unavailable, the following applies:

* Reads and lists normally still succeed, with those five fields returned as `null`. The other fields are returned as usual.
* The `null` values can appear on every plugin and version in the response, so a `null` there does not show that none was declared.
* Archive downloads, creates, version creates, and served-version changes return `400` with `cmek_key_disabled` or `cmek_key_network_blocked`.
* Deleting a plugin in the library marketplace can return `400 cmek_key_disabled`. The plugin is then not deleted, because its skills must first be withdrawn from claude.ai and that needs the key. Installation settings work normally.
* Any of these requests can also return `503` (see [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses)).

Restoring the key clears all of these.

## See also

<CardGroup cols={2}>
  <Card title="Admin API keys and tokens" href="https://platform.claude.com/docs/en/manage-claude/admin-api-keys">
    Where your primary owner creates a scoped key.
  </Card>

  <Card title="User management" href="https://platform.claude.com/docs/en/manage-claude/user-management">
    The group endpoints that supply the `rbac_group_` IDs used in installation settings.
  </Card>

  <Card title="Compliance API Activity Feed" href="https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed">
    Where to query the events that this API emits.
  </Card>

  <Card title="Analytics APIs" href="https://platform.claude.com/docs/en/manage-claude/analytics-api">
    Plugin and skill usage reporting for Claude Enterprise.
  </Card>
</CardGroup>
