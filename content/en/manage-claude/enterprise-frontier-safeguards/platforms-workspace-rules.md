---
title: Workspace and platform rules for offering Enterprise Frontier Safeguards
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules
description: Look up credentials, workspace choice, Access Transparency, existing workspaces, and other platforms when you offer Enterprise Frontier Safeguards.
---

This page lists the credential, workspace, and platform rules for offering [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms) to your customers.

## Credentials for onboarding calls

Onboarding calls are the user profile and eligibility list calls that [onboard a customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard). They work with a credential for any workspace in the organization that carries your customers’ traffic.

Use one of these credentials:

* **On your own machine:** [CLI sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication)
* **For a workload:** A [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#set-up-federation) token with the `workspace:developer` scope

## The workspace for a request

A Messages API request goes through the workspace that its credential acts on. A request through the wrong workspace can succeed without EFS. Choose that workspace by the kind of credential:

* **CLI sign-in:** [Sign in under a CLI profile for that workspace](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication#switch-between-workspaces), activate it with `ant profile activate <profile>`, and confirm with `ant auth status`.
* **Federation token:** If your federation rule covers more than one workspace, set `workspace_id` in the [federation token exchange](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload).
* **A credential for more than one workspace:** Choose the workspace with the `anthropic-workspace-id` header.
* **A Developer API key for one workspace:** The [key’s scope](https://platform.claude.com/docs/en/manage-claude/api-keys#scope) sets the workspace.

## When and where Access Transparency turns on

Access Transparency is a Compliance API record of access to your data by Anthropic personnel, for [everything that Access Transparency covers](https://platform.claude.com/docs/en/manage-claude/access-transparency#what-access-transparency-covers). Where they differ, the rules in this section replace those on the [Access Transparency](https://platform.claude.com/docs/en/manage-claude/access-transparency) page and in the EFS guide’s [Check Access Transparency](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#check-access-transparency) section.

These rules apply on Claude Platform, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed). After [Anthropic’s setup](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#anthropic-setup), Access Transparency turns on permanently for one workspace at a time in the organization that carries your customers’ traffic:

| Topic | Rule |
| ----- | ----- |
| What turns it on | Turning on EFS or turning off [Anthropic Human Review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review) for a workspace, new or existing. Registering a bucket turns nothing on. |
| Where it’s on | That workspace only. Your other workspaces get no records unless Access Transparency is already on for your whole organization. |
| When it starts recording | Up to 2 hours after it turns on, in new workspaces too. Access in those hours might get no record. |
| A new workspace | A workspace you create with EFS on has Access Transparency on before its first request, but recording can still start up to 2 hours later. |
| A workspace that already carries traffic | Requests sent soon after Access Transparency turns on can stay uncovered for as long as they’re kept. Moving that traffic to a new workspace avoids this lasting gap. |

## Existing workspaces and Legacy ZDR

If the workspace is linked to one customer, follow the [rules for linked workspaces](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files#existing-linked-workspace). If it’s on [Legacy zero data retention (Legacy ZDR)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#glossary), you can’t turn on EFS for it, so [create a new workspace](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#set-up-key-and-bucket).

Otherwise, these steps turn on EFS in any existing workspace except the Default Workspace:

<Steps>
  <Step title="Check what changes">
    Read [what turning on EFS changes](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#set-up-key-and-bucket). If the workspace carries traffic, also read [when Access Transparency turns on](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#when-it-turns-on).
  </Step>

  <Step title="Get the user profiles approved">
    If the workspace carries traffic, get its customers’ user profiles approved and [send their IDs](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#name-the-customer). Move any other traffic out. Once EFS is on, Anthropic can refuse requests without an approved ID.
  </Step>

  <Step title="Turn on EFS">
    On the workspace’s **Data retention** page in the Claude Console, select **Enterprise Frontier Safeguards**, your bucket for [both storage settings](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-owned-storage#the-two-storage-settings), and your key if you use one. Then, save. If the page asks about your end users, answer as in [Create the workspace](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up?method=console#console-workspace).

    With the Admin API, turn on EFS in one request that [attaches the bucket and turns off Human Review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-attach). In that request, [name the same bucket in both storage fields](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-attach-transcripts), `safeguards_storage` (java, php: `safeguardsStorage`; csharp, go: `SafeguardsStorage`) and `transcripts_storage` (java, php: `transcriptsStorage`; csharp, go: `TranscriptsStorage`).
  </Step>
</Steps>

## Traffic that includes PHI

To [keep protected health information (PHI) out of EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#phi), use two organizations for your customers’ traffic:

* **Current organization:** Continues to carry traffic with PHI and doesn’t get EFS.
* **Second organization:** Carries traffic without PHI. It’s set to **Customer use** and is separate from your internal organization.

If the Verification Portal offers an organization for customer use, create or link the second organization there. Otherwise, ask your Anthropic account team. After you accept the terms, set up EFS and onboard customers in the second organization.

## Setup on other platforms

On Claude Models on Google Cloud (Anthropic managed) and Claude Platform on AWS, an [approved company](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#become-a-platform-provider) doesn’t need to request access to EFS. These steps start the setup:

<Steps>
  <Step title="Accept the terms">
    As an admin, go to the Console’s [Grants or Programs](https://platform.claude.com/settings/grants) page and click **Open Verification Portal**. Then, follow [Accept the terms on Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-claude-models-on-google-cloud-anthropic-managed#accept-the-terms) or [Accept the terms on Claude Platform on AWS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-claude-platform-on-aws#accept-the-terms).
  </Step>

  <Step title="Wait for your account team">
    Contact your Anthropic account team for the next setup steps. Don’t start them until the team confirms [Anthropic’s setup](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#anthropic-setup).
  </Step>
</Steps>

Four more things differ on these platforms:

* To use EFS for your own team’s work in an [internal organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization), contact your account team instead of using the portal.
* To use [one user profile for your whole application](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application), ask your account team before you create any user profiles.
* To set up a customer’s [own bucket and key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket), ask your account team for the steps before the customer creates anything.
* To get the [eligibility list](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-eligibility), download it with the API from a Claude Platform organization that’s approved to offer EFS and has accepted the EFS terms. Your account team can also send the file.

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
  <Card title="Status fields and events" icon="book" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events">
    Status values, features, and the change event.
  </Card>

  <Card title="Bucket lookup and setup files" icon="file" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files">
    Find buckets, reuse a linked workspace, and review the files.
  </Card>
</CardGroup>
