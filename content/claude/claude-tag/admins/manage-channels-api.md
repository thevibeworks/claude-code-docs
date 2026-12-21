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

# Manage channels with the API

> Turn Claude Tag on or off in a Slack channel, set its instructions and model, and check which settings apply, from your own systems.

With the Claude Tag API, your own systems can set up Slack channels for Claude and change their settings. For example, an approval workflow can turn Claude on in each channel that it approves.

The API is in beta and available to organizations on a Claude Enterprise plan. To give a channel tools and credentials, see [Manage bundles with the API](https://claude.com/docs/claude-tag/admins/manage-bundles-api.md).

## Get an API key

Only your organization's primary owner can create the key, in [**Organization settings > API**](https://claude.ai/admin-settings/api-access). Give it the `read:claude_tag` and `write:claude_tag` scopes, and save it in the `ANTHROPIC_API_KEY` environment variable, which the examples on this page read.

> [!WARNING]
>
> A key with the `write:claude_tag` scope can also change credentials and network access, and delete a channel's data. Limit who holds one.

## Set up a channel

Send the workspace and channel IDs that Slack uses, with any [settings](#channel-settings) that you want. Both IDs are in the channel's address when you open Slack in a browser, such as `https://app.slack.com/client/T01ABCD2EFG/C05HJKL6MNP`. If the first ID there starts with `E`, open Slack with the workspace's own URL to see the one that starts with `T`.

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d '{
    "slack": {
      "workspace_id": "T01ABCD2EFG",
      "channel_id": "C05HJKL6MNP"
    },
    "settings": {
      "enabled": true,
      "instructions": "Answer in the language of the question."
    }
  }'
```

The response holds the channel's `id`, which starts with `slch_`. Save it as `CHANNEL_ID` for the other examples. If the channel is already set up, the request applies your settings and returns the same channel, so it's safe to repeat.

This request doesn't add Claude to the channel in Slack. Someone in the channel still does that. For a private channel, add Claude in Slack first.

### Turn Claude on only in approved channels

To turn Claude off in every other channel, start in claude.ai:

1. An Owner opens the [**Slack** page](https://claude.ai/admin-settings/claude-tag/channels/slack) in Claude Tag settings and turns off the switch at the top of the **General** tab. The switch at the top of Claude Tag settings is different, and turns Claude off in approved channels too.
2. They [reset each workspace and channel that has its own setting](https://claude.com/docs/claude-tag/admins/restrict-access.md#limit-claude-tag-to-specific-channels), because those stay on.
3. Your approval system sets up each approved channel with `enabled` set to `true`.

One-to-one DMs, channels with guests, and shared channels need more than these steps. See [Limit Claude Tag to specific channels](https://claude.com/docs/claude-tag/admins/restrict-access.md#limit-claude-tag-to-specific-channels) for each.

## Change a channel's settings

Send only the settings that you want to change. This example turns Claude off in the channel:

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels/$CHANNEL_ID" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d '{"settings": {"enabled": false}}'
```

In a channel shared across Enterprise Grid workspaces, [use other controls](https://claude.com/docs/claude-tag/admins/restrict-access.md#limit-claude-in-a-channel-shared-across-workspaces) to keep Claude out.

### Channel settings

You can send these in `settings`:

| Setting | What it controls |
| :- | :- |
| `enabled` | Whether Claude is on: `true` or `false` |
| `instructions` | Guidance that Claude reads in every session, up to 8,192 characters |
| `model` | The [model](https://platform.claude.com/docs/en/models/overview) that new sessions start on |
| `environment_id` | The [environment](https://claude.com/docs/claude-tag/admins/customize.md#configure-the-environment-for-a-scope) that sessions run in |
| `guest_policy` | What Claude does [while a Slack guest is in the channel](https://claude.com/docs/claude-tag/admins/restrict-access.md#restrict-guest-channels), and in channels shared with another company: `{"type": "restrict"}`, `{"type": "channel_only"}`, or `{"type": "allow"}` |
| `reply_mode` | [When Claude replies](https://claude.com/docs/claude-tag/users/when-claude-responds.md): `{"type": "automatic"}`, `{"type": "mention_only"}`, `{"type": "always_awake"}`, or `{"type": "thread"}` |

To go back to the value from the workspace or the **Slack** page, send `null`. You can't clear `reply_mode`, so send `{"type": "automatic"}` instead. Some values aren't available in every channel or organization.

## Check which settings apply

A channel also gets settings from its workspace and from the **Slack** page. To see the result, add `include_inherited=true`:

```bash theme={null}
curl \
  "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels/$CHANNEL_ID?include_inherited=true" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21"
```

In the response, `settings` holds the values that apply, and `sources` shows where each one comes from.

## Find a channel's ID

If you didn't save a channel's `id`, look it up with the IDs that Slack uses:

```bash theme={null}
curl \
  "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels?slack_workspace_id=T01ABCD2EFG&slack_channel_id=C05HJKL6MNP" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21"
```

The channel is in `data`, which is empty if the channel isn't set up. To list every channel that's set up in the workspace, leave out `slack_channel_id`.

## Remove a channel

To keep Claude out of a channel, set `enabled` to `false` instead of removing it. A removed channel goes back to the workspace's settings, which can turn Claude on again.

> [!WARNING]
>
> Removing a channel can't be undone. It deletes the channel's settings, bundle attachments, sessions, transcripts, memory, routines, and artifacts in Claude Tag. It doesn't change the channel in Slack.

Turn Claude off in the channel first, and then remove it:

```bash theme={null}
curl -X DELETE \
  "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels/$CHANNEL_ID" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21"
```

## Endpoints

Each path starts with `https://api.anthropic.com/v1/organizations/claude_tag`. Lists return 20 items by default. To get the next page, send the response's `next_page` value as the `page` parameter, until `next_page` is `null`.

| Request | What it does |
| :- | :- |
| `GET /slack_channels` | Lists a workspace's channels, or finds one |
| `POST /slack_channels` | Sets up a channel |
| `GET /slack_channels/{id}` | Reads a channel's settings |
| `POST /slack_channels/{id}` | Changes a channel's settings |
| `DELETE /slack_channels/{id}` | Removes a channel, which you can't undo |
| `GET /slack_workspaces` | Lists your workspaces |
| `GET /slack_workspaces/{id}` | Reads a workspace's settings |
| `POST /slack_workspaces/{id}` | Changes a workspace's settings, which its channels inherit |

A workspace takes the same settings as a channel, except `reply_mode`.

## Errors

Some errors have a code in `error.details.error_code`, and this table lists the common ones:

| Error | What to do |
| :- | :- |
| `404` with no code | Check the IDs and the `anthropic-beta` header. When you set up a channel, also check that Claude's Slack app is installed and can see the channel. |
| `api_key_scope_missing` | Use a key with the scope that the request needs: `read:claude_tag` for `GET`, and `write:claude_tag` for `POST` and `DELETE`. |
| A code that starts with `slack_channel_set_up_` | The channel was set up, but your settings weren't saved. Correct them and send the request again. |
| `slack_channel_enabled` | Set `enabled` to `false` before you remove the channel. |
| `compliance_configuration_restricted` | Your organization can't make this change, for example because it uses zero data retention. |

## Related resources

* [Claude Tag API guide](https://platform.claude.com/docs/en/manage-claude/claude-tag-api): every setting in detail, rate limits, and Terraform
* [Manage bundles with the API](https://claude.com/docs/claude-tag/admins/manage-bundles-api.md): give a channel tools, credentials, and network access
* [Customize Claude Tag](https://claude.com/docs/claude-tag/admins/customize.md): the same settings in claude.ai
