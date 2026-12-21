---
title: Safety Cases API troubleshooting
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting
description: Fix Safety Cases API requests that fail, and investigate flagged messages that you can't read.
---

Find your symptom by what the [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api) returned. A message read is a request to [read a flagged message](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message). For an error that isn’t listed here, see [Handle Compliance API errors](https://platform.claude.com/docs/en/manage-claude/compliance-errors).

## Every request returns a 400 error

Check both of these:

* The Compliance API is on. To turn it on, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api).
* Each request sends the [`anthropic-version`](https://platform.claude.com/docs/en/api/versioning) header.

## You can’t list Safety Cases

If the request returns a 401, 403, or 404 error, check your setup against each step in [Get access](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access).

## A request returns a 429 or 503 error

Retry the request later. <Where cloud="aws gcp" label="Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed)">Keep message reads within their [rate limit](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-limits).</Where>

## A message read returns a 400 error

Find `error.details.error_code` in the following list, fix the cause, and try again:

* **`cmek_key_disabled`:** Your customer-managed key refused the read. See [`cmek_key_disabled`](https://platform.claude.com/docs/en/manage-claude/cmek-troubleshooting#cmek-key-disabled).
* **`storage_bucket_unreadable`:** Your bucket refused the read. See [If your bucket stops working](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage-manage#if-your-bucket-stops-working).
* **`customer_storage_refusal_unattributed`:** Your customer-managed key or your bucket refused the read. Anthropic can’t tell which, so check both.

If the error continues, [contact your Anthropic account team](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#get-help).

## A message read returns a 401 error

Your credential is invalid, expired, or revoked, so get a new one.

<Where cloud="claude" label="Claude Platform">

That credential is an [access token for flagged messages](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message). Unset `ANTHROPIC_AUTH_TOKEN` if it holds an old token.

</Where>

## A message read returns a 403 error

<Where cloud="aws gcp" label="Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed)">

Check your setup against each step in [Get access](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access).

</Where>

<Where cloud="claude" label="Claude Platform">

Send an [access token for flagged messages](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message). It needs the `flagged_messages:read` scope, and its user or service account needs the admin role. Unset `ANTHROPIC_API_KEY` and `ANTHROPIC_AUTH_TOKEN` if they hold other credentials.

If your organization has an [IP allowlist](https://platform.claude.com/docs/en/manage-claude/ip-allowlist), send the request from an address on it.

</Where>

## Every message read returns a 404 error

<Where cloud="claude" label="Claude Platform">

Send an [access token for flagged messages](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message). A Developer API key returns this error. Unset `ANTHROPIC_API_KEY` and `ANTHROPIC_AUTH_TOKEN` if they hold other credentials.

</Where>

Check your requests against the [limits on message reads](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-limits), and try again later. If the errors continue, [contact your Anthropic account team](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#get-help) about these possible causes:

* Anthropic hasn’t turned on message reads for your organization.
* Your organization no longer has Anthropic’s approval to [turn off Anthropic Human Review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review).

## Some message reads return a 404 error

Check the request against the [limits on message reads](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-limits). Then, try again later, because the error can be temporary. If you still can’t read the message, [investigate it another way](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting#unreadable-message).

The possible causes of a lasting error include these:

<Where cloud="claude" label="Claude Platform">

* The message has expired or is no longer flagged.
* None of your Safety Cases lists the message.
* You sent the message with a [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles), and your credential can’t read such messages.
* The `anthropic-user-profile-id` header doesn’t match the message.

</Where>

<Where cloud="aws gcp" label="Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed)">

* The message has expired or is no longer flagged.
* None of your Safety Cases lists the message.
* You sent the message with a [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles).
* You sent the message before the workspace started using its [safety data bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#glossary).
* You sent the message before message reads became available on your platform.
* The message has no stored copy. A read of such a message can return either this error or [no content](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting#read-no-content).

</Where>

## A message read keeps returning a 503 error

If the workspace has a customer-managed key, check that key (see [Troubleshoot CMEK](https://platform.claude.com/docs/en/manage-claude/cmek-troubleshooting)). If you still can’t read the message, [investigate it another way](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting#unreadable-message).

<Where cloud="aws" label="Claude Platform on AWS">

A message that you sent before the workspace started using its [safety data bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#glossary) can keep returning this error.

</Where>

## A message read returns no content

Investigate the message with your own logs (see [Log message IDs](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#log-message-ids)).

When Anthropic can’t return a message’s text, `details.content` is `null`, and `details.model` can be `null` too. `details.content_unavailable_reason.type` says why:

* **`not_captured`:** No copy was stored.
* **`stored_copy_unavailable`:** Anthropic can’t return the stored copy.

## You still can’t read a message

If the workspace has a [Case bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#glossary), look for the message’s [Transcript](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#transcript) in that bucket. The [Safety Case file](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#safety-case-file) gives the Transcript’s location in `transcripts[].object_key`.

If there’s no Transcript, use your own logs. Either way, [respond to the Safety Case](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#respond-to-a-case) within its 7 days.
