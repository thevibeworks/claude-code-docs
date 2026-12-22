---
title: Delete a Telemetry Destination
url: https://platform.claude.com/docs/en/api/organization/telemetry_destinations/delete
---

# Delete a Telemetry Destination

**DELETE** `/v1/organizations/telemetry_destinations/{destination_id}`

Delete a destination and its workspace list.

The API stops sending spans to the destination. The spans of the workspaces it covered still go to the other destinations that cover them. A deleted destination can't be read, listed, or restored.

See the [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api?sdk_languages=http#delivery-and-health) to learn more about managing a destination.

## Path parameters

- `destination_id: string`

  ID of the destination (`tdst_...`).

## Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

## Returns

- `DeletedTelemetryDestination object`

  Confirmation that a destination was deleted.

  - `type: "telemetry_destination_deleted"`

  - `telemetry_destination_id: string`

    ID of the deleted destination (`tdst_...`).

## Example

```bash
curl https://api.anthropic.com/v1/organizations/telemetry_destinations/$DESTINATION_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

### Response (200)

```json
{
  "telemetry_destination_id": "telemetry_destination_id",
  "type": "telemetry_destination_deleted"
}
```

## Example (Claude Platform on AWS)

```bash
curl https://aws-external-anthropic.$AWS_REGION.api.aws/v1/organizations/telemetry_destinations/$DESTINATION_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    --aws-sigv4 "aws:amz:$AWS_REGION:aws-external-anthropic" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
    -H "anthropic-workspace-id: $ANTHROPIC_AWS_WORKSPACE_ID"
```

## Example (Google Cloud, Anthropic managed)

```bash
curl https://claude.googleapis.com/v1/projects/$ANTHROPIC_GOOGLE_CLOUD_PROJECT/locations/global/claudeOrganization/invoke/v1/organizations/telemetry_destinations/$DESTINATION_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $(gcloud auth application-default print-access-token)"
```
