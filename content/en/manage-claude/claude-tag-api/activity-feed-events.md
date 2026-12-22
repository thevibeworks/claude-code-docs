---
title: Claude Tag Activity Feed events
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/activity-feed-events
description: The events that a Claude Tag change records and how to read their fields.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

A change to Claude Tag records the same Activity Feed events whether it’s made with the [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api) or in claude.ai. [Query the Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) once to find changes made in either place.

## When a change is recorded

The Activity Feed records a change while the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) is on for your organization. It records nothing for the following:

* Changes made before the Compliance API was first turned on or while it’s off
* `GET` requests
* Requests that change nothing
* Requests refused before anything is stored

If a request to change a [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles) returns `503`, the feed might not match what was stored:

* **Repositories:** The request can record an event whose [list of repository changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/activity-feed-events#repository-changes) is empty.
* **Plugins:** The request might record no event.

To check, read the Bundle’s [repository lists](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#read) or [plugin list](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-plugins#read).

## Event types

In event names, an agent is a Slack channel or Slack workspace, and a proxy profile is a Bundle.

| Event | Recorded when |
| ----- | ----- |
| `ccr_agent_created` | A channel or workspace is [set up](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#set-up-and-ownership) |
| `ccr_agent_slack_binding_created` | A channel or workspace is set up and tied to its Slack IDs |
| `ccr_agent_updated` | A setting changes on a channel or workspace |
| `ccr_agent_deleted` | A channel or workspace is removed |
| `ccr_agent_proxy_profile_bound` | A Bundle is attached |
| `ccr_agent_proxy_profile_unbound` | A Bundle is detached |
| `ccr_agent_proxy_profile_updated` | A Bundle’s instructions, repositories, or plugins change |

These rules also apply:

* A request that sets a channel up records both setup events. That includes one that returns a [channel setup error](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#setup-settings-refused), because it set the channel up first.
* Attaching a Bundle with the API records only `ccr_agent_proxy_profile_bound`.
* Removing a channel also detaches its Bundles, with no event for each Bundle. Treat `ccr_agent_deleted` as detaching them all.

For all of an event’s fields, see [Query compliance activities](https://platform.claude.com/docs/en/api/compliance/activities/list).

## IDs in events

In an event from the Claude Tag API, the actor is an `api_actor` with the `apikey_` ID of your [Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys).

Events identify a channel or workspace by an agent ID, prefixed `cagt_`. No response of the Claude Tag API holds that ID. To match it to Slack’s own IDs, find its `ccr_agent_slack_binding_created` event, if the feed recorded one.

Each `ccr_agent_proxy_` event on this page holds the Bundle’s `id` in `profile_id`. Events also hold these IDs:

| Event | IDs |
| ----- | ----- |
| `ccr_agent_created`, `ccr_agent_updated`, `ccr_agent_deleted` | The agent ID in `agent_id` |
| `ccr_agent_slack_binding_created` | The agent ID in `agent_id`, and Slack’s own IDs in `slack_team_id` and `slack_channel_id` (empty for a workspace) |
| `ccr_agent_proxy_profile_bound`, `ccr_agent_proxy_profile_unbound` | The agent ID in `scope_id` |

## Setting changes

`ccr_agent_updated` lists which [Claude Tag settings](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#settings) changed in `updated_fields`, under the feed’s own names.

| Setting | Name in `updated_fields` |
| ----- | ----- |
| `enabled` | `slackbot_version` |
| `instructions` | `system_prompt_addendum` |
| `model` | `default_model` |
| `environment_id` | `default_environment_id` |
| `guest_policy` | `guest_policy` |
| `reply_mode` | Both `self_sleep` and `wake_level` on every change |

### The `is_virtual` name

`updated_fields` can hold `is_virtual` beside the changed settings, although it names no setting. It means that nobody had stored a setting or attached a Bundle there before your API request. It appears for the following:

* A channel that had no settings when it was set up, for example, by Claude’s first use, a person adding Claude, or the API
* A workspace in which Claude was never used, unless connecting its Enterprise Grid set it up

For `is_virtual`, these don’t count as stored settings:

* The starting model of a code channel (a channel started from another channel)
* A reply mode that a person chose in Slack, even when a read returns it

## Bundle changes

`ccr_agent_proxy_profile_updated` also lists what changed in `updated_fields`.

| Part of the Bundle | Name in `updated_fields` |
| ----- | ----- |
| Instructions | `system_prompt_addendum` |
| Repositories | `github_installation_permissions` |
| Plugins | `plugin_ids` |

The event doesn’t hold the text of the instructions.

### Repository changes

The event’s `github_access_changes` field has one item for each GitHub organization whose access changed. An item’s fields include these:

| Fields | What they hold |
| ----- | ----- |
| `repos_added`, `repos_removed` | Names of repositories that gained or lost write access |
| `repo_ids_added`, `repo_ids_removed` | GitHub IDs of those repositories |
| `repos_truncated` | `true` when a long list of write access changes was cut |
| `read_only_repo_ids_added`, `read_only_repo_ids_removed` | GitHub IDs of repositories that became or stopped being read-only |
| `read_only_repo_ids_truncated` | `true` when a long list of read-only changes was cut |

Rely on the IDs because a name can be out of date.

When a change adds or removes an [`owner/*` entry](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#entry-forms), the item lists no repositories that gained or lost write access. Read `access_mode` and `previous_access_mode` instead. Their value `all` means `owner/*`.

Removed repositories appear only by ID in these cases:

* The change used the API, and your organization stores data outside the US.
* Your organization uses, might use, or couldn’t be checked for a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek).

### Plugin changes

The event’s `plugin_ids_added` and `plugin_ids_removed` fields each list up to 100 plugins. `plugin_ids_incomplete` is `true` when the lists might leave some plugins out, as in these cases:

* A list was cut at 100 plugins.
* An entry removed from the Bundle wasn’t a valid plugin ID.
* Your organization uses a customer-managed encryption key or couldn’t be checked for one. Both lists can then be empty.

An event with no `plugin_ids_incomplete` value doesn’t name the plugins that changed.
