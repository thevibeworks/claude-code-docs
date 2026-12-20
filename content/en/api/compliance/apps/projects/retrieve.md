---
title: Get project details
url: https://platform.claude.com/docs/en/api/compliance/apps/projects/retrieve
---

# Get project details

**GET** `/v1/compliance/apps/projects/{project_id}`

Get detailed information for a specific project.

## Path parameters

- `project_id: string`

  The project ID, as the list endpoint returns it (e.g., claude_proj_abc123)

## Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

## Returns

- `id: string`

  Project identifier. Opaque: more than one prefix is in use (`claude_proj_`, `chan_`), so compare identifiers as whole strings and read a project's kind from `is_coordinated`.

- `attachments_count: number`

  Number of attachments contained within this project

- `chats_count: number`

  Number of conversations contained within this project: its chats or, when `is_coordinated` is true, its remote sessions, counted up to 5,000

- `created_at: string`

  Project creation timestamp

  format: date-time

- `deleted_at: string or null`

  Timestamp when the project was deleted by an end user, or null otherwise. Always null when `is_coordinated` is true.

  format: date-time

- `description: string`

  Project description

- `href: string or null`

  URL to view this project in claude.ai

- `instructions: string`

  Project's custom instructions / prompt

- `is_coordinated: boolean`

  If true, the project's conversations are remote sessions; if false, they are chats

- `is_private: boolean`

  If false, the project is visible to all organization members; if true the project is accessible only to the creator and specified collaborators. Always true when `is_coordinated` is true.

- `name: string`

  Project name

- `organization_uuid: string`

  Organization UUID this project belongs to

- `tags: map[string]`

  The project's tags, as each tag key's text mapped to its value's text. Empty when tags aren't served for the project, so empty doesn't always mean that it has none.

- `updated_at: string`

  Project last update timestamp. When `is_coordinated` is true, it moves only when the project's own record changes: a message in one of its sessions does not move it.

  format: date-time

- `user: object or null`

  Project creator information, or null if the creator's account has been deleted or the creator is no longer a member of an organization the key may read

  - `id: string`

    User identifier (tagged ID)

  - `email_address: string`

    User's email address

- `organization_id: string`

  **Deprecated**

  Organization identifier (tagged ID)

## Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/projects/$PROJECT_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

### Response (200)

```json
{
  "id": "claude_proj_01Nm7PqRsTuVwXyZaBcDeFgH",
  "attachments_count": 3,
  "chats_count": 14,
  "created_at": "2025-03-12T18:22:41.123456Z",
  "deleted_at": "2019-12-27T18:11:19.117Z",
  "description": "Planning and research for the Q3 launch",
  "href": "https://claude.ai/project/3c9d2e1f-7a6b-4c58-9d3e-2f1a7b6c5d48",
  "instructions": "Focus on concise, actionable answers.",
  "is_coordinated": true,
  "is_private": true,
  "name": "Q3 Product Launch",
  "organization_id": "org_015eofRkKpogX7uDKUyvBTph",
  "organization_uuid": "a1b2c3d4-e5f6-4789-a012-3456789abcde",
  "tags": {
    "cost_code": "CC-100"
  },
  "updated_at": "2025-03-14T09:05:17.456789Z",
  "user": {
    "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
    "email_address": "jane.doe@example.com"
  }
}
```
