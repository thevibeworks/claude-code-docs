---
title: Set up your organization to offer Enterprise Frontier Safeguards
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up
description: Accept the terms, connect your bucket, and create the workspaces that carry your customers' traffic. You do this once.
---

These steps prepare your organization to [offer Enterprise Frontier Safeguards (EFS) to your customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms) on Claude Platform. Some settings can’t be undone, so the order matters.

On Amazon Bedrock, follow [Offer Enterprise Frontier Safeguards on Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock) instead. For other platforms, start from [EFS availability](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability).

## Prerequisites

As an Organization Admin, do every step in the organization that carries your customers’ traffic. You need:

* **Approval:** Anthropic approved your company to [offer EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#become-a-platform-provider). Not every approved company can offer it for a [promptable offering](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#who-must-be-eligible).
* **Your path:** You [chose a path](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#choose-your-path), because steps 3 and 4 depend on who holds the key and bucket.

<Where method="api" label="Admin API">

Steps 3 and 4 follow the [Admin API steps for customer-owned storage](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api). Use a credential from [Authenticate your requests](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-authenticate), not the one for [onboarding calls](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#credentials).

</Where>

## 1. Accept the EFS terms

Before you accept, read [what getting access to EFS changes](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#what-getting-access-changes) and [what can block EFS for your internal organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization#what-can-block-efs-for-the-internal-organization). If your customers’ traffic includes protected health information (PHI), first plan to [split traffic with PHI](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#traffic-with-phi).

If your company has both a Business Associate Agreement (BAA) with Anthropic and Legacy Zero Data Retention (ZDR), [use EFS in a new organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#baa). Don’t confirm that your current organization is free of PHI, either in the Verification Portal or through your account team.

Keep your customers’ traffic in one organization and your own internal use of Claude in another. Separate workspaces in one organization aren’t enough.

In the [Verification Portal](https://portal.anthropic.com), these choices are hard or impossible to reverse:

* **Customer use:** The **Enterprise Frontier Safeguards** card under **Programs** should mention your customers. If it doesn’t, choose **Customer use** when the portal asks, before you accept. You can’t [switch back from Customer use](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#accept-the-terms-steps) yourself. If that choice isn’t offered, stop and [ask your account team](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#become-a-platform-provider).
* **Internal organization:** The card’s setup steps can [create or link your internal organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization#create-or-link-the-internal-organization), and that link can’t be undone.
* **PHI:** Confirming that an organization doesn’t process protected health information (PHI) [rules out HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#phi) for it. An organization that processes PHI doesn’t get EFS. If the portal creates or links another organization for customer use, do the remaining steps in that one. If yours processes PHI and the portal offers no other, stop and ask your account team.

If you haven’t yet, accept the current terms on the portal’s **Enterprise Frontier Safeguards** card. They cover your own use of EFS and your customers’ use. Any other terms card is for separate terms. Follow the EFS card’s setup steps until they send you to the Claude Console.

## 2. Check your access

In the Claude Console, select the organization that carries your customers’ traffic. On the [Programs](https://platform.claude.com/settings/programs) page, look for a **Configure** button on **Enterprise Frontier Safeguards**. The button means that the organization has access to EFS. If it’s missing, reload the page after a few minutes.

[Customer-managed keys](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-managed-keys) are optional, and access to them can take a day longer. To use your key or a customer’s, select **Organization** on the [Data retention](https://platform.claude.com/data-controls/retention) page. Wait for **Encryption keys** to appear there before you register the key or create the workspace.

Before you continue, check these cases:

| Case | What to do |
| ----- | ----- |
| **Configure** is still missing. | Check the [cases that need another step](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#accept-the-terms-steps). |
| The organization has or once had EFS only for your own use. | Have your Anthropic account team confirm that you can offer EFS to your customers.<br />Without an account team, contact the [Anthropic sales team](https://claude.com/contact-sales). |
| You want to use a key, and **Encryption keys** is still missing after a day. | Ask your account team or [contact support](https://support.claude.com/en/articles/9015913-how-to-get-support). |

## 3. Connect your bucket

Skip steps 3 and 4 if all your customers [hold their own key and bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket).

Use a bucket that can receive [Transcripts and Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude#case-and-transcript-bucket). Transcripts are readable copies of prompts and responses. Without such a bucket, you get no Safety Cases for requests that carry a user profile ID.

<Where method="console" label="Claude Console">

With **Organization** selected at the top of the Console’s [Data retention](https://platform.claude.com/data-controls/retention) page, follow **Connect storage** under **Storage destinations** with your cloud team. [Set up customer-owned storage](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude) covers the part in your cloud account. [Create and register your customer-managed key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-managed-keys) if you use one.

</Where>

<Where method="api" label="Admin API">

[Set up customer-owned storage](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude) covers the part in your cloud account. In the Admin API steps, use these settings:

* **[Register the bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-register):** Send no user profile ID.
* **[Create and validate your key](https://platform.claude.com/docs/en/manage-claude/cmek-admin-api#create-validate-attach):** If you use one, stop before the attach step.

</Where>

## 4. Create the workspace that has EFS on

Turning on EFS for a new or existing workspace turns off Anthropic Human Review, an Anthropic team’s review of what safety monitoring finds. It also has these effects:

| Area | Effect |
| ----- | ----- |
| Batches and agents | With [Human Review off](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review), the workspace refuses some features, such as new message batches and Claude Managed Agents sessions.<br />Existing sessions stop accepting new messages. |
| Access Transparency | [Access Transparency turns on](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#when-it-turns-on) permanently for the workspace.<br />It records when Anthropic personnel access [covered data](https://platform.claude.com/docs/en/manage-claude/access-transparency#what-access-transparency-covers). It might record nothing for up to 2 hours after it turns on. |
| Claude Code data sharing | Turning off Human Review ends Claude Code data sharing in the [Development Partner Program](https://code.claude.com/docs/en/data-usage#development-partner-program) for your whole organization. |
| Bucket and key | After you attach your bucket, no other Anthropic organization can use it for customer-owned storage.<br />Attaching a customer-managed key is permanent. |

### Create the workspace

<Warning>
  EFS is not a [HIPAA-eligible service](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) and is not covered under your Business Associate Agreement (BAA). Do not send protected health information (PHI) to a workspace that uses EFS.
</Warning>

This rule includes PHI that you send on behalf of your customers. [Plan your setup](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#plan-your-setup) says where to run workloads with PHI.

To use a workspace that already exists, follow [Existing workspaces and Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#existing-workspaces) instead. If it carries traffic, some requests can stay uncovered by Access Transparency for as long as they’re kept.

<Where method="console" label="Claude Console">

Follow **Create workspace** on the [Workspaces](https://platform.claude.com/settings/workspaces) page. Select **Enterprise Frontier Safeguards**, your bucket for [both storage settings](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-owned-storage#the-two-storage-settings), and your key if you use one.

If the page asks a question about your end users, answer it with the test in [Promptable and non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings#classify-an-offering). If you answer **No**, pick a [user profile for your whole application](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application) or let setup create one, which sends Anthropic your answer.

</Where>

<Where method="api" label="Admin API">

The Claude Console can request approval of a [user profile for your whole application](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application). If you need that approval, [create the workspace in the Console](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#console-workspace).

Otherwise, [create the workspace with the Admin API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-create-workspace-attached) and set both `safeguards_storage` (java, php: `safeguardsStorage`; csharp, go: `SafeguardsStorage`) and `transcripts_storage` (java, php: `transcriptsStorage`; csharp, go: `TranscriptsStorage`) to your bucket. If you use a key, also set `external_key_id` (java: `externalKeyId`; php: `externalKeyID`; csharp, go: `ExternalKeyID`). If the request returns `baa_confirmation_required`, [create the workspace in the Claude Console](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#console-workspace) instead.

If the two storage fields name different buckets, Transcripts and Safety Cases might not arrive, so [use the same bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-attach-transcripts).

</Where>

## 5. Optional: Create a workspace for customers without EFS

Before you serve a customer who [isn’t eligible for EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#confirm-eligibility), create a separate workspace with EFS off and [Human Review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency) on. There, models that [require 30-day data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) need the **Anthropic managed** card, the Console’s option for storage that Anthropic runs.

## Verify

In the workspace’s side panel on the [Workspaces](https://platform.claude.com/settings/workspaces) page, check that **Case review by** reads **My organization** or **My organization (approved user profiles only)**.

Before you send real traffic, [confirm that the bucket change took effect](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude#how-long-changes-take). Until then, Sealed Safety Data might go to Anthropic-managed storage.

Send [test requests](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#test-your-setup) only after Anthropic approves your first user profile. To get that approval, [onboard your first customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard) or [use one user profile for your whole application](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application).

## More on EFS for your customers

<CardGroup cols={2}>
  <Card title="Offer EFS to your customers" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms">
    How it works, and which path fits.
  </Card>

  <Card title="Troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting">
    Refused changes, missing controls, and error codes.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Workspace and platform rules" icon="sitemap" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules">
    Credentials, Access Transparency, and other platforms.
  </Card>

  <Card title="Status fields and events" icon="book" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events">
    Status values, features, and the change event.
  </Card>
</CardGroup>
