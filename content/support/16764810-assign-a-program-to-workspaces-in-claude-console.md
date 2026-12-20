# Assign a program to workspaces in Claude Console

This article explains how to apply grants and enable programs for the Anthropic Console and API.

Anthropic offers several verification programs, such as the Cyber Verification Program (CVP), or access to models that might not be generally available. In order to gain access to these programs, go to our **[Verification Portal](https://portal.anthropic.com/)** to see what programs are available to you, and apply.

Once you’ve applied and been approved for a program, Anthropic issues a “program” or “grant” to your organization. To use the program or grant, you must assign it to a group of people within the organization. In the Claude Console, a program applies only to the workspaces you assign it to. This article shows you how to assign one.

## Before you start

- Your organization must already have a grant. Grants appear only after Anthropic issues one to your organization. To apply to a specific program, your Organization Admin or Owner goes to our **[Verification Portal](https://portal.anthropic.com/)** to see what programs are available.

- In the Console, you need to be an organization Admin or Owner. Other roles cannot view or manage grants.

## Give a Console workspace access

In the Console, programs are issued to your organization and apply to workspaces. You need to assign each program to the workspaces that should use it. A program only applies to API traffic from workspaces that meet its requirements.

Follow these steps:

1. **[Sign in to the Console](https://platform.claude.com/)** as an organization Admin.

2. Go to **[Organization settings > Programs](https://platform.claude.com/settings/programs)**. If you don't see your program or grant there, go to the **[Grants](https://platform.claude.com/settings/grants)** page instead.

3. Select the card for your program or grant to open its page. The **Workspaces** table lists your workspaces.

4. If a workspace's row shows "Fix access," "See why," or a number of issues, select it to see which requirements aren't met.

5. Follow the fix, if one is offered. Some fixes are a button that asks you to confirm, and you can't undo them in the Console. Others link to the page where you make the change.

## Assign Programs to a workspace

Programs apply only to the workspaces you assign them to.

### 1. Create a new Workspace and add users

Some programs can’t be assigned to the default workspace. If your program is one of them, create a dedicated workspace first.

1. **[Sign in to the Console](https://platform.claude.com/)** as an organization Admin.

2. Go to the **Workspaces** page (platform.claude.com/settings/workspaces).

3. Click "Create workspace" (you cannot use the default workspace for accessing the model). The **Create workspace** page opens.

4. Enter a name for your new Workspace, and select a color. The color helps you identify your workspace in the Claude Console.

5. Click "Create workspace."

6. Add the approved users to the new Workspace.

**Important:** Some programs have a seat cap. If your organization goes over the cap, assigned workspaces lose access until it’s back under the limit. Learn more about **[creating and managing Workspaces in the Claude Console](https://support.claude.com/en/articles/9796807-creating-and-managing-workspaces-in-the-claude-console)**.

If support asks for your workspace ID, go to the **[Workspaces](https://platform.claude.com/settings/workspaces)** page and select your workspace. Workspace IDs start with `wrkspc_`. Your organization ID is on the **[Organization](https://platform.claude.com/settings/organization)** page.

### 2. Enable access in your organization

You add the grant to a workspace in your existing Anthropic organization. For API organizations, access is enabled on a workspace within your existing Anthropic organization. You don’t need a new organization or a separate organization.

1. **[Sign in to the Console](https://platform.claude.com/)** as an organization Admin.

2. Go to the **[Programs](https://platform.claude.com/settings/programs)** page, and you’ll see the approved access Grants available for your organization and the model’s codename. If you don't see your program or grant there, go to the **[Grants](https://platform.claude.com/settings/grants)** page instead.

3. Select the card for the program or grant you want to use. If you have both a program and a model's grant, do these steps for the program first.

4. In the **Workspaces** table, find the workspace you set up in Step 1.

  1. If its row shows "Fix access," select it and follow the fix first.

  2. If a program's page has no **Access** column, open the grant under **Included grants** and use the table there.

5. Turn on the workspace's **Access** switch.

  1. If you're asked to, select a use case and click "Activate."

  2. If the switch is unavailable, hover over it to see why.

  3. If you're asked to set key expiry, read what it changes and select "Set expiry."

  4. If the row then shows "Fix access" or a number of issues, select it and follow the fix.

6. Check the count of active workspaces under the page's title, such as "1 of 1 workspace active." A workspace stays inactive until it meets the requirements.

After the grant is active, you can use the program through the API with that workspace. If Anthropic sent you setup instructions for your program, follow those next.

---

## Troubleshooting

### The Grants page is missing.

Your organization does not have a grant yet, or you are not an organization Admin. Contact your Anthropic account team or your admin.

### You don’t see your program, the Other grants section is empty, or the Programs tab is missing.

Your organization may not have a program yet, or you might not be an organization Admin. Contact your Anthropic account team or your organization Admin.

### The workspace shows as inactive.

Open the program's or grant's page. If the workspace's row shows "Fix access," "See why," or a number of issues, select it and follow any fix it offers. Then check that its **Access** switch is on. If a program's page still shows the workspace as inactive, open the grant under **Included grants** and check its row there.

### Access is on, but the workspace isn't active.

Some programs require API keys to expire within seven days. You can't undo this setting in the Console. Once the expiry is set:

- New API keys in the workspace expire within seven days.

- Organization-scoped keys with no expiry, or with more than seven days left, stop working in the workspace.

- You can't add new external OAuth apps to the workspace.

To set it, select "Fix access" or the number of issues in the workspace's row, then select "Set expiry" or "Set expiry to 7 days." Confirm if you're asked.

- If you see "Review API keys" instead, first delete the workspace's keys that last longer than seven days.

- If you see a link to a grant's page, follow it and select "Fix access" there.

- For grants that don't allow API keys, "Fix access" offers "Disable API keys" instead.

- A model's grant page can also offer "Disable API keys" for a workspace that doesn't have your program on yet. Turn on **Access** on the program's page first.

### The grant is over its seat limit.

Some programs have a seat cap. Assigned workspaces lose access until your organization is back under the limit. Reduce the number of members counted toward the grant, then check again.

### You are trying to use the default Console workspace.

Some programs don't allow the program to be assigned to the default workspace. If the default workspace isn’t working, assign a different workspace or create a new one.

### You can’t assign the program to a workspace.

Confirm that you’re an organization Admin and that you aren’t selecting the default workspace. Some programs can’t be assigned to the default workspace, so create a dedicated workspace if you need one.

### The API returns a 401 error.

Confirm your SSO session is active (interactive) or your federated token hasn't expired (workload), and that your credential is scoped to the workspace.

### The API returns a 404 error for the model.

Double-check the model string and confirm your request is scoped to the workspace, not the default workspace.