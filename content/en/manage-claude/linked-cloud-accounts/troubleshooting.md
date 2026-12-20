---
title: Linked cloud accounts troubleshooting
url: https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/troubleshooting
description: Fix an AWS account, Google Cloud project, or Azure subscription that won't verify or link in the Verification Portal.
---

Find what you see in the Verification Portal, or in your cloud, when you [link a cloud account](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup).

## The portal says “Couldn’t verify access” while you link

Wait a minute, and then click **Try again**. Your cloud can take that long to apply the setup.

If verification still fails, work through the likely causes that the portal lists under the message. To see the setup again, click **Back to instructions**. If none of the portal’s causes fits, check these:

* **AWS:** Ask your AWS admins whether a resource control policy stops principals outside your AWS organization from assuming roles.
* **Microsoft Azure:** If someone gave Anthropic’s app the Reader role in another way, such as in the Azure portal, delete that role assignment. Then, have a subscription owner run the second of the Verification Portal’s two commands again.

## The status isn’t Linked

Open the account from the **Linked accounts** page, and go by its status:

| Status | What to do |
| ----- | ----- |
| **Waiting for verification** | Click **Continue verification**. The account isn’t linked yet. |
| **Verification failed** | Click **Retry verification**. The account isn’t linked yet. |
| **In progress** | Wait. The account is linked, and Anthropic is still sharing your existing user profiles with it. |
| **Taking longer than expected** | The account is linked, but sharing your existing user profiles with it has stalled. If the status stays, contact your account team or [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). |

Until verification succeeds, the attempt is saved only in your browser, so other admins see the account as not linked.

## A Google Cloud command says “do not belong to a permitted customer”

Ask your Google Cloud organization admins to let this project grant a role to Anthropic’s verifier service account, which the command names. Then, run the command again. If your policy can allow only whole organizations, ask your Anthropic account team for the ID to allow.

A domain-restricted sharing policy allows IAM grants only to your organization’s members, and a change to it can take up to 15 minutes to apply. The error can also say “not in permitted organization”.

## The portal says “This account is already linked somewhere else”

Check whether another of your organizations holds the link. To move the account, contact your account team or [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). An account can be linked in only one place at a time, so trying again doesn’t help.

## The portal verifies an Azure subscription but doesn’t link it

Leave the setup in Azure as it is, because access was verified. If your own customers use Claude through your product, don’t link again. Contact your account team, and see [If you use Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#microsoft-foundry) for what to send them. Otherwise, go by the message:

| Message | What to do |
| ----- | ----- |
| “No Claude usage found in Microsoft Foundry for this subscription” | Check that you use Claude in this subscription. If no Claude model is deployed there, deploy one and link again. Otherwise, contact your account team. |
| “Claude usage in this subscription is already linked somewhere else” | Link the subscription once more. If you get the same message, contact your account team. |
| “This subscription couldn’t be linked” | Contact your account team, and give them the subscription ID. |

## The portal says “Account limit reached”

Contact your account team or [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support) to link more accounts. Your organization already has the most accounts that it can link on the cloud that you selected.

## The portal says “Admin access needed”

Check that you’re signed in to the organization that you want to link from. If you aren’t, [open the portal in the right organization](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup#open-the-portal). If you are, and you have a [role that can link accounts](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup#before-you-begin), click **Try again**. Otherwise, ask someone who has that role to link the account.

## The portal says “You have view-only access here”

Ask an admin of all the organizations that are linked to yours in the portal to link the account, or contact [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). The page has no **Link account** button for you. Don’t switch to another organization to get the button, because you can’t move the link afterward.

## Refresh says “Couldn’t verify access”

When you [refresh a linked account](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts#refresh-a-linked-account) and get this message, grant the access again:

1. On the **Linked accounts** page, click **Link account** and enter the same account. For a Google Cloud project, enter the project ID, not the number that the page lists.
2. Run the setup that the portal shows, click **I’ve granted access**, and then click **Verify**.

The access might have been removed, set up in a way that the portal no longer accepts, or never set up. The account stays linked in the meantime. If the portal says “Account limit reached” when you click **Next**, contact [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support) and say that the account is already linked.

## Refresh doesn’t link a Claude Platform organization

Go by the message:

| Message | What to do |
| ----- | ----- |
| “No Claude Platform organization was found for this account” | If you created the organization recently, click **Refresh** again in a few minutes. |
| “The Claude Platform organization on this account is already managed under another Verification Portal profile” | Sign in as an admin of that organization, or contact [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). |

## Get more help

Contact your Anthropic account team or [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). Include your organization’s name, the account’s ID, and the exact message that you got.

## More on linked cloud accounts

<CardGroup cols={2}>
  <Card title="Linked cloud accounts" icon="link" href="https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts">
    Decide whether to link, and turn on program access
  </Card>

  <Card title="Link a cloud account" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup">
    Identify the account, grant verification access, and verify
  </Card>
</CardGroup>
