---
title: End Enterprise Frontier Safeguards for a customer
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard
description: Move a customer's traffic, end Enterprise Frontier Safeguards for them, or delete their user profile.
---

To end [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms) for a customer, move their traffic off EFS. Then, unless you’ll serve them with zero data retention (ZDR), remove the [eligibility mark](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible) from their [user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#how-it-works). Deleting the user profile also removes the mark.

## Move a customer’s traffic off EFS

The [workspace without EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#workspace-without-efs) doesn’t use a customer’s own bucket or key. It applies its own storage, retention, and [Anthropic Human Review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review) settings. For a customer with a [customer-held bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#choose-who-holds-keys-and-buckets), that bucket and any key stay attached to their [linked workspace](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#link-a-workspace).

These steps move a customer’s traffic:

<Steps>
  <Step title="Check for refusals">
    Check [how to serve customers without EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-without-efs). The workspace without EFS can also refuse their requests once their approval ends.
  </Step>

  <Step title="Ask the customer">
    If the customer holds their own bucket, ask them before you move their traffic.
  </Step>

  <Step title="Move the requests">
    Send their requests through the workspace without EFS, and keep sending their user profile ID. For a customer moving to ZDR, use the [workspace for ZDR traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic) unless the [rules for stopping ZDR](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-with-zdr) apply.
  </Step>
</Steps>

## Remove the mark and keep the user profile

The same mark covers ZDR. If you’ll serve the customer with ZDR, keep the mark and only [move their traffic off EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard#move-off-efs).

For any other customer, these steps end EFS:

<Steps>
  <Step title="Move the traffic">
    Follow [Move a customer’s traffic off EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard#move-off-efs).
  </Step>

  <Step title="Remove the mark">
    Turn off **EFS eligible** on their user profile in the Claude Console, or [remove the mark with the API](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#remove-a-mark). That section is written for ZDR, but the EFS request is the same.
  </Step>

  <Step title="Check the status">
    Retrieve their user profile. `programs.efs` (csharp, go: `Programs.Efs`) usually becomes `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`) within seconds. If it still has a value after 10 minutes, some features might still be in effect, so contact your Anthropic account team.

    If Anthropic approved [the customer’s own application](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-who-apply) too, `programs.efs` (csharp, go: `Programs.Efs`) can keep or regain its value, because removing your mark doesn’t end that approval. In that case, moving the traffic is what ends EFS through you.
  </Step>
</Steps>

## Delete a customer’s user profile

The API refuses to [delete a user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#delete-a-profile) until you archive every [workspace linked to the user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#link-a-workspace).

If you still serve the customer, their user profile shouldn’t change. If you need to replace it, stay within the [limit on changes](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible). Deleting removes the mark, so first move a customer who keeps ZDR to a new, approved user profile.

<Warning>
  Archiving can’t be undone. It stops requests, though not always at once. It doesn’t delete the workspace’s files or message batch results, and afterward you can’t download or delete them.
</Warning>

These steps delete a user profile that has a linked workspace:

<Steps>
  <Step title="Stop requests and close Safety Cases">
    Stop every request that carries the user profile ID. Then, have the customer [respond to open Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#respond-to-a-case) and wait until they close. After the bucket is detached, Anthropic might not read a response.
  </Step>

  <Step title="Save or delete files">
    Download the files and results that you need, and delete those that you must erase.
  </Step>

  <Step title="Archive the workspaces">
    [Archive each linked workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#archive-a-workspace), following the [steps for an attached user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#if-the-user-profile-is-attached-to-a-workspace). Archiving detaches the workspace’s bucket.
  </Step>

  <Step title="Wait for the bucket">
    If a bucket was attached, wait 3 hours. The API refuses the delete until then.
  </Step>

  <Step title="Delete the user profile">
    Send the delete request.
  </Step>
</Steps>

Have the customer keep the bucket, any key, and Anthropic’s access to both, as [Change or stop using your bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage-manage?cloud=claude#change-or-stop-using-your-bucket) describes. Before they remove that access, talk to your Anthropic account team.

## Related topics

<CardGroup cols={3}>
  <Card title="Customer eligibility rules" icon="list" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules">
    Approved criteria, marks, and customers without EFS.
  </Card>

  <Card title="Manage customers" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers">
    Approvals, Safety Cases, and failures.
  </Card>

  <Card title="Troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-troubleshooting">
    Refused changes, missing controls, and error codes.
  </Card>
</CardGroup>
