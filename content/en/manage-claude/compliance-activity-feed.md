---
title: Query the Activity Feed
url: https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed
description: Retrieve, filter, and paginate your organization's Compliance API Activity Feed.
---

<Note>
  To enable the Compliance API, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access).
</Note>

<Check>
  **Required scope:** `read:compliance_activities` on the Compliance Access Key or Admin API key.

  Both Compliance Access Keys (`sk-ant-api01-...`) carrying this scope and Admin API keys (`sk-ant-admin01-...`) can call the Activity Feed. See [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access) for the conditions under which each key type carries the scope.
</Check>

The Activity Feed records authentication, chat, file, project, administrative, and platform activity across your organization and returns it in reverse chronological order.

* **Availability:** Activities are queryable within 1 minute of occurring, with two exceptions. Some `ccr_session_deleted` activities take longer; see [Understand the Activity object](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#understand-the-activity-object). Security posture activities can also take longer; see [Send Security posture events to your SIEM](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/send-events#run-it-on-a-schedule).
* **Retention:** Activities are retained for 6 years.
* **No backfill:** Recording begins when the Compliance API is first enabled for your organization. Earlier activity is not backfilled.
* **Access Transparency:** If your organization is enrolled in [Access Transparency](https://platform.claude.com/docs/en/manage-claude/access-transparency), those events are recorded even while the Compliance API is off, so the feed can include some from before it was first enabled.

```bash cURL
curl --fail-with-body -sS \
  "https://api.anthropic.com/v1/compliance/activities?limit=1" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"
```

```json Response
{
  "data": [
    {
      "id": "activity_01DeFgHjKmNpQrStUvWxYzAb",
      "created_at": "2026-04-10T08:09:10Z",
      "organization_id": "org_01Wv6QeBcDfGhJkLmNpQrSt8",
      "organization_uuid": "abcdef01-2345-6789-abcd-ef0123456789",
      "actor": {
        "type": "user_actor",
        "email_address": "user@example.com",
        "user_id": "user_01TuVwXyZaBcDeFgH2JkLmN4",
        "ip_address": "192.0.2.34",
        "user_agent": "Mozilla/5.0..."
      },
      "type": "claude_chat_created",
      "claude_chat_id": "claude_chat_01CdEfGhJkMnPqRsTuVwXyZa",
      "claude_project_id": "claude_proj_01KGp4eZNug9ri4kE35RSppq"
    }
  ],
  "has_more": true,
  "first_id": "activity_01DeFgHjKmNpQrStUvWxYzAb",
  "last_id": "activity_01DeFgHjKmNpQrStUvWxYzAb"
}
```

On [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed) and [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), use the platform’s base URL and credentials instead of a key. See [How the Compliance API works](https://platform.claude.com/docs/en/manage-claude/compliance-api#how-the-compliance-api-works).

## Filter activities

Filter by organization, actor, activity type, or a `created_at` time window using the dotted sub-parameters `created_at.gte`, `.gt`, `.lte`, and `.lt`. See the [API reference](https://platform.claude.com/docs/en/api/compliance/activities/list) for each parameter’s type and accepted values.

Repeatable parameters use array-bracket query syntax: pass `activity_types[]=...`, `actor_ids[]=...`, or `organization_ids[]=...` once for each value. A request that filters by `organization_ids[]` does not return [activities that belong to an account](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#activities-that-belong-to-an-account). To read an organization’s sign-ins and sign-outs, use a key restricted to it; see [Activities copied to each organization](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#activities-copied-to-each-organization).

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/activities" \
  --data-urlencode "activity_types[]=claude_file_uploaded" \
  --data-urlencode "activity_types[]=claude_chat_created" \
  --data-urlencode "created_at.gte=2026-04-01T00:00:00Z" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"
```

The Activity Feed produces hundreds of distinct activity types. See [Query compliance activities](https://platform.claude.com/docs/en/api/compliance/activities/list) in the API reference for the full list of values that `activity_types[]` accepts.

## Paginate results

Activities are returned newest first, with ties in `created_at` broken by activity ID, and capped at `limit` results in each response (default 100, max 5,000). See the [API reference](https://platform.claude.com/docs/en/api/compliance/activities/list) for the full response schema.

The Compliance API uses two pagination schemes depending on the endpoint family:

| Endpoint family | Sort order | Scheme | Parameters |
| ----- | ----- | ----- | ----- |
| Activities | Newest first | Cursor | `after_id`, `before_id` (returned as `first_id`, `last_id`) |
| Chats and chat messages | Oldest first | Cursor | `after_id`, `before_id` (returned as `first_id`, `last_id`) |
| Organizations, projects, project attachments, users, roles, role permissions, groups, group members | Endpoint-specific | Page token | `page` (returned as `next_page`) |
| Local and remote sessions and session messages | Sessions newest first; messages oldest first by default | Page token | `page` (returned as `next_page`) |

Files do not paginate: they are retrieved individually by ID.

Pagination cursors and page tokens are opaque strings: pass them back unchanged. Their internal format is not stable, and parsing them will break without notice. Only one of `after_id` or `before_id` may be set in each request, and both schemes return `has_more` so you know when to stop. The session endpoints (local and remote) are the exception: they return `next_page` without `has_more`, so stop when `next_page` is `null`.

To page through activities:

* Pass the response’s `last_id` as `after_id` to advance to the next page in result order. With activities sorted newest first, the next page contains older entries.
* Pass `first_id` as `before_id` to return to the previous page.
* Stop when `has_more` is `false`. A page can hold fewer than `limit` activities while `has_more` is `true`.

The cursor parameter sets the page direction; the endpoint’s sort order sets the time direction. The same `after_id` parameter reaches older activities here. Chats sort oldest first; see [Retrieve and delete chats, files, and projects](https://platform.claude.com/docs/en/manage-claude/compliance-content-data) for the cursor semantics there.

<Note>
  **Cursors are safe to reuse on retry.** A cursor or page token from a successfully returned page remains valid; a request that fails (5xx, timeout, network error) does not advance your position. Retry the same request with the same cursor. Only move to the next cursor after you have stored the page it points past.

  Page tokens on the local session endpoints are the exception over longer pauses. On the [local session messages endpoint](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-a-local-session-transcript), a walk’s `page` tokens expire 24 hours after its first page (a walk is one pass through the pages), so finish or resume within that window, or restart without the `page` parameter. On the [local session list](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions), an older `page` token is still accepted but is re-evaluated against the current retention boundary and can skip sessions, so complete list walks within 24 hours as well.
</Note>

```bash cURL
# Fetch the first page (newest activities first).
curl --fail-with-body -sS \
  "https://api.anthropic.com/v1/compliance/activities?limit=2" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"

# LAST_ID is the last_id from the first response. Pass it back unchanged to fetch the next (older) page.
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/activities" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --data-urlencode "limit=2" \
  --data-urlencode "after_id=$LAST_ID"
```

A production **backfill** loop pages through older activities by driving iteration off `has_more` and `last_id`:

1. Start from your stored cursor (or omit `after_id` to start from the beginning).
2. Page through with `after_id=<last_id>` until `has_more` is `false`.
3. Persist the final `last_id` only after you’ve stored every page it covers.

```text
cursor = stored_cursor
loop:
  if cursor is not null:
    page = GET /v1/compliance/activities?after_id={cursor}&limit=100
  else:
    page = GET /v1/compliance/activities?limit=100
  store(page.data)
  if page.last_id is not null:
    cursor = page.last_id
  if not page.has_more: break
persist(cursor)
```

## Understand the Activity object

Every entry in `data` is an Activity with this top-level shape:

| Field | Type | Description |
| ----- | ----- | ----- |
| `id` | string | Unique identifier for the activity. |
| `created_at` | RFC 3339 string | When the activity occurred. |
| `organization_id` | string or null | Organization where the activity occurred, or `null` for events not tied to an organization, such as [activities that belong to an account](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#activities-that-belong-to-an-account). On a [copy of an activity](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#activities-copied-to-each-organization), the organization it was copied to. |
| `organization_uuid` | string or null | Same scoping as `organization_id`, expressed as a UUID. |
| `actor` | Actor union | Who or what performed the activity. See the following actor table. |
| `type` | string | The activity type, for example `claude_chat_created`. |
| *additional fields* | varies | Type-specific fields, for example `claude_chat_id` on chat events or `claude_file_id` on file events. See [Query compliance activities](https://platform.claude.com/docs/en/api/compliance/activities/list) in the API reference for the per-type field list. |

The `actor` field is a discriminated union. The `type` discriminator tells you which other fields are present:

| `actor.type` | When it appears | Key fields |
| ----- | ----- | ----- |
| `user_actor` | A signed-in claude.ai or Claude Console user took the action. Processes Anthropic runs on the user’s behalf can also appear as this type; see the paragraph after this table. | `email_address`, `user_id`, `ip_address`, `user_agent` |
| `api_actor` | A request called the Claude API or the Compliance API with a customer-issued API key. Compliance API calls produce this actor type for both Compliance Access Keys and Admin API keys. | `api_key_id`, `ip_address`, `user_agent` |
| `admin_api_key_actor` | An organization admin used an Admin API key to manage users, invites, workspaces, or API keys. | `admin_api_key_id`, `ip_address`, `user_agent` |
| `unauthenticated_user_actor` | An action occurred before sign-in completed, for example `sso_login_initiated`. | `unauthenticated_email_address`, `ip_address`, `user_agent` |
| `anthropic_actor` | Anthropic acted on the organization, for example through internal tooling. | `email_address` (always `null`; present for shape consistency with `user_actor`, because Anthropic operators are not represented by individual email) |
| `system_actor` | Automated background processing performed by Anthropic systems, acting without a user or customer credential. | `service` (nullable; the name of the automated process that performed the action, when known) |
| `scim_directory_sync_actor` | An identity provider (such as Okta, Microsoft Entra ID, or JumpCloud) pushed a change through SCIM directory sync. | `workos_event_id`, `directory_id`, `idp_connection_type` (nullable; for example `OktaSCIMV2`, `AzureSCIMV2`) |

A `user_actor` activity does not always mean the user took the action. Processes that Anthropic runs on a user’s behalf can appear as `user_actor` for that user rather than as `system_actor`.

On the memory activities `platform_memory_store_created`, `platform_memory_created`, `platform_memory_updated`, and `platform_memory_deleted`, an `ip_address` of `0.0.0.0` means that no client address was recorded. That value does not show whether the user or Anthropic acted.

A `claude_*_viewed` activity means a Claude app loaded content, not that a person viewed it. Types such as `claude_chat_viewed`, `claude_file_viewed`, and `claude_project_viewed` are recorded each time a Claude app loads the chat, file, or project from Anthropic’s servers. Repeated loads are not deduplicated. The web, desktop, and mobile apps load content at different moments, sometimes in the background, and can display a cached copy without loading it. Counts of these activities vary by platform as a result, and they do not correspond to messages sent or screens viewed.

A missing `*_deleted` activity does not mean the content still exists. When your organization’s retention policy deletes a chat, project, or published artifact, the Activity Feed records no `claude_chat_deleted`, `claude_project_deleted`, or `claude_published_artifact_deleted` activity. An admin’s change to the policy is recorded as a `data_retention_periods` update in `claude_organization_settings_updated`.

A `ccr_session_deleted` activity records the deletion of a session in the cloud. It can take hours or days to arrive after the Compliance API or your retention policy deletes the session’s chat. Its `created_at` is the time of the deletion, so to collect it, query older time windows again and deduplicate on `id`. Sessions that are deleted because a user deleted a scheduled task get no such activity; see [Limits for scheduled tasks](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#limits-for-scheduled-tasks).

Activities such as `claude_organization_settings_updated` record a change that someone saves to a setting. When Anthropic changes a setting’s default, the Activity Feed records no activity. For a setting’s current value, call [Get effective organization settings](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#get-effective-organization-settings).

Activities about a file, project document, or artifact do not include its name or title. As of September 24, 2026, the `filename` and `title` fields on these activities are always `null`, an empty string, or omitted, including on activities recorded before that date. To look up a name or title, pass the activity’s `claude_file_*`, `claude_proj_doc_*`, or `claude_artifact_version_*` ID to the matching metadata endpoint in [Retrieve files and artifacts](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-files-and-artifacts), using a Compliance Access Key with the `read:compliance_user_data` scope. You cannot look up a name or title after the file, document, or artifact is deleted, or when the activity has no such ID.

<Note>
  **Build forward-compatible handlers.** Pass through unrecognized `type` and `actor.type` values, and ignore fields your handler does not expect, so your integration keeps working when new activity types ship.
</Note>

## Activities copied to each organization

Sign-ins, sign-outs, and some setting changes are recorded once for your [parent organization](https://platform.claude.com/docs/en/manage-claude/compliance-api#how-the-compliance-api-works). The feed also records a copy for each linked organization that the activity applies to. A [key restricted to one organization](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) reads its organization’s copies.

The feed copies these activity types only:

| Activity | Types | Linked organizations that get a copy |
| ----- | ----- | ----- |
| Sign-in or sign-out | `sso_login_succeeded`, `magic_link_login_succeeded`, `social_login_succeeded`, `user_logged_out` | The member’s organizations |
| Failed sign-in | `sso_login_failed`, `magic_link_login_failed` | The organizations of the member with that email address |
| Security setting change | `org_sso_toggled`, `org_domain_sso_enforcement_updated`, `org_connector_domain_guard_updated`, `org_compliance_api_settings_updated` | Every organization that the setting applies to |

If a setting was changed from one organization’s settings page, that organization has the original activity instead of a copy.

Which key you use decides whether a request returns copies:

* **Key for one organization:** The request returns that organization’s copies.
* **Key for the parent organization:** The request never returns copies, even when it filters by `organization_ids[]`. To read the original activities, leave out that filter.

A copy has its own `id`, and its `organization_id` is the organization it was copied to.

The feed doesn’t backfill copies. Activities from before December 2026 have none.

## Activities that belong to an account

Some activities belong to a member’s account rather than to one organization, so their `organization_id` is `null`. The Activity Feed records them only for members whose email address is on a domain that your [parent organization](https://platform.claude.com/docs/en/manage-claude/compliance-api#how-the-compliance-api-works) has verified. These activities are:

* Sign-ins by email link or social login: `magic_link_login_succeeded`, `social_login_succeeded`
* Sign-outs: `user_logged_out`
* Account deletion: `account_deleted`
* Trusted devices: `trusted_device_enrolled`, `trusted_device_credential_rotated`, `trusted_device_revoked`
* Step-up verification: `step_up_authentication_succeeded`, `step_up_authentication_failed`, `step_up_credential_enrolled`
* Changes to personal settings: `claude_user_settings_updated`

Some `claude_user_settings_updated` activities have an `organization_id`. Those belong to that organization, and this section does not apply to them. SSO sign-in activities (`sso_login_*`) are not on this list.

Until about 17:00 UTC on November 13, 2026, the feed could also record these activities for members on other domains. Those activities stay in the feed.

Only a [key for the parent organization](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) returns these activities. An organization with no parent organization does not receive them. A key for one linked organization returns [copies of sign-ins and sign-outs](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#activities-copied-to-each-organization) instead.

To record these activities for members on other domains, verify those domains.

The feed returns placeholders for some details of these activities if they were recorded for a member on a domain you have not verified. The `ip_address` is `0.0.0.0` and the `user_agent` is `UNKNOWN`. In `claude_user_settings_updated`, each `previous_value` and `current_value` is `null`. Verifying the domain restores most of these details.

<Warning>
  If your parent organization requires SSO, a newly verified domain requires it too, for the same products. Everyone with an email address on that domain, member or not, must then sign in with SSO. In that case, anyone who is not set up in your identity provider cannot sign in.
</Warning>

To verify a domain, follow the **Verify your domain(s)** step in [Set up single sign-on (SSO)](https://support.claude.com/en/articles/13132885-set-up-single-sign-on-sso). Each subdomain counts separately: verifying `example.com` does not cover `eu.example.com`. Recording starts when you verify a domain, and the feed does not backfill earlier activity. The feed does not record these activities for members whose domain you cannot verify, such as `gmail.com`.

## Consent activities

The feed returns consent activities (`user_consent_recorded`, `user_consent_revoked`) only when they have an `organization_id`, regardless of when they were recorded.

## Microsoft Purview sensitivity labels (MIP labels)

The Activity Feed shows the sensitivity labels of files that members upload to a chat or project. See [Microsoft Purview sensitivity labels (MIP labels)](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#sensitivity-labels).

## Next steps

<CardGroup cols={2}>
  <Card title="API reference" href="https://platform.claude.com/docs/en/api/compliance/activities/list">
    The full request and response schema for `GET /v1/compliance/activities`, including every supported `activity_types[]` value.
  </Card>

  <Card title="Retrieve and delete chats, files, and projects" href="https://platform.claude.com/docs/en/manage-claude/compliance-content-data">
    Query and delete the underlying content for activities you find in the feed (Compliance Access Key required).
  </Card>

  <Card title="Design your compliance integration" href="https://platform.claude.com/docs/en/manage-claude/compliance-integration-patterns">
    Choose a polling or batch consumption pattern and plan SIEM correlation.
  </Card>

  <Card title="Handle Compliance API errors" href="https://platform.claude.com/docs/en/manage-claude/compliance-errors">
    The full error catalog.
  </Card>
</CardGroup>
