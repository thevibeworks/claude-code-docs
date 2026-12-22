---
title: Enterprise Admin API key scopes
url: https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes
description: See what Enterprise Admin API key scopes allow, who can select them, and which organizations a key reaches.
---

This page lists scopes that an [Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization) can hold, what each one allows, and who can select it.

## Who can select which scopes

* **[Primary owner](https://platform.claude.com/docs/en/manage-claude/user-management#organization-roles):** They can select any scope.
* **Organization owner:** They can select only Compliance API scopes and only on a key for their own organization. For anything else, they need to ask the primary owner.

## Scopes by API

### Admin API user management

* `read:members`: List and look up members and invites; read roles and their permissions.
* `write:members`: Change member roles, remove members, [sign members out everywhere](https://platform.claude.com/docs/en/manage-claude/user-management#sign-a-member-out-everywhere) (in beta), and create and withdraw invites.
* `read:rbac_groups`: Read groups and their members.
* `write:rbac_groups`: Create, rename, and delete groups; add and remove group members.

For the endpoints these scopes cover, see [User management](https://platform.claude.com/docs/en/manage-claude/user-management).

### Admin API project tags

* `read:project_tags`: Read your organization’s tags, each tag’s list of values, and the tags set on each project.
* `write:project_tags`: Add values to a tag’s list; set or remove the tags on each project.

Both scopes act on projects across your organization, private projects included.

The Admin API for project tags is in beta. The Claude Help Center’s [Track spend by cost code with project tags](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags) article says which organizations can use project tags.

For the endpoints these scopes cover, see [Classify Claude Enterprise usage and cost with project tags](https://platform.claude.com/docs/en/manage-claude/project-tags).

### Admin API IP allowlist

* `read:ip_allowlist`: Read your organization’s IP allowlist.
* `write:ip_allowlist`: Read and replace your organization’s IP allowlist.

The [IP allowlist endpoints](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api) are in beta.

### Admin API Claude Academy enrollments

With the `read:academy` scope, a key can [read Claude Academy enrollments](https://platform.claude.com/docs/en/manage-claude/academy-enrollments), including members’ email addresses.

### Plugins API

* `read:plugins`: Read plugins and their settings, and download plugin files.
* `write:plugins`: Upload plugins and versions, choose which version members are served, delete plugins (members’ personal plugins included), and change installation settings.

For more on what each scope allows and which organizations it reads, see [Plugins API scopes](https://platform.claude.com/docs/en/manage-claude/plugins-api#scopes).

### Connectors API

* `read:connectors`: Read your organization’s connectors, what each custom role allows on them, members’ connector requests, and blocks.
* `write:connector_requests`: Approve and deny connector requests; set and remove blocks.

The Connectors API is in beta. For what its read endpoints return, see [Read connectors and connector requests](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#read-connectors-and-connector-requests).

### Claude Tag API

Claude Tag is Claude working as a teammate in Slack. A [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles) is a named set of access, such as connectors and repositories, that Claude can use in a Slack channel or workspace.

* `read:claude_tag`: Read Claude Tag’s Slack settings and Bundles.
* `write:claude_tag`: Set up and remove channels; change settings; change Bundles’ instructions, repositories, plugins, credentials, and domains; and attach and detach Bundles.

For the endpoints these scopes cover, see [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api).

### Claude Code Managed Settings API

* `read:claude_code_managed_settings`: Read these settings:

  * Whether Claude Code managed settings apply organization-wide or by group, and the group order
  * Each group’s settings
  * The default settings for everyone else

* `write:claude_code_managed_settings`: Make these changes:

  * Change whether Claude Code managed settings apply organization-wide or by group, and change the group order
  * Create, replace, and delete each group’s settings
  * Set, replace, and clear the default settings

The [Claude Code Managed Settings API](https://platform.claude.com/docs/en/api/beta/organization/claude_code/managed_settings) is in beta. These scopes act only on the organization you create the key in.

### Spend Limits API

* `read:spend_limits`: Read the spend limit that applies to each member; read members’ increase requests.
* `write:spend_limits`: Set or clear per-user spend limits; approve or deny increase requests.

For the endpoints these scopes cover, see [Spend Limits API](https://platform.claude.com/docs/en/manage-claude/spend-limits-api).

### Analytics APIs

* `read:analytics`: Read reports through these APIs:

  * Engagement, adoption, cost, and usage reports through the [Claude Enterprise Analytics API](https://platform.claude.com/docs/en/manage-claude/analytics-api)
  * Token usage and cost reports through the [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api)

### Compliance API

* `read:compliance_activities`: Read the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed).

* `read:compliance_user_data`: Read these records:

  * [Chats, files, projects, and artifacts](https://platform.claude.com/docs/en/manage-claude/compliance-content-data)
  * [Session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions)
  * [Organization users](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-organization-users)
  * [User preferences](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-user-preferences) (in beta)
  * [Group members](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-groups-and-members)

* `delete:compliance_user_data`: Delete chats, files, projects, project documents, and code artifacts, such as Claude Docs documents. Deleting a chat deletes its other artifacts, but not its code artifacts. See [Content that remains after a delete](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#content-that-remains-after-a-delete) on the Retrieve and delete chats, files, and projects page.

* `read:compliance_org_data`: Read these records and call these endpoints:

  * [Organization metadata](https://platform.claude.com/docs/en/manage-claude/compliance-org-data): names, types, roles, and groups
  * Effective settings
  * [Security posture](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference)
  * Every Plugins API `GET` endpoint
  * Every [Connectors API](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#read-connectors-and-connector-requests) `GET` endpoint (in beta)

For the endpoints these scopes cover, see [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api). These scopes work only while the Compliance API is on.

### Across several APIs

* `read:org_audit`: Call these endpoints:

  * Every read endpoint of Admin API user management
  * Every read endpoint of the Compliance API
  * Every Plugins API `GET` endpoint
  * Every [Connectors API](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#read-connectors-and-connector-requests) `GET` endpoint (in beta)
  * The [IP allowlist](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api) read endpoint (in beta)

Where the Compliance API is enabled, this scope reads members’ chats, files, projects, artifacts, and session transcripts.

`read:org_audit` is read-only and meant for security audits. It doesn’t cover the other APIs on this page, such as the Spend Limits API or the analytics APIs.

## Scopes that work together or have limits

* **Scopes from several APIs:** One key can hold scopes from several APIs, such as `read:analytics` and `read:spend_limits`.
* **Write and delete scopes:** The write and delete scopes on this page don’t cover read endpoints, except `write:ip_allowlist`. To call those too, also select the read scope, such as `read:plugins` with `write:plugins`.
* **The `managed` role:** To assign the [`managed` role](https://platform.claude.com/docs/en/manage-claude/user-management#organization-roles) on a role change or an invite, select both `write:members` and `write:rbac_groups`. The same pair assigns groups on an invite.
* **Security posture attestations:** With `read:org_audit` or with both `read:compliance_user_data` and `read:compliance_org_data`, a key also reads who made a [Security posture attestation](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference#who-attested-and-comments) where the endpoint returns it for the organization.

## Which organizations a key reaches

Most scopes act only on the organization you create the key in. A Claude Enterprise organization normally belongs to a [parent organization](https://platform.claude.com/docs/en/manage-claude/administering-claude#which-organization-you-have), which can hold several linked organizations. Keys with Compliance API, group, or audit scopes can reach further:

* **Compliance API scopes:** On a new key, these reach all linked organizations only if you create it at admin.claude.com. See [Keys under Centralized Management](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#keys-under-centralized-management).
* **Group scopes (`read:rbac_groups` and `write:rbac_groups`):** These scopes act on groups. Groups belong to the parent organization, and its linked organizations share them. For which keys can hold these scopes, see [Groups and roles](https://platform.claude.com/docs/en/manage-claude/user-management#groups-and-roles) on the User management page.
* **Audit scope (`read:org_audit`):** Only the primary owner can create a key with this scope. A new key reaches only the organization you create it in. A key that reaches all linked organizations can read the Compliance API of every linked organization and the Plugins API of any that has access to it. See [Reading another organization under the same parent](https://platform.claude.com/docs/en/manage-claude/plugins-api#reading-another-organization-under-the-same-parent) on the Plugins API page.
