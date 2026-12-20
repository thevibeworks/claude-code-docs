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

# Admins

> Tenant administrator access: what it grants, who can be added, how to add or remove an administrator, and the safeguards on the list.

> **Who this is for:** Tenant administrators who manage who else has tenant-level administrative access.

## How tenant admin access works

**Tenant administrator** is a specific membership list, separate from any role someone holds inside an organization. Being on this list grants access to every page in the tenant admin portal: creating organizations, configuring sign-in and provisioning, writing routing rules, distributing seats, setting spend caps, and setting tenant-wide configuration. It also lets the person open any organization's admin view and act on that organization's behalf.

Adding someone here doesn't make them an owner of any organization, and making someone an organization owner doesn't put them on this list. A tenant administrator doesn't have to belong to any organization or hold a seat. An administrator in no organization shows as **No organization** here and can't use Claude until they [join one](https://claude.com/docs/government/tenant-admin/identity-and-access.md#accounts-in-no-organization).

Tenant administrators get an email when one of them adds or removes an administrator. They also get one when [directory sync](https://claude.com/docs/government/tenant-admin/identity-and-access.md#scim-provisioning) changes the address of a tenant administrator or Primary Owner, or turns a tenant administrator's account off or on.

## Adding a tenant administrator

In the **Add admin** section, start typing a name or email address and select the person from the results, then click **Grant admin** and confirm. The change takes effect immediately; the next time that person loads the portal, the tenant admin view is available to them. Adding tenant administrators is self-service and does not require any action from Anthropic.

The search covers everyone in your tenant with an active account, whatever their role.

Until [single sign-on](https://claude.com/docs/government/tenant-admin/identity-and-access.md#single-sign-on) is connected, you can also add someone who has no account yet. Enter their address at a [verified domain](https://claude.com/docs/government/tenant-admin/identity-and-access.md#domains) under **Not in the search? Add by email address** and click **Add tenant admin**. Then ask them to request an [emailed sign-in link](https://claude.com/docs/government/tenant-admin/identity-and-access.md#emailed-sign-in-link).

## Removing a tenant administrator

Click **Remove** next to a name to revoke their tenant admin access. The change takes effect immediately. The person keeps their account and whatever organization role they have, but loses access to this portal. Unless they are an organization's [Primary Owner](https://claude.com/docs/government/org-admin/users.md#understanding-roles), they can also no longer use an [emailed sign-in link](https://claude.com/docs/government/tenant-admin/identity-and-access.md#emailed-sign-in-link).

* You can't remove the last remaining tenant administrator. This protects your tenant from losing all administrative access.
* Once single sign-on is connected, you can't remove the last tenant administrator whose address is at a verified domain.
* You cannot remove yourself from the list. If your own access needs to be removed, ask another tenant administrator to do it.
* When an administrator leaves, remove them here. A deactivation from your directory doesn't take them off this list.
* Any [admin API key](https://claude.com/docs/government/org-admin/admin-api-keys.md#rotate-or-revoke-a-key) that a removed administrator created or was given keeps working until you revoke it.
* If the only person on this list leaves your agency or loses account access, contact Anthropic to have a new tenant administrator appointed.

## Emails from Anthropic

Anthropic emails administrators about service incidents and product updates. These emails show **Claude for Government** as the sender and come from the same address as [emailed sign-in links](https://claude.com/docs/government/tenant-admin/identity-and-access.md#emailed-sign-in-link).
