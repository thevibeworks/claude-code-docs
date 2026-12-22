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

# Deploy Claude for Microsoft 365 in Claude for Government

> Download the Claude for Microsoft 365 manifest from your Claude for Government host and deploy the add-in to users from the Microsoft 365 admin center.

> **Who this is for:** Microsoft 365 administrators who make the Claude for Microsoft 365 add-in available to agency users in Excel, Word, and PowerPoint.

In Claude for Government, Claude for Microsoft 365 is in early access. To request access for your agency, contact your Anthropic representative.

Claude for Microsoft 365 is an Office add-in that opens Claude in a pane beside the workbook, document, or presentation a user is editing. In Claude for Government, Office loads the add-in from your Claude for Government host, and the add-in sends its sign-in and chat traffic to that host. The host is written into the add-in's manifest, a small XML file that tells Office where to load the add-in from. You make the add-in available from the Microsoft 365 admin center by uploading the manifest and assigning it to users. Microsoft 365 Government tenants can't use the public add-in store, so you deploy the manifest yourself (see Microsoft's [guidance for Office Add-ins on government clouds](https://learn.microsoft.com/en-us/office/dev/add-ins/publish/government-cloud-guidance)).

The [Microsoft 365 connector](https://claude.com/docs/government/connectors/microsoft-365.md), which lets Claude Desktop read your agency's Outlook, OneDrive, SharePoint, and Teams content, is a separate feature with its own setup.

## Before you begin

Confirm each of the following before you deploy the manifest. Your agency's Claude for Government administrators handle the first two.

* **Claude for Microsoft 365 is turned on.** Check the **Claude for Microsoft 365** switch under [Product availability](https://claude.com/docs/government/config/settings.md#product-availability), for everyone or for [one group](https://claude.com/docs/government/config/overview.md#turn-a-feature-on-for-one-group). It is off by default. While it is off, users who sign in from the add-in are told that Claude for Microsoft 365 is not turned on for their organization.
* **User accounts exist.** The add-in signs users in to their Claude for Government accounts. Each user needs a [routing rule](https://claude.com/docs/government/tenant-admin/identity-and-access.md) that covers them and a [seat tier](https://claude.com/docs/government/org-admin/seat-tiers.md) with at least one model enabled.
* **Office is a supported version.** The add-in needs the Office builds listed under supported versions for [Excel](https://claude.com/docs/office-agents/excel.md#supported-versions), [Word](https://claude.com/docs/office-agents/word.md#supported-versions), and [PowerPoint](https://claude.com/docs/office-agents/powerpoint.md#supported-versions).
* **Devices can reach your Claude for Government host.** Office on every device must reach your Claude for Government host over HTTPS (port 443).
* **Devices can reach Microsoft's Office add-in library.** At startup the pane loads Microsoft's `office.js` library from one of these Microsoft hosts, chosen by the `?officecdn=` parameter you add when you [download the manifest](#download-the-manifest):
  * no `?officecdn=` parameter: `appsforoffice.microsoft.com`
  * `?officecdn=gcc`: `appsforoffice.gcc.cdn.office.net`
  * `?officecdn=gcch`: `appsforoffice.gcch.cdn.office.net`
  * `?officecdn=dod`: `appsforoffice.dod.cdn.office.net`
* **Your telemetry collector accepts the add-in's requests.** When a [**Telemetry endpoint**](https://claude.com/docs/government/config/settings.md#telemetry-endpoint) is set, the pane on each device sends its telemetry directly to that collector. The collector must be reachable from users' networks and must accept cross-origin requests from your Claude for Government host, which is the add-in's origin.
* **Your connectors accept the add-in's requests.** The pane on each device connects directly to every connector that applies to Claude for Microsoft 365 (see the [**Connectors** card](https://claude.com/docs/government/config/settings.md#tool-and-connector-cards)). Each connector must be reachable from users' networks and must accept cross-origin requests from your Claude for Government host, which is the add-in's origin.
* **Browsers can reach sign-in.** Sign-in happens in the user's default web browser, not in the pane. Browsers on each device must reach your Claude for Government host, the Claude for Government sign-in service (a separate host that your Anthropic representative provides), and your agency's identity provider. These are the same hosts [Claude Desktop sign-in](https://claude.com/docs/government/deploy-desktop/configure.md#before-you-begin) needs.
* **You can deploy add-ins in the Microsoft 365 admin center.** Users need the Microsoft 365 Apps versions and Exchange Online mailboxes listed in Microsoft's [requirements for Centralized Deployment](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/centralized-deployment-of-add-ins).

## Download the manifest

Your Claude for Government host serves the manifest at the fixed path `/office/manifest-fedstart.xml`. If you are unsure of your host, ask your Anthropic representative.

```text theme={null}
https://<claude-for-government-host>/office/manifest-fedstart.xml
```

If your tenant is in GCC High or DoD, add `?officecdn=gcch` or `?officecdn=dod` to the end of the address, and in GCC you can add `?officecdn=gcc`. Choose the cloud before your first deployment. To change it later, remove the add-in in the admin center, download the file again with the new parameter, and deploy the new file.

Open the address in a browser and save the file. Open the saved file and check that the `SourceLocation` line names your Claude for Government host. If it doesn't, contact your Anthropic representative. If your host answers to more than one name, pick one name and always download from it. The add-in's identity follows the host name in the address, so files downloaded under two names install as two separate add-ins.

The manifest installs Claude in Excel, Word, and PowerPoint and asks Office for permission to read and change the open document, which is how Claude edits the file a user is working in. The admin center and Office list the add-in as **Claude for Government**, and the ribbon button is labeled **Claude**.

## Deploy from the Microsoft 365 admin center

Microsoft doesn't offer its **Integrated apps** page in its [government clouds](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/test-and-deploy-microsoft-365-apps), so GCC, GCC High, and DoD tenants deploy from **Settings > Add-ins** (Microsoft's [Centralized Deployment](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/centralized-deployment-of-add-ins)). If your admin center shows **Integrated apps** instead, select **Settings > Integrated apps**, select **Upload custom apps**, and choose **Office Add-in** as the app type. In either case, upload the file you saved rather than entering its web address, so that Microsoft's service doesn't have to reach your Claude for Government host.

### Deploy from the Add-ins page

1. Sign in to the Microsoft 365 admin center for your cloud with an account that can deploy add-ins.
2. In the left pane, select **Show all**, then select **Settings > Add-ins**.
3. Select **Deploy Add-in**, then select **Next**.
4. Under **Deploy a custom add-in**, select **Upload custom apps**.
5. Choose the option to upload a manifest file from your device, browse to the `manifest-fedstart.xml` file you saved, and select **Upload**.
6. On the **Configure add-in** page, choose who gets the add-in: **Everyone**, **Specific users/groups**, or **Just me**. Deploying to yourself or a small group first lets you confirm the add-in works on a representative device before a wider rollout.
7. Select **Deploy**.

A deployment can take up to 24 hours to reach every assigned user, and users may need to restart the Office application before the add-in appears. To change who has the add-in or to remove it later, see Microsoft's [Manage add-ins in the Microsoft 365 admin center](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-addins-in-the-admin-center).

## What users see

Once the deployment reaches a user, a **Claude** button appears on the **Home** tab of the ribbon in Excel, Word, and PowerPoint. The add-in is also listed under **Admin Managed** in Office's add-ins window. Selecting the button opens the Claude pane, which shows a **Log in** button.

When the user selects **Log in**, the pane shows a short code and opens the Claude for Government sign-in page in the user's default browser. If the browser doesn't open, the user selects **Continue in browser** under the code. The code is valid for 10 minutes, after which the pane offers **Start over**. In the browser, the user:

1. Enters their agency email address.
2. Signs in through your agency's identity provider.
3. Acknowledges the U.S. Government system-use notification.
4. Checks that the code shown matches the one in the pane, then selects **Approve**.

When the user returns to the pane it shows **You're signed in**, and selecting **Continue** opens Claude. On a user's first sign-in the pane shows a short welcome and a notice to acknowledge before the chat box appears. For what users can do once signed in, see the Claude for Microsoft 365 guides for [Excel](https://claude.com/docs/office-agents/excel.md), [Word](https://claude.com/docs/office-agents/word.md), and [PowerPoint](https://claude.com/docs/office-agents/powerpoint.md). For the settings that apply to the add-in, see [Available settings](https://claude.com/docs/government/config/settings.md).

To confirm the deployment, sign in as a user you assigned the add-in to, then ask Claude a question about the open file and confirm it answers.
