---
title: Retrieve session transcripts
url: https://platform.claude.com/docs/en/manage-claude/compliance-sessions
description: List the sessions your users run in Claude apps and agents, such as Claude Cowork and Claude Code, and retrieve their transcripts through the Compliance API.
---

<Note>
  The endpoints on this page are available only to Claude Enterprise organizations, and coverage of some products is in beta. See [Endpoint families and coverage](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#endpoint-families-and-coverage).
</Note>

<Check>
  **Required scope:** `read:compliance_user_data` on the Compliance Access Key. The [chat, file, and project endpoints](https://platform.claude.com/docs/en/manage-claude/compliance-content-data) use the same key and scope, so you need no new key, scope, setting, or client update. See [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access).

  **Prerequisite:** None for listing sessions organization-wide. To filter the remote session list (sessions in the cloud) to specific users, you need user IDs from [List organization users](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-organization-users); the local session list has no user filter.
</Check>

The endpoints on this page expose session transcripts from your Claude Enterprise organizations to compliance reviewers. The transcripts cover the sessions your users run in Claude apps and agents (Cowork, Claude Code, Claude Science, Claude for Microsoft 365, the Claude add-ins for Google Docs, Google Sheets, and Google Slides, Claude in Chrome, Claude Tag, and the new projects experience). Each session is a single conversation with Claude; its transcript is the sequence of user prompts, assistant responses, and tool calls and results in that conversation. The endpoints support eDiscovery (electronic discovery) exports and data loss prevention (DLP) enforcement.

## Endpoint families and coverage

The Compliance API groups sessions into two endpoint families:

* **Local session endpoints** return sessions that run on users’ machines.
* **Remote session endpoints** return sessions that run in the cloud in Anthropic-managed environments. They also return Claude Tag sessions that run on a self-hosted runner pool and sessions in the new projects experience, wherever they run.

Both families are read-only. Neither is available to Admin API keys (`sk-ant-admin01-...`): a call authenticated with one returns [403 Forbidden](https://platform.claude.com/docs/en/manage-claude/compliance-errors#403-forbidden).

The following table maps each product, and where it runs, to the endpoint family that returns its sessions and the `product_surface` value that identifies them in responses.

| Product and where it runs | Endpoint family | `product_surface` |
| ----- | ----- | ----- |
| Cowork in Claude Desktop, running on the user’s machine | Local session endpoints (`/v1/compliance/apps/sessions/local`) | `cowork` |
| Claude Code in the terminal, in Claude Desktop, or in an IDE extension, running on the user’s machine | Local session endpoints | `claude_code` |
| Claude Science desktop app, running on the user’s machine | Local session endpoints | `claude_science` |
| Claude for Microsoft 365 (the Claude add-ins for Excel, PowerPoint, Word, and Outlook), running in the Microsoft 365 desktop or web apps | Local session endpoints | `office_agents/excel`, `office_agents/powerpoint`, `office_agents/word`, or `office_agents/outlook` |
| The Claude add-ins for Google Docs, Google Sheets, and Google Slides, running in those Google apps | Local session endpoints | `office_agents/google_docs`, `office_agents/google_sheets`, or `office_agents/google_slides` |
| Claude in Chrome (the browser extension’s built-in chat), running on the user’s machine | Local session endpoints | `claude_in_chrome` |
| Cowork sessions running in the cloud in Anthropic-managed environments, including sessions started on claude.ai web or mobile and cloud runs of Cowork scheduled tasks | Remote session endpoints (`/v1/compliance/apps/sessions/remote`) | `cowork_remote` |
| [Claude Tag](https://claude.com/docs/claude-tag/overview) sessions started in Slack, running in the cloud in Anthropic-managed environments or on a self-hosted runner pool | Remote session endpoints | `claude_tag` |
| Sessions in the [new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#the-new-projects-experience) (a project’s conversation and its threads) | Remote session endpoints | `claude_projects` |

Coverage is stable for Cowork sessions (local and remote), Claude Code sessions, and Claude for Microsoft 365 sessions. It is in beta for every other product in the table.

`office_agents` alone does not say which app the session came from, and it can come from Claude for Microsoft 365 or the Google add-ins. See the `product_surface` description under [Sessions on users’ machines](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions).

Capture of local sessions is tied to the Compliance API being enabled for your organization and applies while users are signed in with their Claude Enterprise account. The session endpoints do not return the following:

* Claude Code sessions authenticated with a Claude Console Developer API key, or run through a third-party cloud platform such as Amazon Bedrock, Claude Models on Google Cloud (Google managed), or Microsoft Foundry.
* [Claude Code cloud sessions](https://code.claude.com/docs/en/claude-code-on-the-web) (including [Claude Code cloud scheduled tasks](https://code.claude.com/docs/en/routines)), which run on cloud infrastructure instead of the user’s machine. These cloud sessions are not remote sessions, even though both run in the cloud, unless they belong to a project in the [new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#the-new-projects-experience). The remote session endpoints return sessions from Cowork, Claude Tag, [Claude Duet](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#claude-duet-sessions), and the new projects experience only.
* Local sessions from products other than Cowork and Claude Code in organizations with [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) enabled. In those organizations, the local session endpoints return Cowork and Claude Code sessions only, and captured session content is stored for 30 days.
* Local sessions for which [zero data retention (ZDR)](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope) is in effect. These sessions are excluded from list results, and the retrieve and messages endpoints return 404 for them.

Anthropic recommends the Compliance API for retrieving session content. The following table compares [local sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) and [remote sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions) with the OpenTelemetry-based alternatives available for Cowork and Claude Code, [Cowork’s OpenTelemetry logging](https://support.claude.com/en/articles/14477985-monitor-claude-cowork-activity-with-opentelemetry) and [Claude Code monitoring](https://code.claude.com/docs/en/monitoring-usage).

|  | Local sessions (on users’ machines) | Remote sessions (in the cloud) | OpenTelemetry logging |
| ----- | ----- | ----- | ----- |
| Delivery | Pull: query and export over HTTPS | Pull: query and export over HTTPS | Push: streamed to your OTLP collector |
| Setup | Works with your existing Compliance Access Key | Works with your existing Compliance Access Key | Admin configures an OTLP endpoint and content-capture settings |
| Infrastructure | Anthropic-hosted | Anthropic-hosted | You run the collector and storage |
| ID prefix | `clls_` | `cse_` | N/A |
| `product_surface` values | `cowork`, `claude_code`, `claude_science`, `claude_in_chrome`, and values starting with `office_agents` | `cowork_remote`, `claude_tag`, `claude_projects` | N/A |
| Retention | 6 years by default, or your organization’s custom conversation retention period when a finite one is set; 30 days in organizations with HIPAA readiness enabled; held by Anthropic | No default period; see [Retention and deletion](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retention-and-deletion); held by Anthropic | Your infrastructure, your policies |
| User prompts and assistant responses | Yes | Yes | Yes, subject to content-capture settings |
| Tool inputs | Truncated to 10,000 bytes for each input by default; up to about 1 MiB on request | Truncated to 10,000 bytes for each input by default; up to about 1 MiB on request | Truncated summaries |
| Tool result content | Each text entry truncated to 10,000 bytes by default; up to about 1 MiB on request | Each text entry truncated to 10,000 bytes by default; up to about 1 MiB on request | Metadata such as size and success; Claude Code can also capture content with an optional, size-capped setting |
| File contents | Yes, through transcript tool calls (text only; other content appears as a placeholder) | Yes, through transcript tool calls (text only; other content is omitted) | File paths; Claude Code can also capture contents with an optional, size-capped setting |
| Host and device metadata (terminal type, workspace paths) | No | No | Yes |
| Token usage and cost | No; available through the [Claude Enterprise Analytics API](https://platform.claude.com/docs/en/manage-claude/analytics-api#get-access-to-the-claude-enterprise-analytics-api) | No; available through the [Claude Enterprise Analytics API](https://platform.claude.com/docs/en/manage-claude/analytics-api#get-access-to-the-claude-enterprise-analytics-api) | Yes |

## Sessions on users’ machines (local sessions)

Local sessions run on users’ machines while they are signed in with their Claude Enterprise account, in the following products:

* Cowork in Claude Desktop
* Claude Code (in the terminal, in Claude Desktop, or in an IDE extension)
* The Claude Science desktop app
* Claude for Microsoft 365 (in Excel, PowerPoint, Word, and Outlook)
* The Claude add-ins for Google Docs, Google Sheets, and Google Slides
* The Claude in Chrome browser extension

The Compliance API exposes local sessions through three endpoints: `GET /v1/compliance/apps/sessions/local` lists session metadata, `GET /v1/compliance/apps/sessions/local/{session_id}` retrieves one session’s metadata, and `GET /v1/compliance/apps/sessions/local/{session_id}/messages` returns one session’s transcript. All three require the `read:compliance_user_data` scope and count only against the shared Compliance API rate limit; they are not subject to the second request budget that applies to the remote session endpoints. See [429 Too Many Requests](https://platform.claude.com/docs/en/manage-claude/compliance-errors#429-too-many-requests). If local sessions are not available to your parent organization, all three endpoints return 404 with the message `Local sessions are not available.` (see [Local session not found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-session-not-found)); while session listings or captured content are temporarily unavailable, they return 503 (see [Local sessions temporarily unavailable](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-sessions-temporarily-unavailable)).

For local sessions, Anthropic records each conversation server-side as its requests reach the Claude API; nothing is installed on the device, and nothing is collected beyond the requests the client already sends to the Claude API. Local session transcripts show what Claude was asked to do and what it returned, not what occurred on the device. File and network activity is visible only through the tool calls and tool results in the transcript, so activity that never reaches the API (for example, local files the session never sent) is not captured.

In organizations that use [customer-managed encryption keys](https://platform.claude.com/docs/en/manage-claude/cmek), local session transcripts are encrypted under your customer-managed key and returned as usual. While that key cannot be used (for example, because you disabled or revoked it, or because it cannot be reached), the messages endpoint returns [503 Service Unavailable](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-sessions-temporarily-unavailable) for the affected pages instead of transcript content. Those messages are never reported as `not_captured` (see [Retrieve a local session transcript](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-a-local-session-transcript)). Listing sessions and retrieving session metadata are not affected.

The list endpoint returns session metadata, with no transcript content, for every linked organization your key can read. Unlike the remote session list, it has no organization or user filters: bound the results in time with `created_at.gte`, `created_at.gt`, `created_at.lt`, and `created_at.lte`. Each takes an RFC 3339 timestamp with a required UTC offset. When you supply both a lower and an upper bound, the upper bound must be after the lower bound (or equal to it, if you use `created_at.gte` with `created_at.lte`), or the request returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request). A separate time filter, `updated_at.gte`, bounds by last activity instead of first: it returns sessions whose last inference call is at or after the given time and combines with the `created_at` filters without changing the ordering or pagination. Use it to poll for sessions active since a previous pass, as described later in this section. New sessions and messages appear in results after a short processing delay, typically within minutes; a session that is missing immediately after it starts is not necessarily uncaptured. The following request lists sessions created since a given date.

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/apps/sessions/local" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --data-urlencode "created_at.gte=2026-07-01T00:00:00Z" \
  --data-urlencode "limit=100"
```

```json Response
{
  "data": [
    {
      "type": "compliance_local_session",
      "id": "clls_01HxKpLmNoPqRsTuVwXyZaBc",
      "organization_uuid": "9a1e0000-0000-0000-0000-000000000000",
      "workspace_id": "wrkspc_01SvYKoWVRVHoEbwESNvzYdR",
      "user": {
        "id": "user_01GpKpLmNoPqRsTuVwXyZaBc",
        "email_address": "engineer@example.com"
      },
      "product_surface": "cowork",
      "created_at": "2026-07-09T14:02:11Z",
      "updated_at": "2026-07-09T14:02:38Z",
      "tags": {
        "cost_code": "CC-4410"
      }
    },
    {
      "type": "compliance_local_session",
      "id": "clls_01HyLqMnOpQrStUvWxYzAbCd",
      "organization_uuid": "9a1e0000-0000-0000-0000-000000000000",
      "workspace_id": null,
      "user": {
        "id": "user_01HqRsTuVwXyZaBcDeFgHiJk",
        "email_address": null
      },
      "product_surface": "claude_code",
      "created_at": "2026-07-08T09:15:43Z",
      "updated_at": "2026-07-08T09:52:10Z",
      "tags": {}
    }
  ],
  "next_page": "page_AAEfQx7mPdLkq9Rt2VwHbZk"
}
```

Results are sorted in reverse chronological order (newest first) by `created_at`, with ties broken in a fixed server-side order, and capped at `limit` results for each response (default 100, max 500). The endpoint paginates forward only with `page` and `next_page` tokens (see [Paginate results](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#paginate-results)): pass the response’s `next_page` value back as the `page` query parameter on the next request, and stop when `next_page` is `null`. The response has no `has_more` field. Complete a list walk within 24 hours of starting it; an older list cursor is still accepted but is re-evaluated against the current retention boundary, so sessions whose oldest retained activity is about to age out of the retention period can be skipped.

In each session object, `user.id` is always set and survives account deletion. `user.email_address` is `null` when the user’s account has been deleted or the user is no longer a member of an organization your key can read. `workspace_id` is `null` when the session was not associated with a workspace. A local session corresponds to one client session ID: opening a new conversation in the client, or clearing its context, starts a new session record. For Claude Science, the list can also include separate sessions for the app’s own background work, such as naming the conversation. On newer app versions, that work includes the reviewer and delegation tracks. On older app versions, some of that work appears as extra messages inside the conversation’s own transcript. A Claude Science conversation that continues across some app updates appears as two sessions. These behaviors are expected. Treat `id` values as opaque strings; the format might change without notice.

For Claude for Microsoft 365 and the Claude add-ins for Google Docs, Google Sheets, and Google Slides, deleting a conversation in the add-in occurs only on the client, so it is not reflected in the API: local sessions have no `deleted_at` field, and the session stays listed until retention removes it.

Local sessions carry an `updated_at` but no `status`: a local session has no server-side lifecycle status, and its visibility is governed by retention instead. A local session is captured as the series of Claude API calls (inference calls) that the client makes during the session, and retention applies to each captured call individually. `created_at` is the timestamp of the session’s earliest retained call and `updated_at` the timestamp of its last, both UTC. As older calls age past the retention period, `created_at` advances accordingly, and once every call in a session has aged out, the session is not returned; `updated_at` tracks the most recent call and is unaffected until then. Because `created_at` can shift between runs, deduplicate on `id` when you re-walk the list over time. To keep transcripts current as sessions gain messages, poll with the `updated_at.gte` filter, overlapping consecutive windows. On the list endpoint `updated_at` is a lower bound: for a session still active at a page boundary or the upper end of a `created_at` window, it can momentarily lag the session’s true last activity, and a new call only becomes queryable after the short processing delay noted earlier. Because of that lag, set each run’s `updated_at.gte` a few minutes before your previous run’s start time, not to the previous run’s time exactly. A bound set to the exact previous time silently and permanently drops a session whose final call was still indexing at that moment, because once the bound advances past that call no later run returns it. Deduplicate the returned sessions on `id`, re-fetch their transcripts, and deduplicate messages on `id`. Retrieving a session, or its messages, always reflects the exact latest retained call, so a periodic reconciliation pass over an older window is a more thorough alternative to widening the overlap.

The list includes only sessions with at least one captured call. A session that ended before capture started for your organization is not listed. For a session already running at that point, `created_at` is the time of its first captured call. Some messages in a listed session can still be marked as unavailable, for example because Anthropic’s data-handling policies withhold their content (see [Retrieve a local session transcript](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-a-local-session-transcript)).

Captured local session content is stored for 6 years from capture by default. An organization can set a finite custom conversation retention period on the [Data and privacy](https://claude.ai/admin-settings/data-privacy-controls) page under **Organization settings** in claude.ai. If the organization that ran the session has set one, that period applies instead, whether it is shorter or longer than the default. Only a period set for chats or for all data applies; periods set for projects or artifacts do not affect local sessions. A change to that period takes effect in two ways. As soon as the setting changes, the endpoints stop returning activity older than the organization’s current period. Each captured message, however, is stored for the period that was in effect when it was captured. Lengthening the period later therefore does not restore content that has already expired. In organizations with [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) enabled, captured local session content is stored for 30 days from capture. If the organization’s custom conversation retention period is shorter, that period applies instead. In these organizations, the 6-year default does not apply.

To fetch one session’s metadata directly, pass its ID to `GET /v1/compliance/apps/sessions/local/{session_id}`. The response is the same session object the list endpoint returns, with no envelope and no transcript content. A malformed session ID returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request). A single [404 Not Found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#404-not-found) covers four cases that the response does not distinguish:

* The session is not in an organization your key can read (including sessions under another parent organization).
* The session does not exist.
* Zero data retention is in effect for the session.
* Every call in the session has aged past retention.

`product_surface` (string or `null`) tells you which product the session came from. It is `null` if the product was not recorded. Otherwise, it is one of these values:

* `cowork`: Cowork in Claude Desktop on the user’s machine
* `claude_code`: Claude Code
* `claude_science`: Claude Science
* `claude_in_chrome`: the built-in chat in the Claude in Chrome browser extension
* `office_agents/excel`, `office_agents/powerpoint`, `office_agents/word`, or `office_agents/outlook`: Claude for Microsoft 365 in Excel, PowerPoint, Word, or Outlook
* `office_agents/google_docs`, `office_agents/google_sheets`, or `office_agents/google_slides`: the Claude add-in for Google Docs, Google Sheets, or Google Slides
* `office_agents`: Claude for Microsoft 365 or one of the Google add-ins, when the app was not recorded

If a session shows `office_agents` on its own, nothing else in the response tells you which of these products it came from. Do not assume it is Claude for Microsoft 365.

The value comes from the session’s most recent activity, so it can change over time. The API started recording the Google values on October 5, 2026. A Google add-in session whose most recent activity occurred on or before that date can show `office_agents`. If the user works in that session again, it switches to the matching Google value.

<Note>
  **Build forward-compatible handlers.** Pass through unrecognized `product_surface` values, and ignore fields your handler does not expect, so your integration keeps working as new product surfaces ship.
</Note>

### Tags on a local session

Users can set tags, such as a cost code, on a local Claude Code or Cowork session that isn’t in a claude.ai project. Tags are available to [eligible Claude Enterprise organizations](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags).

All three local session endpoints return the session’s tags in a `tags` object. The object has the same format as a [chat’s `tags` object](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#tags-on-a-chat). If the API can’t read one session’s tags, the whole request returns a 503 error. Retry it with backoff, as [Local sessions temporarily unavailable](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-sessions-temporarily-unavailable) describes.

`tags` holds the tags sent with the session’s latest retained Claude API call, so a tag change appears only after the session’s next call. `tags` is `{}` in cases such as these:

* The latest call had no tags or was made in a claude.ai project.
* The session’s organization isn’t eligible for tags.
* The session’s organization uses a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek).

The [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) doesn’t record tag changes on local sessions. To keep tags current, poll with overlapping `updated_at.gte` windows, as [Sessions on users’ machines (local sessions)](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) describes.

### Retrieve a local session transcript

The messages endpoint returns the session’s transcript, reconstructed from the captured Claude API calls: user prompts, assistant text, tool calls, and the text portions of tool results, all returned as they were sent apart from size truncation. Nothing masks URLs, credentials, or personal data in that content, so treat transcripts as sensitive. The transcript omits or replaces the following:

* Thinking blocks are never included.
* The request’s system prompt is never returned. A marker message reading `[system prompt content not shown]` stands in for it (normally once for each session; a session with no available content carries no marker).
* Tool definitions and MCP server configuration are not part of the transcript.
* Images, PDFs, and other binary or structured blocks are not returned. Each appears as a `text` block reading `[<block type> content not shown]` (for example, `[image content not shown]`) with `truncated` set to `true`. Non-text items inside a tool result, such as [web search](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool) results or the output of the [code execution tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool), are replaced by one `[N non-text item(s) not shown]` entry, and the tool result block’s `truncated` is `true`. The matching tool call, with the search query or the code in its `input`, is still returned.
* Citation metadata on `text` blocks, such as the source citations on an answer that draws on web search results, is omitted. The text itself is returned, and the block carries `truncated` set to `true`.
* [Connector text kept in a file](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#connector-text-in-files) is not returned with the connector call. The call’s `input` shows only a reference to the file, and a saved result shows only the file’s path and a short preview.

Project instruction files such as `CLAUDE.md` appear as ordinary user-role content. Skill content appears when the client sends it as message content and is not distinguished from other user text. For a coverage summary, see the [Compliance API FAQ](https://platform.claude.com/docs/en/manage-claude/compliance-faq#data-coverage-and-retention); for a table comparing local sessions with remote sessions and OpenTelemetry logging, see [Endpoint families and coverage](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#endpoint-families-and-coverage).

```bash cURL
curl --fail-with-body -sS \
  "https://api.anthropic.com/v1/compliance/apps/sessions/local/clls_01HxKpLmNoPqRsTuVwXyZaBc/messages" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"
```

```json Response
{
  "session": {
    "type": "compliance_local_session",
    "id": "clls_01HxKpLmNoPqRsTuVwXyZaBc",
    "organization_uuid": "9a1e0000-0000-0000-0000-000000000000",
    "workspace_id": "wrkspc_01SvYKoWVRVHoEbwESNvzYdR",
    "user": {
      "id": "user_01GpKpLmNoPqRsTuVwXyZaBc",
      "email_address": null
    },
    "product_surface": "cowork",
    "created_at": "2026-07-09T14:02:11Z",
    "updated_at": "2026-07-09T14:02:38Z",
    "tags": {
      "cost_code": "CC-4410"
    }
  },
  "data": [
    {
      "type": "compliance_local_session_message",
      "id": "clsm_01J4KpLmNoPqRsTuVwXyZaBa",
      "role": "user",
      "model": null,
      "created_at": "2026-07-09T14:02:11Z",
      "provenance": {
        "type": "synthetic_marker"
      },
      "content": [
        {
          "type": "text",
          "text": "[system prompt content not shown]",
          "truncated": true
        }
      ]
    },
    {
      "type": "compliance_local_session_message",
      "id": "clsm_01J4KpLmNoPqRsTuVwXyZaBc",
      "role": "user",
      "model": null,
      "created_at": "2026-07-09T14:02:11Z",
      "provenance": null,
      "content": [
        {
          "type": "text",
          "text": "Fix the failing test in tests/auth_test.py",
          "truncated": false
        }
      ]
    },
    {
      "type": "compliance_local_session_message",
      "id": "clsm_01J4KpLmNoPqRsTuVwXyZaBd",
      "role": "assistant",
      "model": "claude-opus-5-6",
      "created_at": "2026-07-09T14:02:11Z",
      "provenance": null,
      "content": [
        {
          "type": "text",
          "text": "I'll read the test file first.",
          "truncated": false
        },
        {
          "type": "tool_use",
          "id": "toolu_01AbCdEfGhIjKlMnOpQrSt",
          "name": "Read",
          "input": "{\"file_path\":\"tests/auth_test.py\"}",
          "truncated": false
        }
      ]
    },
    {
      "type": "compliance_local_session_message",
      "id": "clsm_01J4KpLmNoPqRsTuVwXyZaBe",
      "role": "user",
      "model": null,
      "created_at": "2026-07-09T14:02:38Z",
      "provenance": null,
      "content": [
        {
          "type": "tool_result",
          "tool_use_id": "toolu_01AbCdEfGhIjKlMnOpQrSt",
          "name": "Read",
          "is_error": false,
          "content": [
            {
              "type": "text",
              "text": "def test_login_expiry():\n    ..."
            }
          ],
          "truncated": false
        }
      ]
    },
    {
      "type": "compliance_local_session_message",
      "id": "clsm_01J4KpLmNoPqRsTuVwXyZaBf",
      "role": "assistant",
      "model": "claude-opus-5-6",
      "created_at": "2026-07-09T14:02:38Z",
      "provenance": null,
      "content": [
        {
          "type": "text",
          "text": "The test was asserting on a stale expiry timestamp. I've updated it.",
          "truncated": false
        }
      ]
    }
  ],
  "next_page": null
}
```

The response embeds a `session` envelope alongside the paginated `data` array. The first record in this example is the marker that stands in for the request’s system prompt; its `provenance` is described later in this section. On this endpoint `user.email_address` is always `null`: the messages endpoint does not resolve email addresses, so a `null` here does not mean the user’s account was deleted. To attribute a session to an email address, join `user.id` against the [list endpoint](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) or the retrieve endpoint (`GET /v1/compliance/apps/sessions/local/{session_id}`).

Messages are returned oldest first by default; pass `order=desc` to reverse. Pagination uses the same `page`/`next_page` scheme as the list endpoint, with a `limit` default of 100 and a max of 1,000. A page can end early when the response reaches its size limit, so a page with fewer than `limit` messages does not mean you have reached the end; keep paginating until `next_page` is `null`. Page cursors are bound to the session and sort order they were issued under, and a walk’s cursors expire 24 hours after its first page: an expired cursor returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request) telling you to restart without the `page` parameter, and the restarted walk reflects the current retention boundary. A cursor issued for a different session or `order` also returns 400, as an invalid cursor.

On a very large session, the messages endpoint can return a 400 for a page, with a message saying that the page is too large to read; see [Transcript page too large](https://platform.claude.com/docs/en/manage-claude/compliance-errors#transcript-page-too-large). Do not retry that request. If it used `order=desc`, read that session oldest first from its first page instead, with no `order` and no `page`, and set your client’s request timeout to at least 5 minutes. If an oldest-first page returns the same error, that errors guide entry says what to do.

On a very large session, the messages endpoint might also return a 429 whose `error.details.error_code` is `transcript_read_server_busy`. It does not mean that your organization exceeded a rate limit. Unlike the 400, retry it: wait the number of seconds in the `retry-after` header, then send the same request again, unchanged (with the same `page` value, if it had one). See [Server busy reading large transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-errors#server-busy-reading-large-transcripts).

Each message carries a `role` (`user` or `assistant`) and a `content` array of `text`, `tool_use`, and `tool_result` blocks. It also carries a `model`: on an assistant turn captured from the Claude API, this is the model that served the turn. The `model` is `null` on user messages and on any assistant message whose `provenance` is set, because client-asserted history and synthetic markers were not produced by a model and the serving model is unknown for unavailable content. A `text` block carries `text` and `truncated`. A `tool_use` block carries `id`, `name`, `input`, and `truncated`, where `input` is a JSON-encoded string rather than an object. A `tool_result` block carries `tool_use_id`, `name`, `is_error`, a `content` array of `text` entries, and `truncated`. MCP tool calls and results, and most server tool calls and results, are normalized into these same `tool_use` and `tool_result` shapes; any other block type appears as a `[<block type> content not shown]` placeholder. A message `id` is stable while the turn is retained. Every message reconstructed from the same inference call carries that call’s timestamp, so consecutive messages often share a `created_at` value; preserve the returned order rather than re-sorting by timestamp.

Each message also carries a `provenance` field describing how its content was captured. `provenance` is `null` for verified content captured by the Claude API, which is the common case. Otherwise it is an object whose `type` marks the exception:

* `content_unavailable` means the content cannot be returned. The `content` array is empty, and `provenance.reason` states why. `not_captured` means no content is available for the turn. It does not prove that no record was stored: content that Anthropic’s data-handling policies withhold from the Compliance API is reported with the same reason, and so are individual turns within an otherwise captured session that are unavailable for such reasons. An unusable customer-managed key is the one exception and returns [503 Service Unavailable](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-sessions-temporarily-unavailable) instead. `client_aborted` means the client closed the connection or canceled the request before the response completed, so the turn’s response was not captured; any partial output already streamed to the client is not included, and this reason applies to assistant-role turns only. `cmek_key_revoked` is reserved for content encrypted under your organization’s customer-managed key when that key is unavailable (for example, revoked). It is not currently returned, because an unusable key produces a 503 instead, but handle it for forward compatibility. `retention_elapsed` means the content aged past retention. `oversize` means a single message exceeded the per-message size bound; the message is still returned, with an empty `content` array.
* `client_asserted` marks assistant messages that the client supplied as conversation history and that could not be matched to a captured response; their authorship is not verified.
* `synthetic_marker` marks records generated by the endpoint itself, such as the marker that stands in for the system prompt. When the client rewrites or compacts its conversation history mid-session (for example, after context compaction), the transcript inserts a marker message at that point and continues with the new content the client sent. When your organization has a finite retention period and that new content includes assistant messages, the transcript withholds the new content up to and including its last assistant message (a second marker notes this) and shows only the user messages after that point, followed by the rest of the session.

Marker and client-asserted messages start with a bracketed explanatory `text` block flagged `truncated: true`, for example `[system prompt content not shown]`. Treat these records as present but unavailable or unverified rather than missing, and tolerate unrecognized `provenance` types and reasons.

Two parameters cap how many bytes of each tool block are returned: `tool_use_input_max_bytes` and `tool_result_max_bytes`, both defaulting to 10,000 bytes. Pass `-1` for the server maximum (about 1 MiB for each string); `0` returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request), and values above the maximum are clamped to it. A string cut off by either cap is cut on a character boundary and has an in-band suffix appended (for example, `…[truncated; pass tool_result_max_bytes=-1 for the server max]`), and its block carries `"truncated": true`. A truncated `tool_use` `input` is therefore not valid JSON, so parse tool inputs only from untruncated blocks (or raise the cap and refetch). Blocks of type `text` are always capped at the same server maximum of about 1 MiB; no parameter raises it, and a `text` block at the bound also carries `"truncated": true`.

Claude Science calls connectors (MCP servers) from code that it runs through its `repl` tool, not as separately named tools, so no block in a Claude Science transcript is named after a connector. Each connector call appears in the code inside a `repl` `tool_use` block’s `input` (for example, a `host.mcp("<server>", "<tool>", ...)` call), and connector output appears in the matching `tool_result` only where that code printed it. Cowork and Claude Code sessions differ: they call each connector tool under its own `mcp__<server>__<tool>` name, which is the `name` of the `tool_use` block. To monitor connector use in Claude Science sessions, parse the `input` string and match on the code it contains rather than on a tool name. Pass `tool_use_input_max_bytes=-1` for these sessions so that a long code input is returned up to the server maximum instead of being cut at the 10,000-byte default before the connector call appears.

Transcript content honors the retention period described under [Sessions on users’ machines](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions). When a session’s earliest calls have aged past it, the transcript starts with a single `content_unavailable` placeholder with `reason` of `retention_elapsed`, and the retained messages follow. When every call in a session has aged out, the messages endpoint returns [404 Not Found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#404-not-found), as it does for sessions in organizations your key cannot read, sessions that do not exist, and sessions for which zero data retention is in effect. A malformed session ID returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request).

## Sessions in the cloud (remote sessions)

Cowork sessions started on claude.ai web or mobile and Claude Tag sessions started in Slack run in the cloud in Anthropic-managed environments; Claude Tag sessions can also run on a self-hosted runner pool. The Compliance API exposes these remote sessions through two endpoints: `GET /v1/compliance/apps/sessions/remote` lists session metadata, and `GET /v1/compliance/apps/sessions/remote/{session_id}/messages` returns one session’s transcript. Both require the `read:compliance_user_data` scope, and both count against the shared Compliance API rate limit plus a second request budget specific to these endpoints; see [429 Too Many Requests](https://platform.claude.com/docs/en/manage-claude/compliance-errors#429-too-many-requests).

The list endpoint defaults to organization-wide scope: leave off `organization_ids[]` to include every claude.ai organization your key can read, or pass up to 500 values to narrow the scope. To scope the list to specific users instead, pass 1–10 `user_ids[]` values. Obtain the IDs from [List organization users](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-organization-users). The filter matches the session’s owning user, so agent-owned sessions, including agent-owned Claude Tag sessions, are excluded whenever `user_ids[]` is set. Bound the results in time with `created_at` range parameters (`gte`, `gt`, `lt`, `lte`, in RFC 3339 format). There is no `scheduled_task_id` filter. To list sessions by their latest activity instead, see [Poll for sessions with new activity](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#poll-for-sessions-with-new-activity). The following request lists sessions created since a given date.

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/apps/sessions/remote" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --data-urlencode "created_at.gte=2026-06-01T00:00:00Z" \
  --data-urlencode "limit=100"
```

```json Response
{
  "data": [
    {
      "id": "cse_01WpQrStUvXyZaBcDeFgHjK6",
      "organization_uuid": "91012d09-e48b-438e-a489-1bebfd8fa6f9",
      "user": {
        "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
        "email_address": "user@example.com"
      },
      "agent_id": null,
      "started_by_user": null,
      "status": "active",
      "created_at": "2026-07-01T17:04:05Z",
      "updated_at": "2026-07-01T18:00:41Z",
      "product_surface": "cowork_remote",
      "claude_project_id": "claude_proj_01KGp4eZNug9ri4kE35RSppq",
      "scheduled_task_id": null,
      "tags": {}
    },
    {
      "id": "cse_01TkNpRsUvWxYzAbCdEfGhJ4",
      "organization_uuid": "91012d09-e48b-438e-a489-1bebfd8fa6f9",
      "user": {
        "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
        "email_address": "user@example.com"
      },
      "agent_id": null,
      "started_by_user": null,
      "status": "archived",
      "created_at": "2026-06-28T09:15:22Z",
      "updated_at": "2026-06-28T09:47:10Z",
      "product_surface": "cowork_remote",
      "claude_project_id": null,
      "scheduled_task_id": "trig_01HnRsTuVwXyZaBcDeFgHjK7",
      "tags": {
        "cost_code": "CC-4410"
      }
    }
  ],
  "next_page": "page_AAEfMk93cXpYdGxrZXk"
}
```

By default (`order_by=created_at`), results are sorted in reverse chronological order (newest first) by `created_at`. Each response holds at most `limit` results (default 100, max 500). The endpoint paginates with `page` and `next_page` tokens (see [Paginate results](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#paginate-results)): pass the response’s `next_page` value back as the `page` query parameter on the next request, and stop when `next_page` is `null`.

A session is owned by either a user or an agent, never both. For user-owned sessions, `user` carries the owner’s ID and email address (`email_address` is `null` when the user is no longer a member of an organization your key can read) and `agent_id` is `null`. For agent-owned sessions (for example, a Claude Tag session started by a Slack mention), `user` is `null` and `agent_id` carries the agent’s ID (prefix `cagt_`). On those sessions, `started_by_user` identifies the human who started the session when one is recorded, so it can be `null` on a Claude Tag session. On user-owned sessions, `started_by_user` is `null`.

Each run of a Cowork scheduled task in the cloud takes place in a session that has the same owner as the task. When a user creates the task in Cowork, those sessions are user-owned: `user` identifies that user, and `agent_id` and `started_by_user` are `null`. A `user_ids[]` filter that names that user matches these sessions. A run can start a new session or continue an existing one. When a run continues an existing session, that session’s `created_at` is when the session began, not when the run took place.

`scheduled_task_id` (prefix `trig_`) is the ID of the task whose run started the session; the task might no longer exist. It is `null` when no task is recorded, even if a task started or ran in the session. A run that continues an existing session does not change the session’s `scheduled_task_id`. No session field carries the task’s name or schedule.

`claude_project_id` is the ID of the [claude.ai project](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-projects-and-attachments) the session belongs to (prefix `claude_proj_` or, in the new projects experience, `chan_`), or `null` when the session is not in a project. It can also be `null` for a session that remains after its project in the new projects experience is deleted. See [Content the delete can leave](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#content-the-delete-can-leave).

`status` is one of `pending`, `active`, `paused`, `archived`, or `failed`. A session is `pending` while it is being provisioned; a `pending` session has no transcript yet, and the messages endpoint returns 404 for it until provisioning completes. Sessions that have been deleted are never returned.

`product_surface` (string or `null`) identifies the product that created the session. `claude_projects` is for sessions in the new projects experience. See [List a project’s sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#list-a-projects-sessions). `cowork_remote` is for Cowork sessions in the cloud, including sessions started on claude.ai web or mobile and cloud runs of Cowork scheduled tasks. `claude_tag` is for Claude Tag sessions started in Slack.

To retrieve a chat in the unified Claude experience, including the part that ran in the cloud, use the chat endpoints ([Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list)). The remote session list also returns the sessions that such a chat continues in, as `cowork_remote`, so an export of both chats and remote sessions contains most of that work twice. Each can hold content that the other does not, so keep both records. For example, user messages in the remote session do not include attached files or long pasted text, and usually do not indicate that they exist. The chat lists them in `files`. For content that the chat does not include, see [What chat messages do not return](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#what-chat-messages-do-not-return).

<Note>
  **Build forward-compatible handlers.** Pass through unrecognized `status` and `product_surface` values, and ignore fields your handler does not expect, so your integration keeps working as new statuses and product surfaces ship.
</Note>

### Tags on a remote session

Users can set tags, such as a cost code, on a session that they own and that isn’t in a project. Tags are available to [eligible Claude Enterprise organizations](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags).

Both remote session endpoints return the session’s tags in a `tags` object. The object has the same format as a [chat’s `tags` object](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#tags-on-a-chat). If the API can’t read one session’s tags, the whole request returns a 503 error. Retry it with backoff, as [500 Internal Server Error](https://platform.claude.com/docs/en/manage-claude/compliance-errors#500-internal-server-error) describes.

A session with no tags has `{}`. A session can also have `{}` in cases such as these:

* The session is in a project.
* The session is stored under a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek).
* The session’s organization isn’t eligible for tags.

To get one session’s current tags, read `session.tags` in its [transcript response](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-a-remote-session-transcript). In that response, `claude_project_id` is always `null`. If `tags` is `{}`, use the list endpoint to see whether the session is in a project.

Polling by `updated_at` can miss a tag change. To follow tag changes, read the `ccr_session_tags_updated` activity in the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed). This activity has the following limits:

* The activity lists the IDs of the tag keys that changed, never a tag key’s text or a value. To read a tag key’s text, see [Tags on a chat](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#tags-on-a-chat).
* Moving the session into or out of a project doesn’t record the activity.
* When a chat continues in a session, a tag change on that session records `claude_chat_tags_updated` instead.

### List a project’s sessions

In the [new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#the-new-projects-experience), a project’s conversation and each of its threads run as one or more remote sessions. On each one, `product_surface` is `claude_projects` and `claude_project_id` is the project’s ID. `user` identifies the project’s owner, and `agent_id` is `null`. A thread that runs on a user’s machine can also be returned as a local session, and no field links the two.

The remote session list returns these sessions, but it can leave some out:

* With or without a project filter, the list can leave out sessions that started before November 13, 2026.
* Without the filter, the list also leaves out sessions that started before the Compliance API covered these projects for your organization. Use the filter to list those.
* Without the filter, the list also leaves out runs of the project’s Claude Code scheduled tasks that have a session of their own.

To list only the sessions of specific projects, pass 1–10 `project_ids[]` values. The filter takes only the IDs of projects in the new projects experience (`is_coordinated` is `true`), which you can get from [List projects](https://platform.claude.com/docs/en/api/compliance/apps/projects/list). The request must cover exactly one organization: if your key can read several, pass the project’s `organization_uuid` as the only `organization_ids[]` value. You cannot combine the filter with `user_ids[]`. The filter accepts projects that together hold up to 5,000 sessions. A request that breaks one of these rules returns a 400. See [Invalid project filter](https://platform.claude.com/docs/en/manage-claude/compliance-errors#invalid-project-filter). The following request lists one project’s sessions.

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/apps/sessions/remote" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --data-urlencode "organization_ids[]=91012d09-e48b-438e-a489-1bebfd8fa6f9" \
  --data-urlencode "project_ids[]=chan_01Hq7ZkXw3Tn5vB8mRc2LdPy"
```

```json Response
{
  "data": [
    {
      "id": "cse_01RmTvWxYzAbCdEfGhJkMnP8",
      "organization_uuid": "91012d09-e48b-438e-a489-1bebfd8fa6f9",
      "user": {
        "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
        "email_address": "user@example.com"
      },
      "agent_id": null,
      "started_by_user": null,
      "status": "active",
      "created_at": "2026-12-01T16:20:11Z",
      "updated_at": "2026-12-01T16:42:57Z",
      "product_surface": "claude_projects",
      "claude_project_id": "chan_01Hq7ZkXw3Tn5vB8mRc2LdPy",
      "scheduled_task_id": null,
      "tags": {}
    }
  ],
  "next_page": null
}
```

The filter returns scheduled task runs that take place in the project conversation or a thread.

The filter can also return runs of the project’s scheduled tasks that have their own session, if they started on or after November 24, 2026. It returns most sessions that moved into the project from a classic project too. These sessions keep their own `product_surface`, such as `cowork_remote`, or `null` for a run of a Claude Code scheduled task.

Apart from threads on a user’s machine, the filter does not return sessions that one of the project’s sessions starts for a user. The project’s `chats_count` does not count them either.

### Poll for sessions with new activity

To keep an export current, list every session once in the default order. Then, poll with `order_by=updated_at` and `updated_at.gte` (or `updated_at.gt`) to list the sessions that were active since a given time, least recently active first. On this endpoint, `updated_at` is the time of a session’s latest transcript activity. The list can include sessions that were last active shortly before the time you pass. The following request lists sessions with activity since a given time.

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/apps/sessions/remote" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --data-urlencode "order_by=updated_at" \
  --data-urlencode "updated_at.gte=2026-12-03T08:00:00Z" \
  --data-urlencode "limit=500"
```

Each entry has the same fields as in the default order. Do the following on each run:

* **Start about 2 hours before your last completed run started.** A run is complete when it reaches a `null` `next_page` and you have fetched its transcripts. Count the first listing in the default order as a run. Record when each run starts, and set the next run’s `updated_at.gte` to about 2 hours before the last completed run’s start. Don’t use the latest `updated_at` that you received: `updated_at` can trail the activity, in a long turn by 1 hour or more, and one session’s time can be stored after another session’s later time.
* **Follow `next_page` until it is `null`,** with the same parameters on every page. The list follows new activity and ends when it reaches the present.
* **Deduplicate on `id`.** Overlapping runs return a session more than once, and so can one run if the session is active during it. Keep the latest entry, fetch the session’s transcript again even if its `updated_at` has not changed, and deduplicate its messages on `id`.

On the first page, `updated_at.gte` or `updated_at.gt` must be within the last 30 days. After a longer break, list every session in the default order once, then poll again.

Also list every session in the default order from time to time. In rare cases, a session’s activity time is recorded late or not at all, and the poll misses that activity with no error. Fetching a session’s transcript does not depend on that time. A change of status and a deletion do not advance `updated_at`, so the poll does not report them either.

With `order_by=updated_at`, the only other filter that you can use is `organization_ids[]`, and `updated_at.*` filters work only with `order_by=updated_at`. A request that breaks one of these rules returns a 400. See [Invalid remote session order or filter](https://platform.claude.com/docs/en/manage-claude/compliance-errors#invalid-remote-session-order-or-filter). These requests also have a rate limit of their own. See [429 Too Many Requests](https://platform.claude.com/docs/en/manage-claude/compliance-errors#429-too-many-requests).

### Retrieve a remote session transcript

The messages endpoint returns the session’s transcript: user prompts, assistant responses, and tool calls and results. Thinking blocks and images are not included. For a coverage summary, see the [Compliance API FAQ](https://platform.claude.com/docs/en/manage-claude/compliance-faq#data-coverage-and-retention); for a table comparing remote sessions with local sessions and Cowork’s OpenTelemetry logging, see [Endpoint families and coverage](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#endpoint-families-and-coverage).

A transcript does not include every message that Claude received, and not every `user` message is from a person. See [What remote session transcripts leave out](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#remote-transcript-gaps).

```bash cURL
curl --fail-with-body -sS \
  "https://api.anthropic.com/v1/compliance/apps/sessions/remote/cse_01WpQrStUvXyZaBcDeFgHjK6/messages" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"
```

```json Response
{
  "session": {
    "id": "cse_01WpQrStUvXyZaBcDeFgHjK6",
    "organization_uuid": "91012d09-e48b-438e-a489-1bebfd8fa6f9",
    "user": {
      "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
      "email_address": null
    },
    "agent_id": null,
    "started_by_user": null,
    "status": "active",
    "created_at": "2026-07-01T17:04:05Z",
    "updated_at": "2026-07-01T18:00:41Z",
    "product_surface": "cowork_remote",
    "claude_project_id": null,
    "scheduled_task_id": null,
    "tags": {}
  },
  "data": [
    {
      "id": "csev_01HjKmNpQrStUvWxYzAbCdE2",
      "role": "user",
      "created_at": "2026-07-01T17:04:05Z",
      "content": [
        {
          "type": "text",
          "text": "Summarize the customer feedback in the attached spreadsheet.",
          "truncated": false
        }
      ],
      "sent_by_user_id": null,
      "content_unavailable": false
    },
    {
      "id": "csev_01BcDeFgHjKmNpQrStUvWxY4",
      "role": "assistant",
      "created_at": "2026-07-01T17:04:06Z",
      "content": [
        {
          "type": "text",
          "text": "I'll start by reading the spreadsheet...",
          "truncated": false
        }
      ],
      "sent_by_user_id": null,
      "content_unavailable": false
    }
  ],
  "next_page": null
}
```

The response embeds a `session` envelope alongside the paginated `data` array. On this endpoint, the envelope always has `user.email_address`, `started_by_user`, and `claude_project_id` set to `null`; get those values from the list endpoint instead. The envelope’s `scheduled_task_id` has the same value as on the list endpoint.

Messages are returned oldest first by default; pass `order=desc` to reverse. Pagination uses the same `page`/`next_page` scheme as the list endpoint, with a `limit` default of 100 and a max of 1,000. A page can end early when the response reaches its size limit, so a page with fewer than `limit` messages does not mean you have reached the end; keep paginating until `next_page` is `null`.

Each message carries a `role` (`user` or `assistant`) and a `content` array of `text`, `tool_use`, and `tool_result` blocks. Message `created_at` values are commit timestamps: consecutive messages can share a timestamp or slightly invert, so preserve the returned order rather than re-sorting by `created_at`. On agent-owned sessions, `sent_by_user_id` records the user who sent a given user message when one is attributable; it is `null` otherwise, including on all assistant messages. When a message’s content cannot be returned at all (for example, it exceeds size bounds), the message carries `content_unavailable` set to `true`.

Two parameters cap how many bytes of each tool block are returned: `tool_use_input_max_bytes` and `tool_result_max_bytes`, both defaulting to 10,000 bytes. Pass `-1` for the server maximum (about 1 MiB for each string); `0` returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request). A block cut off by either cap carries `"truncated": true`, and a truncated `tool_use` input is not valid JSON, so parse tool inputs only from untruncated blocks (or raise the cap and refetch).

The messages endpoint returns [404 Not Found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#404-not-found) for `pending` sessions, sessions that do not exist or have been deleted, and sessions in organizations your key cannot read.

### Connector text kept in a file

In some organizations, Claude can pass connector text through a file instead of writing it in the conversation. When it does, the `tool_result` block normally ends with extra `text` entries that hold the text, so scan both tool inputs and tool results.

* **Text sent to a connector:** The `tool_use` block’s `input` holds `sha256:<hash>:<path>` in place of a long text argument. The result ends with one entry for each such reference: the line `[Text from file sha256:<hash>:<path>]`, then the text. The entry can be missing, for example when the call was denied or the user stopped Claude while it was running. It can also be missing when the text was edited before it was sent or the session ran on a self-hosted runner pool. File uploads and attachments use the same kind of reference but get no entry.
* **Connector result saved to a file:** The result holds the file’s path and a short preview. It ends with one or more entries, each with the line `[Text from file <path>]` and then saved text. These entries can be missing, for example when the result was too long to show in the conversation.

Each entry is truncated to 10,000 bytes by default. To get more, pass `tool_result_max_bytes=-1`. For [chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list), the default is 10,000 characters, and the parameter is `tool_result_max_chars`.

A tool can return text that looks like an entry. To confirm sent text, take an untruncated entry and compare the SHA-256 hash of the UTF-8 text after its first line with the hash in `input`. Saved text has no hash to check.

Local session transcripts do not include these entries.

### What remote session transcripts leave out

In Claude Tag, messages from other Claude sessions and other bots’ Slack posts can reach a session outside a person’s turn. Most come back as `user` messages with a `delivery` object that says how each arrived and, where recorded, who sent it.

A transcript has these limits:

* In any remote session, a `user` message can include [text that Anthropic adds for Claude](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#text-that-anthropic-adds). The transcript leaves out some of that text.
* Not every `user` message is from a person, even when it has no `delivery` object. Posts that an app makes through a person’s Slack account can appear as `user` messages. So can Claude’s answers from that person’s own session.
* Claude doesn’t receive every Slack post, so keep your Slack history if you need every post.

### Text that Anthropic adds to user messages

In any remote session, Anthropic’s servers can add text for Claude to a `user` message. The transcript leaves out some of that text and doesn’t always mark the rest. In Claude Tag and the [new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#the-new-projects-experience), some added text sits between XML-style tags inside a `text` block:

* **`<system-note>`** holds a note for Claude, such as how to handle the message or what changed in the session.
* **`<session-context nonce="...">`** holds instructions and context for the session, such as a project’s instructions and memory. It usually opens the first `user` message, and it can be the whole message. Its closing tag repeats the `nonce` attribute.

The transcript can leave out some or all of the text between tags that Anthropic added, and no field marks the omission. The tags stay, so a transcript can show an empty pair, such as `<system-note></system-note>`.

A person can also type these tags into a message, so the tags alone don’t prove who wrote the text. Nor does an empty pair prove that text was left out. When you scan or review a transcript, include the text between the tags.

## Claude Duet sessions

The [remote session endpoints](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions) return Claude Duet sessions, in beta, with `product_surface` set to `claude_duet`. Their transcripts leave out some content, including the following:

* Claude’s side of voice calls
* Memory, internal tools, and many other tools’ inputs and results
* Helpline and election information banners
* Claude’s earlier turns in a session that was moved from another product

A Claude Duet session can gain messages without its `updated_at` changing, so refetch its transcript periodically.

## Retention and deletion

The session endpoints are read-only; local and remote sessions cannot be deleted through them. Local session transcripts are retained for 6 years by default, or your organization’s custom conversation retention period when a finite one is set, or 30 days in organizations with HIPAA readiness enabled, as described under [Sessions on users’ machines](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions).

Remote session transcripts (such as Cowork in the cloud) have no default retention period. Sessions in the cloud that Claude starts from a chat are deleted with the chat, including when your organization’s custom conversation retention period deletes it.

Deleting a scheduled task also deletes the sessions that its runs started. See [Limits for scheduled tasks](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#limits-for-scheduled-tasks).

When a user deletes a project in the [new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#the-new-projects-experience), the sessions of its conversation and threads are deleted with it.

Deleting such a project through the Compliance API also deletes its remote sessions. See [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience).

Claude Tag session transcripts also have no default retention period. They are deleted in these cases:

* The channel is removed from Claude Tag, apart from [what a channel removal leaves](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/remove-a-channel#after-removal).
* The channel is deleted in Slack.
* The Slack workspace or Enterprise Grid is disconnected.
* The Slack app is uninstalled from a workspace.

Removing the organization-wide installation from an Enterprise Grid does not delete them. Export any Claude Tag transcript you must keep before you remove a channel or disconnect a workspace.

The remote session endpoints do not return a session after it is deleted, and its transcript is not recoverable through the Compliance API. To learn how session retention sits alongside Anthropic’s other retention arrangements, see [API and data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention).

## Limits for scheduled tasks

The remote session list returns cloud runs of Cowork scheduled tasks, including tasks that users create in the unified Claude experience. These limits apply:

* **Claude Code tasks:** The list does not return most runs of [Claude Code cloud scheduled tasks](https://code.claude.com/docs/en/routines). It can return a run that belongs to a project in the new projects experience. See [List a project’s sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#list-a-projects-sessions). A user creates a Claude Code cloud scheduled task, for example, by adding a repository, a GitHub event trigger, or an API trigger in the scheduled task form.
* **Managing tasks:** No Compliance API endpoint lists, retrieves, or deletes scheduled tasks.
* **Changes to tasks:** The [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) does not record when a user creates, edits, or deletes a task.
* **Deleted tasks:** When a user deletes a task, the sessions that its runs started are deleted and cannot be recovered through the Compliance API. The Activity Feed does not record those deletions.

A user can delete a task at any time, so on a regular schedule, export the transcripts that you must keep.

## Next steps

<CardGroup cols={2}>
  <Card title="Retrieve and delete chats, files, and projects" href="https://platform.claude.com/docs/en/manage-claude/compliance-content-data">
    Access claude.ai chat content, file attachments, and projects with the same Compliance Access Key.
  </Card>

  <Card title="Compliance API FAQ" href="https://platform.claude.com/docs/en/manage-claude/compliance-faq#data-coverage-and-retention">
    A field-by-field summary of what session transcripts include, and other common questions.
  </Card>

  <Card title="Handle Compliance API errors" href="https://platform.claude.com/docs/en/manage-claude/compliance-errors">
    Verbatim error payloads and the fix for each.
  </Card>

  <Card title="API reference" href="https://platform.claude.com/docs/en/api/compliance/apps">
    Endpoint paths, parameters, and response schemas for the Compliance API.
  </Card>
</CardGroup>
