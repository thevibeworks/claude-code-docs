---
title: Get Enterprise Frontier Safeguards for your internal organization
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization
description: If you serve Claude to your own customers, get Enterprise Frontier Safeguards for your own internal use of Claude.
---

What if your engineers and analysts use Claude daily, and your security lead wants their prompts under the same safeguards as your customers’? If you [offer Enterprise Frontier Safeguards (EFS) to your customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms), your internal organization is the separate organization for your staff’s use of Claude. It can get EFS under the same EFS terms.

If you don’t serve Claude to customers, follow [Set up Enterprise Frontier Safeguards on Claude Platform](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console) instead. If your customers’ traffic runs on another platform, start from [EFS availability](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability).

<Warning>
  Enterprise Frontier Safeguards is in beta. It’s available under your agreement with Anthropic, such as the Internal use only terms, the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms).
</Warning>

## Prerequisites

You must be an admin of the organization that carries your customers’ traffic and of every organization you link to it. If you’re an admin of only your internal organization, ask someone who is an admin of both organizations to link it, even if your customers already have EFS. Then, you can set up EFS yourself in the Claude Console.

## What can block EFS for your internal organization

On Claude Platform, accepting the terms gives access to EFS only to organizations that [don’t process protected health information (PHI)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#phi). A Business Associate Agreement (BAA) with Anthropic doesn’t change that. With one, EFS is not currently available on Claude Models on Google Cloud (Google managed) or Amazon Bedrock.

If your company has both a Business Associate Agreement (BAA) with Anthropic and Legacy Zero Data Retention (ZDR), [use EFS in a new organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#baa). Don’t confirm that your current organization is free of PHI, either in the Verification Portal or through your account team.

Follow these rules to avoid blocking EFS or the link:

* **HIPAA readiness:** Keep [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) off for your internal organization. Once it’s on, you can’t turn it off, and the organization can’t get EFS.
* **Portal, terms, and ZDR:** Until your internal organization is linked, don’t use it to open the [Verification Portal](https://portal.anthropic.com) or accept terms, and don’t request zero data retention (ZDR) for it. Each can block the link.
* **Cyber Verification Program:** Linking can also rule out some [Cyber Verification Program](https://support.claude.com/en/articles/14604842) access levels. If you plan to apply for one, ask your Anthropic account team first.

## 1. Create or link your internal organization

<Warning>
  Whether you create your internal organization or link one, the link between the two organizations can’t be undone.
</Warning>

After you link them, only a person who is an admin of all the linked organizations can make changes in the portal.

The organization that carries your customers’ traffic might have [Legacy zero data retention (Legacy ZDR)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#glossary) for the whole organization. If so, it’s copied to a new internal organization only if you accept the EFS terms before you create that organization.

Read [what getting access to EFS changes](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#what-getting-access-changes) and [Keep PHI out of EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#phi). Then, in the portal, select the organization that carries your customers’ traffic, and follow the setup steps on the **Enterprise Frontier Safeguards** card under **Programs**.

## 2. Wait for any copy of Legacy ZDR

If the portal says it copies ZDR to the organization you create, wait until Legacy ZDR is on there. Requests that you send from it before then are retained. Your other organizations aren’t affected.

Until Legacy ZDR is on, don’t set up EFS or a [customer-managed key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-managed-keys) there, or [turn off Anthropic Human Review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review). Any of these stops the copy.

To check whether Legacy ZDR is on, switch to your internal organization in the Console and reload its [Data retention](https://platform.claude.com/data-controls/retention) page. Under **Policy for new workspaces**, **Legacy ZDR** replaces **Anthropic managed** once it’s on. If it doesn’t turn on, ask your Anthropic account team.

## 3. Set up EFS in your internal organization

[Set up EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#plan-your-setup) in a new workspace in your internal organization. If the organization has no access to EFS, find your case under [Accept the terms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#accept-the-terms-steps).

If you created your internal organization in the portal, it needs its own credits or a contract before it can send requests. If you also use [US-only inference](https://platform.claude.com/docs/en/manage-claude/data-residency#workspace-level-restrictions), check that each of its workspaces has that setting before you send requests.

## Verify

Follow [Check your setup](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#check-your-setup) in the EFS setup guide.

## Related topics

<CardGroup cols={2}>
  <Card title="Set up your organization" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up">
    Terms, bucket, and workspaces, once.
  </Card>

  <Card title="Troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting">
    Refused changes, missing controls, and error codes.
  </Card>
</CardGroup>
