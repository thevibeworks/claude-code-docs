---
title: Set up the Compliance API
url: https://platform.claude.com/docs/en/manage-claude/compliance-api-access
description: Enable the Compliance API for your organization, then create a Compliance Access Key (with scoped permissions) or an Admin API key, and learn which to use.
---

<Note>
  Claude Enterprise organizations and eligible standalone Claude Console organizations have self-service access to the Compliance API. This page describes how to enable the Compliance API for your organization and create API keys.
</Note>

<Check>
  **Required role:** organization admin (Claude Console), or primary owner or organization owner (claude.ai), or parent organization owner (admin.claude.com).
</Check>

The Compliance API uses two key types, and which one you create depends on which Claude product your organization uses. Primary owners and organization owners create Compliance Access Keys in claude.ai; these keys unlock the full Compliance API, apart from parts of the [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access). A new key covers one organization, unless it’s created at admin.claude.com. Organization admins create Admin API keys in Claude Console; these keys unlock the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) only. The exception is the Safety Cases API: an Admin API key that you create while that API is available to your organization also reaches it. Through that API, the key can read flagged messages and respond to Safety Cases.

## Which key do you need?

| Key type | Created in | Used for | Works with the Compliance API? |
| ----- | ----- | ----- | ----- |
| **Compliance Access Key** (`sk-ant-api01-...`) | [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**) | Activity Feed, chats, files, projects, sessions (in apps such as Cowork and Claude Code), users, organization metadata, and organization settings | Yes (all endpoints but parts of the Safety Cases API) |
| **Admin API key** (`sk-ant-admin01-...`) | [Admin keys](https://platform.claude.com/keys/admin-keys) page in the Claude Console | The [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api) and the Compliance API Activity Feed | Activity Feed and the [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access), for keys created while that API is available |
| **Analytics API key** | [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**) | The Claude Enterprise Analytics API (see [Analytics APIs](https://platform.claude.com/docs/en/manage-claude/analytics-api)) | No |
| **Claude API key** (`sk-ant-api03-...`) | [API keys](https://platform.claude.com/keys/api-keys) page in the Claude Console | Calling Claude models through the [Claude API](https://platform.claude.com/docs/en/api/overview) | No |

A Claude Enterprise tenant has one **parent organization** that centralizes identity, SSO, and SCIM for every workload organization beneath it. These workload organizations are the parent’s **linked organizations**.

<Warning>
  **Claude Enterprise parent organizations do not appear in Claude Console (`platform.claude.com`).** The parent carries no workloads, no Claude API keys, and no Admin API keys. Create Compliance Access Keys in claude.ai **Organization settings**, not in Claude Console.
</Warning>

## Set up the Compliance API

Setup starts with enabling the Compliance API. What comes next depends on your organization:

* **Claude Enterprise organizations:** Create a Compliance Access Key in claude.ai. The following steps cover this path from start to finish.
* **Standalone Claude Console organizations on the Claude API:** After the first step, [create a new Admin API key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#create-an-admin-api-key). Admin API keys reach the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed).
* **Claude Models on Google Cloud (Anthropic managed) and Claude Platform on AWS organizations:** Complete only the first step. You don’t create either key.
* **Linked Claude Console organizations that have accepted the Enterprise Frontier Safeguards and Enterprise Data Controls terms:** Skip these steps. See [Linked Claude Console organizations with Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#linked-organizations-with-efs).

Accepting the Enterprise Frontier Safeguards (EFS) and Enterprise Data Controls terms turns on the Compliance API for your organization.

<Warning>
  A Compliance Access Key with `read:compliance_user_data` can read every chat, file, project, and session transcript in every organization that the key covers, including content the primary owner has not seen. A key with `delete:compliance_user_data` can permanently delete chats, files, projects, and code artifacts. Treat Compliance Access Keys like production database credentials: store them in a secrets manager, never in source control or SIEM forwarder configuration. Treat Admin API keys the same way: one that you create while the [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access) is available to your organization can read the prompts and responses of flagged messages.
</Warning>

<Steps>
  <Step title="Enable the Compliance API">
    Enabling the Compliance API starts activity recording and, for Claude Enterprise organizations, transcript capture for [local sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) (sessions on users’ machines). Where you enable it depends on how your organization is set up:

    * **Claude Enterprise organizations:** The primary owner enables the Compliance API on the [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**). If your parent organization is enrolled in [Centralized Management](https://support.claude.com/en/articles/18232924-get-started-with-centralized-management), a parent organization owner enables it on the [API keys page of admin.claude.com](https://admin.claude.com/api-keys) instead. Enablement occurs at the parent organization level and cascades to every linked organization, both claude.ai and Claude Console.
    * **Standalone Claude Console organizations:** An organization admin turns on the **Compliance API** toggle on the [Compliance](https://platform.claude.com/data-controls/compliance) page (`platform.claude.com/data-controls/compliance`) in the Claude Console. The change takes effect immediately.
    * **Claude Console organizations linked to a parent organization, without EFS:** There is nothing to turn on in Claude Console. Ask whoever manages your parent organization to enable the Compliance API, or contact your account team.
    * **Claude Platform on AWS organizations:** With the Admin role, [open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#using-the-claude-console). Then, turn on the **Compliance API** toggle on the [Compliance](https://platform.claude.com/data-controls/compliance) page. You can also call [Update Compliance Settings](https://platform.claude.com/docs/en/api/organization/compliance_settings/update) with AWS credentials. Either way, your IAM principal needs the `UpdateComplianceSettings` action on `Resource: "*"`.
    * **Claude Models on Google Cloud (Anthropic managed) organizations:** With the `roles/claude.admin` IAM role, [open the Claude Console from the Google Cloud console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console). Then, turn on the **Compliance API** toggle on the [Compliance](https://platform.claude.com/data-controls/compliance) page.

    For a Claude Console organization on the Claude API, the **Compliance** page can show a page-not-found error or lack the **Compliance API** section. If so, check that you have the admin role and that your organization has no parent organization. If both are true, your organization might not be eligible for self-service enablement. Contact your account team or [Anthropic support](https://support.claude.com).

    The remaining steps provision Compliance Access Keys, which are available only to organizations that are part of a Claude Enterprise tenant. The following organizations skip those steps after enablement:

    * **Standalone Claude Console organizations on the Claude API:** [Create a new Admin API key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#create-an-admin-api-key) instead.
    * **Claude Models on Google Cloud (Anthropic managed) organizations:** To read the Activity Feed, send requests to the [base URL without the workspace](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests) with [Google Cloud credentials](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#authentication). Append `/v1/compliance/activities` to that URL.
    * **Claude Platform on AWS organizations:** To read the Activity Feed, use [AWS credentials](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#authentication). The calling principal needs the [`ListComplianceActivities` IAM action](https://platform.claude.com/docs/en/api/claude-platform-on-aws-iam-actions#compliance).
  </Step>

  <Step title="Decide the key’s scope">
    A key’s access is set when it is created. Decide which organizations the key covers:

    * A key for the **parent organization** can access every organization under the parent organization. To create one, follow [Keys under Centralized Management](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#keys-under-centralized-management) instead of the next steps.
    * A key for a **single organization** can access that organization only.
  </Step>

  <Step title="Sign in with the matching role">
    Sign in to claude.ai. The organization’s primary owner or an organization owner can create the key.

    If the **API** page in the next step is not visible, or compliance scopes are unavailable when you create a key, two causes are possible. Either your role cannot create Compliance Access Keys, or the Compliance API has not been enabled for your organization (return to the first step).
  </Step>

  <Step title="Open API settings">
    Go to the [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**) and find the **Keys** section.
  </Step>

  <Step title="Create the key">
    Click **Create key**, name the key, and select one or more scopes from the following table. Click **Create**.

    | Scope | Grants |
    | ----- | ----- |
    | `read:compliance_activities` | Read the Activity Feed. A key covering the parent organization reads events for the parent organization and all linked organizations. |
    | `read:compliance_user_data` | Read user chats, messages, files, projects, session metadata and transcripts, organization users, user preferences, and group members. Together with `read:compliance_org_data`, also read who made a [Security posture attestation](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference#who-attested-and-comments), where the endpoint returns it: a user ID. |
    | `delete:compliance_user_data` | Delete user chats, files, projects, and code artifacts. |
    | `read:compliance_org_data` | Read organization metadata (names, types, roles, and groups) and the effective settings in force for organizations under the parent organization. Also read an organization’s [Security posture](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference): the current results of most of its security controls, with the attestations that the response shows. User listings and group membership require `read:compliance_user_data`. |

    Through the Admin API, `read:compliance_org_data` also reads your organization’s plugins and plugin marketplaces, including members’ personal plugins and their files (see [Access to members’ plugin files](https://platform.claude.com/docs/en/manage-claude/plugins-api#access-to-members-plugin-files)). It also reads your organization’s connectors and members’ connector requests (in beta). These reads identify members: they carry user IDs, and some carry names and email addresses. See [Read plugins and plugin marketplaces](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#read-plugins-and-plugin-marketplaces) and [Read connectors and connector requests](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#read-connectors-and-connector-requests).

    Choose the smallest scope set that your integration needs:

    * An audit pipeline that reads the Activity Feed only needs `read:compliance_activities`.
    * An eDiscovery tool that reads chats and files but never deletes them does not need `delete:compliance_user_data`.
    * If your workflow both reads and deletes, use **two keys** with separate scopes so a leaked read key cannot delete data.

    Compliance Access Key scopes are immutable after creation. To change scopes, create a new key with the scopes you want, then delete the old one.
  </Step>

  <Step title="Copy and store the secret">
    Copy the displayed secret key (starting with `sk-ant-api01-`) and store it in your secrets manager. The full secret is displayed only once.
  </Step>

  <Step title="Export the key for the examples in this guide">
    Set the key as an environment variable so the shell samples in this guide can read it:

    ```bash
    export ANTHROPIC_COMPLIANCE_ACCESS_KEY=sk-ant-api01-...
    ```
  </Step>
</Steps>

## Create an Admin API key

<Note>
  The Compliance API must already be [enabled for your Claude Console organization](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) before an Admin API key can call the Activity Feed.
</Note>

Follow the steps in [Create a key for a Claude Console organization](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-console-organization) on the Admin API keys and tokens page. Then, set the key as an environment variable:

```bash
export ANTHROPIC_ADMIN_KEY=sk-ant-admin01-...
```

The distinct variable name keeps the Admin API key from overwriting a Compliance Access Key if you provision both. The cURL examples in this guide read the key from `$ANTHROPIC_COMPLIANCE_ACCESS_KEY`; substitute `$ANTHROPIC_ADMIN_KEY` when calling the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) with an Admin API key.

Admin API keys carry the `read:compliance_activities` scope only if the Compliance API was enabled for the organization at the time the key was created; see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api). They cannot be granted any other Compliance API scope, so calls to any endpoint other than the Activity Feed return [403 Forbidden](https://platform.claude.com/docs/en/manage-claude/compliance-errors#403-forbidden). The exception is the [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access): a key that you create while it’s available also carries that API’s three scopes. A key that you created earlier never gains them, so to reach that API, create a new one.

For the same key’s role in managing your Claude Console organization, see [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api).

## Linked Claude Console organizations with Enterprise Frontier Safeguards

When a linked Claude Console organization accepts the [EFS and Enterprise Data Controls terms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#get-access), the Compliance API turns on and starts recording its activity. It doesn’t spread to the parent organization or to the other organizations under it. You can’t [turn off the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#turn-off-the-compliance-api) yourself.

To read your organization’s activity, [create a new Console Admin API key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#create-an-admin-api-key) after you accept the terms. The new key is restricted to your organization, so it can’t read the other organizations under the parent. An older key can fail with [Insufficient scope: Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-errors#insufficient-scope-activity-feed) or [Key not restricted to the organization](https://platform.claude.com/docs/en/manage-claude/compliance-errors#key-not-restricted-to-the-organization).

To confirm that the Compliance API is on, open the [Compliance](https://platform.claude.com/data-controls/compliance) page in the Claude Console, where the **Compliance API** toggle is locked on. You can also call the Admin API’s [Get Compliance Settings](https://platform.claude.com/docs/en/api/organization/compliance_settings/retrieve) endpoint with the key. In the response, `state.type` is `enabled`.

### While the parent organization’s Compliance API is off

Only the following Compliance API endpoints work, and only with a key restricted to your organization:

| Feature | Endpoints |
| ----- | ----- |
| [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed), including [Access Transparency](https://platform.claude.com/docs/en/manage-claude/access-transparency) events | `GET /v1/compliance/activities` |
| [Transparency log](https://platform.claude.com/docs/en/manage-claude/access-transparency-log#transparency-log-endpoints) | The endpoints under `/v1/compliance/transparency_log/` |
| [Safety Cases and Safety Notices](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access) | The endpoints under `/v1/compliance/review/cases` and `/v1/compliance/review/notices` |
| [Flagged messages](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message) | `GET /v1/compliance/review/items/{item_id}` |

Every other endpoint, such as those for users, groups, roles, chats, files, and projects, returns an error. A Console Admin API key gets a [403 error](https://platform.claude.com/docs/en/manage-claude/compliance-errors#403-forbidden), because it can’t carry those endpoints’ scopes. A key with the right scopes gets the 400 error [Compliance API not enabled](https://platform.claude.com/docs/en/manage-claude/compliance-errors#compliance-api-not-enabled).

Activities that belong to the parent organization, such as your members’ sign-ins and group changes, aren’t recorded.

### If the parent organization turns on the Compliance API

Activity recording starts for every linked organization. A key for the parent organization can then read your organization’s activities, including earlier ones.

## Check your key’s scopes

To inspect the scopes on a key you already have, use one of the following signals.

* **Key prefix.** `sk-ant-admin01-` is a Console Admin API key. Of the Compliance API’s scopes, it carries only `read:compliance_activities`, and only if the Compliance API was enabled for the organization when the key was created. The exception is a key created while the Safety Cases API is available, which also carries that API’s scopes. `sk-ant-api01-` is an [Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization), with the scopes you selected when you created it. One that holds only Compliance API scopes is also called a Compliance Access Key.
* **Settings UI.** For a Compliance Access Key, open the **Keys** section of the [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**). The **Scopes** column lists each key’s scopes. Console Admin API keys, listed on the [Admin keys](https://platform.claude.com/keys/admin-keys) page (`platform.claude.com/keys/admin-keys`) in the Claude Console, have no selectable scopes.
* **Error responses.** A call that exceeds the key’s scopes returns a 403 with a message in the format `Missing required scopes. Got: [<scopes the key carries>] Needed one of: [<scopes the endpoint accepts>]` (`Needed: [...]` on the delete endpoints). See [Handle Compliance API errors](https://platform.claude.com/docs/en/manage-claude/compliance-errors#403-forbidden) for the full error catalog.

```json
{
  "error": {
    "type": "permission_error",
    "message": "Missing required scopes. Got: ['read:compliance_activities'] Needed one of: ['read:compliance_user_data', 'read:org_audit']"
  }
}
```

## Manage and rotate keys

Delete a Compliance Access Key in the **Keys** section of the [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**). Delete a Console Admin API key from the [Admin keys](https://platform.claude.com/keys/admin-keys) page (`platform.claude.com/keys/admin-keys`) in the Claude Console.

Deleting a key takes effect on the next request: there is no grace period. Compliance Access Keys do not expire on their own.

To rotate a key without an outage:

1. Create a new key with the same scopes. To replace a key that reads other organizations too, see [Keys under Centralized Management](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#keys-under-centralized-management). A new Admin API key also gets the Safety Cases API’s scopes while that API is available to your organization.
2. Update your integration to use the new key.
3. Verify the integration succeeds with the new key.
4. Delete the old key.

Pagination cursors stored before a rotation remain valid: cursors are scoped to the organization, not the key.

If a Compliance Access Key or an Admin API key leaks, delete it immediately, audit the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) for `compliance_api_accessed` activities by the compromised key, and rotate any downstream credentials that the leaked key could reach. Pass `activity_types[]=compliance_api_accessed` to scope the query, then in your client, keep the activities whose `actor.type` is `api_actor` and whose `actor.api_key_id` matches the compromised key; see [Understand the Activity object](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed#understand-the-activity-object) for the actor schema. An Admin API key’s calls to the Admin API appear under other activity types. To find them, query without that filter, and keep the activities whose `actor.type` is `admin_api_key_actor` and whose `actor.admin_api_key_id` matches the key. This ID has a different prefix from the key’s `api_key_id`.

Some calls to the Compliance API leave no activity in the Activity Feed, including calls that succeed. So finding no `compliance_api_accessed` activity for the key does not show that the key was unused.

## Turn off the Compliance API

<Warning>
  Activity and transcripts that aren’t captured while the Compliance API is off can’t be recovered later.
</Warning>

To turn off the Compliance API, use the same **Compliance API** toggle as in [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api). Turning it off affects each kind of data differently:

| Data | While the Compliance API is off | After it’s back on |
| ----- | ----- | ----- |
| [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) events | New activity isn’t recorded. Earlier events aren’t deleted. | Recording resumes from that point. |
| [Access Transparency](https://platform.claude.com/docs/en/manage-claude/access-transparency) events, if your organization is enrolled | Events are recorded, but you can’t read them. | The Activity Feed returns them. |
| [Local session](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) transcripts, for Claude Enterprise organizations | Transcript content isn’t captured. | Capture resumes from that point. |
| Plugins, connectors, and connector requests | Keys can’t use `read:compliance_org_data` to read them through the Admin API. | Keys can read them again. |

A Claude Console organization with [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) can’t turn off the Compliance API itself, because Safety Cases and Access Transparency need it. Turning it off for a parent organization leaves it on for [linked Claude Console organizations with Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#linked-organizations-with-efs).

If you can’t turn off the Compliance API, ask your Anthropic account team or [Anthropic support](https://support.claude.com).

## Next steps

<CardGroup cols={2}>
  <Card title="Query the Activity Feed" href="https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed">
    Read organization-wide activity events with any key that has `read:compliance_activities`.
  </Card>

  <Card title="Retrieve and delete chats, files, and projects" href="https://platform.claude.com/docs/en/manage-claude/compliance-content-data">
    Use a Compliance Access Key with `read:compliance_user_data` to retrieve claude.ai chats, files, and projects, and `delete:compliance_user_data` to delete them.
  </Card>

  <Card title="Retrieve session transcripts" href="https://platform.claude.com/docs/en/manage-claude/compliance-sessions">
    Use a Compliance Access Key with `read:compliance_user_data` to list the sessions your users run in Claude apps and agents, such as Cowork and Claude Code, and retrieve their transcripts.
  </Card>
</CardGroup>
