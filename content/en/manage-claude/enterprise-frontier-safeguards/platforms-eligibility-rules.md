---
title: Customer eligibility rules for Enterprise Frontier Safeguards
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules
description: How written criteria and your mark work, and how to serve customers who don't get Enterprise Frontier Safeguards.
---

Not every customer can get [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms) through you. When you [onboard a customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard), these rules set how you establish their eligibility and how you serve them without EFS.

## Criteria that Anthropic approved in writing

If Anthropic approved your eligibility criteria in writing, apply them to the customer first. Record the criteria, the date, and the result. If the customer meets them and has a [direct agreement with you](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-eligibility), [mark the customer as eligible](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible) without the list. If they don’t meet the criteria, also check Anthropic’s [eligibility list](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-eligibility).

## Your mark and verification links

For a customer you marked, Anthropic accepts your mark in place of its own verification. On Claude Platform, you don’t create or send that customer a verification link for EFS. You also don’t need the [Verification Portal](https://portal.anthropic.com) link that the Claude Console might display when you add or mark a user profile.

## Customers who apply to Anthropic

If Anthropic told you that your customers apply directly, you don’t get the eligibility list or mark customers. On this path, each customer must hold their own bucket and key. Each customer also reviews their own Safety Cases.

For the steps, see [Onboard a customer who applies to Anthropic](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#customers-who-apply).

## One request that creates and marks

To create and mark a [user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#how-it-works) at once, add two things to the [create request](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#send-the-create-request):

* The `platform-efs-attestation-2026-11-05` beta
* The `policy_attestations` (java, php: `policyAttestations`; csharp, go: `PolicyAttestations`) from [Mark each eligible end customer](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer)

Both are the same for EFS as for zero data retention (ZDR). In the SDK and the CLI, call the beta create method and pass the beta.

## Customers without EFS

For a customer who isn’t eligible or gets neither EFS nor ZDR from you, create a user profile if they have none, but don’t mark it. Their requests carry its ID and go through the [workspace without EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#workspace-without-efs).

<Warning>
  If [Access Transparency](https://platform.claude.com/docs/en/manage-claude/access-transparency) is on for the workspace without EFS or your whole organization, Anthropic can refuse these requests, because the user profile isn’t approved. Before you send them, ask your Anthropic account team how to serve these customers.
</Warning>

Never use the workspace with EFS on, because EFS applies to every request there and your bucket holds its safety data. For a customer who’s already on EFS, follow [Move a customer’s traffic off EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard#move-off-efs).

## Customers who get ZDR instead of EFS

ZDR uses the same mark as EFS, but it has its own terms and workspace. To set them up and mark an eligible customer, follow [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility). If your customers apply to Anthropic directly, follow [Let end customers apply for zero data retention](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications) instead.

Anthropic can decline or withdraw ZDR for a customer you marked, and the workspace for ZDR traffic might still serve them with no error. Because the mark is shared, their status is in `programs.efs.status` (csharp, go: `Programs.Efs.Status`). [Track the status on a schedule](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#respond-to-status-changes), and act on these results:

| Status | What to do |
| ----- | ----- |
| `rejected` | Stop ZDR, [remove their mark](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#remove-a-mark), and treat them as a [customer without EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-without-efs). |
| `active`, but the [`data_retention_exemption` feature](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events#programs-field) stays `inactive` for more than a few minutes | Stop ZDR.<br />Keep the mark, because removing it ends their EFS approval. |
| `pending` after it was `active` | Stop ZDR. |

To stop ZDR, move their requests for models under your ZDR terms to [30-day retention](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic). The status doesn’t show every refusal, so do the same whenever Anthropic tells you to.

## Customers who serve Claude to their own customers

If a customer serves Claude to their own customers, the [onboarding steps](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard) can give EFS only to that customer’s internal use. If they’re eligible and want it, have them tell you which requests are internal. To ask about EFS for their own customers, contact your Anthropic account team.

Use two user profiles for this customer, and record which is which:

* **Internal use:** Send these requests through a workspace with EFS on, with a user profile that the onboarding steps set up for this use only.
* **Their own customers:** Send these requests through the workspace without EFS, with the other user profile. Treat those customers together as one [customer without EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-without-efs).

## Reference

<CardGroup cols={2}>
  <Card title="Workspace and platform rules" icon="sitemap" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules">
    Credentials, Access Transparency, and other platforms.
  </Card>

  <Card title="Status fields and events" icon="book" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events">
    Status values, features, and the change event.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="Onboard a customer" icon="check" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard">
    Get a customer’s user profile approved.
  </Card>

  <Card title="End EFS for a customer" icon="lock" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard">
    Move traffic, remove the mark, or delete the user profile.
  </Card>
</CardGroup>
