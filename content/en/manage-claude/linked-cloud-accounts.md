---
title: Linked cloud accounts
url: https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts
description: Link an AWS account, Google Cloud project, or Azure subscription to your Anthropic organization, so that the programs you're approved for can apply where you use Claude.
---

Your security team might be approved for the [Cyber Verification Program](https://support.claude.com/en/articles/14604842), one of the programs that give approved organizations more access. If the team calls Claude from an AWS account, Anthropic can’t tell that the account is yours. A linked cloud account is an AWS account, Google Cloud project, or Azure subscription that you’ve proved you administer, so that your organization’s programs can apply there.

## When to use linked cloud accounts

Use linked cloud accounts when you:

* Use Claude through AWS, Google Cloud, or Microsoft Azure, and want an Anthropic program to apply there
* Start to use Claude in another account, project, or subscription that needs the same programs
* Send [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles) IDs from Claude Models on Google Cloud (Google managed) or Amazon Bedrock

Link another way in two cases:

* If your own customers use Claude through your product on Claude in Microsoft Foundry, don’t link the Azure subscription yourself. Your Anthropic account team links your Foundry organization instead. For what to send them, see [If you use Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#microsoft-foundry) in Use user profiles on a cloud platform.
* To get Enterprise Frontier Safeguards (EFS) or zero data retention (ZDR) on Amazon Bedrock, start the link from AWS. For EFS, follow [Enterprise Frontier Safeguards on Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-amazon-bedrock). For ZDR for your end customers, follow [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention?cloud=aws_bedrock#set-up-zdr). For ZDR for your company’s own use, ask your account team how to start.

## How linked cloud accounts work

You enter the account’s ID in the Verification Portal, where organizations request Anthropic’s programs. An admin of the account runs a short setup in your cloud, and the portal checks the result. Only someone who administers the account can run the setup, so the link shows Anthropic that the account is yours.

A link isn’t an approval. Your organization still needs approval for each program, and some programs have access levels that you turn on for each account. Programs that you’re already approved for can apply once an account is linked, so link only the accounts that should have them.

<CardGroup cols={1}>
  <Card title="Link a cloud account" icon="rocket" href="https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup">
    End with an account that shows as Linked in the Verification Portal
  </Card>
</CardGroup>

## Turn on program access for a linked account

The Cyber Verification Program has access levels that you turn on for each linked AWS account or Google Cloud project. Once your organization is approved, turn them on under **Access on linked accounts** on the program’s page in the portal. The portal can ask for billing details first, and a change can take some time to reach the account.

For what each platform needs, see [What to do after you’re approved](https://support.claude.com/en/articles/14604842-cyber-verification-program#h_f043681e51) in the Claude Help Center. With EFS, read [Use the Cyber Verification Program with Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/cyber-verification-program) first, because some platforms need different steps.

## Refresh a linked account

You might set up Claude Models on Google Cloud (Anthropic managed) or Claude Platform on AWS after you link the account. A refresh verifies the account again and links its new Claude Platform organization to yours.

You can’t undo that link yourself, so first [check for reasons to wait](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup#check-first), as you would before you link an account.

To refresh, open the account on the portal’s **Linked accounts** page and click **Refresh**. Only an AWS account or Google Cloud project that you linked with the steps in [Link a cloud account](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup) has the button.

## Considerations

Before you link a cloud account, plan for the following:

* **Data retention:** Contact your Anthropic account team first if the account already has ZDR or a data retention exemption, or if you offer end customers ZDR. Setup starts with a step to [check for reasons to wait](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup#check-first).
* **Unlinking:** Only Anthropic can unlink an account or move it to another organization, as [Remove access or unlink the account](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup#remove-access) explains.
* **Program availability:** A link can’t make a program work on a platform that doesn’t offer it. The Claude Help Center lists the [platforms that offer the Cyber Verification Program](https://support.claude.com/en/articles/14604842-cyber-verification-program#h_fd157f3bb1).
* **Access to your cloud:** When you [grant verification access](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup#grant-verification-access), Anthropic gets read access that differs by cloud. You can remove it later.
* **Limits:** An account can be linked to one organization at a time. You can link 10 accounts on each cloud by default, and organizations that are linked together in the portal share that limit. After that, the portal says [“Account limit reached”](https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/troubleshooting#account-limit-reached).

## Availability

A link covers these platforms in the account:

| What you link | Platforms that the link covers |
| ----- | ----- |
| AWS account | Amazon Bedrock and Claude Platform on AWS |
| Google Cloud project | Claude Models on Google Cloud (Anthropic managed) and Claude Models on Google Cloud (Google managed) |
| Azure subscription | Claude in Microsoft Foundry |

## More on linked cloud accounts

<CardGroup cols={2}>
  <Card title="Link a cloud account" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/setup">
    Identify the account, grant verification access, and verify
  </Card>

  <Card title="Linked cloud accounts troubleshooting" icon="wrench" href="https://platform.claude.com/docs/en/manage-claude/linked-cloud-accounts/troubleshooting">
    Match what you see in the portal to its fix
  </Card>
</CardGroup>
