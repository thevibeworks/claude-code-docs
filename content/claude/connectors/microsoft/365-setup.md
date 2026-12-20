---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Set up Microsoft 365 for your organization

> Set up the Microsoft 365 connector: add it for your organization, approve it in Microsoft Entra, and limit who can connect and what Claude can do.

With the Microsoft 365 connector, people in your organization can ask Claude about their Outlook, SharePoint, OneDrive, and Teams content. When write tools are on, Claude can also send mail or update files for them. On [Team and Enterprise plans](https://claude.com/pricing), an Owner adds the connector in Claude. A Microsoft Entra Global Administrator then approves it in Microsoft. The approval can cover permissions to change content, so [choose what Claude can do](#choose-what-claude-can-do) as soon as it's approved.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Connecting your own account**: see [Microsoft 365 connector](https://claude.com/docs/connectors/microsoft/365.md)
> * **Personal Microsoft accounts**: see [What Claude can do with a personal Microsoft account](https://claude.com/docs/connectors/microsoft/365.md#what-claude-can-do-with-a-personal-microsoft-account)
> * **Claude Desktop on third-party inference**: see [Connect to Microsoft 365](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md)
> * **US government deployments**: see [Set up the Microsoft 365 connector](https://claude.com/docs/government/connectors/microsoft-365.md)

## What your organization gets with Microsoft 365

Each person connects their own work or school account, and Claude acts as that person. Claude can reach or change only what that person's Microsoft 365 account can already reach or change. For example, someone who can open a project's SharePoint site can ask Claude to summarize the documents in it.

Claude searches SharePoint with that person's own permissions across your tenant, and you can't limit the connector to specific sites.

For what Claude can do in each service, see [Review what Claude can do](https://claude.com/docs/connectors/microsoft/365.md#review-what-claude-can-do).

## Who sets up Microsoft 365

Setup takes two roles, which one person can hold:

* **In Claude**: on Team and Enterprise plans, an Owner or Primary Owner adds the connector and limits its tools. On Enterprise plans, a member whose custom role sets **Libraries** to **Can manage** can add the connector and limit its tools too. Free, Pro, Max, and Ultra plans need no setup in Claude.
* **In Microsoft Entra**: on every plan, a Global Administrator approves the connector for your tenant, which is your organization in Microsoft Entra

Each person who connects also needs an active Microsoft 365 account in that tenant.

## Add the connector for your organization

On Team and Enterprise plans, add the connector before anyone connects. To add it, follow these steps:

**1. Find Microsoft 365**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors). If you see **Add**, select it, then **All available**. Otherwise, open the directory from that page. Then find **Microsoft 365**.

**2. Add it for your organization**

Select an option such as **Connect for your team** or **Make available to org members**, which may be under **Admin**.

**3. Confirm the Microsoft Entra setup**

Read **Microsoft Entra Admin setup required**, select **I understand**, and continue.

**Microsoft 365** is then in your list on the **Connectors** page. Members can connect after a Global Administrator approves the connector. If you aren't one, send yours [Approve the connector in Microsoft Entra](#approve-the-connector-in-microsoft-entra).

## Approve the connector in Microsoft Entra

A Global Administrator approves the connector once for your tenant. If that person has a Claude account, they can approve it from Claude. If not, they can approve it in Microsoft Entra. If an Owner sent you a link from Claude, open the link, sign in, review the permissions, and accept.

> [!NOTE]
>
> Approval applies to your Microsoft tenant, not only to your Claude organization. Anyone in the tenant who has the connector in Claude can then connect a work account, on any Claude plan. To choose who can, see [Limit who can connect](#limit-who-can-connect).

### Approve from Claude

Follow these steps as the Global Administrator:

**1. Open the connector**

Go to the [Connectors directory](https://claude.ai/customize/connectors) and select **Microsoft 365**. Then select the button that connects your account, such as **Connect** or **Add**.

**2. Sign in to Microsoft**

If you're asked which account to connect, select **Work or school account**. Sign in with your administrator account.

**3. Approve for your organization**

Review the permissions that Microsoft lists. Select the checkbox that consents on behalf of your organization, and accept.

Your account is then connected, and other people in your tenant can connect without being asked to approve permissions.

### Approve without a Claude account

The connector uses two apps in your tenant, **M365 MCP Client for Claude** and **M365 MCP Server for Claude**. Follow these steps as the Global Administrator to add and approve both:

**1. Add the two apps**

Sign in to [Microsoft Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer). The requests need the `Application.ReadWrite.All` permission, so consent to it in Graph Explorer first. Then send this request to add **M365 MCP Client for Claude**:

```http theme={null}
POST https://graph.microsoft.com/v1.0/servicePrincipals

{"appId": "08ad6f98-a4f8-4635-bb8d-f1a3044760f0"}
```

Next, send this request to add **M365 MCP Server for Claude**:

```http theme={null}
POST https://graph.microsoft.com/v1.0/servicePrincipals

{"appId": "07c030f6-5743-41b7-ba00-0a6e85f37c17"}
```

**2. Open the admin consent links**

Replace `YOUR_TENANT_ID` in each link with the Directory (tenant) ID shown in **Entra admin center > Overview**. In your browser, open the link for **M365 MCP Client for Claude**:

```text theme={null}
https://login.microsoftonline.com/YOUR_TENANT_ID/adminconsent?client_id=08ad6f98-a4f8-4635-bb8d-f1a3044760f0
```

Then open the link for **M365 MCP Server for Claude**:

```text theme={null}
https://login.microsoftonline.com/YOUR_TENANT_ID/adminconsent?client_id=07c030f6-5743-41b7-ba00-0a6e85f37c17
```

**3. Review the permissions and accept**

The consent screen lists every permission the connector requests, including the ones that let Claude change content. Select **Accept** for each app.

**4. Confirm the approval**

Check the address bar of the page Microsoft sends you to. The approval succeeded when the address contains `admin_consent=True` and has no `error` parameter, even if the page itself shows an error.

When both apps are approved, tell the Owner that people can connect.

## Choose what Claude can do

Claude can use a Microsoft 365 tool when your tenant has approved the Microsoft permission the tool needs. On Team and Enterprise plans, you can also limit or block each tool in Claude. If you set no limit, members choose how Claude uses a tool, except where Anthropic limits or blocks it.

> [!NOTE]
>
> Write tools let Claude change content for your members, such as by sending email or editing files. In Team and Enterprise organizations that first added the connector after November 9, 2026, write tools are on by default. If your organization added it earlier, some or all write tools may already be on. [Check each tool's setting](#set-a-limit-for-each-tool) to see which ones.
>
> To keep Claude read-only, set each write tool to **Blocked**, including any added later.

### Check the Microsoft permissions

On Team and Enterprise plans, Claude can check which permissions your tenant has approved. Run the check after setup, and again when a tool fails with a permission error. To run it, follow these steps:

**1. Open the connector**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors). Open the menu in the **Microsoft 365** row and select **See details**. If you see tabs, open **Tools** or **Configuration**.

**2. Test the permissions**

Select **Test permissions**. If a Microsoft sign-in window opens, sign in with your work or school account. If you see **All permissions approved**, the tools listed there have the permissions they need.

**3. Choose which tools to fix**

If tools are missing permissions, **Fix tool permissions** opens. If it doesn't, select **Review errors**. Keep the tools you want, set the rest to **Blocked**, and then select **Continue**. If you block them all, select **Done**.

**4. Get the permissions approved**

If you're a Microsoft administrator, select **Continue to Microsoft Entra** and accept the permissions there. Otherwise, select **Copy link** and send the message it copies to your Microsoft administrator. Either choice also saves the limits you set on the tools.

An approval can take a few minutes to show in Claude. To check it, select **Test permissions** again.

If the check can't run because your tenant hasn't approved the connector, select **Approve in Microsoft Entra**, or select **Copy link** and send it to your Microsoft administrator. That link covers both of the connector's apps.

### Approve permissions added to the connector

When Anthropic adds a permission to the connector, the feature that needs it fails with a permission error until your tenant approves the permission. For example, listing your teams fails until your tenant approves `Team.ReadBasic.All`. Reconnecting doesn't add the permission, because Microsoft [doesn't show a consent screen again once the tenant has approved the connector](https://learn.microsoft.com/en-us/entra/identity-platform/scopes-oidc#the-default-scope).

To approve only the permissions your tools need, an Owner can [check the Microsoft permissions](#check-the-microsoft-permissions) from Claude. To approve every permission the connector requests, a Global Administrator opens the link for **M365 MCP Server for Claude** in [Approve without a Claude account](#approve-without-a-claude-account) and accepts. Or they can select **Grant admin consent** on the app's **Permissions** page in the Entra admin center, which approves the same list. That page shows the permissions your tenant has already approved, so a missing one doesn't appear there.

### Set a limit for each tool

On Team and Enterprise plans, you can limit each tool for everyone in your organization. To set a limit, follow these steps:

**1. Open the connector**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors). Open the menu in the **Microsoft 365** row and select **See details**. If you see tabs, open **Tools** or **Configuration**.

**2. Find the tools**

Find **Tool permission restrictions** or **Tool permissions**. If no tools are listed, connect your own Microsoft account first.

**3. Set each limit**

Select one of the buttons in a tool's row. Hover over a button to see its name:

* **Always allow**: members can choose how Claude uses the tool, as far as your other settings and Anthropic's limits allow, and in **Auto** Claude can use it without asking. If a member chose **Always allow** for the tool before, Claude can stop asking them right away.
* **Always ask** (previously **Needs approval**): in a conversation, Claude asks at least the first time it uses the tool, and members can't choose **Always allow** for it
* **Blocked**: Claude can't use the tool through this connector for any member

Members can choose something stricter for themselves. To turn on a tool that's blocked, select **Always ask** or **Always allow** for it. To undo your choice, select **X** (**Use connector default**) in the tool's row.

Scheduled tasks in the cloud may wait for approval or finish without a tool set to **Always ask**. To keep scheduled tasks from using a tool, select **Blocked**.

To tell members when Claude asks them first, share [Approve changes in Microsoft 365](https://claude.com/docs/connectors/microsoft/365.md#approve-changes-in-microsoft-365).

### Block content by sensitivity label

Sensitivity label blocking is available on Enterprise plans, with some exceptions. A Claude Owner or Primary Owner connects the organization's Microsoft Entra tenant and chooses Microsoft Purview sensitivity labels under [**Organization settings > Data and privacy**](https://claude.ai/admin-settings/data-privacy-controls). The connector then refuses Word, Excel, PowerPoint, PDF, and MP4 files in SharePoint and OneDrive, and Outlook email, with those labels, and items it checks whose label it can't determine, for everyone who connects with a work or school account from that tenant. If Microsoft reports no label for a labeled file, Claude can still read that file.

For the settings to check and what label blocking doesn't cover, see [Block files and email from Claude by sensitivity label](https://support.claude.com/en/articles/18549037) in the help center.

## Limit who can connect

After your tenant approves the connector, you can choose which people in it can connect. Follow these steps as a Microsoft Entra administrator:

**1. Open the app**

Go to the [Microsoft Entra admin center](https://entra.microsoft.com), open **Enterprise applications**, and select **M365 MCP Server for Claude**. If it isn't in the list, remove the application type filter.

**2. Assign people**

Under **Users and groups**, add the people or groups who can connect.

**3. Require assignment**

Open **Properties** and set **Assignment required?** to **Yes**.

**4. Repeat for the second app**

Do the same for **M365 MCP Client for Claude**, with the same people and groups.

To let everyone in your tenant connect again, set **Assignment required?** to **No** for both apps.

## Revoke a Microsoft permission

You can revoke permissions your tenant approved, such as the three Claude needs to start chats and send messages in Teams: `ChatMessage.Send`, `ChannelMessage.Send`, and `Chat.Create`.

> [!NOTE]
>
> Before you revoke a permission, check these points:
>
> * **Another permission can cover the same tool**: for example, Outlook search can keep working through `Mail.ReadWrite` after you revoke `Mail.Read`
> * **The admin consent links bring every permission back**: to undo a revoke, open a link or select **Grant admin consent**, which approve every permission the connector requests. Afterward, revoke again what you want to leave out.

Follow these steps as a Microsoft Entra administrator:

**1. Open the app's permissions**

Go to the [Microsoft Entra admin center](https://entra.microsoft.com), open **Enterprise applications**, and select **M365 MCP Server for Claude**. If it isn't in the list, remove the application type filter. Then open **Permissions**.

**2. Revoke the permission**

On the **Admin consent** tab, find the permission under **Microsoft Graph**. Open the menu next to it, select **Revoke permission**, and confirm.

This revokes the permission for your tenant. People listed on the **User consent** tab keep their own grants, which you remove with [Microsoft Graph or PowerShell](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/manage-application-permissions).

A tool that needs the permission can fail with an error, such as "Failed to call tool". On Team and Enterprise plans, to keep Claude from trying it, also [set the tool to **Blocked**](#set-a-limit-for-each-tool).

## Check your Microsoft 365 setup

Try the connector before you announce it, or ask a member to. To check your setup, follow these steps:

**1. Connect an account**

Follow [Connect your account](https://claude.com/docs/connectors/microsoft/365.md#connect-your-account) with a work or school account.

**2. Ask about something you can check**

Start a new conversation. Select **+**, find **Microsoft 365** under **Connectors** or **Plugins**, and turn it on. Then ask Claude to find a document you know is in SharePoint. Compare the answer with SharePoint.

**3. Try a write action**

If write tools are on, ask Claude, "Draft an email to myself, but don't send it." Then look for the draft in Outlook.

If Claude finds the document and the draft is in Outlook, send your members [Microsoft 365 connector](https://claude.com/docs/connectors/microsoft/365.md) so they can connect too. If either request fails on a Team or Enterprise plan, [check the Microsoft permissions](#check-the-microsoft-permissions).

## Remove Microsoft 365

To remove the connector for everyone in a Team or Enterprise organization, go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors), open the menu in the **Microsoft 365** row, and select the option that removes it, such as **Remove from your team** or **Remove from your organization**, then confirm. To bring it back, [add it again](#add-the-connector-for-your-organization) and check your tool limits.

## Next steps

* [Microsoft 365 connector](https://claude.com/docs/connectors/microsoft/365.md): connect an account, see what Claude can do, and choose when it asks first
* [Microsoft 365 connector security guide](https://support.claude.com/en/articles/12684923-microsoft-365-connector-security-guide): read how the connector handles sign-in, Conditional Access, and data
* [Set up the Microsoft 365 connector](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector): check the changes to write tools, and troubleshoot the connector
