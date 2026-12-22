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

# Moving from Claude for Government Web

> Find answers to the questions agencies ask most often when moving from Claude for Government Web to Claude Desktop.

> **Who this is for:** Administrators and IT staff at an agency that used Claude for Government Web (the web app) and is moving its users to Claude Desktop connected to Claude for Government. If you use Claude but don't administer it, see [Import your data from Claude for Government Web](https://claude.com/docs/government/desktop/import.md) instead.

This page answers the questions that only come up during the move and links each one to the page with the detail. For anything specific to your agency's agreement, contact your Anthropic representative.

## What the move involves

* **Can users still open the web app?** No, Claude for Government Web is retired. Users can still [run the import](https://claude.com/docs/government/desktop/import.md).
* **Do users need the Claude Desktop app?** Yes. After the move, people use Claude in the Claude Desktop app (Chat, Cowork, and Code), which your IT team deploys, and use the browser only to sign in, view [their account](https://claude.com/docs/government/account/overview.md), and administer. See [Connect Claude Desktop to Claude for Government](https://claude.com/docs/government/deploy-desktop/configure.md).
* **What changes for users?** They work in the Claude Desktop app instead of a browser, and conversations, projects, and files are stored on each user's device, so projects aren't shared between people. Administrators can still give everyone in the tenant or in one organization the same skills by adding them as a plugin in the admin portal. See [Data storage and retention](https://claude.com/docs/government/security/security-and-data-handling.md#data-storage-and-retention), [Chat and Cowork differences](https://claude.com/docs/government/security/security-and-data-handling.md#chat-and-cowork-differences), and [Skills for administrators](https://claude.com/docs/government/desktop/skills.md#skills-for-administrators). For a team that used a shared project, see [Replace shared projects from Claude for Government Web](https://claude.com/docs/government/replace-shared-projects.md).
* **Does anything carry over from the web app?** Each user can copy their own conversations and projects with the [Claude for Government Web import](https://claude.com/docs/government/desktop/import.md). Roles and administrative settings aren't copied from the web app, so your administrators set up the admin portal themselves, starting with the [setup wizard](https://claude.com/docs/government/tenant-admin/setup-wizard.md).
* **Do Compliance API keys carry over from the web app?** No. Create a new key in the admin portal and point your SIEM or log tool at the new address. A tool left on the old address misses new events and may show no error. Event types and request parameters also differ from the web app's. See [Compliance API](https://claude.com/docs/government/org-admin/compliance-api.md).
* **Can the web app's application be deleted from your identity provider?** Check the **Single sign-on** card on [Identity and access](https://claude.com/docs/government/tenant-admin/identity-and-access.md#single-sign-on) first. If the card's **Redirect URI / ACS URL** appears in that application, Claude for Government signs people in through it. If the application is deleted, single sign-on stops for everyone, and removing users from it can stop theirs.
* **What does each user do?** Install or receive Claude Desktop, choose **Sign in with your organization**, and optionally [run the import](https://claude.com/docs/government/desktop/import.md).

## First sign-ins and the admin portal

* **Where is the admin portal?** In the browser, at your Claude for Government address followed by `/gateway`, not in the Claude Desktop app. See [The three views](https://claude.com/docs/government/overview.md#the-three-views) for which view each role opens.
* **How does the first administrator sign in, before single sign-on is connected?** On the sign-in page at your Claude for Government address followed by `/gateway`, which can email them a single-use sign-in link. See [Tenant setup wizard](https://claude.com/docs/government/tenant-admin/setup-wizard.md).
* **How are user accounts created?** At each person's first sign-in through a routing rule, or ahead of time through SCIM. See [Routing rules](https://claude.com/docs/government/tenant-admin/identity-and-access.md#routing-rules) and [How seats are assigned automatically](https://claude.com/docs/government/org-admin/seats.md#how-seats-are-assigned-automatically).
* **Single sign-on works, but users are told they haven't been added to an organization.** A routing rule must cover them. See [Routing rules](https://claude.com/docs/government/tenant-admin/identity-and-access.md#routing-rules) and the [Readiness](https://claude.com/docs/government/tenant-admin/readiness.md) page.

## Deployment and network

* **Is this a separate government app?** No, it's the same Claude Desktop app used everywhere. Managed settings that your IT team deploys connect it to Claude for Government, and until a device has them, the app shows the regular claude.ai sign-in. See [Deploy to your fleet](https://claude.com/docs/government/deploy-desktop/configure.md#deploy-to-your-fleet) and [Order of deployment](https://claude.com/docs/government/deploy-desktop/configure.md#order-of-deployment).
* **Which hosts must the firewall allow, and what if claude.ai is blocked?** See [Network egress, required domains, and proxies](https://claude.com/docs/government/security/security-and-data-handling.md#network-egress-required-domains-and-proxies) and [Network access](https://claude.com/docs/government/deploy-desktop/configure.md#network-access).
* **Can Chat be rolled out first and Cowork enabled later?** Yes. See [If some devices are not ready for Cowork](https://claude.com/docs/government/deploy-desktop/windows-checklist.md#if-some-devices-are-not-ready-for-cowork).

## The Claude for Government Web import

* **How do users bring over their conversations and projects?** Each user runs the import themselves, once their Claude Desktop is [up to date](https://claude.com/docs/government/desktop/import.md#before-you-begin). See [Import your data from Claude for Government Web](https://claude.com/docs/government/desktop/import.md).
* **Can administrators remind users to run the import?** Yes. Turn on the [**Show the Claude for Government Web import banner**](https://claude.com/docs/government/config/settings.md#show-the-claude-for-government-web-import-banner) switch on the **Config** page.
* **Is the import enabled in an organization that you add?** Not always. Move one person into the [new organization](https://claude.com/docs/government/tenant-admin/organizations.md#after-you-add-an-organization) first, and have them [start an import](https://claude.com/docs/government/desktop/import.md#run-the-import). If Claude Desktop doesn't offer it, ask your Anthropic representative to enable the import before you move in everyone else. When Anthropic enables it, Claude Desktop asks anyone already in that organization to restart within your [restart deadline](https://claude.com/docs/government/config/settings.md#restart-deadline-for-configuration-changes).
* **The Import & export page in Claude Desktop says import isn't enabled.** See [Troubleshooting](https://claude.com/docs/government/desktop/import.md#troubleshooting) on the import page.
* **What comes across, and how does a user redo an import?** See [Things to know](https://claude.com/docs/government/desktop/import.md#things-to-know) and [Remove an import](https://claude.com/docs/government/desktop/import.md#remove-an-import).

## Records from the web app

For a legal hold or records request that covers the web app, or to ask how long your agency's data is kept, contact your Anthropic representative.

* **Does Anthropic still have conversations from the web app?** Yes. Anthropic keeps conversations, projects, and files from the web app so that users can [import them](https://claude.com/docs/government/desktop/import.md).
* **Can administrators export users' conversations from the web app?** No. Each user imports their own after signing in with their work account, so have people import before they leave your agency.
* **Is an import a complete record?** No. It leaves out data such as files that a user added to a colleague's project. See [what the import copies](https://claude.com/docs/government/desktop/import.md) and [Things to know](https://claude.com/docs/government/desktop/import.md#things-to-know).
* **Can administrators download the web app's audit events or usage figures?** No. The [Compliance API](https://claude.com/docs/government/org-admin/compliance-api.md) and the [Analytics](https://claude.com/docs/government/org-admin/analytics.md) page don't include activity in the web app.

## Other questions

Everything that isn't specific to the move, such as single sign-on, SCIM, seats, usage limits, settings, and connectors, is in the [Claude for Government administrator guide](https://claude.com/docs/government/overview.md) and the pages listed beside it. Security and compliance reviewers start at [Security and data handling](https://claude.com/docs/government/security/security-and-data-handling.md). To report a problem, administrators contact their Anthropic representative or use the **Support** link in the admin portal footer, and service status is on [status.claude.com](https://status.claude.com) under Claude for Government.
