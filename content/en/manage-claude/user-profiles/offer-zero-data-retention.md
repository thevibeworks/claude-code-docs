---
title: Offer zero data retention to your end customers
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention
description: Accept the terms, check which end customers are eligible, and split traffic into workspaces so you can offer them zero data retention (ZDR).
---

Some companies can offer [zero data retention (ZDR)](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope) to their customers (“end customers”) on [certain models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). To offer it in [promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings), you must accept terms and check which end customers are eligible.

<Where cloud="claude" label="Claude Platform">

On Claude Platform, ZDR applies to a workspace. For the steps, see [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention#set-up-zdr).

</Where>

<Where cloud="aws gcp" label="Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed)">

On Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed), ZDR applies to a workspace. For the steps, see [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention#set-up-zdr).

</Where>

<Where cloud="aws_bedrock" label="Amazon Bedrock">

On Amazon Bedrock, ZDR applies to a whole AWS account. For the steps, see [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention#set-up-zdr).

</Where>

<Where cloud="google_vertex_ai" label="Claude Models on Google Cloud (Google managed)">

On Claude Models on Google Cloud (Google managed), ZDR can cover a whole Google Cloud project. For the steps, see [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention#set-up-zdr).

</Where>

If Anthropic told you that your end customers apply to Anthropic directly, follow [Let end customers apply for zero data retention](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications) instead.

Complete the steps on this page before you offer an end customer ZDR on these models. If Anthropic has given you a later date for a specific model, complete them for that model by that date instead. You might need to accept the terms before that date.

## When to offer ZDR

Offer ZDR to eligible end customers when you run their requests on [models that require data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). To find out whether your company can offer it, start with [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention#set-up-zdr).

If the people who use your product can’t direct or prompt the model, first [check whether you need the terms](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#if-your-end-users-cant-prompt-the-model).

## How offering ZDR works

On the models that your terms cover, offer ZDR only to eligible business customers. Not all end customers are eligible, and having user profiles doesn’t make them eligible.

For those models, you [separate requests into two groups](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic), such as with a workspace for each:

| End customers | Data retention for their requests |
| ----- | ----- |
| Eligible | ZDR |
| Not eligible | Standard |

If an end customer serves Claude to their own customers, only their internal use can get ZDR.

## Before you begin

To offer ZDR, you need the following. You can get the terms before you finish setting up the first two.

* **An organization for end-customer traffic:** To find out whether your own usage needs a separate organization, see [Separate eligible traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic).
* **User profile IDs on requests:** Send a user profile ID on requests for the end customers you offer ZDR to. To do that, [create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests), then [check your traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#check-your-traffic). On a cloud platform, check [what to link first](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms).
* **An admin who can accept the terms:** Find out [who can accept the terms](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms) and how to open the Verification Portal.

## Set up ZDR for your end customers

<Where cloud="claude aws gcp google_vertex_ai" label="Claude Platform or Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed) or Claude Models on Google Cloud (Google managed)">

Follow these steps to accept the terms, mark eligible end customers, and move their traffic to a workspace with ZDR:

<Steps>
  <Step title="Get the terms">
    If you accepted ZDR terms earlier, ask your account team whether you need to accept new ones. Then, look under **Platform Zero Data Retention terms** in the [Verification Portal](https://portal.anthropic.com/programs/platform-terms) for terms that cover your end customers’ traffic. For an organization on Claude Models on Google Cloud (Anthropic managed) or Claude Platform on AWS, [open the portal from the Claude Console](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms).

    If the portal doesn’t show the terms, ask your account team whether you can offer ZDR, which terms apply, and how to accept them. If you don’t have an account team, ask the [Anthropic sales team](https://claude.com/contact-sales).

    On any cloud platform, contact your Anthropic account team before you accept, because they might need to set up access. Don’t assume that ZDR is on there until they confirm it. On Amazon Bedrock, Claude Models on Google Cloud (Google managed), and Microsoft Foundry, ZDR can cover the whole account, project, or subscription.
  </Step>

  <Step title="Accept the terms">
    <Warning>
      With [Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope), accepting the terms in the portal turns on access with ZDR to the models that your terms cover. Access covers every workspace without 30-day retention in the organization that serves your end customers. Before you accept, read [Separate eligible traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic).
    </Warning>

    On Claude Models on Google Cloud (Google managed), accepting can also give ZDR to a whole linked project: see [Keep ZDR off a Google Cloud project](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#keep-zdr-off-a-google-cloud-project).

    Have an admin accept the terms in [each organization that needs them](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms).
  </Step>

  <Step title="Check eligibility and move traffic">
    Follow [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility) to check eligibility, mark eligible end customers, and move their traffic.

    Don’t tell end customers that ZDR applies until access is on and you’ve recorded that they’re eligible, marked them, and moved their traffic.
  </Step>
</Steps>

</Where>

<Where cloud="aws_bedrock" label="Amazon Bedrock">

Set up ZDR for each AWS account that serves your end customers.

If Anthropic told you that your end customers apply to Anthropic directly, they’re eligible only after Anthropic approves them. Instead of checking eligibility yourself, [send each end customer an enrollment link and check for approval](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications#create-user-profiles).

If you already accepted the version of the terms that the Verification Portal shows, you don’t need to accept them again. AWS might also have turned on ZDR for some of your accounts. Ask your Anthropic account team which ones have it:

* **Accounts with ZDR:** You don’t need to opt in. [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility), and move all other traffic to an account without ZDR. Then, go on with **Check the models and set the retention mode**.
* **Other accounts:** Start with **Request access in AWS**, even if you already linked the account in the Verification Portal.

Before you start, do the following:

* **Ask your Anthropic account team:** Tell them which AWS accounts you plan to use and which of those serve Claude Fable. If one does, wait for their answer before you opt it in. Ask whether you can offer ZDR and whether terms that you accepted earlier cover it.
* **Choose the AWS accounts:** After you opt an account in, ZDR covers everything that it sends to the models in AWS’s program. The program might not include every model that your terms cover. You check that in **Check the models and set the retention mode**. [Use another account](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic) for end customers who aren’t eligible and for your company’s own usage, and don’t opt that account in here. If an account already serves end customers with [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock), choose a different account for ZDR.
* **Create an organization if you don’t have one:** Your company might have no Anthropic organization if it uses Claude only through Amazon Bedrock. In that case, have the admin create a free account in the [Verification Portal](https://portal.anthropic.com) before you request access. The admin selects **Company or organization**. Later, you create your user profiles in that organization.
* **Choose the Anthropic organization:** Use the organization on the Claude API that holds your user profiles, because you can’t unlink an AWS account yourself. If your user profiles are on Claude Platform on AWS, ask your Anthropic account team how to get ZDR.
* **Check for Legacy ZDR:** If that organization has [Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope) and also serves end customers on Claude Platform, accepting the terms turns on ZDR there too. It covers every workspace without 30-day retention. [Separate that traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic) first.
* **Have the admin ready:** After AWS opens the Verification Portal, an [admin who can accept the terms](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms) has 10 minutes to link the account in that browser. If the admin is someone else, use the AWS CLI in the first step. It gives you a link to send them.

<Steps>
  <Step title="Request access in AWS">
    Do this once for each account, not in every region, when the admin is ready. Use the AWS CLI if the admin is someone else, if the console doesn’t let you request access, or if you have many accounts.

    <Tabs>
      <Tab title="Amazon Bedrock console">
        Sign in to the AWS account that you’re setting up. In the Amazon Bedrock console, open [**Trusted access programs**](https://us-east-1.console.aws.amazon.com/bedrock-runtime/trusted-access-programs), and then:

        1. On the **Zero Data Retention for Platforms** card, click **Request access**.
        2. Click **Generate token**, copy the application token, and click **Continue to Anthropic**. AWS opens the Anthropic Verification Portal.
        3. When the portal asks for the application token, paste it and click **Continue**.

        If the page doesn’t show this program or the **Request access** button, use the AWS CLI.
      </Tab>

      <Tab title="AWS CLI">
        You need the AWS CLI 2.42.0 or later. You also need a role in the account that can run the following commands. The role must have the `sts:GetWebIdentityToken` and `sts:TagGetWebIdentityToken` permissions. Your AWS session must have at least one hour left, so use a role that allows sessions longer than an hour. For details, see [AWS’s guide to trusted access programs](https://docs.aws.amazon.com/bedrock/latest/userguide/trusted-access-programs.html).

        1. Turn on outbound identity federation in the account, which lets AWS confirm to Anthropic that the account is yours. If AWS returns a `FeatureEnabled` error, it’s already on.

           ```bash
           aws iam enable-outbound-web-identity-federation
           ```

        2. Request access. The response includes an `applicationToken`. If AWS returns a `ResourceNotFoundException`, it doesn’t offer the program to this account. Send the AWS account ID to your Anthropic account team.

           ```bash
           aws bedrock start-trusted-access-program-account-application \
             --program-identifier anthropic-zdr-platform \
             --region us-east-1
           ```

        3. Put the token in this link and send the link to the admin as a secret. It works for an hour. Also send the AWS account ID, the organization to sign in to, and the instructions in the next step.

           ```text wrap
           https://portal.anthropic.com/partner-login/aws#applicationToken=<application token>
           ```
      </Tab>
    </Tabs>
  </Step>

  <Step title="Link the account and accept the terms">
    After the Verification Portal opens, the admin does the following within 10 minutes:

    1. Sign in to the organization that you chose, even if the browser is already signed in.
    2. Link the AWS account, even if it’s already linked to this organization. If the portal asks what the account is used for, choose **Customer use**.
    3. Accept the **Platform Zero Data Retention terms**. If your company has already accepted them, linking the account is enough.

    If something goes wrong, find your case:

    * **The 10 minutes ran out:** Request access in AWS again.
    * **The account is linked to another organization:** If that organization holds your user profiles, request access in AWS again and sign in to it. Otherwise, contact your Anthropic account team.
    * **The portal doesn’t show the terms:** Contact your Anthropic account team.
  </Step>

  <Step title="Check and mark your end customers">
    Follow [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility) to get the list and mark each eligible end customer. Then, move the traffic of everyone else out of the account.
  </Step>

  <Step title="Opt in">
    Opt in only after all traffic that isn’t eligible has left the account. First, wait until Anthropic approves the AWS account. The approval is about your AWS account, not about your end customers. It can take a few minutes after you accept the terms. If it takes more than an hour, contact your Anthropic account team.

    <Tabs>
      <Tab title="Amazon Bedrock console">
        In the same AWS account, go back to [**Trusted access programs**](https://us-east-1.console.aws.amazon.com/bedrock-runtime/trusted-access-programs). Once Anthropic approves the account, the card shows **Opt in**. Click it, and click **Opt in** again to confirm. If the page doesn’t show the button, use the AWS CLI.
      </Tab>

      <Tab title="AWS CLI">
        1. Check that the status is `eligible`:

           ```bash
           aws bedrock get-trusted-access-program \
             --program-identifier anthropic-zdr-platform \
             --region us-east-1
           ```

        2. Opt in. The account is opted in when the status is `enabled`:

           ```bash
           aws bedrock put-trusted-access-program-account-enrollment \
             --program-identifier anthropic-zdr-platform \
             --opt-in enabled \
             --region us-east-1
           ```
      </Tab>
    </Tabs>
  </Step>

  <Step title="Check the models and set the retention mode">
    Do this in each AWS region that you use, and only in accounts that have ZDR. If you set up the account or a project for [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock), ask your Anthropic account team before you change its mode.

    In this step, you set the account’s retention mode to `none`, so that Amazon Bedrock blocks any model that would store requests or responses. Check your models first:

    * **If the account or project serves Claude Fable:** Don’t change the mode, because `none` can block Claude Fable. Contact your Anthropic account team instead.

    * **For every other model that you use:** Send the request under “Check a model’s effective mode and allowed modes” in [AWS’s data retention guide](https://docs.aws.amazon.com/bedrock/latest/userguide/data-retention.html). Only the `bedrock-mantle` endpoint has this request.

      * If `allowed_modes` includes `none`, your account can use the model with ZDR. If it doesn’t, don’t change the mode, and contact your Anthropic account team.
      * If the request doesn’t find the model, Amazon Bedrock might offer it only on the `bedrock-runtime` endpoint. You test it after you set the mode.

    Then, set the mode:

    1. Note the current mode, so that you can set it again. On `bedrock-runtime`, this command shows it:

       ```bash
       aws bedrock get-account-data-retention --region us-east-1
       ```

    2. Set the mode to `none`. Each endpoint has its own setting:

       * **`bedrock-runtime`:**

         ```bash
         aws bedrock put-account-data-retention --mode none --region us-east-1
         ```

       * **`bedrock-mantle`:** Send the request under “Set account-wide data retention in a specific Region” in the same guide, with the mode `none`. A mode that you set on a project overrides the account’s mode, so change each project that has its own.

    3. Send a test request to each model that the check didn’t find. If Amazon Bedrock answers, your account can use the model with ZDR. If it returns a `ValidationException` about the retention mode, set the earlier mode again and contact your Anthropic account team.
  </Step>

  <Step title="Confirm access and send traffic">
    Ask your Anthropic account team to confirm that ZDR is on. Then, move the traffic of eligible end customers to the account, with each one’s [user profile ID in the request body](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#send-the-id-on-amazon-bedrock). Don’t tell end customers that ZDR applies before that.
  </Step>
</Steps>

</Where>

## Considerations

Keep these points about user profiles in mind:

* **What ZDR doesn’t cover:** ZDR doesn’t cover the user profiles themselves. For what Anthropic does with them, see [What a user profile contains and how Anthropic uses it](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work#what-a-profile-contains-and-how-anthropic-uses-it).
* **What doesn’t need the terms:** You can create user profiles and send their IDs without the terms.
* **End customers who aren’t eligible:** To find out whether their requests need a user profile ID, see [when to use user profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work#when-to-use-it).

## Related topics

<CardGroup cols={2}>
  <Card title="Check which end customers are eligible" href="https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility">
    Check eligibility, separate traffic, and mark eligible end customers.
  </Card>

  <Card title="Use user profiles on a cloud platform" href="https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms">
    Find where to create user profiles, what to link, and where the ID goes.
  </Card>
</CardGroup>
