---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Manage the configuration with the Admin API

> Read and replace your Enterprise Admin Console configuration as one JSON document, so you can keep it in version control and apply it from a pipeline.

The configuration that you edit in the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) is also available as one JSON document through the Admin API. You can keep it in version control and apply it from a pipeline.

## Create an Admin API key

1. As the Primary Owner, sign in at [claude.ai](https://claude.ai) and switch to your Claude Desktop deployment's organization.
2. Go to **Organization settings > API** and click **Create key**.
3. Name the key. Select the `read:desktop_config` scope to read the configuration and `write:desktop_config` to replace it. If the scopes are missing, check that you are in the right organization.
4. Copy the key, because you can't view it again.

The examples run in your terminal and read the key from the `ANTHROPIC_ADMIN_KEY` environment variable. They use `--fail-with-body`, which needs curl 7.76 or later. With an older curl, use `--fail`, which discards the error message.

## Read the configuration

Save the configuration to `desktop-config.json`:

```bash theme={null}
curl -sS --fail-with-body https://api.anthropic.com/v1/organizations/desktop_config \
  -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -o desktop-config.json.tmp \
  && mv desktop-config.json.tmp desktop-config.json
```

On an error, your saved copy is kept and the message is in `desktop-config.json.tmp`.

The response has these fields:

| Field | Contents |
| - | - |
| `config` | The organization-wide configuration, in the nested [v2 bootstrap format](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#response-schema). [Header values](#stored-header-values) appear as a placeholder. |
| `status` | `active` or [`disabled`](#disable-the-configuration) |
| `group_settings` | An object whose `entries` list holds the [per-group permission policies](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) in rank order, highest first, each with a `group_id` and its `config`. A `group_id` that matches no group is accepted and applies to nobody until a group with that ID exists. |
| `adds`, in an entry of `group_settings` | Optional. By default, a `plugins.marketplaces` list in the entry's `config` replaces the organization-wide list for the group. To give the group the marketplaces from both lists, set `adds` to `["plugins.marketplaces"]`. |
| `version` | An integer that increases with every change. |
| `checksum` | A digest of `config` and `group_settings` as returned. It leaves out `status`, so compare `version` to detect changes. |
| `updated_at` | The time of the last change. |

## Replace the configuration

A write replaces the whole document and accepts only these fields:

* **`config`, `status`, and `group_settings`**: send all of them, even the parts you aren't changing
* **`expected_version`**: the `version` you read, or `0` if nothing is saved yet. The write fails with `409` if anyone changed the configuration after you read it. Without this field, the last writer wins.

Sending `version`, `checksum`, or `updated_at` returns `400`, so the `jq` command removes them:

```bash theme={null}
jq -e 'select(.version != null) | {config, status, group_settings, expected_version: .version}' \
  desktop-config.json > update.json
# Edit update.json, then:
curl -sS --fail-with-body -X POST https://api.anthropic.com/v1/organizations/desktop_config \
  -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d @update.json
```

A successful write returns the stored document. Sending `update.json` unedited doesn't create a new version.

A write goes through the same server checks as a save in the admin console, but the console checks more before it saves. A write can therefore store a connection that users' apps can't use. Put every setting your provider requires in `config`, including [how users authenticate](https://claude.com/docs/third-party/claude-desktop/admin-console.md#choose-how-users-authenticate-to-your-provider).

Users' apps [pick up the change](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-updates) as they do a change saved in the console. Owners receive an email alert when a write changes where users' apps connect or sign in, what can run on their devices, or the `status`. The alert names the key by its ID (`apikey_…`).

### Stored header values

Header values you save are never returned. In every `headers` or `customHeaders` map, each stored value reads as the placeholder `[stored on server - enter a new value to replace]`. Sending the placeholder back keeps the stored value.

Send the actual value in these cases, or the write fails with `400`:

* Nothing is stored under that header name yet (a first write, or a renamed header or server)
* The same write changes where those headers are sent, for example with a new `baseUrl`

### Disable the configuration

> [!WARNING]
>
> Setting `status` to `disabled` stops serving the configuration to users' apps, as if none had been saved. A running app isn't interrupted. At its next launch it shows a **Restart required** prompt whose **Restart** button returns the device to standard Claude Desktop, signed out. New sign-ins also stay in standard Claude Desktop.

To serve the configuration again, write `status` as `active`, or go to **Organization settings > Desktop 3P > Connection** and click **Turn on** in the banner. Users who clicked **Restart** then [sign in again](https://claude.com/docs/third-party/claude-desktop/admin-console.md#user-sign-in-steps).

## Admin API errors

| Status | Meaning |
| - | - |
| `400` | The server refused the document. The message names the field and the rule, for example `config.inference.baseUrl: must not embed credentials in the URL`. Nothing is stored. |
| `401` | The key in `x-api-key` is unknown, deleted, disabled, or expired. |
| `403` | The key lacks the scope the request needs, or isn't an organization-level key. For a missing scope, the message lists the scopes the key has and the one required. |
| `404` | The key was created in an organization other than your Claude Desktop deployment's, the `x-api-key` header is missing or its key is malformed, or (on a read) no configuration has been saved yet. |
| `409` | `expected_version` is not the current version. Read the configuration again and reapply your change. |
| `429` | Admin API requests share a per-organization limit of 100 requests per minute, as described under [Rate limits](https://platform.claude.com/docs/en/manage-claude/user-management#rate-limits). Retry after the number of seconds in the `retry-after` header. |
