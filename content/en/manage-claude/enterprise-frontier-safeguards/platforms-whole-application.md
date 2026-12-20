---
title: Use one user profile for your whole application
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application
description: Get one user profile approved for your whole application, when your path needs no eligibility check, and send its ID on every request.
---

If you answer No to the [question about your end users](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#who-must-be-eligible) and you hold the key and bucket, one user profile covers your whole application for [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms). You skip the eligibility check and the [eligibility mark](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible). Use the user profile only with that key and bucket.

This path is for Claude Platform. On a [cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms), including Claude Platform on AWS, ask your account team before you create any user profiles. [EFS availability](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability) says where to start on your platform.

## 1. Get the user profile approved

First, [set up your organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up). You need one approved user profile. Keep using one that’s already approved, even if setup creates another.

The Claude Console might ask about your end users when you [create the workspace with EFS on](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#set-up-key-and-bucket) or turn on EFS for it. If you have no approved user profile, the next step depends on that question:

* **It asked:** Answering **No** with EFS selected creates or selects the user profile, which is [marked as non-promptable](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings). Copy the ID that the Console shows, and [wait for Anthropic’s approval](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-status).
* **It didn’t ask, or you used the Admin API:** [Create the user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#send-the-create-request) and ask your Anthropic account team for EFS approval.

## 2. Send the user profile ID on every request

Send the ID in the `anthropic-user-profile-id` header, through the workspace with EFS on. [Add the user profile ID to every request](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#name-the-customer) has the API details.

The user profile doesn’t tell your customers apart, so log the ID that you use for the customer with each message ID.

## Verify

After the approval and before real traffic, [send test requests](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#test-your-setup) and check that new objects appear in your bucket.

## Reference

<CardGroup cols={2}>
  <Card title="Workspace and platform rules" icon="sitemap" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules">
    Credentials, Access Transparency, and other platforms.
  </Card>

  <Card title="Status fields and events" icon="book" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-status-fields-and-events">
    Status values, features, and the change event.
  </Card>
</CardGroup>
