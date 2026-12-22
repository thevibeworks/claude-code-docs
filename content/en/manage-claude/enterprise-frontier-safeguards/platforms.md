---
title: Offer Enterprise Frontier Safeguards to your customers
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms
description: If you serve Claude to your own customers, choose how to set up Enterprise Frontier Safeguards for them.
featureMetadata:
  status: beta
  supportedModels:
    - claude-fable-5-2
    - claude-fable-5-1
    - claude-fable-5
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-haiku-4-5-20251001
    - claude-opus-4-8
    - claude-opus-4-7
    - claude-opus-4-6
    - claude-sonnet-4-6
    - claude-opus-4-5-20251101
  supportedPlatforms:
    Claude API: beta
    Amazon Bedrock (bedrock-runtime):
      availability: beta
      note: To start, follow the [setup steps for Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock).
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed):
      availability: beta
      note: To start, follow the [setup steps for this platform](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud).
---

Imagine that a customer wants [Claude’s most capable models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) in your product, but their security team asks where safety data is stored and who reviews it. [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) lets your eligible customers use [supported models](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#feature-availability), with their safety data in a bucket that you or they hold. These pages add to the EFS guide and cover what’s different for your customers’ traffic.

<Warning>
  Offering Enterprise Frontier Safeguards to your customers is in beta. It’s available under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms) and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms).
</Warning>

## When to use EFS for your customers

Use EFS for your customers when you:

* Serve Claude to customers who want models that [require 30-day data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements)
* Serve customers who want to choose who holds their safety data
* Serve customers who want your team or theirs, not Anthropic’s, to review what safety monitoring finds

To use EFS for your own team’s work, [get EFS for your internal organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization). If you accepted only the zero data retention (ZDR) terms, not the EFS terms, follow [User profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles) instead.

### Who can offer EFS

Your company needs Anthropic’s approval to offer EFS. To ask about approval, contact your Anthropic account team or, if you don’t have one, the [Anthropic sales team](https://claude.com/contact-sales). If your company isn’t approved to use EFS itself, [apply for EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/apply) first.

On Amazon Bedrock, follow [Offer Enterprise Frontier Safeguards on Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock) to apply and set up EFS.

On Claude Models on Google Cloud (Google managed), follow the [Google Cloud setup steps for platforms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud) instead of this guide’s other setup steps.

On Claude Platform, accepting the terms gives access to EFS only to organizations that [don’t process protected health information (PHI)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#phi). A Business Associate Agreement (BAA) with Anthropic doesn’t change that. With one, EFS is not currently available on Claude Models on Google Cloud (Google managed) or Amazon Bedrock.

If your company has both a Business Associate Agreement (BAA) with Anthropic and Legacy Zero Data Retention (ZDR), [use EFS in a new organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#baa). Don’t confirm that your current organization is free of PHI, either in the Verification Portal or through your account team.

## How EFS for your customers works

With EFS, a customer’s [Sealed Safety Data](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-owned-storage#what-is-stored) (encrypted copies of prompts and responses) and related metadata go to a bucket that you or the customer holds. Whoever holds the bucket reviews [Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases), which Anthropic may open when automated safety monitoring finds a potential Usage Policy violation.

EFS applies to [every request in a workspace](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview#workspace-scope) that has it on, and an optional [customer-managed key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-managed-keys) encrypts that workspace’s data. One workspace can carry many customers’ requests, so each request carries the ID of a user profile. A user profile is an API record that lets Anthropic tell one customer’s or application’s requests apart from yours and your other customers’.

<Frame>
  ![Requests go to a workspace with EFS on, safety data goes to a bucket, and the bucket holder's team reviews Safety Cases](https://platform.claude.com/docs/images/efs-for-your-customers.svg)

  Two rows show the same flow from left to right. When you hold the key and bucket, requests that each carry a user profile ID go to a workspace with Enterprise Frontier Safeguards (EFS) on, which uses your key if you have one. Sealed Safety Data and Safety Cases go to your bucket, and your team reviews the Safety Cases. When the customer holds the key and bucket, requests with that customer's user profile ID go to their linked workspace with EFS on, which uses their key if they have one. Sealed Safety Data and Safety Cases go to their bucket, and their team reviews the Safety Cases.
</Frame>

<CardGroup cols={1}>
  <Card title="Set up your organization" icon="rocket" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up">
    Accept the terms, connect your bucket, and create your workspaces. You do this once.
  </Card>
</CardGroup>

## Choose your path

Every path starts with that one-time setup, and two questions set the rest.

### Can end users send open-ended prompts and get open-ended output?

The answer affects which customers must be eligible for EFS. To answer, use the test in [Promptable and non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings#classify-an-offering). Yes means that your offering is promptable.

Not every approved company can offer EFS for a promptable offering. If your offering is promptable and you aren’t sure that your company can, ask Anthropic before you start the setup. [Who can offer EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#become-a-platform-provider) says whom to contact.

### Who holds the key and bucket?

Anthropic recommends you hold them unless a customer needs [their own bucket and key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket). The choice also sets [whom a key or bucket failure affects](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket#how-it-works) and whether a customer might [see parts of your prompts](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket#what-your-customer-can-see).

When you hold the bucket, your team reviews Safety Cases as the EFS terms describe. If your team doesn’t respond to a customer’s Safety Cases, Anthropic may suspend that customer’s access or yours.

### Which customers can get EFS

Where customers must be eligible, you [check each customer’s eligibility](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-eligibility) on your own systems and mark their user profile as eligible. Anthropic then approves or declines it. The [customer eligibility rules](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules) cover the special cases.

If Anthropic told you that your customers apply directly, you don’t check or mark them. Each customer holds their own bucket and key. For the steps, see [Onboard a customer who applies to Anthropic](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#customers-who-apply).

Customers who aren’t eligible don’t get EFS through you. Their requests go through a [separate workspace](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-without-efs) with EFS off. If your customers serve Claude to customers of their own, those customers can’t get EFS through you.

### Your path

| Your answers | Your path |
| ----- | ----- |
| Yes, and you hold the key and bucket | Each customer must be eligible.<br />[Onboard a customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard). |
| No, and you hold the key and bucket | On Claude Platform, there’s no eligibility check.<br />Use [one user profile for your whole application](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application).<br />On a cloud platform, including Claude Platform on AWS, ask your account team first. |
| Either, and the customer holds them | That customer must be eligible.<br />[Onboard the customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard) up to Anthropic’s approval, then [set up the customer’s bucket and key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up). |

## More on EFS for your customers

<CardGroup cols={2}>
  <Card title="Set up your organization" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up">
    Terms, bucket, and workspaces, once.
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

## Related topics

<CardGroup cols={2}>
  <Card title="Onboard a customer" icon="check" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard">
    Get a customer’s user profile approved.
  </Card>

  <Card title="Customer eligibility rules" icon="list" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules">
    Approved criteria, marks, and customers without EFS.
  </Card>

  <Card title="Use one user profile for your whole application" icon="fingerprint" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application">
    For a path with no eligibility check.
  </Card>

  <Card title="Manage customers" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers">
    Approvals, Safety Cases, and failures.
  </Card>

  <Card title="End EFS for a customer" icon="lock" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard">
    Move traffic, remove the mark, or delete the user profile.
  </Card>

  <Card title="Use a customer’s own bucket and key" icon="database" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket">
    When it fits, and what your customer can see.
  </Card>
</CardGroup>

## Availability

Enterprise Frontier Safeguards for customer traffic is in beta on select models.

The main setup steps in this guide are for Claude Platform. On Amazon Bedrock, follow [Offer Enterprise Frontier Safeguards on Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock). On Claude Models on Google Cloud (Anthropic managed) and Claude Platform on AWS, follow [Setup on other platforms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#other-surfaces). On Claude Models on Google Cloud (Google managed), follow the [Google Cloud setup steps for platforms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud). On any other platform where you can offer EFS, contact your cloud provider’s account team.

### API support

#### Claude API, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Opus 4.8](https://platform.claude.com/docs/en/models/opus-4-8/overview), [Claude Opus 4.7](https://platform.claude.com/docs/en/models/opus-4-7/overview), [Claude Opus 4.6](https://platform.claude.com/docs/en/models/opus-4-6/overview), [Claude Opus 4.5](https://platform.claude.com/docs/en/models/opus-4-5/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), [Claude Sonnet 5](https://platform.claude.com/docs/en/models/sonnet-5/overview), [Claude Sonnet 4.6](https://platform.claude.com/docs/en/models/sonnet-4-6/overview), [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview), [Claude Haiku 4.5](https://platform.claude.com/docs/en/models/haiku-4-5/overview) |

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5 |

1. To start, follow the [setup steps for Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock).

#### [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | [All models](https://platform.claude.com/docs/en/models/overview) |

#### [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5 |

1. To start, follow the [setup steps for this platform](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud).
