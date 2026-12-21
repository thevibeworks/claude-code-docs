# Turn on data retention for a Workspace in a zero data retention organization

This article shows you how to turn on 30-day data retention for a Workspace in your Claude Console organization when your organization uses zero data retention (ZDR).

This is only available to organizations on the Claude API that use zero data retention. Organizations that already retain data for 30 days don’t have this setting.

## Why a Workspace needs data retention

**[Covered Models](https://support.claude.com/en/articles/15425695-covered-models)**, such as Claude Fable 5.1, require 30-day data retention and aren't available under zero data retention unless Anthropic has expressly authorized it for your organization (for example, under Enterprise Frontier Safeguards (EFS), which is now in public beta for eligible customers). If not, you need to turn on data retention.

Covered Models, such as Claude Fable 5.2 and Claude Opus 5.6, require 30-day data retention and aren't available under zero data retention unless Anthropic has expressly authorized it for your organization (for example, under Enterprise Frontier Safeguards (EFS), which is now in public beta for eligible customers). Eligible enterprises can use Claude Opus 5.6 with Legacy ZDR for their own internal use and for products whose users can't prompt Claude, so they don't need to turn on data retention for that model. See **[Covered Models](https://support.claude.com/en/articles/15425695-covered-models)** for details. If your organization isn't authorized, you need to turn on data retention. Data retention is configured at the Workspace level, so you need to turn it on for each Workspace you’d like to use Covered Models in.

Requests to Covered Models from a Workspace with retention off return an error like this one:

"In order to access this model, your organization or Workspace must have data retention enabled."

## Before you begin

Before you start, make sure that:

- You're an Admin, Owner, or Primary Owner of the organization. Users with other roles who are members of the Workspace can see the setting but can't change it.

- You're working in a Workspace other than the default Workspace. Retention for the default Workspace is managed at the organization level, so create a new Workspace if you need one. Learn more about **[creating and managing Workspaces](https://support.claude.com/en/articles/9796807)**.

- You understand that if the Workspace uses customer-managed encryption keys, you can't turn data retention off later.

If your Business Associate Agreement (BAA) covers protected health information (PHI) only because your organization has ZDR, don't send PHI through a workspace with 30-day retention.

## Turn on data retention for a Workspace

The setting is on your organization's **Data retention** page, where a dropdown menu at the top of the page lets you pick the organization or a Workspace.

To turn on data retention for a Workspace:

1. Log in to the **[Claude Console](https://platform.claude.com/login)**.

2. Go to the **Data retention** page (platform.claude.com/data-controls/retention).

3. Select the Workspace from the dropdown menu at the top of the page.

4. Select "Standard data retention (30-day retention)" and click "Save."

5. Review and accept the terms in the confirmation dialog. By accepting, you acknowledge that Section F of the **Service Specific Terms** applies to this Workspace and supplements your organization's agreement with Anthropic. Data retention turns on for the Workspace only after you accept.

## See which Workspaces have retention on

To see which Workspaces have data retention on, navigate to the **Workspaces** page (<https://platform.claude.com/settings/workspaces>) and click the menu button to the right of the Workspace you want to check. Select "Data retention" to see if the Workspace is using either **Zero data retention** or **30 day retention**.

## What changes after you turn it on

- The change applies to new requests right away. In rare cases it can take up to an hour.

- Inputs, Outputs, and other data from this Workspace are retained for 30 days by default and may be accessed by Anthropic for safety and security purposes.

- The change isn't retroactive. It applies only to requests sent after you turn on retention.

- Your organization's zero data retention no longer applies to this Workspace while retention is on. Other Workspaces aren't affected.

- Requests to Covered Models from this Workspace's API keys now succeed, as long as your organization already has access to the model. You don't need new API keys.

**Important:** This setting covers API requests and responses from the Workspace. It doesn't cover features that need to store data to work, such as the Batch API, the Files API, and Claude Managed Agents sessions. Learn more about **[which features are eligible for zero data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility)**.

## Turn off data retention for a Workspace

You can turn retention off again from the **Data retention** page (platform.claude.com/data-controls/retention). If the Workspace uses customer-managed encryption keys, you can't turn retention off. If a program on the Workspace requires retention, turning it off removes that program.