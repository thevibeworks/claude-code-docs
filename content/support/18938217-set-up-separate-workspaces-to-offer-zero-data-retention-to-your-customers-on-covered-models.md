# Set up separate workspaces to offer zero data retention to your customers on Covered Models

If you build a product on Claude and offer zero data retention (ZDR) on **[Covered Models](https://support.claude.com/en/articles/15425695-covered-models)** to your eligible customers, you need to send those customers' traffic through a separate workspace. This article shows how to set up the workspaces in the Claude Console. These steps apply to Legacy ZDR, not Enterprise Frontier Safeguards (EFS). Read the developer docs to learn **[how to set up EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms)**.

Offering ZDR on these models to your customers is only available to eligible platforms under terms agreed with Anthropic.

## Before you start

- Accept the Platform Zero Data Retention terms at **[portal.anthropic.com](https://portal.anthropic.com)**. If you don't see them, you use Claude through a cloud platform, or you already signed ZDR terms outside the portal, check with your account team first.

- Confirm which of your customers are eligible. Learn more about **[checking customer eligibility](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility)**.

- Sign in to the Console as an organization Admin or Owner.

- Accept the terms first and complete the required steps for each model by the dates provided by Anthropic.

## Split your traffic into three workspaces

Use a separate workspace for each group. All three can be in the same organization.

| **Workspace**       | **What goes through it**                                                                                                                                       |
| ------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Eligible customers  | Requests you make for customers you confirmed are eligible for ZDR                                                                                             |
| All other customers | Requests you make for every other customer on **[Covered Models](https://support.claude.com/en/articles/15425695-covered-models)**, with 30-day data retention |
| Internal            | Your own company's usage, such as development, testing, and evals                                                                                              |

## 1. Create the workspaces

To create your workspaces in the Claude Console:

1. Go to the **[Workspaces page](https://platform.claude.com/settings/workspaces)**.

2. Click "Create workspace."

3. Enter a name, such as "Eligible customers."

4. Click "Create workspace" again to finish.

5. Repeat these steps for each group.

New workspaces don't copy settings from your other workspaces, so check **[data residency](https://platform.claude.com/docs/en/manage-claude/data-residency#workspace-level-restrictions)** and **[spend and rate limits](https://platform.claude.com/docs/en/manage-claude/workspaces#setting-workspace-limits)** before you send traffic.

## 2. Turn on 30-day retention for customers who aren't eligible

If your organization has Legacy ZDR, new workspaces follow that setting. After you accept the terms, you can use the Covered Models named in those terms in your ZDR workspaces. This applies to all your ZDR workspaces, including the default one, so don't send Covered Model requests for customers who aren't eligible until their workspace has 30-day retention.

If your Business Associate Agreement (BAA) covers protected health information (PHI) only because your organization has ZDR, don't send PHI through a workspace with 30-day retention.

To turn on 30-day retention for their workspace:

1. Go to the **[Data retention page](https://platform.claude.com/data-controls/retention)**.

2. Select your "All other customers" workspace from the dropdown.

3. Select "Standard data retention (30-day retention)."

4. Click "Save."

5. Accept the terms in the confirmation dialog.

If your organization doesn't have Legacy ZDR, or you signed a separate ZDR addendum for your customers, ask your account team before you send traffic through a new workspace.

Learn more about **[API and data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention)**.

## 3. Route your traffic

To send each request through the right workspace:

1. Create an API key in each workspace. If you use a key scoped to your organization, send a **[workspace ID header](https://platform.claude.com/docs/en/manage-claude/api-keys#select-a-workspace)** on each request instead.

2. In your product, choose the workspace for each Covered Model request based on whether that customer is eligible for ZDR.

3. Send the customer's **[user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles)** with every request you make on their behalf, and **[mark eligible customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer)** on their profiles.

## 4. Check your setup

Before you send customer traffic:

1. On the **[Data retention page](https://platform.claude.com/data-controls/retention)**, confirm that your "All other customers" workspace has 30-day retention and your "Eligible customers" workspace doesn't.

2. Send a test Covered Model request through both workspaces. The anthropic-workspace-id response header shows which one handled it.

If you get a 404 or 400 error in your "Eligible customers" workspace, don't turn on 30-day retention to clear it.

## If you use a cloud platform

Contact your Anthropic account team before you accept the terms, and wait for them to confirm ZDR is on before you move eligible traffic. How you separate your ZDR traffic depends on which cloud platform you use:

- **Amazon Bedrock or Claude Models on Google Cloud (Google managed):** Use a separate AWS account or Google Cloud project for each group, and send the IDs to your Anthropic account team.

- **Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed):** Use workspaces as described in this article, but **[specify the workspace on each request](https://platform.claude.com/docs/en/manage-claude/workspaces#access-on-cloud-platforms)** instead of creating a key for each one.

- **Microsoft Foundry:** Ask your Anthropic account team.

Learn more about **[using user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms)**.

## Questions

If you have questions, contact your Anthropic account team.