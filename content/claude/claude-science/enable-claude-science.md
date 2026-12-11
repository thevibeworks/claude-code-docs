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

# Manage access to the Claude Science desktop app

> Manage access to the Claude Science desktop app on Team and Enterprise plans: who can use it, and how to turn it on or off.

> [!WARNING]
>
> Access to Claude Science is moving from the standalone Claude Science desktop app into Claude. The app works until December 16, 2026 (January 8, 2027 for Enterprise). **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

The Claude Science desktop app is off by default for Team and Enterprise organizations, and on by default for organizations on the [Claude Team plan for scientists](https://claude.com/programs/team-plan-for-scientists). Turning it on in **Organization settings** > **Claude Science** opens a short dialog that covers who gets access and which connectors to turn on. You can change any of it later on the same page, which also holds the other [organization settings](https://claude.com/docs/claude-science/admin-controls.md#organization-settings) for Claude Science: which connectors, skills, compute, network access, and memory members can use, and whether members can access previously saved Claude Science work.

## Availability

Claude Science is in beta. New sign-ins to the Claude Science desktop app are ending, so a member may have to meet the [sign-in requirement](https://claude.com/docs/claude-science/overview.md#requirements): having used the app before. The plan, the organization setting, and a member's role then decide whether that member has access.

| Plan | Claude Science desktop app access, for members and accounts that meet the sign-in requirement |
| - | - |
| Team | Off; turn on in **Organization settings** |
| Claude Team plan for scientists | On; turn off in **Organization settings** |
| Enterprise | Off; turn on in **Organization settings** |
| Pro, Max, and Ultra | On; no admin action needed |
| Free | Not available |

On the Claude Team plan for scientists, members who meet the sign-in requirement can sign in with their claude.ai account without any admin action. An Owner or Primary Owner can [turn Claude Science off](#turn-off-claude-science) or change the other [organization settings](https://claude.com/docs/claude-science/admin-controls.md#organization-settings) at any time in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science). The **PubMed**, **Clinical Trials**, **ChEMBL**, and **bioRxiv** connectors aren't added to your organization automatically (see [Set up connectors](#set-up-connectors)).

If your organization has HIPAA compliance enabled, Claude Science app access is off by default, whatever your plan. You can turn it on, but usage isn't covered under your Business Associate Agreement (BAA) and the app shouldn't be used with protected health information (PHI). These organizations also start with stricter organization settings (see [HIPAA organizations](#hipaa-organizations)).

## Turn on Claude Science

These steps are for the Claude Science desktop app. For the move to Claude, see the [migration FAQ for admins](https://claude.com/docs/claude-science/migration-faq-admins.md).

Go to **Organization settings** > **Claude Science**.\
Turn on the **Enable for your organization** toggle. The **Turn on Claude Science** dialog opens. If the toggle isn't on the page, look in a folded section for the Claude Science desktop app. Some organizations don't have one, such as Team and Enterprise organizations created after December 2, 2026. For those, see [Claude Science in Claude](https://claude.com/docs/claude-science-in-claude/overview.md).\
Complete each step of the dialog, described below, then select **Turn on Claude Science**. Nothing is saved until you do.\
Review the [organization settings](https://claude.com/docs/claude-science/admin-controls.md#organization-settings) below the toggle, which unlock once Claude Science is on.\
Members with access who meet the [sign-in requirement](https://claude.com/docs/claude-science/overview.md#requirements) can sign in with their claude.ai account on a computer where the app is installed.

You need an Owner or Primary Owner role to turn Claude Science on or off. If you have the Admin role, you can add members and assign seats, but you can't turn on Claude Science. Ask an Owner or Primary Owner to turn it on.

### Review role access

This step shows who gets access once Claude Science is on. Members with access may still have to meet the [sign-in requirement](https://claude.com/docs/claude-science/overview.md#requirements). On Team plans, everyone in your organization gets access automatically. On Enterprise plans, members in the built-in roles (User, Admin, Owner, and Primary Owner) get access automatically, and the step lists any custom roles that already include the **Claude Science** capability. To change which custom roles have access, select **Configure in role settings**, or continue and adjust roles later.

### Set up connectors

If you turn on the app only so that members can download their work, you can turn off the connectors that start selected in this step. The **PubMed**, **Clinical Trials**, **ChEMBL**, and **bioRxiv** rows are connectors Anthropic hosts. They start selected, and turning Claude Science on adds the selected ones to **Organization settings** > **Connectors** for your organization, which makes them available to members in Claude Science and in claude.ai.

On the Claude Team plan for scientists, Claude Science is on without the **Turn on Claude Science** dialog, so the **PubMed**, **Clinical Trials**, **ChEMBL**, and **bioRxiv** connectors aren't added to your organization automatically. To add them, go to [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science) and turn on their switches under **Featured connectors** (see [Featured connectors and skills](https://claude.com/docs/claude-science/admin-controls.md#featured-connectors-and-skills)).

The **PubMed**, **Clinical Trials**, **ChEMBL**, and **bioRxiv** rows are read-only if your organization has HIPAA compliance enabled or your role can't add connectors for the organization; add those connectors from **Organization settings** > **Connectors** after enabling. In an organization with HIPAA compliance enabled, the connectors that run on members' computers start off so you can turn on the ones you have reviewed.

By continuing, you represent that your team has the necessary rights to access these resources and you authorize Claude to do so on their behalf. You can review terms in Settings.

## Who gets access after you enable

Turning on the **Enable for your organization** toggle controls whether the Claude Science desktop app is accessible to your organization at all. Adding members or assigning seats doesn't turn it on. Once it's on, roles control which of the members who meet the [sign-in requirement](https://claude.com/docs/claude-science/overview.md#requirements) can use it:

Built-in roles include the Claude Science entitlement, so those members can sign in immediately on a computer where the app is installed.\
Custom roles (Enterprise plans only) need the **Claude Science** capability turned on. Members on a custom role without the capability see the app as unavailable even after you enable it for the organization.\
A custom role whose **Capability access** setting is **All capabilities** already includes Claude Science. The **All generally available** setting excludes beta capabilities such as Claude Science, so for those roles also turn on the **Claude Science** capability.

This is the same pattern as other Claude apps you enable per organization.

In a custom role, the **Claude Science** capability has other capabilities under it, one for each feature you can limit by role, such as SSH hosts, Modal, and memory. Turning on the **Claude Science** capability turns these on too, and you can then turn off the ones that role shouldn't have (see [Capabilities in custom roles](https://claude.com/docs/claude-science/admin-controls.md#capabilities-in-custom-roles)). Any that goes with an organization setting you can't turn on stays off.

## What members see

Once Claude Science is enabled and a member's role includes the entitlement, a member who meets the [sign-in requirement](https://claude.com/docs/claude-science/overview.md#requirements) can sign in with their claude.ai account on a computer where the app is installed. Other members may not be able to sign in to the app; they may be able to use Claude Science in Claude instead.

A member who is stopped at sign-in sees "Claude Science is moving into Claude" and a link to [claude.ai/science](https://claude.ai/science). If they still need the app, check these causes:

* **Access to the app has ended for your plan:** Send them [Get your work after app access ends](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).
* **The app is off:** Turn on the **Enable for your organization** toggle.
* **Their custom role lacks the capability (Enterprise plans):** Give the role access on the **Roles** page.
* **Their account hasn't used the app before:** They may need to switch to an account that has.

Requests for the app that members sent earlier stay on the [**Requests** tab](https://claude.ai/admin-settings/notifications?tab=requests) in **Organization settings**, under **Notifications** or the bell at the top. In Enterprise organizations that have **Home**, the tab is under **Home**.

Members who belong to more than one organization on claude.ai, such as a personal account alongside yours, need to choose your organization when claude.ai asks which one to connect. Before they select **Authorize**, they can also select **Switch organization** on the authorization screen to change that choice. A member who connects a Free personal account instead can't sign in with it. The message says "Claude Science isn't available on the Free plan, so this account can't sign in." They can select **Switch account** to sign in again and choose your organization.

## HIPAA organizations

Organizations with HIPAA compliance enabled can turn on Claude Science during the beta, but usage isn't covered under your BAA, so keep protected health information out of it. The **Turn on Claude Science** dialog opens with a step that says so. In its connectors step the local connectors start off, and you can turn on the ones you have reviewed. The Anthropic-hosted and directory connectors in that step are read-only because the dialog's quick-enable path doesn't include the per-connector HIPAA attestation, so add those from **Organization settings** > **Connectors** instead, where the attestation is required.

These organizations also start with stricter organization settings. Featured connectors and skills, SSH hosts, Modal, model endpoints, and memory are off until you turn them on (including for members who were already using them), custom connectors and access to previously saved Claude Science work can't be turned on, and the organization always manages the network allowlist. See [Defaults by plan](https://claude.com/docs/claude-science/admin-controls.md#defaults-by-plan).

## Turn off Claude Science

Go to **Organization settings** > **Claude Science** and turn off the **Enable for your organization** toggle. If it isn't on the page, look in a folded section for the Claude Science desktop app. Members can no longer sign in to the app, and members who are already signed in lose access within a few minutes. The app stops accepting new messages and shows a notice that Claude Science isn't available for their account. The other settings on the page keep their values and apply again when you turn Claude Science back on. Data already on members' computers stays there; see [How Claude Science works with your data](https://claude.com/docs/claude-science/how-claude-science-works-with-your-data.md) for details.
