---
title: Administering Claude
url: https://platform.claude.com/docs/en/manage-claude/administering-claude
description: Find out which kind of Claude organization you have, how its parts fit together, and where to start managing it.
---

The admin pages are for people who manage Claude for a company or team. A Claude Console organization is for building with the Claude API, and a Claude Enterprise organization is for using Claude apps such as claude.ai. The pages cover who can use your organization, what each member can do, what the organization spends, and what happens to its data. This page shows how an organization is arranged and where to start. To write code that calls Claude instead, see [Get started with Claude](https://platform.claude.com/docs/en/get-started).

## Which organization you have

Which pages apply to you depends on which kind of organization you have:

* **Claude Console organization:** You manage it in the [Claude Console](https://platform.claude.com/settings/organization).
* **Claude Enterprise organization:** You manage it from [Organization settings](https://claude.ai/admin-settings) in claude.ai.

A company with Claude Enterprise normally also has a **parent organization**. It holds linked organizations, which can be Claude Console or Claude Enterprise organizations. Single sign-on is set up on the parent for all of them. Some features, such as the Compliance API, are turned on once for the parent and apply to every linked organization. A Claude Console organization can also stand alone, with no parent.

![With Claude Enterprise, a parent organization holds linked organizations. A Claude Console organization holds workspaces.](https://platform.claude.com/docs/images/admin-organization-structure.svg)

The outer box is the parent organization, which comes with Claude Enterprise and is where single sign-on is set. It holds two boxes: a Claude Enterprise organization, with members, chats, projects, and files, and a Claude Console organization, with members, service accounts, and Developer API keys. The Claude Console organization holds two more: the default workspace, with files, batches, and limits, and other workspaces, with members, files, batches, and limits.

On a cloud platform, your cloud account’s access controls, such as identity and access management (IAM), determine who can use Claude. See your platform’s page, listed under [Claude API versus cloud platforms](https://platform.claude.com/docs/en/api/overview#claude-api-vs-cloud-platforms) on the API overview page.

## In a Claude Console organization

* **Members and roles:** Each member has one organization role, such as admin or developer, and a role in each workspace they can use. See the Admin API page’s [Organization roles and permissions](https://platform.claude.com/docs/en/manage-claude/admin-api#organization-roles-and-permissions) section and [Workspace roles and permissions](https://platform.claude.com/docs/en/manage-claude/workspaces#workspace-roles-and-permissions).
* **Workspaces:** Every organization has a default workspace. You can add more, such as one for each team or environment. A workspace you add can have its own members and its own spend and rate limits. Each request to Claude runs in one workspace, and the files and batches the request creates stay there.
* **Keys:** [Developer API keys](https://platform.claude.com/docs/en/manage-claude/api-keys) call Claude in one workspace or several. Console Admin API keys manage the whole organization, and only admins create them. See [Admin API keys and tokens](https://platform.claude.com/docs/en/manage-claude/admin-api-keys).
* **Service accounts:** A service account is an identity for a program instead of a person. Code that uses Workload Identity Federation or a service account key acts as a service account. See the Workload Identity Federation page’s [Service accounts](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#service-accounts) section.
* **Usage and cost:** The Claude Console’s [Usage page](https://platform.claude.com/spending/api-usage) and [Cost page](https://platform.claude.com/spending/cost) show what the organization uses and spends.
* **Compliance:** A Console Admin API key created after the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) is turned on can read activity records through it. See [Query the Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed).
* **Data:** [Data residency](https://platform.claude.com/docs/en/manage-claude/data-residency) sets where inference runs and where data is stored. See [API and data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention) for how long Anthropic keeps data, including zero data retention.

To set up a Claude Console organization by hand, start with [Workspaces](https://platform.claude.com/docs/en/manage-claude/workspaces). To choose how your code calls Claude, see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication).

## In a Claude Enterprise organization

* **Members and roles:** Each member has one Claude Enterprise organization role, such as primary owner, organization owner, or user. Groups, which connect members to custom roles, belong to the parent organization. See the User management page’s [Organization roles](https://platform.claude.com/docs/en/manage-claude/user-management#organization-roles) and [Groups and roles](https://platform.claude.com/docs/en/manage-claude/user-management#groups-and-roles) sections.
* **Usage:** The [Analytics dashboard](https://claude.ai/analytics) in claude.ai shows how people use Claude.
* **Compliance:** The [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) reads records for audits.
* **Keys:** An Enterprise Admin API key manages the organization through the APIs its scopes cover. See [Create a key for a Claude Enterprise organization](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization).

To set up a Claude Enterprise organization, start in its [Organization settings](https://claude.ai/admin-settings) in claude.ai.

## Manage your organization from code

First, get a credential, and then use the API for the job:

<CardGroup cols={2}>
  <Card title="Admin API keys and tokens" icon="key" href="https://platform.claude.com/docs/en/manage-claude/admin-api-keys">
    Get the credential a program uses to manage either kind of organization.
  </Card>

  <Card title="Usage and Cost Analytics API" icon="chart" href="https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api">
    Report token usage and cost for either kind of organization.
  </Card>

  <Card title="Admin API" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/admin-api">
    Manage a Claude Console organization’s members, workspaces, and Developer API keys.
  </Card>

  <Card title="User management" icon="building" href="https://platform.claude.com/docs/en/manage-claude/user-management">
    Manage a Claude Enterprise organization’s members and groups with the Admin API.
  </Card>

  <Card title="Analytics APIs" icon="gauge" href="https://platform.claude.com/docs/en/manage-claude/analytics-api">
    Report either Claude Code use or how people use Claude in Claude Enterprise.
  </Card>

  <Card title="Compliance API" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/compliance-api">
    Read activity records. In Claude Enterprise, also read chats and files.
  </Card>
</CardGroup>
