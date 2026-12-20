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

# Data lifecycle and deletion

> What Claude Tag stores on Anthropic's side, how long session transcripts and memory are kept, and what disconnecting a workspace, uninstalling the app, deleting a Slack channel, removing a scope, or leaving the organization does to that data.

Claude Tag keeps a record of its work on Anthropic's side, separate from the messages in your Slack workspace. This page is for an Owner, a member who manages privacy settings, or a security reviewer who needs to know what that record contains, how long Anthropic keeps it, and which actions in Slack or in your Claude admin settings delete it. For each action, the tables below say what is deleted and whether Claude keeps responding, because the two don't always go together.

## What Anthropic stores

There are two copies of the work Claude does in Slack. The messages, canvases, files, bookmarks, and pins in Slack stay in Slack under your workspace's own retention settings. Anthropic doesn't remove them when Claude-side data is deleted, and can't once the app is uninstalled, so delete those in Slack. Sessions in a self-hosted environment can also leave files on your runners, as described in [How long data is kept](#how-long-data-is-kept). On Anthropic's side, Claude Tag stores the following for each paired workspace.

| What | What it contains |
| :- | :- |
| Session transcripts | The record of one thread's, channel's, or direct message's work. A transcript holds the messages Claude was shown in the conversation and who sent them, files attached there, earlier versions of messages that were later edited, what Claude retrieved while working (Slack search results, messages it read in channels it's in, and data from connected tools), and everything Claude said and did |
| Memory | The notes Claude saves for each channel, the workspace notes it saves from public channels, and separate notes for each direct-message conversation. See [What Claude Tag remembers](https://claude.com/docs/claude-tag/users/memory.md) |
| Routines | The scheduled and run-once tasks set up in channels or in direct messages, with their instructions and run history |
| Scopes and their settings | Each workspace and channel [scope](https://claude.com/docs/claude-tag/concepts/glossary.md#scope), with its custom instructions, version setting, and the bundles and access applied there |
| Bundles and connectors | The [bundles](https://claude.com/docs/claude-tag/concepts/glossary.md#bundle), connectors, and credentials set up for Claude Tag. They belong to your organization, not to a workspace |
| Account links | The link between each member's Slack account and their Claude account, and the tokens that link uses |
| Published artifacts | Pages a session published to claude.ai. See [Artifact visibility](https://claude.com/docs/claude-tag/concepts/security-and-data.md#artifact-visibility) |
| The app's installation credential | The token the Claude app uses to read and post in your Slack workspace |

Deleting or editing a message or file in Slack doesn't remove it from a transcript that already includes it. Messages from other people in the conversation, including guests, become part of the transcript the same way and are held as your organization's data.

For what Anthropic can keep when sessions use a [self-hosted Agent Proxy](https://claude.com/docs/claude-tag/concepts/security-and-data.md#what-a-self-hosted-agent-proxy-sends-to-anthropic), see [network events](#network-events-from-a-self-hosted-agent-proxy), [usage records](#usage-records-for-a-self-hosted-agent-proxy), and [other records](#other-records-anthropic-keeps-for-a-self-hosted-agent-proxy).

## How long data is kept

Routines that haven't ended, memory, scopes, and account links are kept until one of the actions on this page deletes them. Session transcripts are kept the same way, unless a retention period deletes them.

Claude Tag has its own retention setting, **Retention period for Claude Tag sessions**, in the **Data retention** section of [**Organization settings > Data and privacy**](https://claude.ai/admin-settings/data-privacy-controls). The setting requires the Enterprise plan. It's separate from the other retention periods in that section, and it can delete only Claude Tag sessions and sessions they start. See [Delete inactive sessions automatically](#delete-inactive-sessions-automatically).

After your organization sets a period of 30 days or more, the setting can delete sessions that have been inactive for longer than that period, with their transcripts. Some sessions are kept longer.

* **Included**: archived sessions, sessions that use a member's [personal connectors](https://claude.com/docs/claude-tag/concepts/personal-connectors.md), and ones that the actions on this page leave in place
* **Not deleted by this setting**: chats, projects, other sessions, memory, and the artifacts a session published

If a deleted session was still [following another channel](https://claude.com/docs/claude-tag/concepts/how-it-works.md#what-claude-can-do-in-other-channels), [subscribed to a pull request](https://claude.com/docs/claude-tag/users/proactivity.md#follow-a-pull-request), or [watching a published page](https://claude.com/docs/claude-tag/users/use-cases/create-artifacts.md#comment-on-the-page-to-ask-for-changes), that can stop without notice.

When the **Retention period for Claude Tag sessions** setting deletes a session that ran in a [self-hosted environment](https://code.claude.com/docs/en/self-hosted-environments), it deletes the copy that Anthropic stores.

* **Files on your runners**: the setting doesn't delete what a session left there, such as its local transcript, a copy of Claude's [memory](https://claude.com/docs/claude-tag/users/memory.md), uploaded files, and repository clones. Delete those files yourself, or start a runner with the [`--remove-session-state`](https://code.claude.com/docs/en/self-hosted-environments-reference#runner-cli-flags) flag to have it delete most of them when a session ends. The flag leaves the copy of memory and the repository clones that the runner reuses. The [actions that delete Claude-side data](#what-each-action-does-to-claude-side-data) leave these files too. To keep a later session from reading these files, give each session its own fresh container, as [Harden your deployment](https://code.claude.com/docs/en/self-hosted-environments-deploy#harden-your-deployment) describes.
* **Unpushed work**: if a runner still holds a session when the setting deletes it, the runner stops the session. As at the end of any session, it normally removes any local branch or working tree that it set up for that session alone. Unpushed work can be lost unless your [`post-session` hook](https://code.claude.com/docs/en/self-hosted-environments-configuration#post-session) saves it.

Your organization's custom data retention setting for chats, projects, and artifacts doesn't apply to Claude Tag transcripts or memory. It does apply to artifacts a Claude Tag session published, which follow the same retention rules as your organization's other shared artifacts. If your organization has another retention period that covers cloud sessions, that period can also delete Claude Tag sessions.

Sessions Claude stops using are archived, not deleted. That includes a thread's session after someone sends [`@Claude !restart`](https://claude.com/docs/claude-tag/users/commands#restart-a-stuck-or-wrong-context-session), a session that closed because the thread's first message was deleted, and the channel-level sessions Claude replaces after about an hour of quiet or about a day of age. An archived session keeps its full transcript until the channel's or workspace's data is deleted, until a retention period for sessions deletes the session, or until the session is [deleted through the Compliance API](#delete-a-session-through-the-compliance-api).

Apart from a retention period for sessions, letting a plan lapse, turning Claude Tag off, or no longer using it doesn't delete anything on its own. To delete a workspace's data when you stop using Claude Tag, [disconnect the workspace](https://claude.com/docs/claude-tag/admins/workspaces.md#revoke-a-pairing) or uninstall the app.

When an action in [the tables below](#what-each-action-does-to-claude-side-data) deletes data, deletion starts right away and completes in the background. After data is deleted, by one of those actions or by the **Retention period for Claude Tag sessions** setting, copies can remain in routine backups for a limited period before they age out.

### Delete inactive sessions automatically

On the Enterprise plan, your organization can have Claude Tag's thread, channel, and direct message [sessions](https://claude.com/docs/claude-tag/concepts/glossary.md#session) in Slack deleted after 30 to 36,500 days without activity, including sessions already past the period. You can't exempt a channel or person. Deleted sessions can't be recovered, and people aren't notified.

An Owner can set the period, and so can a member whose [custom role](https://claude.ai/admin-settings/roles) sets **Privacy** to **Can manage**. A member whose role sets **Privacy** to **Can view** can see the saved period.

Go to [**Organization settings > Data and privacy**](https://claude.ai/admin-settings/data-privacy-controls) and find the **Retention period for Claude Tag sessions** row in the **Data retention** section. Make one of these changes, click **Apply changes**, and then click **Confirm changes**:

* **Start**: select **Days** in the row's unit menu and enter the days
* **Change**: enter the new number of days
* **Stop**: select **Off** in the row's unit menu

Owners and [Claude Tag admins](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-claude-tag-administration) can also see the saved period on the **Retention policy** row in [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag). That row's **Edit** button links to the row in **Data and privacy**. For a Claude Tag admin, the button works only if their role also includes **Privacy**: **Can view** opens the saved period, and **Can manage** lets them change it.

> [!NOTE]
>
> If an Owner sees neither the **Retention period for Claude Tag sessions** row nor the **Retention policy** row after finishing [setup](https://claude.com/docs/claude-tag/admins/setup-overview), your organization doesn't have access.

Deleting can start within an hour of saving and take up to 30 additional days, as described in [How long do you store my organization's data?](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data) Turning Claude Tag off doesn't stop it.

* **Activity**: a message, reaction, edit, or button click that reaches Claude, or work Claude does in the session. Viewing a session in Slack doesn't count. A separate session that Claude starts for part of a task counts only its own activity, so it can be deleted while its thread is still in use.
* **After a delete**: an old thread, or a channel with **Respond automatically** on, may need a mention before Claude responds again, as when it [stops reading a channel](https://claude.com/docs/claude-tag/users/when-claude-responds.md#when-claude-stops-reading-a-channel). Members may need to allow their [personal connectors](https://claude.com/docs/claude-tag/concepts/personal-connectors.md) in a channel again. A paused routine that ran in a deleted session may need to be set up again. Work that a session hasn't pushed from a self-hosted runner can be lost.
* **Not deleted**: Slack messages and files, memory, artifacts, [network events](https://claude.com/docs/claude-tag/admins/audit.md#what-the-activity-page-lists), routines, and the ongoing session of a routine that's on
* **Not covered**: the [earlier Claude in Slack](https://claude.com/docs/claude-tag/concepts/glossary.md#the-earlier-claude-in-slack), and one-to-one direct message sessions that a member starts while their Claude account is connected through another organization or a personal plan
* **Can stay past the period**: for example, sessions from early access, runs of older routines, and coding sessions that Claude starts on a member's own account from a direct message

## What each action does to Claude-side data

The first table covers actions taken in Slack, and the second covers actions taken in Claude. "Claude-side data" means the items listed under [What Anthropic stores](#what-anthropic-stores). If your organization has a [retention period](#how-long-data-is-kept), it can later delete sessions that these actions don't delete. For example, archiving a channel deletes nothing, but its sessions can be deleted once they've been inactive for longer than the period.

### Actions in Slack

| Action | Claude-side data | Does Claude keep responding? |
| :- | :- | :- |
| A Slack admin uninstalls the Claude app from a workspace | Deleted, the same as [disconnecting the workspace](#actions-in-claude), plus the app's installation credential for that workspace. Bundles, and routines members set up in one-to-one direct messages, stay | No. The app is removed from the workspace |
| On Enterprise Grid, a Grid admin removes an org-wide installation of the app, from the whole grid or from one of its workspaces | Nothing is deleted. To delete the data, an Owner disconnects the grid, or a workspace that has its own pairing, in your Claude admin settings | No |
| A channel is deleted in Slack | Deleted: that channel's sessions and transcripts, including earlier sessions Claude had archived there, its channel memory, and its scope with the routines and artifacts that belong to it. Workspace notes Claude saved from a public channel aren't tied to the channel and stay until you delete them or disconnect the workspace, as does anything created under the workspace scope rather than the channel's own | Not applicable |
| A channel is archived in Slack | Nothing is deleted. Unarchiving the channel picks its memory, routines, and sessions back up | Not while the channel is archived |
| A public channel is made private | Nothing is deleted. Claude archives the channel's earlier sessions. The channel's notes stay with the channel, and workspace notes Claude saved from it while it was public stay shared; see [Channel and workspace memory](https://claude.com/docs/claude-tag/users/memory.md#channel-and-workspace-memory) | Yes |
| Someone removes Claude from a channel with `/remove @Claude` | Nothing is deleted. The channel's memory, routines, and past sessions stay on record, and re-adding Claude picks them back up. The channel's routines keep firing while Claude is out of the channel but can't post there | No |
| Someone edits a message Claude read | Claude receives the edit as a note, and the transcript keeps both the earlier and the edited text | Yes |
| Someone deletes a reply in a thread | Nothing is removed from the transcript, and Claude isn't notified | Yes |
| Someone deletes a thread's first message | Claude stops working in that thread. The session closes and is archived with its transcript, including the deleted message | No. Start a new thread to continue |
| Someone deletes a file they attached in a thread Claude worked in | The copy Claude took into the session stays with the session and its transcript | Yes |
| A member's Slack account is deactivated | Nothing is deleted. Their account link, direct-message conversations and notes, and their messages in channel transcripts stay. Channel routines they created keep running, and routines they set up in one-to-one direct messages keep running until they're removed from your Claude organization | Not to that member |

### Actions in Claude

| Action | Claude-side data | Does Claude keep responding? |
| :- | :- | :- |
| An Owner [disconnects a workspace](https://claude.com/docs/claude-tag/admins/workspaces.md#revoke-a-pairing) | Deleted: the workspace's sessions and transcripts, including members' direct-message conversations there; its channel, workspace, and direct-message memory; the routines set up in its channels and the artifacts published from them; its scopes with their instructions and bundle bindings; and members' account links. The Slack app and its installation credential stay so a workspace admin can pair again, and bundles, routines members set up in one-to-one direct messages, and what Claude posted in Slack stay too. Pairing the same workspace to the same organization again within a few minutes can cancel the deletion | Stops in channels immediately. One-to-one direct messages keep working on each member's own Claude account until the deletion removes that member's account link |
| An Owner disconnects an Enterprise Grid | The same as disconnecting a workspace, for every workspace in the grid that doesn't have its own workspace pairing, plus the app's installation credentials for those workspaces. Workspaces you paired individually stay connected and keep their data until you disconnect them | Stops in the affected workspaces |
| An Owner removes a channel's scope with **Remove this scope** in the **⋯** menu of the channel's page | Deleted: the channel's sessions and transcripts recorded up to that moment, including threads still in progress, its memory, its routines, and the artifacts published from it. The Slack channel itself is unchanged | Yes, where the channel's workspace has its own setting on, or has no setting of its own and the **Slack** page's setting is on. Claude stays in the channel and, when tagged again, starts fresh under the access it inherits from the workspace. To stop it as well, first run `/remove @Claude` |
| An Owner or a Claude Tag admin turns off a workspace's **Enable Claude Tag in this workspace** switch, a channel's **Enable Claude Tag in this channel** switch, or **Respond in all channels** (or **Respond in channels**) on the **Slack** page, or an Owner turns off **Enable Claude Tag in Slack** for the organization or [direct messages](https://claude.com/docs/claude-tag/admins/restrict-access.md#allow-or-disable-direct-messages) | Nothing is deleted. Turning the setting back on resumes with the existing memory, routines, and sessions | No, where the setting is off |
| An Owner or a [Claude Tag admin](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-claude-tag-administration) removes a place from a bundle's **Where it applies** list, or deletes a bundle | Removing a place removes the binding, and deleting a bundle deletes its credentials everywhere it applied. Memory, routines, and transcripts are unaffected | Yes, without that access |
| An Owner deletes entries from a scope's memory files, or someone in the channel tells Claude to forget an entry | The entry is removed from what Claude reads and from the memory files view. Earlier versions of the scope's memory remain stored with the scope until the scope's data is deleted | Yes |
| An Owner deletes a channel's routine from the [**Scheduled work** tab](https://claude.com/docs/claude-tag/admins/audit.md#what-the-activity-page-lists), or someone asks Claude to delete a routine in the channel or direct message where it was set up | The routine and the sessions it ran are deleted. Pausing a routine there, or disabling it from the channel, keeps it on record | Yes |
| A member selects **Disconnect** in the Claude app's **Home** tab in Slack | Removes the link between their Slack and Claude accounts and revokes the tokens Claude Tag held for them. Their earlier direct-message conversations and notes, and channel work they started, aren't deleted; those go with the workspace | In channels, yes. One-to-one direct messages and personal connectors stop working for that member until they reconnect |
| A member is removed from your Claude organization | Nothing is deleted. They lose access within minutes, and routines they set up in one-to-one direct messages are turned off. Their account link, direct-message conversations, and notes stay until the workspace is disconnected | Not to that member |
| A member deletes their own Claude account | On Team and Enterprise plans, deleting an individual account doesn't remove the Claude Tag data your organization holds about that member, including their direct-message conversations and notes and their account link. A member who wants the link and its tokens removed can select **Disconnect** in Slack before deleting their account | Not to that member |
| Your Claude organization is deleted | All Claude Tag data for every paired workspace is deleted as part of the organization deletion. The Slack app isn't uninstalled by this, and its installation credential remains until the app is uninstalled, so uninstall it from each workspace in Slack as well. Some records about a self-hosted Agent Proxy have no set expiry; see [usage records](#usage-records-for-a-self-hosted-agent-proxy) and [other records](#other-records-anthropic-keeps-for-a-self-hosted-agent-proxy) | No |
| Your organization adopts Zero Data Retention or another restricted compliance configuration after pairing | Nothing already stored is deleted. Disconnect each workspace to delete its data | No. Claude stops responding in Slack and new pairings are refused; see [Restricted compliance settings block Claude Tag](https://claude.com/docs/claude-tag/admins/troubleshooting.md#restricted-compliance-settings-block-claude-tag) |

## Direct messages

A direct-message conversation with Claude is stored the same way a channel thread is, as a session with a transcript, together with the notes Claude keeps for that conversation. Both are deleted with the workspace the member messaged Claude from, when that workspace is disconnected or the app is uninstalled from it, and when your Claude organization is deleted. They aren't deleted when the member selects **Disconnect** in Slack, when the member's Claude account is deleted on a Team or Enterprise plan, or when an Owner turns off direct messages.

Routines a member set up in a one-to-one direct message belong to that member's Claude account. The member can ask Claude in that direct message to delete one. They are turned off when the member is removed from your Claude organization, and disconnecting the workspace doesn't delete them.

When a member first opens a direct message with Claude, the welcome Claude writes, which suggests channels based on the member's recent public-channel activity, runs as a short session that is stored like any other.

## Network events from a self-hosted Agent Proxy

Network events are the entries in the **Network events** export on the [**Activity** page](https://claude.com/docs/claude-tag/admins/audit.md#what-the-activity-page-lists). For Claude Tag sessions and the sessions and routines they start, Anthropic can keep them, on a [best-effort basis](https://claude.com/docs/claude-tag/admins/audit.md#what-the-network-events-export-can-miss), for outbound requests Claude makes through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) and through a [self-hosted Agent Proxy](https://claude.com/docs/claude-tag/concepts/security-and-data.md#what-a-self-hosted-agent-proxy-sends-to-anthropic). Organizations with some compliance settings get none.

For a request that goes through a self-hosted Agent Proxy, Anthropic can keep a network event when it allows the request, and for most requests it refuses, with these contents:

* **Every event**: the host; for a [check](https://claude.com/docs/claude-tag/concepts/security-and-data.md#request-details-a-self-hosted-agent-proxy-sends-to-anthropic) on one request, its method and its path without the query string; Anthropic's decision and the reason for a refusal; the rule and credential that applied, including the credential's name; the time; and IDs for the session, its Slack threads, the members who posted in them, and the Claude accounts that own and started the session. It holds no headers.
* **A request the proxy forwards**: the event holds no response status and no body.
* **GitHub traffic the proxy relays to Anthropic**: the event also holds the response status and up to the first 4 KB of the request body and of the response body. Anthropic removes common secret patterns from those bodies, and the credential values it added from the response body, on a best-effort basis.

If your organization has a data retention period that applies to network events, Anthropic deletes each network event after that period or after 7 days, whichever is later. Otherwise, Anthropic can keep them until your organization is deleted. If you [delete a session through the Compliance API](#delete-a-session-through-the-compliance-api), Anthropic can delete its network events sooner. Other ways of deleting a session can leave them in place.

### Usage records for a self-hosted Agent Proxy

For a request that uses a credential saved in your organization's settings, including one that holds only a secret reference, Anthropic can also keep a usage record, separate from network events. It holds identifiers, such as the session's, the credential's, the member's account ID, and the Slack team, channel, and thread IDs, along with the credential's service type, Anthropic's decision, and a keyed hash of the host. It holds no path, headers, or body. Usage records don't follow your data retention period and have no set expiry.

### Other records Anthropic keeps for a self-hosted Agent Proxy

These records apply to claude.ai/code sessions as well as Claude Tag sessions:

* **Service logs**: Anthropic logs the proxy's calls, with details such as the time, status, user agent, the connecting network address, in some cases the destination, and organization, environment, session, and account IDs, and can keep a copy in its analytics systems.
* **Agent Proxy keys**: Anthropic keeps each key's label, creator, and dates, but not the key, until your organization is deleted, and keeps a record of each revoked key or token with no set expiry.
* **Other records**: Anthropic copies details of saved credentials, such as their allowed hosts, type, creator, and last use, but not the secret, to its analytics systems, and can keep records with identifiers for fetches, pushes, and pull requests through Anthropic-managed git, credential sign-in failures, and tokens it issues for model calls. Fetch and push records can include a hash of the repository name. Pull request records include the repository and branch names.

Service logs and the records of fetches, pushes, and pull requests don't follow your data retention period.

## Delete data or request deletion

The controls that delete Claude Tag data, from largest to smallest:

* **Disconnect a workspace or an Enterprise Grid** under **Connected workspaces** on the **Slack** page, which you open with the **Slack** row on the **Channels** tab under **Claude's access** at [`claude.ai/admin-settings/claude-tag`](https://claude.ai/admin-settings/claude-tag), or uninstall the app from the workspace in Slack. Deletes all of that workspace's data. See [Revoke a pairing](https://claude.com/docs/claude-tag/admins/workspaces.md#revoke-a-pairing)
* **Remove a channel's scope**: open the channel from the **Channels** tab under **Claude's access**, then select **Remove this scope** in the page's **⋯** menu, if the menu lists it. Deletes that channel's data recorded so far
* **Set a retention policy**, where your organization has the setting. Deletes inactive sessions. See [Delete inactive sessions automatically](#delete-inactive-sessions-automatically)
* **Delete memory files**: open the workspace's page from the **Channels** tab (or a channel's page, when that channel has memory of its own), choose **View memory files** from its **⋯** menu if the menu lists it, pick a file, then select **Delete**. Deleting requires the Owner role. You can also tell Claude in the channel to forget an entry. See [Check and correct what Claude Tag remembers](https://claude.com/docs/claude-tag/users/memory.md#check-and-correct-what-claude-tag-remembers)
* **Delete a routine**: an Owner deletes a channel's routine from the **Scheduled work** tab. You can also ask Claude to delete a routine in the channel or direct message where it was set up. See [Audit Claude Tag activity](https://claude.com/docs/claude-tag/admins/audit.md)

There is no control in Slack or in your Claude admin settings that deletes a single thread's transcript on its own. On the Enterprise plan with the Compliance API enabled, you can [delete a session through the API](#delete-a-session-through-the-compliance-api). For a deletion request these controls don't cover, contact your account team or [privacy@anthropic.com](mailto:privacy@anthropic.com).

Claude Tag session transcripts and memory aren't included in your organization's data exports. If your organization is on the Enterprise plan and has the [Compliance API](https://platform.claude.com/docs/en/api/compliance) enabled, you can list Claude Tag sessions and read their transcripts through the API.

### Delete a session through the Compliance API

On the Enterprise plan with the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access) enabled, you can delete a Claude Tag session, with its transcript, by its ID. The endpoint that deletes sessions is in beta. The call needs a Compliance Access Key with the `delete:compliance_user_data` scope, which a primary owner or organization owner selects when [creating the key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access). The same scope lets a key delete chats, files, projects, and code artifacts, so a key that already has it can delete Claude Tag sessions too.

A thread can have more than one session, for example after someone sends [`@Claude !restart`](https://claude.com/docs/claude-tag/users/commands#restart-a-stuck-or-wrong-context-session).

1. In the [list of remote sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions), find the `id` of each session whose `slack` field has the thread's `channel_id` and `thread_id`, archived sessions included. For example, the thread that starts at `https://example.slack.com/archives/C0456EFGH/p1700000000000100` has the `channel_id` `C0456EFGH` and the `thread_id` `1700000000.000100`, which is the number after `p` with a period before its last six digits. A link to a reply has the `thread_id` as its `thread_ts` parameter.
2. In your terminal, send this request for each `id`, with the key in `ANTHROPIC_COMPLIANCE_ACCESS_KEY`:

   ```bash theme={null}
   curl --request DELETE "https://api.anthropic.com/v1/compliance/apps/sessions/remote/cse_01SdWvXyZaBcDeFgHjKmNp9Q" \
     --header "anthropic-version: 2026-10-21" \
     --header "x-api-key: $ANTHROPIC_COMPLIANCE_ACCESS_KEY"
   ```

   A `200` response confirms that the session is deleted, which can't be undone.

A session whose `slack` field doesn't name the thread can have worked there too. If `thread_id` is `null`, the session belongs to a whole channel or direct message. It can hold messages from the threads there and answer in them. To delete a thread's messages from it, delete that session too, which deletes its work in every thread.

Deleting a session has these effects:

* **Transcript**: the API stops returning the session and its transcript. Some data about the session stays.
* **Work in progress**: Claude stops the work it's doing in the session, and output that isn't saved yet is lost.
* **Slack**: messages and files in Slack stay. When someone mentions Claude in the thread, Claude starts a new session that reads the thread again, including Claude's earlier replies. To keep a message out of the new transcript, delete the message in Slack first.
* **Memory and artifacts**: the notes Claude saved and the artifacts the session published stay.
* **Routines**: a routine that runs in the session isn't deleted. It can continue in a new session, or be paused or turned off. Check a channel's routines in the [**Scheduled work** tab](https://claude.com/docs/claude-tag/admins/audit.md#what-the-activity-page-lists).
* **Self-hosted runners**: files that the session left on your runners stay, so delete those yourself. Work that the session hasn't pushed can be lost.

These responses don't confirm a deletion:

* **`404`**: the call deleted nothing, and the session can still exist. Check the ID, and that the key covers the session's organization.
* **`409`** with the error code `remote_session_not_deletable`: the API doesn't delete that session, such as one that isn't a Claude Tag session, and left it as it was. If the session was still starting, try again later. If your organization has [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) enabled, use a key that's restricted to that organization.
* **`503`**: the session might not be deleted. If the response's `x-should-retry` header is `true`, send the request again.

## Audit records for deletions

Disconnecting a workspace or an Enterprise Grid, and removing a channel's scope, are recorded in your organization's audit log, which you read through the [Compliance API](https://platform.claude.com/docs/en/api/compliance). Deletions that start in Slack, such as deleting a channel or uninstalling the app, aren't recorded there, and neither is a member's **Disconnect** in the **Home** tab. Sessions that the [**Retention period for Claude Tag sessions** setting](#delete-inactive-sessions-automatically) deletes aren't recorded there either.

A deletion through the Compliance API can appear in the same audit log as a [`ccr_session_deleted` activity](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed). If you don't find one, the session can still have been deleted.

## Related resources

* [Security and data handling](https://claude.com/docs/claude-tag/concepts/security-and-data.md): sandbox isolation, credential storage, and artifact visibility
* [Manage workspaces and versions](https://claude.com/docs/claude-tag/admins/workspaces.md#revoke-a-pairing): the Disconnect control and what it deletes
* [Restrict where Claude Tag operates](https://claude.com/docs/claude-tag/admins/restrict-access.md#quiet-or-remove-claude-tag): the ways to quiet or remove Claude, and which keep data
* [What Claude Tag remembers](https://claude.com/docs/claude-tag/users/memory.md): reading, correcting, and deleting memory
* [Audit Claude Tag activity](https://claude.com/docs/claude-tag/admins/audit.md): scheduled work, memory files, and network events
