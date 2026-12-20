---
title: Enterprise Frontier Safeguards status fields and events
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events
description: Look up a customer's status values, features, and status change events when you offer Enterprise Frontier Safeguards.
---

This page lists the [user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#how-it-works) field and events that report your customers’ status in [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms).

## The `programs.efs` field

A customer’s status is in `programs.efs` (csharp, go: `Programs.Efs`) when you retrieve their user profile with `GET /v1/user_profiles/{id}`. Listing user profiles returns that field as `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`).

(See `user_profile_efs_program` on `user_profiles` in [the API reference](https://platform.claude.com/docs/en/api/user_profiles#user_profile_efs_program).)

For an approved user profile, `programs.efs` looks like this:

```json
{
  "status": "active",
  "features": {
    "data_retention_exemption": { "status": "active" },
    "cmek": { "status": "active" },
    "storage": { "status": "active" },
    "human_review_exemption": { "status": "active" }
  }
}
```

The `status` field is `pending`, `active`, or `rejected`, as [Wait for Anthropic’s approval](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-status) explains.

The `features` field says what the approval covers. Each feature’s `status` is `active` or `inactive`. These are the features and what each lets the customer’s traffic use:

* `data_retention_exemption`: Models that normally [require data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements)
* `cmek`: An [encryption key that you or the customer holds](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-managed-keys)
* `storage`: A [bucket that you or the customer holds](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-owned-storage)
* `human_review_exemption`: A workspace with [Anthropic Human Review turned off](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review)

These rules apply to the field:

* For a customer you marked, all four features usually become `active` within seconds of approval, though it can take a few minutes.
* A feature can become `inactive` while `programs.efs.status` (csharp, go: `Programs.Efs.Status`) stays `active`.
* A status change doesn’t always update the user profile’s `updated_at` (java, php: `updatedAt`; csharp, go: `UpdatedAt`), so that field doesn’t show which customers to check again.
* The `programs.edc` field doesn’t apply. It reports [Enterprise Data Controls](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#enterprise-data-controls), which you can’t offer to your customers.

## Status change events

A `user_profile.program_status_updated` event says that a customer’s EFS status might have changed. Anthropic sends one, for example, when it approves or withdraws approval, when a feature becomes `inactive`, or after you [end EFS for a customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard#remove-a-mark). To subscribe a webhook endpoint and act on each event, follow [Receive status change events](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#receive-status-change-events).

The event carries no status. Its `data.user_profile_id` names the customer’s user profile:

```json
{
  "type": "event",
  "id": "whe_8c1d3e7a2f9b4d6e0a5c7f1b3d9e2a4c",
  "created_at": "2026-11-20T17:02:41Z",
  "data": {
    "type": "user_profile.program_status_updated",
    "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    "organization_id": "org_011CZkZBj9RsYd3wNcHvKq6t"
  }
}
```

You might get several events for one change, with different top-level `id` values, or an event with no visible change in `programs.efs` (csharp, go: `Programs.Efs`).

These changes send no event, so they need a [scheduled check](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#respond-to-status-changes):

* A change to `pending` because you [mark a customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible)
* A decline of a user profile without EFS approval
* A change before you register the webhook endpoint or while it’s disabled
* A change whose last delivery retry fails
* A user profile’s deletion

## More on EFS for your customers

<CardGroup cols={3}>
  <Card title="Offer EFS to your customers" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms">
    How it works, and which path fits.
  </Card>

  <Card title="Set up your organization" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up">
    Terms, bucket, and workspaces, once.
  </Card>

  <Card title="Troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting">
    Refused changes, missing controls, and error codes.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={2}>
  <Card title="Workspace and platform rules" icon="sitemap" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules">
    Credentials, Access Transparency, and other platforms.
  </Card>

  <Card title="Bucket lookup and setup files" icon="file" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files">
    Find buckets, reuse a linked workspace, and review the files.
  </Card>
</CardGroup>
