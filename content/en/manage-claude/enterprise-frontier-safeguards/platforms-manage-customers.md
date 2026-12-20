---
title: Manage customers on Enterprise Frontier Safeguards
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers
description: Track approvals, review Safety Cases, trace access records, and respond when a customer's key or bucket fails.
---

Anthropic can withdraw a customer’s approval for [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms), then refuse their requests in a workspace with EFS on. Regular checks after you [onboard a customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard) catch a change like that sooner than failed requests do.

## Track approval status

On a schedule, retrieve each customer’s [user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#how-it-works) and read `programs.efs` (csharp, go: `Programs.Efs`), as in [Wait for Anthropic’s approval](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-status). [Status change events](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#receive-status-change-events) let you check sooner but don’t cover every change, so keep the schedule.

| What you read | What to do |
| ----- | ----- |
| `programs.efs.status` (csharp, go: `Programs.Efs.Status`) is `rejected` | [Move the customer’s traffic off EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard#move-off-efs). |
| `programs.efs` (csharp, go: `Programs.Efs`) is `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`) after you removed the [eligibility mark](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible) | This is expected. |
| `programs.efs` (csharp, go: `Programs.Efs`) is `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`), and you didn’t remove the mark | Follow [A customer has no status](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting#no-status). |
| A [feature you rely on](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events#programs-field) is `inactive` | If you didn’t remove the mark, ask your Anthropic account team. |

For a customer who gets zero data retention (ZDR) instead of EFS, follow the [rules for stopping ZDR](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-with-zdr) in place of the `rejected` and `inactive` rows.

### Receive status change events

Organization webhooks are available only on Claude Platform, and an organization approved to offer EFS usually doesn’t need to request access to them. These steps get you an event when a customer’s status might have changed:

<Steps>
  <Step title="Subscribe to the event">
    Subscribe an organization webhook endpoint to **Program status updated** in the Claude Console, or list `user_profile.program_status_updated` in `enabled_events` (java, php: `enabledEvents`; csharp, go: `EnabledEvents`) with the API. For registering an endpoint, verifying signatures, and handling duplicate events, follow [Organization webhooks](https://platform.claude.com/docs/en/manage-claude/organization-webhooks).
  </Step>

  <Step title="Handle each event">
    On each event, retrieve the user profile that `data.user_profile_id` names, and act on its `programs.efs` (csharp, go: `Programs.Efs`) as in [Track approval status](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#respond-to-status-changes). That status can be newer than the event. A 404 error on that request means the user profile was deleted.
  </Step>
</Steps>

The [status change event reference](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events#status-change-events) lists the event’s fields and the changes it doesn’t report. If registering an endpoint returns a 403 or 404 error, follow the [webhook registration fixes](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting#webhook-errors).

## Use the newest eligibility list

[Check for a new version](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#when-theres-a-new-version) of the [eligibility list](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-eligibility), and use it for customers you haven’t marked yet.

A customer who was eligible when you first served them with EFS stays eligible, even if they come off the list, unless Anthropic tells you otherwise.

## Review your customers’ Safety Cases

When you [hold a customer’s bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#choose-who-holds-keys-and-buckets), your team follows [Review Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases). To narrow your [poll for Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#poll) to that customer, add their user profile ID as the `user_profile_id` (java: `userProfileId`; php: `userProfileID`; csharp, go: `UserProfileID`) query parameter. The filter can miss a Safety Case. To check, list without it and match `transcripts[].user_profile_id` (java: `transcripts[].userProfileId`; php: `transcripts[].userProfileID`; csharp, go: `Transcripts[].UserProfileID`).

To find a message’s customer, look up the message ID in your [log of message IDs](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#name-the-customer).

<Warning>
  A Safety Case that names one customer’s user profile can list other customers’ messages too. Before you show it to that customer, keep only the messages you sent with their user profile.
</Warning>

A customer who holds their own bucket reviews their own Safety Cases, and you can’t respond to those. You’re still your customers’ contact for Safety Cases, and the [Enterprise Frontier Safeguards FAQ](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq) doesn’t cover a company that gets EFS through you.

## Trace an Access Transparency record to a customer

Access Transparency records go to your [Compliance API Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed), not directly to your customers. [Check Access Transparency](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#check-access-transparency) there.

To find a record’s customer, read its `user_profile_id`. If it has none, match its `resource_details.id`, the message ID, against your log. A record with neither field doesn’t name a customer.

On Claude Platform, there is currently no [Access Transparency](https://platform.claude.com/docs/en/manage-claude/access-transparency) record for safety data in a bucket, so your customers’ [Sealed Safety Data](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-owned-storage#what-is-stored) has none.

## Tell a customer when their key or bucket fails

When a key is revoked or disabled, or a bucket fails its [daily check](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage-manage#bucket-health), Anthropic usually emails your organization, not your customer. Tell a customer who holds that key or bucket, so they can fix the failure in their cloud account. Don’t count on the email alone. Ask customers with their own bucket to check that new objects keep arriving.

On Claude Platform, you can also subscribe to [encryption key events](https://platform.claude.com/docs/en/manage-claude/organization-webhooks#encryption-key-events) and [customer-owned storage events](https://platform.claude.com/docs/en/manage-claude/organization-webhooks#customer-owned-storage-events). Recovery works as for any [failed key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-managed-keys#if-your-key-stops-working) or [failed bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage-manage#if-your-bucket-stops-working).

## Reference

<CardGroup cols={2}>
  <Card title="Status fields and events" icon="book" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events">
    Status values, features, and the change event.
  </Card>

  <Card title="Bucket lookup and setup files" icon="file" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files">
    Find buckets, reuse a linked workspace, and review the files.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="End EFS for a customer" icon="lock" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard">
    Move traffic, remove the mark, or delete the user profile.
  </Card>

  <Card title="Troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting">
    Refused changes, missing controls, and error codes.
  </Card>
</CardGroup>
