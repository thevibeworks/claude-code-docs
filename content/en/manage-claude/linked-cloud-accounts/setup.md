---
title: Link a cloud account
url: https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup
description: Identify an AWS account, Google Cloud project, or Azure subscription in the Verification Portal, grant verification access in your cloud, and verify.
---

You work in the Verification Portal, and an admin of the cloud account runs a short setup in your cloud. The result is a [linked cloud account](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts), which you can’t unlink yourself.

Don’t link with these steps in two cases:

* If your own customers use Claude through your product on Claude in Microsoft Foundry, don’t link the Azure subscription yourself. Your Anthropic account team links your Foundry organization instead. For what to send them, see [If you use Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#microsoft-foundry) in Use user profiles on a cloud platform.
* To get Enterprise Frontier Safeguards (EFS) or zero data retention (ZDR) on Amazon Bedrock, start the link from AWS. For EFS, follow [Enterprise Frontier Safeguards on Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-amazon-bedrock). For ZDR for your end customers, follow [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention?cloud=aws_bedrock#set-up-zdr). For ZDR for your company’s own use, ask your account team how to start.

## Before you begin

You need the following:

* **A role that can link accounts:** Admin in the Claude Console, or Owner or Primary Owner on a Claude Team or Claude Enterprise plan. You need it in every organization that’s linked to yours in the portal.
* **An admin of the cloud account:** An AWS account admin, a Google Cloud project owner, or an Azure directory admin and subscription owner.
* **Separate accounts, if you have both uses:** Keep internal use and customer use in separate accounts.
* **For Azure, a Claude model:** It has to be [deployed in Microsoft Foundry](https://learn.microsoft.com/en-us/azure/foundry/foundry-models/how-to/use-foundry-models-claude) in the subscription already.

## 1. Check for reasons to wait

Contact your account team before you link in any of these cases:

* The account already has ZDR or a data retention exemption.
* You offer end customers ZDR. Plan how to [separate eligible traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic) before you link anything.
* Another of your Anthropic organizations uses the account, such as the one behind Claude Models on Google Cloud (Anthropic managed) or Claude Platform on AWS.
* You want to link an AWS GovCloud (US) account or its associated standard account.

If you offer EFS to your customers, don’t open the portal from your internal organization yet, and don’t switch to it in the portal. Until that organization is linked to the one that serves your customers, either can block the link. [Get Enterprise Frontier Safeguards for your internal organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization) has the order to follow.

## 2. Open the portal in the right organization

<Warning>
  Check which organization you’re signed in to, because you can’t move the account to another one yourself.
</Warning>

Sign in to the [Verification Portal](https://portal.anthropic.com). If you sign in to the Claude Console through AWS or Google Cloud, click **Open Verification Portal** on the Console’s [Grants or Programs](https://platform.claude.com/settings/grants) page instead. If your company has no Anthropic organization, create a free account in the portal and select **Company or organization**.

The current organization’s name is at the bottom of the portal’s sidebar, and you can click it to select another. Which organization to link from depends on why you link:

* **For a program:** The organization that has the program or is applying for it
* **To send user profile IDs:** The organization that creates your user profiles, as [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms) explains
* **For both, from two organizations:** Ask your account team which to use

## 3. Enter the account’s ID

Open [your linked accounts](https://portal.anthropic.com/linked-accounts) and click **Link account**. Select your cloud, enter the account’s ID, and click **Next**:

* **AWS:** The 12-digit account ID. Then, answer **Which kind of AWS account is this?**
* **Google Cloud:** The project ID, not the project number.
* **Microsoft Azure:** The subscription ID and the directory (tenant) ID.

The portal shows the setup for that account.

## 4. Grant verification access

In the account that you entered, run the setup exactly as the portal shows it, because verification checks for exactly that setup. It gives Anthropic this access:

* **AWS:** A role named `AnthropicVerification`, whose only permission is to read its own definition
* **Google Cloud:** Read-only access to the project’s basic details and its IAM policy
* **Microsoft Azure:** The Reader role on the subscription, which can view its resources and settings, and some data such as logs

If your cloud admin is someone else, send them the commands. For AWS, click **Or use the AWS CLI** to see them. For Azure, also send the directory (tenant) ID, and give the first command to someone with a Microsoft Entra role such as Cloud Application Administrator. A subscription owner runs the second.

When the setup finishes, click **I’ve granted access**. From then on, the portal saves the attempt, but only in that browser.

## 5. Say what the account is used for

For an AWS account or a Google Cloud project, the portal can ask what the account is used for. Some access levels work only with **Internal use**, and you need Anthropic support to change the answer later:

* **Internal use:** Assistants, coding help, or data analysis for you or your team
* **Customer use:** A product or service that people outside your business use, even if it’s free or your end users can’t prompt the model

## 6. Verify the link

Click **Verify**. When the portal says that the account is linked, follow any further prompts and click **Done**.

**Done** opens the account’s page, where the status is **Linked**. The portal lists a Google Cloud project by its project number, not by the project ID that you entered. For any other status or an error, find the fix in [Linked cloud accounts troubleshooting](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/troubleshooting).

## After you link

Linking can leave one more thing to do:

* **For the Cyber Verification Program, on an AWS account or a Google Cloud project:** [Turn on program access for the linked account](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts#turn-on-program-access).
* **To send user profile IDs:** Tell your account team which accounts or projects you linked.

## Remove access or unlink the account

You can remove the access that you granted in step 4 at any time. The account’s page in the portal says how, under **How to revoke**. The account stays linked. For an AWS account or a Google Cloud project, you can’t [refresh the linked account](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts#refresh-a-linked-account) until you grant the access again.

To unlink an account or move it to another organization, contact your account team or [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support).

## More on linked cloud accounts

<CardGroup cols={2}>
  <Card title="Linked cloud accounts" icon="link" href="https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts">
    Decide whether to link, and turn on program access
  </Card>

  <Card title="Linked cloud accounts troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/troubleshooting">
    Match what you see in the portal to its fix
  </Card>
</CardGroup>
