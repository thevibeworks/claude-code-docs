---
title: Retrieve and delete chats, files, and projects
url: https://platform.claude.com/docs/en/manage-claude/compliance-content-data
description: Access chat content, file attachments, and projects for claude.ai organizations through the Compliance API.
---

<Note>
  The endpoints on this page are available only to Claude Enterprise organizations. They retrieve and delete claude.ai chats, files, and projects; transcripts of sessions in apps such as Cowork and Claude Code are covered on [Retrieve session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions). See [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access).
</Note>

<Check>
  **Required scope:** `read:compliance_user_data` on the Compliance Access Key. The delete endpoints also require `delete:compliance_user_data`.

  **Prerequisite:** None for listing chats organization-wide. To filter the chat list to specific users, you need user IDs from [List organization users](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-organization-users). The other endpoints on this page take resource IDs directly.
</Check>

The endpoints on this page expose Claude Enterprise chat content, file uploads, projects, and project attachments to compliance reviewers. They support eDiscovery (electronic discovery) exports, data loss prevention (DLP) enforcement, and account-deletion responses. Chat, file, and project content is retained for as long as your organization’s retention policy allows. When a user deletes a chat in claude.ai, its message content, attached files, tool-generated files, and artifacts are deleted with it, except as described in [Content that remains after a delete](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#content-that-remains-after-a-delete). The Compliance API still lists the chat, with `deleted_at` populated and an empty `name`, and returns its messages without their content. Chats that have been hard-deleted (through the Compliance API itself, or after the organization’s retention window expires) are not retrievable.

Both scopes are granted only on Compliance Access Keys (`sk-ant-api01-...`) created in claude.ai; see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access) to provision one. The `read:compliance_user_data` scope covers retrieval; `delete:compliance_user_data` is required only for the delete endpoints. The chat, file, project, and attachment endpoints are not available to Admin API keys (`sk-ant-admin01-...`); calls authenticated with an Admin API key return [403 Forbidden](https://platform.claude.com/docs/en/manage-claude/compliance-errors#403-forbidden).

Endpoints on this page paginate two ways; see [Paginate results](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#paginate-results) for the full reference. Each section notes which scheme applies.

## Retrieve chats and messages

Use [List chats](https://platform.claude.com/docs/en/api/compliance/apps/chats/list) to page through chat metadata, then [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list) to fetch the full message content of one chat.

These endpoints return chats in the unified Claude experience like any other chat: a chat that continues in a session in the cloud comes back as one chat. The work Claude does there appears in each message’s `content` as `tool_use` blocks (the tool’s `name` and `input`) and `tool_result` blocks (its output, matched by `tool_use_id`). A `tool_result` block can also hold [connector text kept in a file](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#connector-text-in-files). For exceptions, see [What chat messages do not return](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#what-chat-messages-do-not-return).

The chat list endpoint defaults to organization-wide scope: leave off `user_ids[]` to include every chat that your key covers. Add `order_by=updated_at` to sort by last update time. This combination is the recommended way to export chats and keep an export current, because one paginated loop picks up new chats, chats with new messages, and chats deleted in claude.ai for every user without enumerating users first. The following request lists chats updated since a given date.

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/apps/chats" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --data-urlencode "order_by=updated_at" \
  --data-urlencode "updated_at.gte=2025-06-01T00:00:00Z" \
  --data-urlencode "limit=100"
```

```json Response
{
  "data": [
    {
      "id": "claude_chat_01H5CWunD7RpVJ5bHa8RCkja",
      "name": "Product Requirements Discussion",
      "created_at": "2026-04-10T08:09:10Z",
      "updated_at": "2026-04-10T09:10:11Z",
      "deleted_at": null,
      "href": "https://claude.ai/chat/abcdef01-2345-6789-abcd-ef0123456789",
      "model": "claude-opus-5-6",
      "organization_uuid": "91012d09-e48b-438e-a489-1bebfd8fa6f9",
      "project_id": null,
      "user": {
        "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
        "email_address": "user@example.com"
      },
      "tags": {
        "cost_code": "CC-4410"
      }
    }
  ],
  "has_more": true,
  "first_id": "eyJrIjogInVwZGF0ZWRfYXQiLCAidCI6ICIyMDI2LTA0LTEwVDA5OjEwOjExKzAwOjAwIiwgImlkIjogImFiY2RlZjAxLS4uLiJ9",
  "last_id": "eyJrIjogInVwZGF0ZWRfYXQiLCAidCI6ICIyMDI2LTA0LTEwVDA5OjEwOjExKzAwOjAwIiwgImlkIjogImFiY2RlZjAxLS4uLiJ9"
}
```

Results sort ascending by the `order_by` field, oldest first, with ties broken by `id`. Pagination uses the standard `first_id`/`last_id`/`has_more` cursor fields described in [Paginate results](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#paginate-results). To walk forward toward newer chats, pass the response’s `last_id` back as `after_id` on the next request.

That forward walk is also how you keep an export current across runs: persist the final page’s `last_id` and resume from it as `after_id` on the next run. Because the list is ordered by `updated_at`, a chat reappears ahead of your saved cursor when it receives a new message, is moved into or out of a project, or is deleted in claude.ai. Each incremental run therefore returns both brand-new chats and older chats that have since changed in one of those ways. Other edits, such as a rename, are not guaranteed to make a chat reappear. Process results idempotently, keyed by chat `id`, to handle those reappearances. A chat that comes back with `deleted_at` populated has no content left to fetch, so treat it as deleted rather than updated.

A few constraints apply to these organization-wide queries. Cursors are opaque and bound to the sort key, so an `after_id` issued under one `order_by` value is rejected with a 400 error under the other. Time-filter bounds must match the sort key too: pair `updated_at.*` bounds with `order_by=updated_at`, and `created_at.*` bounds with the default `order_by=created_at`. Backward pagination with `before_id` is not supported, and the `project_ids[]` filter is not available. See [List chats](https://platform.claude.com/docs/en/api/compliance/apps/chats/list) for the full filter reference.

To scope the list to specific users instead (for example, a legal hold on named custodians), pass 1–10 `user_ids[]` values. Obtain the IDs from [List organization users](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-organization-users). User-filtered queries always sort by `created_at` (passing `order_by=updated_at` returns a 400 error) and support both `after_id` and `before_id`. Filtering by `project_ids[]` is only available in this user-filtered form. Combining `user_ids[]` with any `updated_at.*` bound is deprecated and will be rejected with a 400 error after September 22, 2026. To keep a custodian set current by update time, run the organization-wide `order_by=updated_at` walk without `user_ids[]` and select the custodians’ chats from its results. Keep the user-filtered listing for `created_at`-ordered exports.

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/apps/chats" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --data-urlencode "user_ids[]=user_01WxYzAbCdEfGhJkMnPqRsTu" \
  --data-urlencode "created_at.gte=2025-06-01T00:00:00Z" \
  --data-urlencode "limit=100"
```

The list response carries chat metadata only. To pull the actual chat content, attached files, and inline artifacts (structured documents Claude generates inside a chat), follow up with the messages endpoint for each chat ID:

```bash cURL
curl --fail-with-body -sS \
  "https://api.anthropic.com/v1/compliance/apps/chats/claude_chat_01H5CWunD7RpVJ5bHa8RCkja/messages" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"
```

The messages endpoint returns the chat’s metadata plus a `chat_messages` array sorted by `created_at`. When `limit` is omitted, the full message set is returned in one response; pass `limit`, `after_id`, or `before_id` to page through very long chats. The endpoint also accepts `created_at.*` and `updated_at.*` range bounds (`gt`, `gte`, `lt`, `lte`) and an `order` parameter (`asc` or `desc`). See [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list) for the full parameter list. For user messages, `created_at` is when the message was sent; for assistant messages, it is when Claude finished generating the message. Each message carries its text content and, when present, any uploaded files (typically on user messages), any tool-generated files, and any artifacts the assistant produced or updated (typically on assistant messages):

```json Response
{
  "id": "claude_chat_01H5CWunD7RpVJ5bHa8RCkja",
  "name": "Product Requirements Discussion",
  "created_at": "2026-04-10T08:09:10Z",
  "updated_at": "2026-04-10T09:10:11Z",
  "deleted_at": null,
  "href": "https://claude.ai/chat/abcdef01-2345-6789-abcd-ef0123456789",
  "model": "claude-opus-5-6",
  "organization_uuid": "91012d09-e48b-438e-a489-1bebfd8fa6f9",
  "project_id": null,
  "user": {
    "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
    "email_address": "user@example.com"
  },
  "tags": {
    "cost_code": "CC-4410"
  },
  "chat_messages": [
    {
      "id": "claude_chat_msg_01VnBPkLmtj7YdW5QrXKEA8c",
      "role": "user",
      "created_at": "2026-04-10T08:09:10Z",
      "content": [
        {
          "type": "text",
          "text": "Can you help me draft requirements for our new dashboard feature?"
        }
      ],
      "files": [
        {
          "id": "claude_file_01UaT9wBcDfGhJkLmNpQrSv7",
          "filename": "dashboard_mockup_v1.pdf",
          "mime_type": "application/pdf",
          "size_bytes": 482133,
          "md5": "56367e4d2705cc9c025ad07424e944f0",
          "created_at": "2026-04-10T08:09:10Z"
        }
      ]
    },
    {
      "id": "claude_chat_msg_01M8tFcHwbQ2kY6NpEjRZv4D",
      "role": "assistant",
      "created_at": "2026-04-10T08:09:11Z",
      "content": [
        {
          "type": "text",
          "text": "I'd be happy to help you draft requirements for your dashboard feature..."
        }
      ],
      "generated_files": [
        {
          "id": "claude_gen_file_01TbR8wAcCeFhJkLnPqStUvX",
          "filename": "requirements_summary.csv",
          "mime_type": "text/csv",
          "size_bytes": 2048,
          "md5": "89968669461d95416549937168269d6b"
        },
        {
          "id": "claude_file_01Qm7RzKdTgWnYbVx3HcLpE5",
          "filename": "requirements_tracker.xlsx",
          "mime_type": "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
          "size_bytes": 18432,
          "md5": "5ccf4e7dd3bdfa729883d6764631ac60"
        }
      ],
      "artifacts": [
        {
          "id": "claude_artifact_01HqRsTuVwXyZa2BcDeFgH4J",
          "version_id": "claude_artifact_version_01KmNpQrSt3UvWxYz5AbCdEfG",
          "title": "Dashboard Requirements Draft",
          "artifact_type": "text/markdown"
        }
      ]
    }
  ],
  "has_more": false,
  "first_id": "eyJtc2dfdXVpZCI6ICIwZjcwYjA2Ni0uLi4ifQ==",
  "last_id": "eyJtc2dfdXVpZCI6ICJhNGUwYjE3Mi0uLi4ifQ=="
}
```

`files`, `generated_files`, and `artifacts` can each be `null` on a given message. `files` are the files and text attachments (for example, PDFs, images, spreadsheets, documents, and pasted text) the user attached to the message, as claude.ai stored them. On an assistant message, `files` can also include files that Claude gave the user from a session in the cloud. `generated_files` are binary files the assistant created during the conversation through tool use (for example, PDFs, spreadsheets, or slide decks). `artifacts` are versioned documents (for example, code or Markdown) the assistant generated or updated in its response; an artifact can be revised across multiple assistant turns in the same chat, and each revision appears as a new `version_id` under the same artifact `id`. Pass each entry’s `id` (or `version_id` for artifacts) to the matching content endpoint in [Retrieve files and artifacts](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-files-and-artifacts) to download it. An `id` in `generated_files` starts with either `claude_gen_file_` or `claude_file_`. Choose the endpoint by the prefix, not by the array the entry came from.

An artifact that Claude creates in a chat can instead be a code artifact (ID prefix `cart_`). Code artifacts are not in `artifacts`. [List code artifacts](https://platform.claude.com/docs/en/api/compliance/apps/code/artifacts/list) returns them, but does not identify the chat that each one came from.

### Tags on a chat

Users can set tags, such as a cost code, on a chat that isn’t in a project. Tags are available to eligible Claude Enterprise organizations. To find out whether your organization is eligible, see [Track spend by cost code with project tags](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags) in the Claude Help Center.

[List chats](https://platform.claude.com/docs/en/api/compliance/apps/chats/list) and [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list) return a chat’s tags in a `tags` object. The object maps each tag’s key to the tag’s current value, such as `{"cost_code": "CC-4410"}`.

`tags` is never `null`: a chat with no tags has `{}`. A chat also has `{}` in cases such as these:

* The chat is in a project. `tags` never holds the [project’s tags](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#tags-on-a-project). If the chat moves out of the project, `tags` holds the chat’s own tags again.
* The chat is deleted, so `deleted_at` is set.
* The chat’s organization isn’t eligible for tags.

If the API can’t read a chat’s tags, the request returns a 503 error. Retry the request with backoff, as [500 Internal Server Error](https://platform.claude.com/docs/en/manage-claude/compliance-errors#500-internal-server-error) describes. On List chats, one chat with unreadable tags fails the whole page of results.

A tag change might not change a chat’s `updated_at`, so an export that you keep current by `updated_at` can miss the tag change. To follow tag changes, read the `claude_chat_tags_updated` activity in the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed). This activity has the following limits:

* The activity lists the IDs (ID prefix `tkey_`) of the tag keys that changed, never a tag key’s text or a value. To read a tag key’s text, [get the tag key by its ID](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#endpoints) with an Enterprise Admin API key that has the [`read:project_tags` scope](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#admin-api-project-tags).
* Moving the chat into or out of a project doesn’t record the activity.

Users can also set tags on a session. See [Tags on a local session](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#tags-on-a-local-session) and [Tags on a remote session](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#tags-on-a-remote-session).

### What chat messages do not return

When a chat continues in a session in the cloud, [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list) does not return everything that occurs in the session:

* **Files that Claude does not give the user:** Some files stay in the session, such as intermediate files that a script writes. They are not in `files` or `generated_files`, and no endpoint downloads them.
* **Subagent tool calls:** When Claude delegates work to a subagent, the chat includes the delegation, its result, and the files and artifacts the subagent creates or sends. The subagent’s other tool calls, including connector and web calls, are in the [remote session transcript](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-a-remote-session-transcript), where they are not marked as a subagent’s. Calls inside a skill or another subagent that a subagent runs are not always returned.
* **Network connections:** No endpoint lists the network connections that the session attempts. Network activity is visible only through the tool calls and results that the endpoints return.

## Retrieve files and artifacts

Files and artifacts are downloaded by ID. They aren’t listed independently, except for the artifacts returned by [List code artifacts](https://platform.claude.com/docs/en/api/compliance/apps/code/artifacts/list), such as Claude Docs documents (see the end of this section). All other IDs come from the chat messages endpoint in [Retrieve chats and messages](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-chats-and-messages) (the `files`, `generated_files`, and `artifacts` arrays on each message) or, for project-level uploads, from the [project attachments endpoint](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-projects-and-attachments).

Pick the endpoint that matches your ID’s prefix and the data you need. The same file content endpoint serves chat files, project files, and the `generated_files` entries whose IDs start with `claude_file_`. The file endpoints and the generated-file endpoints each reject the other’s IDs with a 400 error; see [Invalid file ID](https://platform.claude.com/docs/en/manage-claude/compliance-errors#invalid-file-id).

| You have | You want | Use this endpoint |
| ----- | ----- | ----- |
| `claude_file_*` or `claude_proj_file_*` ID | The file’s content | [Download file content](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/download) |
| `claude_file_*` or `claude_proj_file_*` ID | The file’s metadata only | [Get file metadata](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/retrieve) |
| `claude_gen_file_*` ID | A tool-generated file’s binary content | [Download a Claude-generated file](https://platform.claude.com/docs/en/api/compliance/apps/chats/generated_files/download) |
| `claude_gen_file_*` ID | A tool-generated file’s metadata only | [Get generated-file metadata](https://platform.claude.com/docs/en/api/compliance/apps/chats/generated_files/retrieve) |
| `claude_artifact_version_*` ID | One artifact version’s text | [Download artifact content](https://platform.claude.com/docs/en/api/compliance/apps/artifacts/download) |
| `claude_artifact_version_*` ID | The artifact version’s metadata only | [Get artifact metadata](https://platform.claude.com/docs/en/api/compliance/apps/artifacts/retrieve) |
| `claude_proj_doc_*` ID | A project document’s plain-text content | [Get project document content](https://platform.claude.com/docs/en/api/compliance/apps/projects/documents/retrieve) |
| `claude_proj_doc_*` ID | A project document’s metadata only | [Get project document metadata](https://platform.claude.com/docs/en/api/compliance/apps/projects/documents/metadata) |

The file content endpoint streams the content that claude.ai stored for the file as a chunked binary response. That content is not always identical to the file the user uploaded. Images can be served as a processed copy rather than the uploaded bytes. Some documents attached to chats (for example, Word files, PowerPoint files, and some PDFs) are stored as the text claude.ai extracted from them. For these documents, the endpoint returns the extracted text under the original file name, and the original document is not available through the Compliance API. The `size_bytes` and `md5` fields describe the stored content rather than the uploaded file. The file name and `mime_type` can still name the uploaded document’s format. Identify a file’s format from the returned bytes, not from its name or declared type.

The response carries these headers:

* `Content-Disposition: attachment; filename*=utf-8''<percent-encoded filename>` carries the file name in RFC 5987 extended form. The extended form is used for every file name, not only non-ASCII ones.
* `Content-Type` carries the MIME type recorded for the stored content, which for a document stored as extracted text can still name the original document format.
* `Content-MD5` carries the MD5 digest of the served bytes, base64-encoded as specified in RFC 1864.
* `Transfer-Encoding: chunked` is always set.

```bash cURL
curl --fail-with-body -sS \
  "https://api.anthropic.com/v1/compliance/apps/chats/files/claude_file_01UaT9wBcDfGhJkLmNpQrSv7/content" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21" \
  --output "dashboard_mockup_v1.pdf"
```

In curl, the `--remote-header-name` (`-J`) option, which normally saves a download under the `Content-Disposition` file name, does not read the `filename*` form, so name the saved file yourself with `--output`. In a script, take the name from the file’s `filename` field in the chat messages or [Get file metadata](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/retrieve) response, or decode `filename*`. Either way, treat it as untrusted before using it as an output path:

* Keep only the base name.
* Allow only characters that are safe on your filesystem.
* Refuse names that begin with `-` or `.`.

Unlike the file content endpoint, the artifact content endpoint returns a JSON object. Pass the `version_id` from one of the entries in an assistant message’s `artifacts` array, not the artifact’s stable `id`; each new version of an artifact has its own `version_id`. The response’s `content` field holds exactly that version’s text, and its `title` and `artifact_type` fields describe the artifact. [Get artifact metadata](https://platform.claude.com/docs/en/api/compliance/apps/artifacts/retrieve) computes `size_bytes` and `md5` over the UTF-8 encoding of that text, so compare them with the `content` value rather than the whole response body.

Claude Docs documents are listed separately, by [List code artifacts](https://platform.claude.com/docs/en/api/compliance/apps/code/artifacts/list), with `artifact_type` set to `claude_docs`. A document’s `versions` list is empty and its `published_version_id` is `null`. To download a document’s current text, call `GET /v1/compliance/apps/code/artifacts/{artifact_id}/content?multi_file_format=zip`. It returns a ZIP archive with one Word (.docx) file for each tab that holds text. Comments, uploaded files, and edit history aren’t included. Downloading Claude Docs through the Compliance API is in beta.

### Microsoft Purview sensitivity labels (MIP labels)

These places in the Compliance API can return the sensitivity labels that a file had at upload:

* [Get file metadata](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/retrieve), for files in chats
* The `files` entries of [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list)
* `claude_file_uploaded`, `claude_project_file_uploaded`, and `claude_project_document_uploaded` activities in the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed)

Organizations use Microsoft Purview Information Protection to classify files with [sensitivity labels](https://learn.microsoft.com/purview/sensitivity-labels) (MIP labels), such as Confidential. The Compliance API shows the sensitivity labels of Word, Excel, PowerPoint, and PDF files that members upload to a chat or project. Anthropic reads them from the file, so Microsoft Purview needs no setup.

Labels are in beta for Claude Enterprise organizations, with nothing to turn on. Some organizations, such as those on a HIPAA-ready Enterprise plan or with zero data retention, don’t get them.

Some content that reaches Claude only as text has no labels in these places. Examples include:

* Text from [Claude connectors](https://claude.com/docs/connectors/getting-started)
* Word and PowerPoint files in a project on claude.ai
* Word and PowerPoint files in a chat with [code execution](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude) off

Each place can have this field:

```json
{
  "purview_sensitivity_labels": {
    "type": "found",
    "labels": [
      {
        "label_id": "1e5447a7-0548-4856-b1af-4c253c3ad016",
        "entra_tenant_id": "f44a5b26-9898-45b5-9cf1-e62a1a758d3c",
        "set_at": "2026-09-30T14:02:11Z",
        "has_protection": false
      }
    ]
  }
}
```

The `type` field says whether Anthropic read the labels:

| `type` | What it means |
| ----- | ----- |
| `found` | `labels` lists up to 16 labels that Anthropic found. The list can be empty or incomplete. |
| `unreadable` | Anthropic couldn’t read a label, for example from a damaged, password-protected, or older-format Office file. |
| `not_applicable` | Anthropic doesn’t read labels from this kind of file, such as an image. |
| `not_checked` | Anthropic didn’t read the labels, as with files over 30 MiB, or the read didn’t finish. |
| No field, or `null` | Anthropic recorded no answer. Causes include an organization that doesn’t get labels, an upload from before labels were on, and some ways of adding a file. |

Treat a `type` that isn’t in this table as `not_checked`.

In file metadata and chat messages, `purview_sensitivity_labels` is always absent or `null` for project files. A file without the field can still have a label, and the Activity Feed might show it.

Each entry in `labels` has `label_id`, the label’s GUID. The other fields can be `null` or absent. Anyone who can edit the file can change or remove these values before upload. For field descriptions, see [Get file metadata](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/retrieve).

An entry in `labels` can include `label_name`, the label name stored in the file. File metadata and chat messages can return it, but the Activity Feed doesn’t. Files uploaded before December 9, 2026, have no `label_name`, and some newer files don’t store one.

`label_name` can differ from the label’s display name in Microsoft Purview. To map each `label_id` to its display name, [list your labels in Microsoft Purview](https://learn.microsoft.com/purview/create-sensitivity-labels).

To allow or deny uploads by label, see [label checks in Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#check-labels-only).

## Retrieve projects and attachments

Projects bundle related chats together with custom instructions, knowledge base content, and attached files or text documents. The Compliance API exposes project metadata, project details, and the list of attachments belonging to a project.

* [List projects](https://platform.claude.com/docs/en/api/compliance/apps/projects/list)
* [Get project details](https://platform.claude.com/docs/en/api/compliance/apps/projects/retrieve)
* [List project attachments](https://platform.claude.com/docs/en/api/compliance/apps/projects/attachments/list)
* [Get project document content](https://platform.claude.com/docs/en/api/compliance/apps/projects/documents/retrieve)

The same endpoints also return projects in the new projects experience, in which Claude runs the work in [remote sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions). See [The new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#the-new-projects-experience) for how they differ.

Project results are sorted by creation date ascending. Attachment results are sorted by `created_at` ascending, with ties broken by `id`. Project list and attachment list responses paginate with an opaque `next_page` page token instead of the `first_id`/`last_id` cursors used by chats and the Activity Feed. Pass the token back as the `page` query parameter on the next request. A page of either list can hold fewer entries than `limit`, or none, even when `has_more` is `true`. Keep paginating until `has_more` is `false`. For a project in the new projects experience, attachment results are sorted by file path instead of `created_at`.

### Tags on a project

[Get project details](https://platform.claude.com/docs/en/api/compliance/apps/projects/retrieve) returns the project’s tags in a `tags` object. [List projects](https://platform.claude.com/docs/en/api/compliance/apps/projects/list) doesn’t return tags.

A project’s `tags` object works like a [chat’s `tags` object](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#tags-on-a-chat). The object is never `null`. It’s `{}` in cases such as a deleted project or an organization that isn’t eligible for tags. The request returns a 503 error if the API can’t read the tags. A tag change might not change `updated_at`.

To follow tag changes, read the `claude_project_tags_updated` activity in the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed). The activity lists the IDs of the tag keys that changed, never a tag key’s text or a value. To read a tag key’s text, see [Tags on a chat](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#tags-on-a-chat).

### Project files versus project documents

A project attachment has one of two shapes. The `type` field on each entry says which one.

| `type` | What it holds | ID prefix | Content endpoint |
| ----- | ----- | ----- | ----- |
| `project_file` | A file upload, such as a PDF, image, or spreadsheet | `claude_file_`, or `claude_proj_file_` in the new projects experience | [Download file content](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/download) |
| `project_doc` | A plain-text document (always `text/plain`). This includes a document, such as a Word file, that claude.ai converts to text when it is added to a project. | `claude_proj_doc_` | [Get project document content](https://platform.claude.com/docs/en/api/compliance/apps/projects/documents/retrieve) |

A consumer that walks the attachment list must branch on `type` and call the matching content endpoint for each entry. The following request lists one page of attachments; paginate by passing `next_page` back as the `page` parameter until `has_more` is `false`.

```bash cURL
curl --fail-with-body -sS -G \
  "https://api.anthropic.com/v1/compliance/apps/projects/claude_proj_01KGp4eZNug9ri4kE35RSppq/attachments" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"
```

```json Response
{
  "data": [
    {
      "id": "claude_file_01UaT9wBcDfGhJkLmNpQrSv7",
      "created_at": "2026-04-10T08:09:10Z",
      "filename": "dashboard_mockup_v1.pdf",
      "mime_type": "application/pdf",
      "size_bytes": 482133,
      "md5": "56367e4d2705cc9c025ad07424e944f0",
      "type": "project_file"
    },
    {
      "id": "claude_proj_doc_01YnT8sBcWvUtXzQpMkRfDgH",
      "created_at": "2026-04-10T08:09:11Z",
      "filename": "requirements.md",
      "mime_type": "text/plain",
      "type": "project_doc"
    }
  ],
  "has_more": false,
  "next_page": null
}
```

### The new projects experience

In the new projects experience, a project is one ongoing conversation in which Claude coordinates related work and starts a thread for each task. See [Let Claude coordinate ongoing work with Projects](https://code.claude.com/docs/en/claude-projects). A classic project bundles chats.

The project endpoints return both kinds in one list and with the same fields. `is_coordinated` says which kind a project is: `true` for a project in the new projects experience, `false` for a classic project.

A project in the new projects experience differs from a classic project as follows:

* **IDs:** Its ID starts with `chan_` instead of `claude_proj_`. Treat project IDs as opaque strings, and read `is_coordinated`, not the prefix, to tell the kinds apart. Every endpoint on this page that reads a project by ID accepts both forms.
* **Conversations:** It holds remote sessions instead of chats. Its `chats_count` counts those sessions, up to 5,000. To retrieve them, see [List a project’s sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#list-a-projects-sessions).
* **Files:** Each save of a file gives it a new ID, and the previous ID then returns 404. That 404 does not mean the file is gone. To get the current ID, call [List project attachments](https://platform.claude.com/docs/en/api/compliance/apps/projects/attachments/list) again.
* **Deleted projects:** When a user deletes a project in the new projects experience, the API stops returning the project and its files, and its sessions are deleted with it. See [Retention and deletion](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retention-and-deletion). A classic project that a user deletes stays listed, with `deleted_at` set.
* **Delete requests:** See [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience).

## Delete content

<Warning>
  Every successful delete is permanent. There is no recovery window. A delete does not always remove all related content. See [Content that remains after a delete](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#content-that-remains-after-a-delete).
</Warning>

The Compliance API has delete endpoints for chats, files, project documents, and entire projects. A chat deleted with Delete chat cannot be restored, and it stops appearing in list responses afterward.

* [Delete chat](https://platform.claude.com/docs/en/api/compliance/apps/chats/delete): also deletes the chat’s messages and any files attached to those messages.
* [Delete file](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/delete): handles both chat files and project files.
* [Delete project document](https://platform.claude.com/docs/en/api/compliance/apps/projects/documents/delete): deletes a single project document by ID.
* [Delete project](https://platform.claude.com/docs/en/api/compliance/apps/projects/delete): for a classic project, see [Detach chats before deleting a project](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#detach-chats-before-deleting-a-project). For a project in the new projects experience, see [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience).

For a chat in the unified Claude experience, [Delete chat](https://platform.claude.com/docs/en/api/compliance/apps/chats/delete) also deletes the sessions in the cloud that were started for the chat. It does not delete sessions that those sessions started.

All four endpoints require the `delete:compliance_user_data` scope, which is granted separately from the read scope when the Compliance Access Key is created.

The following request deletes one chat. The same pattern applies to the other delete endpoints; only the URL changes.

```bash cURL
# WARNING: This operation PERMANENTLY deletes the chat, all of its messages,
# and any attached files. Deletion cannot be undone. It requires the
# `delete:compliance_user_data` scope, which is granted separately
# from `read:compliance_user_data` when the Compliance Access Key is created.
# Ensure you have explicit authorization before running this.

curl --fail-with-body -sS -X DELETE \
  "https://api.anthropic.com/v1/compliance/apps/chats/claude_chat_01H5CWunD7RpVJ5bHa8RCkja" \
  -H "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY" \
  -H "anthropic-version: 2026-10-21"
```

```json Response
{
  "id": "claude_chat_01H5CWunD7RpVJ5bHa8RCkja",
  "type": "claude_chat_deleted"
}
```

Each successful delete returns a small confirmation envelope with an `id` and a `type` discriminator. The chat endpoint returns `claude_chat_deleted`; check the `type` field before treating the delete as confirmed. See the response schema on each delete endpoint’s [API reference](https://platform.claude.com/docs/en/api/compliance/apps) page for the exact `type` value the other endpoints return.

### Content that remains after a delete

Some content can remain after a delete:

* **Files that Claude gives a user:** In the unified Claude experience, almost all files that Claude gives a user are deleted with the chat, unless another chat or project in your organization uses them. Files that Claude gave before October 8, 2026, can remain, no matter how the chat is deleted.
* **Code artifacts:** Deleting a chat does not delete the code artifacts that Claude created in it. Delete them with [Delete code artifact](https://platform.claude.com/docs/en/api/compliance/apps/code/artifacts/delete).
* **File copies in the cloud:** [Delete file](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/delete) does not delete a copy of the file in a chat’s session in the cloud. Deleting the chat deletes the sessions that were started for it, but not sessions that those sessions started.
* **File copies for code execution:** For a file uploaded to a chat with code execution on, [Delete file](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/delete) does not delete the copy that the chat keeps for running code. To delete that copy, delete each chat that uses the file.
* **Scheduled tasks:** [Delete project](https://platform.claude.com/docs/en/api/compliance/apps/projects/delete) does not delete the Cowork scheduled tasks in a classic project, and no Compliance API endpoint deletes them. The user who owns a task can delete it in claude.ai.
* **Projects in the new projects experience:** Deleting one of these projects or its files can leave some content. See [Content the delete can leave](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#content-the-delete-can-leave).

After a chat is deleted, no endpoint lists the remaining files by chat. To delete files that Claude gave a user:

1. Before the chat is deleted, call [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list) and collect each `claude_file_` ID in `generated_files`, and in `files` on assistant messages. The endpoint does not return these IDs after the chat is deleted, and it might not list every file that remains.
2. Before or after the chat is deleted, pass each ID to [Delete file](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/delete). It deletes the file even if another chat or project uses it. It returns 404 for a file that is already deleted.

### Detach chats before deleting a project

A classic project cannot be deleted while any chats remain attached to it. The API returns 409 with this body:

```json
{
  "error": {
    "type": "invalid_request_error",
    "message": "The \"claude_proj_01KGp4eZNug9ri4kE35RSppq\" project cannot be deleted as it has chats attached to it. Delete or detach all chats, and try deleting the project again."
  }
}
```

To resolve, list the project’s chats with `GET /v1/compliance/apps/chats?user_ids[]={user_id}&project_ids[]={project_id}` (the `project_ids[]` filter requires at least one `user_ids[]` value; enumerate IDs through [List organization users](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-organization-users)), delete each one with `DELETE /v1/compliance/apps/chats/{claude_chat_id}` (or move it out of the project from claude.ai), and then retry the project delete.

### Delete a project or file in the new projects experience

These endpoints delete a project in the new projects experience or one of its attachments:

* [Delete project](https://platform.claude.com/docs/en/api/compliance/apps/projects/delete) deletes a project together with its remote sessions, its attachments, and the memory that Claude keeps for it. A session that is running stops.
* [Delete file](https://platform.claude.com/docs/en/api/compliance/apps/chats/files/delete) deletes one of the project’s attachments, given the file’s current ID. Export the file first if you must keep it.

Once either call succeeds, the Compliance API no longer returns what it deleted. The stored content is then erased. For what can remain, see [Content the delete can leave](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#content-the-delete-can-leave).

To delete a project:

<Steps>
  <Step title="Export what you must keep">
    Export from these sources:

    * The [project’s sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#list-a-projects-sessions). The session list can leave out some older sessions, and the delete can still remove them.
    * The [project’s attachments](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-projects-and-attachments).
    * The chats of the project’s owner. To find them, call [List chats](https://platform.claude.com/docs/en/api/compliance/apps/chats/list) with the owner’s ID in `user_ids[]` and no `project_ids[]`. See [Chats the delete can affect](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#chats-the-delete-can-affect).
  </Step>

  <Step title="Delete the project">
    Call Delete project. If the call fails, see the section for its response:

    * **403:** [Delete refused by organization settings](https://platform.claude.com/docs/en/manage-claude/compliance-errors#delete-refused-by-organization-settings)
    * **409:** [Sessions that block the delete](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#sessions-that-block-the-delete)
    * **Timeout, 429, or 5xx:** [Partial deletes and retries](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#partial-deletes-and-retries)
  </Step>

  <Step title="Confirm the delete">
    A 200 from the delete means the project is gone. If your last delete call didn’t return 200, call [Get project details](https://platform.claude.com/docs/en/api/compliance/apps/projects/retrieve). Use a key that has the read scope and covers the project’s organization.

    | Get project details returns | Meaning |
    | ----- | ----- |
    | The project | The project is not deleted yet. |
    | 404, if a read such as [List projects](https://platform.claude.com/docs/en/api/compliance/apps/projects/list) returned the project just before the delete | The project is usually gone. |
    | 403 or any other 404 | The response doesn’t show whether the project is gone. |
  </Step>
</Steps>

#### Chats the delete can affect

Delete project can affect two kinds of chats. They can be in any project or none, and the delete response does not name them.

* **Chats of an upgraded classic project:** These chats can continue in sessions in the cloud. [Upgrading a classic project](https://code.claude.com/docs/en/claude-projects#members-keep-classic-projects) moves most of the owner’s sessions in it to the new project. Delete project can delete some of those sessions.

  A chat whose session is deleted stays, and [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list) still returns its messages. It can stop taking new messages and lose [content that only its session held](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#what-chat-messages-do-not-return). To delete it, use [Delete chat](https://platform.claude.com/docs/en/api/compliance/apps/chats/delete).

* **Chats opened from a Cowork session:** If the project’s owner opened a chat from a Cowork session that the delete removes, the chat can stop taking messages. Don’t rely on such a chat remaining after the call.

#### Content the delete can leave

Delete project can leave the following content:

* **Remote sessions:** Some of the project’s remote sessions can remain.
* **Sessions from before an upgrade:** Sessions from before [an upgrade from a classic project](https://code.claude.com/docs/en/claude-projects#members-keep-classic-projects) can remain. Until the delete, the API lists these sessions under the new project.
* **Scheduled tasks:** The delete ends some of the project’s scheduled tasks, and others can keep running. The user who owns a task can delete it in claude.ai.
* **Published artifacts and local files:** Artifacts that the sessions published remain. So do files that the sessions left on users’ computers or on self-hosted runners.
* **Uploads:** When a user attaches a file to a message in a project, the project holds its own copy. Deleting the project or that copy can leave the file that the user uploaded.
* **Chats:** Some chats can remain. See [Chats the delete can affect](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#chats-the-delete-can-affect).

#### Partial deletes and retries

Deleting a project with many sessions can take several calls. A 503 with no error code or a 429 can come after some of its sessions are deleted. Those sessions stay deleted.

After a call that doesn’t return 200, use the first row that matches:

| Result | What to do |
| ----- | ----- |
| `x-should-retry: false` header | Don’t repeat the call. |
| A timeout or a 5xx response | Repeat the call with backoff. |
| 429 | Wait at least `retry-after` seconds, then repeat the call. Back off if the 429 repeats. |

#### Sessions that block the delete

Delete project returns 409 Conflict and deletes nothing when the project has a session that blocks the delete. One example is the session of a thread connected to the owner’s computer. A project with more than 5,000 sessions can also be refused this way. See [Project has sessions this API cannot delete](https://platform.claude.com/docs/en/manage-claude/compliance-errors#project-has-sessions-this-api-cannot-delete).

## Next steps

<CardGroup cols={2}>
  <Card title="API reference" href="https://platform.claude.com/docs/en/api/compliance/apps">
    The full request and response schema for every chat, file, project, and artifact endpoint.
  </Card>

  <Card title="Retrieve session transcripts" href="https://platform.claude.com/docs/en/manage-claude/compliance-sessions">
    List the sessions your users run in Claude apps and agents, such as Cowork and Claude Code, and retrieve their transcripts.
  </Card>

  <Card title="List organizations, users, roles, groups, and settings" href="https://platform.claude.com/docs/en/manage-claude/compliance-org-data">
    Enumerate the people and teams associated with the chats and projects on this page.
  </Card>
</CardGroup>
