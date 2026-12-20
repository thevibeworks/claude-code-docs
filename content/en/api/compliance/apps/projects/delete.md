---
title: Delete project
url: https://platform.claude.com/docs/en/api/compliance/apps/projects/delete
---

# Delete project

**DELETE** `/v1/compliance/apps/projects/{project_id}`

Delete a project for compliance purposes.

Hard-deletes the project and all its associated data including:

- All project documents and files
- All role assignments
- Knowledge base (if RAG is enabled)
- Sync sources

Project must have no attached chats - returns 409 if chats exist.

## Path parameters

- `project_id: string`

  The project ID, as the list endpoint returns it (e.g., claude_proj_abc123)

## Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

## Returns

- `type: optional "claude_project_deleted"`

  Constant string confirming deletion.

  default: claude_project_deleted

- `claude_project_id: string`

  The ID of the Claude project that was deleted

- `id: string`

  **Deprecated**: Use `claude_project_id` instead; `id` always has the same value.

  Use `claude_project_id` instead; it has the same value.

## Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/projects/$PROJECT_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

### Response (200)

```json
{
  "id": "id",
  "claude_project_id": "claude_project_id",
  "type": "claude_project_deleted"
}
```
