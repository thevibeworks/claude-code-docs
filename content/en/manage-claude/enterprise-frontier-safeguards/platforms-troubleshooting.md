---
title: Troubleshoot Enterprise Frontier Safeguards for your customers
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting
description: Fix refused changes, missing controls, unapproved user profiles, and errors with a customer's bucket or key.
---

These fixes apply when you [offer Enterprise Frontier Safeguards (EFS) to your customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms). First, make sure that you use the latest version of the [client SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) or the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart). The eligibility list and marking samples need it.

## Anthropic refuses a change to a workspace

| What Anthropic refused | Fix |
| ----- | ----- |
| Turning on EFS or turning off [Anthropic Human Review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review) while the Compliance API is off | [Turn on the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api). |
| Turning on EFS or turning off Human Review on the Default Workspace | Use a workspace other than the Default Workspace. |
| Attaching a bucket or key while Human Review is still on | With the Admin API, attach the bucket and turn off Human Review in one request that [sets both storage fields](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-attach-transcripts). |

## You can’t download the eligibility list or mark a customer

If your customers [apply to Anthropic directly](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-who-apply), you don’t get the list or mark customers. The 404 error on the newest list version and the 403 error on a mark are expected and need no fix.

| What you see | Fix |
| ----- | ----- |
| A 404 error on the request for the newest list version, or an empty `data` list | Check that the credential isn’t from your [internal organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization) and that your organization is approved to offer EFS and has [accepted the EFS terms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#sign-the-terms). The download needs both.<br />If the error remains or the list is empty, ask your Anthropic account team. |
| A 403 error on a request that marks a customer | Ask your account team. |
| You can’t use the API | Ask your account team for the list and each new version.<br />They send each as a CSV file with that version’s ID. |
| A 400, 429, or 503 error on either request, or a 404 error when you download the list’s file | Follow [Download the list with the API](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-with-the-api) or [Mark each eligible end customer](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer). |

## A control is missing in the Claude Console

| Missing control | Fix |
| ----- | ----- |
| **Add user profile** | [Create the user profile with the API](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#create-a-profile-for-each-end-customer). |
| **Configure** on the **Programs** page | [Check your access to EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#anthropic-setup). |
| **EFS eligible** | Check that you have the Organization Admin role and that your organization [accepted the EFS terms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#sign-the-terms).<br />If both are true, ask your account team. |
| **Encryption keys** | Check that you have the Organization Admin role and that **Organization** is selected on the **Data retention** page.<br />If the control is still missing a day after you got [access to EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#anthropic-setup), ask your account team or [contact support](https://support.claude.com/en/articles/9015913-how-to-get-support). |
| **Eligibility list version** | The Console can’t record a list match.<br />For a customer you found on the list, [mark the customer with the API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible). |
| The version you matched against, under **Eligibility list version** | First, match the customer against the [newest eligibility list](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#check-for-new-versions). |
| A download for the eligibility list | The Console has none.<br />[Download the list with the API](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-with-the-api). |
| **Use this workspace exclusively for one of your customers** | Create the customer’s user profile first, because the checkbox needs at least one.<br />If it’s still missing, ask your account team. |

## A customer has no status

The customer’s [EFS status](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events#programs-field), `programs.efs` (csharp, go: `Programs.Efs`), is `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`) if your organization isn’t set up for programs or the customer isn’t marked as eligible. A `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`) value doesn’t say whether Anthropic declined the user profile. For a marked user profile, a decline normally reads `rejected`.

A customer who [applies to Anthropic directly](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-who-apply) has no mark, so only the first of the following steps applies. Until Anthropic approves them, their status can be empty. If the status is still empty after that step, ask the customer where their application stands.

If you expected a status, these steps find the cause:

<Steps>
  <Step title="Read the status again">
    Retrieve the individual user profile without any beta whose name starts with `user-profiles-`, because some of those betas leave out `programs` (csharp, go: `Programs`).
  </Step>

  <Step title="Look for the mark">
    Retrieve it again with the `platform-efs-attestation-2026-11-05` beta and read `policy_attestations` (java, php: `policyAttestations`; csharp, go: `PolicyAttestations`). Without that beta, `policy_attestations` (java, php: `policyAttestations`; csharp, go: `PolicyAttestations`) might be empty, so the response can’t confirm a mark. A mark made in the Console might have the type `unspecified`, and it still counts.
  </Step>

  <Step title="Mark the customer if needed">
    If the customer has no mark and you found them eligible, follow [Create and mark the user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible). Don’t mark a [user profile for your whole application](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application).
  </Step>

  <Step title="Ask your account team">
    If `programs.efs` (csharp, go: `Programs.Efs`) is still `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`) for a marked customer, ask your account team.
  </Step>
</Steps>

## A customer’s feature stays `inactive`

A [feature that a customer’s approval covers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events#programs-field), such as `storage`, can stay `inactive`. Check whether you marked the customer while you had only the zero data retention (ZDR) terms. That mark leaves `storage` set to `inactive`, and the status can stay `pending`.

To move that customer to EFS, follow these steps:

1. Finish [setting up your organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up), including the EFS terms.
2. Have your account team confirm that you can mark this customer for EFS. Wait for the answer, because the next steps end the customer’s ZDR.
3. Move the customer’s ZDR requests to [30-day retention](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic) or pause them.
4. [Remove the mark](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#remove-a-mark).
5. [Mark the customer again](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible).
6. [Check their status](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-status). Wait for Anthropic to approve the user profile before you move their requests to a workspace with EFS on.

For any other cause, ask your account team. If you don’t have one, contact the [Anthropic sales team](https://claude.com/contact-sales).

## A bucket’s activation is refused after you deleted the customer’s user profile

Delete the bucket’s registration, then [register the customer’s bucket again](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#connect-the-bucket) with their current user profile and a new bucket name. Give your customer the new file and commands from **Finish setup**.

## You can’t respond to a Safety Case or read a message

| What you see | Fix |
| ----- | ----- |
| A 403 error when you respond to a [Safety Case](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases) | If your customer reviews that Safety Case from their own bucket, leave the response to them. |
| A 404 error when you [read a message](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message) | If you hold the bucket, look for the [message’s Transcript](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#transcript) there.<br />If your customer holds it, they review it. |

Retrying doesn’t fix the 404 error in two cases:

* An access token can’t read a message in the organization that carries your customers’ traffic.
* No key or access token can read a message from a workspace that is or was linked to a user profile.

## Registering a webhook endpoint returns a 403 or 404 error

Check the [organization webhook errors](https://platform.claude.com/docs/en/manage-claude/organization-webhooks#errors). If that section doesn’t explain the error, ask your Anthropic account team.

## Errors

### `storage_not_approved` and other approval errors

In a workspace with EFS on, Anthropic can refuse a request with a 400 error. Its `error.details.error_code` is one of these:

* `storage_not_approved`
* `human_review_exemption_not_approved`
* `access_transparency_not_approved`

Check for these causes. Two of them involve the `storage` and `human_review_exemption` features.

| Cause | Fix |
| ----- | ----- |
| No approved user profile ID | Check that the request carries an [approved user profile ID](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-status). |
| Your own request | Don’t send your own requests through that workspace. |
| An inactive feature | If either feature is still `inactive` after a few minutes, follow the [fix for an inactive feature](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting#feature-stays-inactive). |
| Continued refusals | If refusals continue a few minutes after both features are `active`, ask your account team. |

Don’t use this error to find unapproved user profiles, because some of their requests might not be refused. EFS still applies to those, and the workspace’s bucket holds their safety data.

The workspace without EFS can return `access_transparency_not_approved` too. For those requests, follow [Customers without EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-without-efs).

### `storage_not_ready`

If Messages API requests return this 503 error after a workspace gets a bucket, try again in a minute. Before you send real traffic, [verify the setup](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#test-your-setup).

### `grant_required`

You can get this error when you register a customer’s bucket with their user profile ID. Contact your Anthropic account team. Don’t retry without the user profile ID.

### `key_profile_mismatch`

You can get this error when you attach a customer’s key. If the external key’s `user_profile_id` (java: `userProfileId`; php: `userProfileID`; csharp, go: `UserProfileID`) is wrong or missing and no workspace uses the key, you can [delete the external key](https://platform.claude.com/docs/en/api/organization/external_keys/delete) and [add the customer’s key again](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#add-the-key).

## More on EFS for your customers

<CardGroup cols={2}>
  <Card title="Offer EFS to your customers" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms">
    How it works, and which path fits.
  </Card>

  <Card title="Set up your organization" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up">
    Terms, bucket, and workspaces, once.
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
