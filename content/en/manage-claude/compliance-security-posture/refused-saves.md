---
title: Refused saves on the Security posture page
url: https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves
description: Learn why the Security posture page refuses to save an attestation and what to do first for each message.
---

You see a message about an attestation’s comment on the Security posture page in claude.ai. The sections that follow list each message and say why the page refuses the save and what to do first.

## Find your message

These messages look alike. What claude.ai displays can differ in wording or in language from the quotations in the table and after it. You can tell the messages apart by what they say and by when they appear.

| The message says | When you see it | What to do first |
| ----- | ----- | ----- |
| “This control’s attestation has a comment that this page no longer shows for your organization” (see [If your organization cannot see the comment](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves#if-your-organization-cannot-see-the-comment)) | Only after you click **Attest** in the dialog box. Nothing appears on the attestation before that. | Contact your Anthropic account team. Do not try the save again or ask another member to. Do not clear the attestation first. |
| “This attestation may have a comment that couldn’t be loaded.” (see [If a comment could not be loaded](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves#if-a-comment-could-not-be-loaded)) | On the attestation and in the dialog box, where you cannot click **Attest**. | Reload the page and try again. Do not clear the attestation. |

While you wait for an answer, the attestation’s end date still arrives (see [After a refused save](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves#after-a-refused-save)). If the end date arrives, the attestation ends, and Anthropic keeps storing the attestation and its comment.

For an accepted risk on an automatic control or an information-only control, these messages use other words. They say “accepted risk” in place of “attestation” and “reason” in place of “comment.”

The page can also refuse a save for other causes and with other messages. These sections do not cover them.

For attestations, comments, and end dates, see [Security posture in the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview).

## After a refused save

The page refuses these saves on purpose because saving might delete a comment that is hidden from you. The refusal is the same whether you select another value or renew with the same value.

The following holds for each of these messages:

* A refused save leaves the attestation as it was.
* The [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) records no activity for the refused save.
* If the attestation has an end date, a refused renewal does not move that date, so the attestation ends when that date arrives. See [What ends an attestation](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview#what-ends-an-attestation).
* The arrival of the end date does not end a refusal.

## If your organization cannot see the comment

Contact your Anthropic account team. The message itself asks you to do this before you clear the attestation.

Some organizations cannot save a comment with an attestation because of data-handling settings such as customer-managed encryption keys (CMEK) or zero data retention (ZDR). A comment saved before those settings applied stays stored with its attestation. See [What Anthropic stores when someone attests](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview#what-anthropic-stores-when-someone-attests).

Do not try the save again, and do not ask another member to try it:

* The page can refuse the save again. A reload does not end the refusal, and the refusal can apply to every member who can attest, an Owner included.
* In some cases, the page does not refuse the save. Then, saving the attestation again can delete the comment without showing it first.

Nobody in your organization can read the comment on the page, in the report that you download from it, or through the Compliance API.

<Warning>
  Clearing deletes the hidden comment and ends an attestation that is still in effect. The deletion cannot be undone.
</Warning>

Clearing the attestation ends the refusal at those costs. See [Before you clear an attestation](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves#before-you-clear-an-attestation).

## If a comment could not be loaded

Reload the page and try again.

<Warning>
  Do not clear the attestation. Clearing might not end the message, which can then still be on every attestation. It also deletes any comment on the attestation, and the deletion cannot be undone.
</Warning>

The message appears on every attestation with or without a comment, and it does not depend on your role. An Owner might get the message too.

The message has more than one cause:

* The page could not load the comments for you. A reload can end the message. Another member might load the page without it.
* The page cannot load one stored comment. The page loads all of your organization’s comments together, so every member then gets the message. A reload might not end it. The page does not indicate which comment that is.

If the message stays after a reload, the warning still holds. Contact your Anthropic account team. To help tell the causes apart, ask another member who can attest whether that member gets the message too.

For the other costs of clearing, see [Before you clear an attestation](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves#before-you-clear-an-attestation).

## Before you clear an attestation

<Warning>
  Clearing an attestation deletes its comment, including a comment that you cannot see. This cannot be undone.
</Warning>

Clearing also ends an attestation that is still in effect. Afterward, the page does not always offer a way to attest on the control again.

A member who can attest on the page can clear an attestation. For the roles, see the table in [Roles for the Security posture page](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/roles#how-it-works).

In the control’s details, **Clear attestation** is in the actions menu at the end of the attestation’s line. Some attestations have a button with a trash icon in place of the menu. An attestation that has ended on an automatic control or an information-only control is one of them.

The page asks you to confirm. Except in the case after this list, the confirmation depends on the message that you got:

* If your organization cannot see the comment, the confirmation does not mention the comment.
* If a comment could not be loaded, the confirmation adds “Clearing also deletes any comment that couldn’t be loaded.” For an accepted risk on an automatic control or an information-only control, it says “reason.”

One case is different. The attestation has the value Accepted risk or Failed and is on an automatic control. A note on the attestation says that the attestation is not in effect because the control’s check passes. In this case, the confirmation does not depend on the message that you got. It says that any comment saved with the attestation will be deleted and that clearing cannot be undone. It does not add the sentence about a comment that could not be loaded. For an accepted risk, it says “reason” in place of “comment.”

The Activity Feed records the clear. The activity does not indicate that the clear deleted a comment.
