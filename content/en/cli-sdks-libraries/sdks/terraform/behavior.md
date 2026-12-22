---
title: How the Terraform provider behaves
url: https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior
description: "Facts to look up about the Anthropic Terraform provider: where it finds credentials, what destroy does, and what state holds."
---

## Credential lookup order

The provider uses the first credential it finds, in this order:

1. `profile`, `api_key`, or `auth_token` in the provider block.
2. The `ANTHROPIC_API_KEY` environment variable.
3. The `ANTHROPIC_AUTH_TOKEN` environment variable.
4. The profile named by `ANTHROPIC_PROFILE`.
5. The [federation environment variables](https://platform.claude.com/docs/en/manage-claude/wif-reference#environment-variables).
6. The active profile.

## Organization pin

On the Claude API, every provider block requires `organization_id`. The cloud platforms use other arguments, as [Cloud platforms](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#cloud-platforms) describes. Find the ID on the [Organization settings](https://platform.claude.com/settings/organization) page in the Claude Console, or in the output of `ant auth status`.

Before it plans or applies anything, the provider confirms that its credentials belong to that organization, and stops if they don’t:

```text wrap
the configured credentials belong to organization 11111111-..., but the
provider is pinned to organization_id = 00000000-...; refusing to plan or
apply. Use credentials for that organization or update organization_id
```

If you switch organizations, the provider can stop with `Resource belongs to another organization`, but if the plan would create a resource again, applying it leaves the original outside Terraform.

The provider reads its `organization_id` and `workspace_id` arguments only from the provider block. The `ANTHROPIC_ORGANIZATION_ID` and `ANTHROPIC_WORKSPACE_ID` [federation environment variables](https://platform.claude.com/docs/en/manage-claude/wif-reference#environment-variables), and a profile file’s settings of the same names, belong to the credential. A profile’s `workspace_id`, for example, names the workspace to sign in to.

## Workspace pin

`workspace_id` is optional on the Claude API, and checks the workspace as well:

```hcl
provider "anthropic" {
  organization_id = "00000000-0000-0000-0000-000000000000"
  workspace_id    = "wrkspc_00000000000000000000000"
}
```

Find the ID under [Workspaces in the Claude Console](https://platform.claude.com/settings/workspaces).

The credential determines which workspace the provider acts in, and `workspace_id` only checks it. If the credential acts in a different workspace, the provider stops with an error. The exception is a [personal or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to the organization, which acts in the workspace that `workspace_id` names. If the key can’t use that workspace, the provider stops with an error.

Which workspace a credential acts in depends on its type and its [OAuth scopes](https://platform.claude.com/docs/en/manage-claude/wif-reference#oauth-scopes):

| Credential | Workspace that it acts in |
| ----- | ----- |
| Federation profile, unless its only scope is `org:admin` | Its rule’s workspace. If the rule covers all workspaces or more than one, the workspace in the profile file’s own `workspace_id` setting, not the provider block’s. |
| Login, unless its only scope is `org:admin` | The workspace that you picked when you signed in. Otherwise, the organization’s default workspace. To use another workspace, see [Switch between workspaces](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication#switch-between-workspaces). |
| Workspace-scoped [Developer API key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) | The workspace it’s scoped to. |
| Federation or login token whose only scope is `org:admin` | None. |
| Admin API key | None. |

The credentials in the last two rows are organization-level. A block that uses one can’t set `workspace_id`.

Some [personal keys and service account keys](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) are scoped to the organization, not to one workspace. The provider treats such a key as an organization-level credential unless the block sets `workspace_id`. With `workspace_id`, the key can also manage the [organization resources that accept it](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#credentials-for-each-resource).

A login with only `org:admin` isn’t tied to a workspace. A federation token with only that scope is tied to one, but you can’t pin it with `workspace_id`. For such a token to manage [organization webhooks](https://platform.claude.com/docs/en/manage-claude/organization-webhooks#before-you-begin), that workspace must be your organization’s [default workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#how-workspaces-work). The table’s first row says how a federation token gets its workspace.

## Resources and what `terraform destroy` does

For each resource’s arguments and attributes, see its reference page on the [Terraform Registry](https://registry.terraform.io/providers/anthropics/anthropic/latest/docs). The provider has more resource types than these docs cover, and the Registry lists them all. Some resources have [deletion protection](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#deletion-protection), which is on by default. While it’s on, `terraform destroy` stops with an error instead of doing what the following tables say.

### Organization resources

The organization resources manage your organization’s [workspaces](https://platform.claude.com/docs/en/manage-claude/workspaces) and their members, its [service accounts and federation rules](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation), its [encryption keys](https://platform.claude.com/docs/en/manage-claude/cmek), and its [OpenTelemetry destinations](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api). They call the [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api). For the rest of the Admin API, such as Developer API keys, invites, and usage reports, call it directly. For a full example, see [Example: a team’s workspace and CI identity](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#example-a-teams-workspace-and-ci-identity).

| Resource | `terraform destroy` |
| ----- | ----- |
| `anthropic_workspace` | Archives the workspace and its Developer API keys permanently. |
| `anthropic_workspace_member` | Removes the user from the workspace. |
| `anthropic_service_account` | Archives the service account permanently. |
| `anthropic_workspace_service_account` | Removes the service account from the workspace. In the [default workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#how-workspaces-work), destroy only sets the account’s role back to `workspace_user`. |
| `anthropic_federation_issuer` | Archives the issuer permanently. |
| `anthropic_federation_rule` | Archives the rule permanently. |
| `anthropic_federation_rule_workspace` | Disables the rule in that workspace. A rule with `applies_to_all_workspaces` set to `true` stays enabled there, as [Federation rules](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#federation-rules) describes. |
| `anthropic_external_key` | Deletes the key configuration, but only while no workspace, archived or not, uses the key. Attaching the key to a workspace is one-way. To stop managing the key, use a `removed` block with `lifecycle { destroy = false }`. |
| `anthropic_telemetry_destination` | Deletes the destination. |

Use `anthropic_workspace_member` for people with an organization role such as user or developer. Organization admins and billing members already hold a role in every workspace. The API rejects adding them to a workspace or removing them from one.

The `anthropic_beta_claude_tag_*` resources manage Claude Tag in Slack for a Claude Enterprise organization. They take an Enterprise Admin API key, not the credentials under [Credentials for each resource](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#credentials-for-each-resource). Give them a configuration or a provider block of their own, pinned to the Claude Enterprise organization. If other provider blocks share the configuration, set `profile` in each. Otherwise, those blocks can pick up the Enterprise Admin API key from `ANTHROPIC_API_KEY` (see [Multiple identities](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#multiple-identities)). See [Manage Claude Tag with Terraform](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform).

### Managed Agents resources

These resources set up Claude Managed Agents in the workspace that the provider acts in. You create them once, and they last across sessions. For the concepts, see the [Claude Managed Agents overview](https://platform.claude.com/docs/en/managed-agents/overview).

| Resource | `terraform destroy` | Pages that show it in Terraform |
| ----- | ----- | ----- |
| `anthropic_beta_agent` | Archives the agent permanently, and its deployments with it. | [Define your agent](https://platform.claude.com/docs/en/managed-agents/agent-setup), [Tools](https://platform.claude.com/docs/en/managed-agents/tools), [MCP connector](https://platform.claude.com/docs/en/managed-agents/mcp-connector), [Multiagent orchestration](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration) |
| `anthropic_beta_environment` | Deletes the environment. | [Cloud environment setup](https://platform.claude.com/docs/en/managed-agents/environments) |
| `anthropic_beta_vault` | Deletes the vault. | [Authenticate with vaults](https://platform.claude.com/docs/en/managed-agents/vaults) |
| `anthropic_beta_vault_credential` | Deletes the credential. | [Authenticate with vaults](https://platform.claude.com/docs/en/managed-agents/vaults) |
| `anthropic_skill` | Deletes the skill and all of its versions. | [Skills](https://platform.claude.com/docs/en/managed-agents/skills) |
| `anthropic_beta_memory_store` | Deletes the store. | [Using agent memory](https://platform.claude.com/docs/en/managed-agents/memory) |
| `anthropic_beta_memory` | Deletes the document. | [Using agent memory](https://platform.claude.com/docs/en/managed-agents/memory) |
| `anthropic_beta_deployment` | Archives the deployment permanently, which ends its schedule. | [Scheduled deployments](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments) |

Each `beta_` type calls a beta API. The provider sends any [beta header](https://platform.claude.com/docs/en/api/beta-headers) that every call to the API needs. To send another, such as one that a single argument needs, list it in the type’s `betas` argument, if it has one.

## Credentials for each resource

This table shows which credentials the resources on this page accept on the Claude API.

| Resources | Federation profile | Login | Workspace-scoped [Developer API key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) | [Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys) |
| ----- | ----- | ----- | ----- | ----- |
| [Managed Agents resources](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#managed-agents-resources) | [Rule with `workspace:developer`](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#run-terraform-from-a-pipeline). No other scope works. | With the default scopes, as [Run Terraform at a terminal](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#run-terraform-at-a-terminal) describes.<br />`--scope org:admin` replaces them. | Yes | No |
| [Organization resources](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#organization-resources): workspaces, workspace members, external keys, OpenTelemetry destinations, and organization user data sources | [Rule with `org:admin`](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#organization-credentials) | [`--scope org:admin`](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#organization-credentials) | No | Yes, except for changes to OpenTelemetry destinations. |
| [Organization resources](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#organization-resources): service accounts, workspace service accounts, federation issuers, federation rules, and federation rule workspaces | [Rule with `org:admin`](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#organization-credentials) | [`--scope org:admin`](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#organization-credentials) | No | No. These endpoints need an `org:admin` token. |

In this table, a token from the [federation environment variables](https://platform.claude.com/docs/en/manage-claude/wif-reference#environment-variables) counts as a federation profile. A token in `ANTHROPIC_AUTH_TOKEN` or the block’s `auth_token` counts as the credential that it came from.

A login acts with your own role. To create, change, or destroy agents, deployments, vaults, vault credentials, or environments, you need at least a developer role. That role can be in the organization or in the workspace that the login acts in, where Workspace Limited Developer also counts. With a lower role, such as user or billing, you can read these resources, but the API refuses those changes. A login needs no developer role for memory stores and memories. For skills, it needs at least a developer role, even to read them. A [personal key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to a workspace is limited by your role too, including on skills and on reading environments.

Some changes need the Claude Console even with `org:admin`, such as managing a federation rule that grants that scope. For the list, see [Permissions and constraints](https://platform.claude.com/docs/en/manage-claude/wif-admin-api#permissions-and-constraints).

If your federation profile or login lacks `org:admin`, the API returns “not found” for service accounts, workspace service accounts, and federation resources. You get the same answer if your login holds `org:admin` but the person it belongs to is no longer an organization admin. An API key gets a clear refusal instead.

If Terraform already manages any of these resources, it can’t tell whether they still exist. `terraform plan`, `terraform apply`, and `terraform destroy` stop with an error such as “Cannot tell whether the resource exists” and keep the resources in state.

To fix the error, give the provider block that manages the resources a credential with `org:admin`, and then run the command again. The credential’s user or service account needs the admin organization role. For instructions, see [Organization credentials](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#organization-credentials).

A [personal or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to the organization can’t manage Managed Agents resources through the provider. It also can’t manage service accounts, workspace service accounts, or federation resources. To manage workspaces, workspace members, and external keys, its user or service account needs the admin organization role. The key can read OpenTelemetry destinations but can’t create, change, or destroy them. If an apply revokes the credentials that a destination uses at your observability platform, the key can’t give the destination new ones. The destination’s exports then stop.

The limit on Managed Agents resources doesn’t apply if the provider block sets [`workspace_id`](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#workspace-pin).

## Resources on each cloud platform

On Claude Models on Google Cloud (Anthropic managed) and Claude Platform on AWS, the provider block’s `workspace_id` names the workspace that the provider acts in, in place of `organization_id`. That workspace must exist before you run `terraform plan`. Your cloud’s IAM, not `workspace_id`, determines what your cloud credentials can reach.

### Claude Platform on AWS

Of the resources in the tables under [Resources and what `terraform destroy` does](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#resources-and-what-terraform-destroy-does), you can use these on this platform, and any data sources they have:

* `anthropic_workspace`
* `anthropic_external_key`
* `anthropic_telemetry_destination`
* `anthropic_beta_agent`
* `anthropic_beta_environment`
* `anthropic_beta_vault`
* `anthropic_beta_vault_credential`
* `anthropic_skill`
* `anthropic_beta_memory_store`
* `anthropic_beta_memory`

You can also use these:

* `anthropic_beta_skill`
* `anthropic_beta_telemetry_destination`
* `anthropic_beta_workspace`
* `anthropic_compliance_settings`
* The `anthropic_models` data source

### Claude Models on Google Cloud (Anthropic managed)

Of the resources in the tables under [Resources and what `terraform destroy` does](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#resources-and-what-terraform-destroy-does), you can use these on this platform, and any data sources they have:

* `anthropic_workspace`
* `anthropic_external_key`
* `anthropic_telemetry_destination`
* `anthropic_beta_agent`
* `anthropic_beta_environment`
* `anthropic_beta_vault`
* `anthropic_beta_vault_credential`
* `anthropic_skill`
* `anthropic_beta_memory_store`
* `anthropic_beta_memory`
* `anthropic_beta_deployment`

You can also use these:

* `anthropic_beta_skill`
* `anthropic_beta_telemetry_destination`
* `anthropic_beta_workspace`
* `anthropic_compliance_settings`
* The `anthropic_models` data source
* The `anthropic_rate_limits` data source
* The `anthropic_workspace_rate_limits` data source

### Claude Managed Agents on Amazon Bedrock

On this platform, you can use these resources and their data sources:

* `anthropic_beta_bedrock_agent`
* `anthropic_beta_bedrock_memory_store`
* `anthropic_beta_bedrock_memory`

Here, `workspace_id` names an Amazon Bedrock project, as [Claude Managed Agents on Amazon Bedrock](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication#claude-managed-agents-on-amazon-bedrock) describes. `terraform destroy` archives an agent permanently and deletes a memory store or a memory. Agents and memory stores have [deletion protection](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#deletion-protection).

## Deletion protection

While `deletion_protection` is on, the provider stops with an error instead of destroying or replacing a resource. If `terraform destroy` or a deleted resource block would destroy a protected resource, the plan fails and nothing is destroyed. Resources such as `anthropic_workspace`, `anthropic_service_account`, `anthropic_federation_rule`, and `anthropic_skill` have this argument, and each one’s page on the [Terraform Registry](https://registry.terraform.io/providers/anthropics/anthropic/latest/docs) shows it. It defaults to `true`, including for a resource that you import or that an earlier provider build created.

The provider reads the setting from state, so one apply can’t both turn protection off and destroy the resource. For the same reason, and unlike `lifecycle { prevent_destroy = true }`, protection still holds after you delete the resource block. For the steps, see [Destroy or replace a protected resource](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/operations#destroy-or-replace-a-protected-resource).

### Forced replacements

Some changes to your configuration replace a resource. While protection is on, a plan that includes such a change fails.

Terraform doesn’t tell the provider when it forces a replacement through `-replace`, `replace_triggered_by`, or a tainted resource. While protection is on, the apply fails even if the plan ran without errors. Before the apply stops, it can destroy resources that depend on the protected resource. To turn protection off first, see [Destroy or replace a protected resource](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/operations#destroy-or-replace-a-protected-resource).

### Service account name clash

In a forced replacement of a service account that has `create_before_destroy`, Terraform creates the new account before it archives the old one. Two service accounts that aren’t archived can’t share a name, so creating the new account fails. Give the new account a different `name` in the apply that replaces the old one. To rename an account, see [Rename a service account](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/operations#rename-a-service-account).

## Agent versions

Every change to an agent publishes a new version. The `version` attribute starts at 1 and increases with each apply that changes the agent. A session that names only the agent’s ID uses the latest version. A session that also names a version stays on that version.

## Multiagent settings

An agent’s `multiagent` argument takes an object whose one key is a dated type name: `multiagent = { multiagent_20261001 = { ... } }`. With the `multiagent_20261001` type, an agent can hand work to subagents, start workflow runs, and consult an advisor model. The type’s settings, `subagents`, `workflows`, and `advisor`, go inside the `multiagent_20261001` object. See [Multiagent orchestration](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration) for what each setting does.

`subagents.enabled.predefined_agents` lists the agents that the agent can delegate to, and `workflows.enabled.predefined_agents` lists the agents that a workflow can use. Both settings take the same shape: `subagents = { enabled = { predefined_agents = [...] } }`.

To turn a setting off, write `disabled = {}` inside it, as in `workflows = { disabled = {} }`. If you remove `subagents`, `workflows`, or `advisor` from your Terraform configuration, the agent keeps the value that it has.

### Entries that name an agent

An entry that names an agent takes the shape `{ agent = { id = ..., version = ... } }`. Each entry in either list determines which version of its agent runs:

* An entry such as `{ agent = { id = anthropic_beta_agent.researcher.id, version = anthropic_beta_agent.researcher.version } }` tracks the researcher, so an apply that changes the researcher also updates the list.
* An entry with only an `id` gets the agent’s latest version when you first apply the entry. It gets the latest version again whenever the entry’s position in the list changes, as when you add or remove an entry above it. It stays on its version when the agent gets a new one.
* An entry with a literal `version` stays pinned to that version.

A `{ self = {} }` entry lets the agent delegate to copies of itself.

## Skill files

`anthropic_skill` publishes a folder of files as a skill. Each `file` block sets `path`, the file’s path in the skill, and exactly one of these:

* `source`, the path of a file on disk. Binary files work.
* `content`, text written in the configuration.

Every `file` block’s `path` starts with the same top-level folder, and `SKILL.md` sits directly inside it, as in `my-skill/SKILL.md`. The folder’s name must match the `name` in the `SKILL.md` frontmatter.

Changing `display_name` or the `name` in `SKILL.md` replaces the skill, which deletes all of its versions. Turn off [deletion protection](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#deletion-protection) before you make either change.

### Skill versions

Each apply that changes a file publishes a new version, and `latest_version_id` shows the newest one. An agent that lists the skill in its `skills` argument without a `version` uses the latest version.

## Deployments

### Deployment versions

`agent` names the agent and, optionally, its version, as in `agent = { agent = { id = anthropic_beta_agent.reporter.id, version = anthropic_beta_agent.reporter.version } }`. With `version` set this way, an apply that changes the agent also moves the deployment to the new version. Without `version`, the deployment stays on its version when the agent gets a new one.

### Paused deployments

A run of an `anthropic_beta_deployment` can fail in a way that retrying won’t fix, such as when its environment or vault was archived or deleted. The API then pauses the deployment, and Terraform doesn’t resume it. The read-only `status` shows `paused`, with the reason in `paused_reason`. Fix the cause, and then unpause the deployment, as [Managing deployment lifecycle](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments#managing-deployment-lifecycle) describes.

## Changes made outside Terraform

### Federation rules

A rule’s own `workspace_id` enables the rule in one workspace. Each `anthropic_federation_rule_workspace` enables the rule in one more workspace.

While `applies_to_all_workspaces` is `true`, a rule is enabled in every workspace, whatever its `workspace_ids` list holds. Creating or destroying an `anthropic_federation_rule_workspace` then only edits that list, and so do the changes in the following table.

To limit the rule to specific workspaces, set `applies_to_all_workspaces` to `false` and set the rule’s own `workspace_id` in the same apply. The rule is then enabled only in the workspaces on its `workspace_ids` list, which can hold more than the one that you set.

| Change that someone makes outside Terraform | What Terraform does |
| ----- | ----- |
| Someone disables the rule in the workspace that an `anthropic_federation_rule_workspace` names. | The next `terraform plan` shows the change. The next `terraform apply` enables the rule in that workspace again. |
| Someone enables the rule in another workspace. | Terraform does nothing, so the rule stays enabled in that workspace. A plain `terraform plan` reports no changes. `terraform plan -refresh-only` shows the added workspace in the rule’s `workspace_ids` attribute. The next `terraform apply` saves the new list in state, so no later plan shows the change. |

The [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) records each of these changes and who made it.

### Skill versions published elsewhere

If someone publishes a version of the skill outside Terraform, the next plan shows a “Skill changed outside Terraform” warning. The plan can’t show what changed in the skill’s files. Terraform proposes to publish your declared files as a new version, and the next apply does that. See [Skills](https://platform.claude.com/docs/en/managed-agents/skills).

### Memory documents that agents edit

Because agents edit documents during sessions, a configuration that also manages a document’s content can overwrite their edits. For documents that agents own, add `lifecycle { ignore_changes = [content] }` to their `anthropic_beta_memory` resources. See [Using agent memory](https://platform.claude.com/docs/en/managed-agents/memory).

### Deleted or archived objects

If someone deletes or archives an object outside Terraform, the next plan warns that the object is gone and proposes to create it again. For service accounts, workspace service accounts, and federation resources, a federation profile or login without `org:admin` gets an error instead. See [Credentials for each resource](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/behavior#credentials-for-each-resource).

## State and plan output

Terraform stores everything you configure in plain text in its state, and plan output shows the same values, including in pull-request comments and CI logs. Marking a value as sensitive hides it from plan output, but Terraform still stores it in state.

For organization resources, state holds:

* The layout of your workspaces and service accounts
* Your federation issuers and rules
* The identifiers of your encryption keys
* Your OpenTelemetry destinations’ endpoint URLs and header names
* Members’ names, emails, and roles, if you use the `anthropic_organization_user` or `anthropic_organization_users` data source

It holds no secrets, but it shows which people and which service accounts can act in your organization.

For Managed Agents resources, state holds agent system prompts, custom tool schemas, memory content, and skill files written as `content`. For a skill file given as `source`, state stores only its hash. Vault credential secrets and a deployment’s GitHub repository token are the exceptions: they’re write-only arguments.

### Write-only arguments

The secret arguments of an `anthropic_beta_vault_credential`, such as `token_wo` and `secret_value_wo`, are write-only. Terraform sends a write-only value to the API but never stores it in state or plans. Declare the variables that supply these arguments with `ephemeral = true`, as [Keep state and plans safe](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/operations#keep-state-and-plans-safe) explains.

Terraform can’t detect when a write-only value changes, and the API never returns secrets.

Each write-only argument has a companion `_wo_version` argument, such as `token_wo_version`. To send a new value, for example after you rotate a secret, change its `_wo_version`.

### Vault credentials

The API matches a vault credential to an agent’s MCP server by URL alone, so the credential’s `mcp_server_url` must be the same URL as the agent’s `mcp_servers` entry. Where a service supports OAuth, prefer an `mcp_oauth` credential with a refresh token over a long-lived static token.

## Error messages

When the API returns an error, the provider reports its message, its type, the endpoint, and the request ID. To report a problem, [open an issue in the provider’s GitHub repository](https://github.com/anthropics/terraform-provider-anthropic/issues), and include the request ID.

## Semantic versioning

The provider generally follows [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html) conventions. Some backward-incompatible changes can ship in a minor version. Because the provider is in beta, resource types and their arguments can also change in ways that require updates to your configuration. [Commit your lock file](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/operations#pin-the-providers-release), so that you choose when to take a new release.
