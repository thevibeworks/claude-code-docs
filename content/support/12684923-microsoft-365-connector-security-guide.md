# Microsoft 365 connector security guide

The Microsoft 365 connector is an **Anthropic-hosted integration** that enables Claude to securely access Microsoft 365 services (Outlook, SharePoint, OneDrive, Teams) through user-delegated permissions. Anthropic has completed Microsoft's publisher verification process, associating our verified Microsoft Partner Network account with these applications to confirm our organizational identity.

The Microsoft 365 connector is available on all Claude plans: Free, Pro, Max, Ultra, Team, and Enterprise.

This guide has a section for each account type:

- **[Work or school accounts](#h_887146248e)**

- **[Personal Microsoft accounts](#h_66d5bff0e6)**

## Work or school accounts

The connector operates as a **secure proxy**, and your original Microsoft 365 documents, emails, and files remain in your tenant. The connector retrieves data on-demand during active queries and doesn’t cache file content. Claude Duet also checks your connected apps every few hours and for its morning brief.

For some files and email attachments, Claude can request the original through the connector and save a copy outside Microsoft 365, in the cloud environment or on the computer where Claude is running. This is rolling out gradually and isn't available to every organization. Credentials are encrypted and managed by Anthropic's backend infrastructure. The MCP server itself doesn’t store or manage these credentials. Microsoft's Azure SDK handles the On-Behalf-Of token exchange and caching on a per-user basis for accessing the Graph API.

### Restrict access

The connector provides **multiple layers of access control** to address your security requirements. For detailed information on administration of the Microsoft 365 connector, see **[Set up the Microsoft 365 connector](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector)**.

**1. Microsoft Entra tenant requirement**

People connecting a work or school account must authenticate with a Microsoft 365 account tied to a Microsoft Entra tenant, on every Claude plan. A Microsoft Entra Global Administrator must complete a one-time consent process before anyone in the tenant can connect. To keep people from approving other apps' access to your Microsoft 365 data themselves, a Global Administrator can choose “Do not allow user consent” under **Entra ID > Enterprise apps > Consent and permissions > User consent settings**.

**2. Organization-level gating (Team and Enterprise plans)**

On Team and Enterprise plans, access to the connector requires a two-step approval process. First, Owners must explicitly enable the Microsoft 365 connector in Claude organization settings by navigating to Organization settings > Connectors > Browse connectors > Add "Microsoft 365." Until this approval is granted, team members have no access.

Second, after the Owner enables the connector, a Microsoft Entra Global Administrator must complete individual authentication and grant consent on behalf of the whole organization before any team members can connect.

**3. Granular permission revocation**

You can selectively disable specific capabilities via Microsoft Entra Admin Center. For example:

| **To restrict**               | **Action**                                                                                                                                 | **Effect**                                                                                                                                                                                                                                               |
| ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| All access                    | Disable connector in Claude organization settings                                                                                          | Complete shutdown                                                                                                                                                                                                                                        |
| Read email                    | Revoke Mail.Read, Mail.ReadBasic, Mail.Read.Shared, Mail.ReadWrite, MailboxFolder.Read, and MailboxItem.Read in Entra                      | Blocks reading email. Because Mail.ReadWrite also allows reading, this also blocks working with drafts and moving or labeling messages.                                                                                                                  |
| Send and organize email       | Revoke Mail.Send, Mail.ReadWrite, and MailboxSettings.ReadWrite in Entra                                                                   | Blocks sending and forwarding email, working with drafts, moving or labeling messages, and changing categories, inbox rules, and automatic replies.                                                                                                      |
| Read Teams chats              | Revoke Chat.Read, Chat.ReadBasic, ChatMember.Read, and ChatMessage.Read in Entra                                                           | Blocks reading Teams chats. Channel messages stay readable unless you also revoke ChannelMessage.Read.All.                                                                                                                                               |
| Send Teams messages           | Revoke ChatMessage.Send, ChannelMessage.Send, and Chat.Create in Entra                                                                     | Blocks Claude from sending Teams messages                                                                                                                                                                                                                |
| OneDrive and SharePoint files | Revoke Files.Read, Files.Read.All, Files.ReadWrite.All, and Sites.Read.All in Entra, and any other Files or Sites permission in your grant | Blocks file search, folder search, file reads, and file write tools. Revoking Sites.Read.All alone isn't enough, because Files.Read.All also covers files stored in SharePoint. Email keeps working, and email attachments stay readable with Mail.Read. |

The connector has no separate setting for OneDrive files or SharePoint files, and file search needs permissions that cover both (Files.Read.All, Files.ReadWrite.All, or Sites.Read.All). Running admin consent again adds back every permission the connector requests, so revoke again any you still want removed. Permissions granted to one user stay after a tenant-wide revoke: they're on the app's User consent tab, and removing them takes Microsoft Graph or PowerShell.

Some Microsoft Graph permissions overlap, so each row lists the permissions the connector now requests for that access. Your grant may include others, so check it too. If your tenant allows user consent, require assignment on both Claude applications so that only an administrator can approve their permissions. Only the people you assign can then use the connector. See **[Restrict who can use the connector](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector#h_e493840768)** in Set up the Microsoft 365 connector. Tenant-wide changes apply to everyone in your organization, except people with permissions granted to them individually. People can also choose to disable capabilities during a chat by selectively toggling off the connector's tools.

**4. Microsoft Conditional Access**

Your Conditional Access policies apply to the connector, but not always in the way they apply to a user working directly in Microsoft 365. When a user connects, Entra evaluates your policies against their sign-in. Every later request is made by Claude's servers. In our testing, Entra evaluates those requests as coming from **[Anthropic’s outbound IP addresses](https://platform.claude.com/docs/en/api/ip-addresses#outbound-ip-addresses)**, identifying the member and carrying the device recorded when they connected, rather than the member’s current device or network. What that means for each kind of policy:

- **Group-based access**: Supported. Scope your policy to specific security groups, or set **Assignment required** on both Claude applications as described in **[Set up the Microsoft 365 connector](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector)**.

- **Multi-factor authentication (MFA)**: Supported. MFA is enforced when the member signs in to connect. If your MFA policy doesn't apply to the connector sign-in, for example because it targets specific applications, or has conditions that can skip MFA there, create a separate policy with no conditions that requires MFA for the two Claude applications.

- **Device compliance**: Supported, with a difference in when it's checked. In our testing, the policy is evaluated against the device the member connects from. A device that doesn't meet the policy isn't stopped at the connect screen; its requests fail from the first tool call afterwards. The connection then carries that device record, and ongoing access is checked against the record rather than the device currently in use, until the member next reconnects. Each member's most recent connection is the one that counts. The record is only created if the member's browser can prove the device to Entra, so a compliant device used with a browser profile that isn't signed in to your organization is treated as not compliant. Members who are blocked (`AADSTS53000`) fix it by reconnecting from a device that meets the policy, in a browser signed in to your organization. Keep the policy assigned to the Claude applications; excluding them removes the check.

- **Location and network restrictions**: Not supported. In our testing, the server-side requests always appear to come from Anthropic's IP ranges, wherever the member is, so a policy that limits sign-ins to your network or VPN blocks the connector for every member. The same applies to sign-in frequency policies. Learn how to exclude Anthropic's IP ranges in **[Set up the Microsoft 365 connector](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector)**.

**Warning:** Don't change a device policy to require a compliant device *or* multi-factor authentication as a workaround. In our testing the MFA proof carries through the stored connection in the same way, so the policy can end up satisfied for every member and the device requirement stops doing anything reliable.

To stop members from connecting a work Microsoft 365 account to a Claude account outside your organization, turn on **[Restrict verified-domain connectors to your enterprise](https://support.claude.com/en/articles/15402193-restrict-verified-domain-connectors-to-your-enterprise)**.

**5. User-level permissions**

- The Microsoft 365 Connector uses **[delegated permissions](https://learn.microsoft.com/en-us/graph/permissions-overview?tabs=http#delegated-permissions)**.

- Users can only access Microsoft 365 data **they already have permission** for

- SharePoint search uses the Sites.Read.All and Files.Read.All permissions. Site-specific permissioning (using *.Selected permissions) is not supported because the underlying search is tenant-wide.

- Users cannot bypass SharePoint sharing settings or folder permissions.

- Users can't access other users' private files or emails. Users can search shared mailboxes they've been granted delegate access to in Microsoft 365, including full access and folder-level delegation. Shared mailbox access remains read-only, via the `Mail.Read.Shared` permission. Email search doesn't reach a user's separate Online Archive (In-Place Archive) mailbox.

- Delegated permissions mean Claude acts with the user's own access. The connector doesn't evaluate your Microsoft Purview data loss prevention (DLP) policies itself.

**6. Token management**

- Refresh tokens expire after 90 days of inactivity by default, requiring re-authentication. This can be customized in Microsoft Entra ID using a token lifetime policy.

- Access tokens typically expire within 60-90 minutes per Microsoft Entra ID defaults and are automatically refreshed.

- Admins or users can revoke access anytime via Microsoft Entra ID.

- The Microsoft 365 Connector doesn’t see or store passwords.

**7. Sensitivity labels (Enterprise plans)**

Owners and Primary Owners can connect a Microsoft Entra tenant and choose Microsoft Purview sensitivity labels to block. The connector then checks SharePoint and OneDrive files, email, and email attachments before it gives Claude the content:

- **Read and change:** the connector refuses a file or email with a blocked label, and one whose label it can't determine. It refuses to replace the content of a file when Microsoft reports any label.

- **Search:** results leave out blocked items only when Microsoft's search index holds the label. Until then, a search can return a blocked file's name, or a blocked email's subject, sender, recipients, and date.

- **Lists:** mail folder lists leave out blocked email, and email whose label the connector can't determine. SharePoint and OneDrive folder lists still show a blocked file's name, size, modified time, and link.

- **Where the check runs:** for a SharePoint or OneDrive file, the connector reads the label before it downloads the file. Microsoft's search results can include a short excerpt of a file. The connector removes it before Claude sees it. For an email or an attachment, the connector's server retrieves the item to read its label, then withholds it from Claude if it's blocked or its label can't be determined.

- **Scope:** labels are blocked for everyone who connects with a work or school account from the tenant. They aren't blocked for people who connect from another tenant or with a personal account.

- **Not checked and not blocked:** file types other than Office, PDF, and MP4 (such as text files, images, and archives), image and text attachments on email that isn't blocked, calendar events, Teams messages, meeting transcripts, SharePoint pages and lists, files inside a folder that Claude moves, copies, or deletes, quoted text in replies, and content Claude creates.

- See **[Block files and email from Claude by sensitivity label](https://support.claude.com/en/articles/18549037-block-files-and-email-from-claude-by-sensitivity-label)**.

### Security architecture summary

**Authentication flow**

- **OAuth 2.0 On-Behalf-Of (OBO):** Industry-standard delegated authentication

- **PKCE protection**: Public client uses Proof Key for Code Exchange to prevent authorization code interception

- **Two-stage token exchange**: User authenticates to obtain access token for MCP server, then MCP server exchanges it for Graph API access using OBO flow with confidential client credentials. In this flow, not even the user or their Claude client has access to the OBO tokens. Only the MCP server can access and use tokens with access to the user’s data via the Microsoft Graph API.

- **No credential storage**: Users never share Microsoft passwords with Anthropic

- **Encrypted token storage**: Access and refresh tokens are encrypted while cached by the Claude backend

**Data flow**

- Documents and other content are retrieved **during active queries and when Claude Duet checks your connected apps**

- **Tool call results** from the connector that are **part of stored chats are retained**

- **The user who requested the Claude chat** can see the tool call results and Claude’s response incorporating the data

- **Other users shared on the chat** can only see Claude’s response incorporating the result of the tool call. Members of your organization may also be able to open Microsoft 365 files that Claude gave you in the chat.

- Each request creates a fresh data flow which is cleaned up after the response is returned. This doesn't remove a copy of a file that Claude has saved.

- A saved copy is outside Microsoft 365. Changing a DLP policy, a retention policy, or someone's access in Microsoft 365, or deleting the file there, doesn't change the copy.

- If your organization uses **[inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks)**, a hook sees a saved file's name and path, not its contents. It can then see text Claude reads from the file.

- Claude can save a copy even when the "File downloads from connectors" setting is off.

- Cowork in the cloud is off by default on Enterprise plans. With it off, Claude can still save a copy in another cloud environment or on the computer where Claude is running.

**Multi-tenant isolation**

- Microsoft Entra tenants are **cryptographically separated** from each other using a common-scoped multi-tenant configuration

- Multi-tenant isolation is cryptographically enforced through digitally signed access tokens that bind each user to their organization’s tenant

### Available capabilities

**Read and search tools**

The Required permission columns in the tables below show the main permissions each tool uses. Tools that work with dates or times also use MailboxSettings.Read, when granted, for the user's time zone. Admin consent grants every permission in the Permissions list below, so use that list for a permissions request.

The connector provides **read-only** access to:

| **Tool**                      | **Description**                                                                                      | **Required permission**                                                                                                                                                                                                                                                                                                                                                                       |
| ----------------------------- | ---------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `sharepoint_search`           | Search SharePoint documents and pages                                                                | Files.Read.All, Sites.Read.All                                                                                                                                                                                                                                                                                                                                                                |
| `sharepoint_folder_search`    | Find SharePoint folders by name                                                                      | Files.Read.All, Sites.Read.All                                                                                                                                                                                                                                                                                                                                                                |
| `outlook_email_search`        | Search email with sender/date filters                                                                | Mail.Read (Mail.Read.Shared for shared mailboxes)                                                                                                                                                                                                                                                                                                                                             |
| `outlook_calendar_search`     | Search calendar events                                                                               | Calendars.Read (Calendars.Read.Shared for shared calendars)                                                                                                                                                                                                                                                                                                                                   |
| `find_meeting_availability`   | Find available meeting times                                                                         | Calendars.Read.Shared                                                                                                                                                                                                                                                                                                                                                                         |
| `outlook_find_available_time` | Find open times for a meeting with other people                                                      | Calendars.Read.Shared                                                                                                                                                                                                                                                                                                                                                                         |
| `chat_message_search`         | Search Teams chat and channel messages                                                               | Chat.Read, ChannelMessage.Read.All                                                                                                                                                                                                                                                                                                                                                            |
| `teams_list_chats`            | List the user's Teams chats                                                                          | Chat.Read                                                                                                                                                                                                                                                                                                                                                                                     |
| `teams_list_teams`            | List the teams the user belongs to                                                                   | Team.ReadBasic.All                                                                                                                                                                                                                                                                                                                                                                            |
| `teams_list_channels`         | List the channels in a team                                                                          | Channel.ReadBasic.All                                                                                                                                                                                                                                                                                                                                                                         |
| `teams_list_channel_messages` | Read messages in a Teams channel                                                                     | ChannelMessage.Read.All                                                                                                                                                                                                                                                                                                                                                                       |
| `search_people`               | Find people by name or email address                                                                 | People.Read                                                                                                                                                                                                                                                                                                                                                                                   |
| `get_me`                      | Read the signed-in user's own profile                                                                | User.Read                                                                                                                                                                                                                                                                                                                                                                                     |
| `get_granted_scopes`          | List the Microsoft Graph permissions the connector has for the signed-in user                        | None                                                                                                                                                                                                                                                                                                                                                                                          |
| `read_resource`               | Read files, SharePoint pages, emails, calendar events, Teams messages, or meeting transcripts by URI | Depends on what it reads:<br>     Files: Files.Read.All<br>SharePoint pages: Sites.Read.All<br>Email: Mail.Read (Mail.Read.Shared for shared mailboxes)<br>Calendar events: Calendars.Read (Calendars.Read.Shared for shared calendars)<br>Teams chats: Chat.Read<br>Teams channels: ChannelMessage.Read.All<br>Meeting transcripts: OnlineMeetings.Read and OnlineMeetingTranscript.Read.All |

**Write tools**

| **Tool**                         | **Description**                                      | **Required permission**   |
| -------------------------------- | ---------------------------------------------------- | ------------------------- |
| `outlook_send_mail`              | Send an email as the user                            | Mail.Send                 |
| `outlook_forward_mail`           | Forward an existing message                          | Mail.Send                 |
| `outlook_send_draft`             | Send an existing draft                               | Mail.Send                 |
| `outlook_trash_thread`           | Move a conversation to Deleted Items                 | Mail.ReadWrite            |
| `outlook_untrash_thread`         | Restore a conversation from Deleted Items            | Mail.ReadWrite            |
| `outlook_batch_delete_messages`  | Move multiple messages to Deleted Items              | Mail.ReadWrite            |
| `outlook_create_draft`           | Create a draft email                                 | Mail.ReadWrite            |
| `outlook_create_reply_draft`     | Create a reply draft on a message                    | Mail.ReadWrite            |
| `outlook_create_reply_all_draft` | Create a reply-all draft on a message                | Mail.ReadWrite            |
| `outlook_update_draft`           | Update an existing draft                             | Mail.ReadWrite            |
| `outlook_delete_draft`           | Move a draft to Deleted Items                        | Mail.ReadWrite            |
| `outlook_create_label`           | Create a category in the master list                 | MailboxSettings.ReadWrite |
| `outlook_update_label`           | Rename or recolor a category                         | MailboxSettings.ReadWrite |
| `outlook_delete_label`           | Remove a category from the master list               | MailboxSettings.ReadWrite |
| `outlook_modify_labels`          | Add/remove categories on one message                 | Mail.ReadWrite            |
| `outlook_modify_thread_labels`   | Add/remove categories across a thread                | Mail.ReadWrite            |
| `outlook_batch_modify_labels`    | Add/remove categories on multiple messages           | Mail.ReadWrite            |
| `outlook_create_event`           | Create a calendar event                              | Calendars.ReadWrite       |
| `outlook_update_event`           | Update an existing event                             | Calendars.ReadWrite       |
| `outlook_delete_event`           | Delete a calendar event                              | Calendars.ReadWrite       |
| `outlook_respond_to_event`       | Accept, decline, or tentatively accept an invitation | Calendars.ReadWrite       |
| `outlook_set_vacation`           | Set the automatic-reply (out-of-office) message      | MailboxSettings.ReadWrite |
| `outlook_create_filter`          | Create an inbox rule                                 | MailboxSettings.ReadWrite |
| `outlook_delete_filter`          | Delete an inbox rule                                 | MailboxSettings.ReadWrite |
| `sharepoint_upload_file`         | Create a new file in a library or folder             | Files.ReadWrite.All       |
| `sharepoint_update_file`         | Replace an existing file's content                   | Files.ReadWrite.All       |
| `sharepoint_create_folder`       | Create a new folder                                  | Files.ReadWrite.All       |
| `sharepoint_rename_item`         | Rename a file or folder                              | Files.ReadWrite.All       |
| `sharepoint_move_item`           | Move a file or folder                                | Files.ReadWrite.All       |
| `sharepoint_copy_item`           | Copy a file or folder                                | Files.ReadWrite.All       |
| `sharepoint_delete_item`         | Delete a file or folder (to recycle bin)             | Files.ReadWrite.All       |
| `teams_send_chat_message`        | Send a message in an existing Teams chat             | ChatMessage.Send          |
| `teams_send_channel_message`     | Post or reply in a Teams channel                     | ChannelMessage.Send       |
| `teams_reply_channel_message`    | Reply in a Teams channel thread                      | ChannelMessage.Send       |
| `teams_create_chat`              | Start a new Teams chat                               | Chat.Create               |

**Note:** The `sharepoint_*` file tools also work in OneDrive, wherever the user already has edit access. OneDrive for Business stores files in a SharePoint library, so the same tools cover both. `sharepoint_delete_item` moves the file or folder, including its contents, to the recycle bin. It doesn’t delete it permanently.

**Note:** On Team and Enterprise plans, users can't choose **Always allow** for the following tools, unless an admin has set that tool to **Always allow** on or after November 9, 2026:

- `outlook_send_mail`

- `outlook_forward_mail`

- `outlook_send_draft`

- `outlook_create_event`

- `outlook_update_event`

- `outlook_delete_event`

- `outlook_respond_to_event`

- `outlook_set_vacation`

- `teams_send_chat_message`

- `teams_send_channel_message`

- `teams_reply_channel_message`

This limit doesn't apply to organizations that added the Microsoft 365 connector for the first time after November 9, 2026. There, admins can set each of these tools to **Always allow**, **Always ask** (previously Needs approval), or **Blocked**, as for any other write tool. Removing the connector and adding it again usually keeps the organization's original install date, so it usually doesn't change whether the limit applies. Admins in other organizations who see a notice about these tools can set them to **Always allow** now in **Review write tools**, in **Review tool restrictions**, or on the **Tools** tab. The limit ends right away for each tool an admin sets to **Always allow**, and users can then choose **Always allow** for it. Some users may have chosen **Always allow** for that tool in the past. That earlier choice can take effect right away, so Claude can stop asking them. Claude asks everyone else by default until they choose it.

If the organization has more than one Microsoft 365 connector, the tool must be saved on each one. An **Always allow** saved before November 9, 2026 doesn't end the limit until an admin saves it again. For the rest of these tools, users must still approve each use until the limit is removed on or after December 9, 2026. Any of these tools an admin hasn't set by then will change to **Always ask**, unless the whole connector is set to **Blocked**.

Organizations that have enabled HIPAA aren't part of these changes to default blocks and limits: they don't get a notice, and neither setting **Always allow** nor adding the connector for the first time ends this limit.

In Cowork, users can choose **Always allow** only when the organization setting **Allow “Always allow” for connector tools** is on. Changes an admin saves apply right away. A tool set to **Always allow** turns on right away if it was blocked by default. With **Always allow**, Claude may use a tool without asking anyone first, including in “Automatically approve” mode and in some scheduled tasks, such as a cloud scheduled task set to “Automatically approve” or a Claude Code routine. Scheduled tasks in the cloud may wait for approval or finish without tools on **Always ask**. On Free, Pro, Max, and Ultra plans, users can choose **Always allow** for these tools.

Write tools start on in organizations that added the connector for the first time after November 9, 2026, and may already be on in others. Admins can block them. When write tools are on, the connector also exposes write tools for sending and organizing email, managing drafts and calendar events, updating mailbox settings, creating and updating files in OneDrive and SharePoint, and sending Teams messages.

In organizations that added the connector before the Teams write tools launched in September 2026, Admins can set each Teams write tool individually in **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)** within “Microsoft 365”. If a Teams write tool is blocked by default, setting the connector's default restriction to No restriction doesn't turn it on. Claude can send messages in Teams but can't change Teams settings, memberships, or permissions.

Write tools include the following built-in safeguards:

**Attribution.** Emails Claude sends include an attribution header identifying them as agent-initiated. File writes, calendar writes, and Teams messages aren't currently tagged.

**Rate limits.** Per-user limits apply to writes, sends, and recipients.

**Attachment restriction.** Attachments aren't supported in any write tool—sending, forwarding, and drafting all reject messages with attachments.

**Blocked by default until at least December 9, 2026.** Organizations that used the connector before write tools or the Teams write tools launched have some write tools blocked by default. Admins can choose a setting for each of these tools now in **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**.

On or after December 9, 2026, any of these tools that an admin hasn't changed will be set to **Always ask**, unless the whole connector is set to **Blocked**. If one of these tools is among the 11 Outlook, Calendar, and Teams tools with a limit that Anthropic will remove on or after that date, admins can set it to **Always allow** now. It turns on right away.

Once it's saved on each of the organization's Microsoft 365 connectors, the limit ends for that tool, and members can choose **Always allow** for it. Claude may then use it without asking anyone first, including in “Automatically approve” mode and in some scheduled tasks, such as a cloud scheduled task set to “Automatically approve” or a Claude Code routine. Scheduled tasks in the cloud may wait for approval or finish without tools on **Always ask**. Organizations that have enabled HIPAA aren't part of these changes to default blocks and limits.

**Confirmation required.** Outside "Automatically approve" and "Skip all approvals" modes, in chat and Cowork, Claude asks the user to confirm before it sends or forwards an email, sends a Teams message, creates, changes, deletes, or responds to a calendar event, or sets an automatic reply. In **["Automatically approve" mode](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5)**, these actions can run without asking the user, unless an automated check flags them as risky or the user’s organization requires approval. The check can miss risky actions. To approve them, the user can use Manual or set the tool's permission to **["Always ask"](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5)** if that option is available. On Team and Enterprise plans, users can't choose **Always allow** for these tools, unless an admin has set that tool to **Always allow** on or after November 9, 2026. Otherwise the user confirms each use. The exception is organizations that added the Microsoft 365 connector for the first time after November 9, 2026. There, admins can set each of these tools to **Always allow**, **Always ask**, or **Blocked**, and when an admin sets a tool to **Always allow**, each user can choose **Always allow** for it.

In Cowork, users can choose **Always allow** for these tools only when the organization setting **Allow “Always allow” for connector tools** is on. Removing the connector and adding it again usually keeps the organization's original install date, so it usually doesn't change whether the limit applies. In other organizations, admins who see a notice about these tools can set them to **Always allow** now. The limit ends right away for each tool an admin sets to **Always allow**, and each user can then choose **Always allow** for it.

Some users may have chosen **Always allow** for that tool in the past. That earlier choice can take effect right away, so Claude can stop asking them. If the organization has more than one Microsoft 365 connector, the tool must be saved on each one. For the rest of these tools, users must still confirm each use until the limit is removed on or after December 9, 2026.

With **Always allow**, Claude may use a tool without asking anyone first, including in “Automatically approve” mode and in some scheduled tasks, such as a cloud scheduled task set to “Automatically approve” or a Claude Code routine. On Free, Pro, Max, and Ultra plans, outside "Automatically approve" mode, Claude asks by default, and each user can choose **Always allow** for any of these tools. Claude then uses that tool without asking them.

Organizations that have enabled HIPAA aren't part of these changes to default blocks and limits.

### Permissions list

**Basic permissions**

- **[User.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#userread)** - Sign in and read user profile (basic requirement)

- **[openid](https://learn.microsoft.com/en-us/graph/permissions-reference#openid)** - Sign in with organizational account

- **[offline_access](https://learn.microsoft.com/en-us/graph/permissions-reference#offline_access)** - Maintain access to data

- **[email](https://learn.microsoft.com/en-us/graph/permissions-reference#email)** - View email address

- **[profile](https://learn.microsoft.com/en-us/graph/permissions-reference#profile)** - View basic profile information

**Mail permissions**

- **[Mail.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#mailread)** - Read user mail (required for email tools/resources)

- **[Mail.ReadBasic](https://learn.microsoft.com/en-us/graph/permissions-reference#mailreadbasic)** - Read user mail metadata (alternative for limited functionality)

- **[Mail.Read.Shared](https://learn.microsoft.com/en-us/graph/permissions-reference#mailreadshared)** - Read user and shared mail

- **[MailboxFolder.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#mail-permissions)** - Read a user's mailbox folders

- **[MailboxItem.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#mail-permissions)** - Read a user's mailbox items

- **[MailboxSettings.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#mailboxsettingsread)** - Read mailbox settings, like the user's time zone

**Calendar permissions**

- **[Calendars.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#calendarsread)** - Read user calendars and events

- **[Calendars.Read.Shared](https://learn.microsoft.com/en-us/graph/permissions-reference#calendarsreadshared)** - Read calendars user can access, including shared

**User directory**

- **[User.ReadBasic.All](https://learn.microsoft.com/en-us/graph/permissions-reference#userreadbasicall)** - Read basic profiles of all users

- **[People.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#peopleread)** - Find people in the organization, for example to start a chat with them

**Chat permissions**

- **[Chat.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#chatread)** - Read user chat messages

- **[Chat.ReadBasic](https://learn.microsoft.com/en-us/graph/permissions-reference#chatreadbasic)** - Read user chat metadata (alternative for limited functionality)

- **[ChatMember.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#chatmemberread)** - Read the members of chats

- **[ChatMessage.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#chatmessageread)** - Read user chat messages (more specific than Chat.Read)

**Channel permissions**

- **[Team.ReadBasic.All](https://learn.microsoft.com/en-us/graph/permissions-reference#teamreadbasicall)** - Read the names and descriptions of teams

- **[Channel.ReadBasic.All](https://learn.microsoft.com/en-us/graph/permissions-reference#channelreadbasicall)** - Read the names and descriptions of channels

- **[ChannelMessage.Read.All](https://learn.microsoft.com/en-us/graph/permissions-reference#channelmessagereadall)** - Read channel messages

**Meeting permissions**

- **[OnlineMeetings.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#onlinemeetingsread)** - Read online meetings

- **[OnlineMeetingTranscript.Read.All](https://learn.microsoft.com/en-us/graph/permissions-reference#onlinemeetingtranscriptreadall)** - Read meeting transcripts

**Files permissions**

- **[Files.Read](https://learn.microsoft.com/en-us/graph/permissions-reference#filesread)** - Read user files

- **[Files.Read.All](https://learn.microsoft.com/en-us/graph/permissions-reference#filesreadall)** - Read all files user can access

**Sites permissions**

- **[Sites.Read.All](https://learn.microsoft.com/en-us/graph/permissions-reference#sitesreadall)** - Read items in all site collections

**Write permissions**

Requested as part of the updated consent set; used only when write tools are enabled:

- **[Mail.Send](https://learn.microsoft.com/en-us/graph/permissions-reference#mailsend)** - Send and forward email

- **[Mail.ReadWrite](https://learn.microsoft.com/en-us/graph/permissions-reference#mailreadwrite)** - Create, update, and delete drafts; move and label messages

- **[Calendars.ReadWrite](https://learn.microsoft.com/en-us/graph/permissions-reference#calendarsreadwrite)** - Create, update, delete, and respond to calendar events

- **[Files.ReadWrite.All](https://learn.microsoft.com/en-us/graph/permissions-reference#filesreadwriteall)** - Create, update, and delete files and folders in OneDrive and SharePoint

- **[MailboxSettings.ReadWrite](https://learn.microsoft.com/en-us/graph/permissions-reference#mailboxsettingsreadwrite)** - Manage categories, inbox rules, and automatic replies

- **[ChatMessage.Send](https://learn.microsoft.com/en-us/graph/permissions-reference#chatmessagesend)** - Send a Teams chat message on the user's behalf

- **[ChannelMessage.Send](https://learn.microsoft.com/en-us/graph/permissions-reference#channelmessagesend)** - Post or reply in a Teams channel

- **[Chat.Create](https://learn.microsoft.com/en-us/graph/permissions-reference#chatcreate)** - Start a new Teams chat on the user's behalf

**Sensitivity label setup**

Connecting a tenant for sensitivity labels is a separate sign-in for a Microsoft Entra administrator. It uses `openid`, `profile`, [`User.Read`](https://learn.microsoft.com/en-us/graph/permissions-reference#userread), and `SensitivityLabel.Read`, to check the administrator's role and read the tenant's list of labels. It doesn't read files or email. The connector's own label checks need no permissions beyond the ones in this list.

### Current limitations

- **Teams write access is limited to messaging**: Claude can send a chat message, post or reply in a channel, or start a new chat, but can't modify Teams settings, memberships, or permissions.

- **User-level access only**: Access with service principal authentication is not supported.

- **Online Archive mailboxes aren't searched**: email search covers each user's primary mailbox, including its Archive folder, and any shared mailboxes they can access. It doesn't cover the separate Online Archive mailbox (also called the In-Place Archive), so messages that a retention policy has moved there won't appear in results.

### Frequently asked questions

**Can we test with a small pilot group before enterprise-wide rollout?**

Yes. The recommended approach is to use app assignment to restrict who can use the connector:

- Enable the connector (Team and Enterprise Owners enable it in organization settings; individual plan users can connect directly).

- Microsoft Entra Admin completes pre-consent setup

- Use Microsoft Entra Enterprise App assignment to restrict access to specific users or groups (e.g., assign only "IT Security Test Group" to the app).

- Expand groups progressively for gradual deployment

**How do we ensure no data leakage occurs between our organization and others in the multi-tenant environment?**

Multi-tenant isolation ensures complete separation:

- Server uses the common tenant configuration to accept tokens from any Microsoft Entra ID tenant

- Each user's token contains their organization's tenant ID (tid claim) which is validated

- Graph API tokens obtained through OBO are automatically scoped to the user and their tenant

- Cross-tenant token access is prevented cryptographically by the design of Microsoft Graph’s OAuth 2.0 implementation.

**What happens if someone tries to connect with a personal Microsoft account?**

It depends on which option they choose:

- **Work or school option:** Signing in with a personal account gives an authentication error.

- **Personal account option:** On Free, Pro, Max, and Ultra plans, people can connect a personal account here. This option isn't shown on Team and Enterprise plans.

Learn more about **[personal Microsoft accounts](https://support.claude.com/en/articles/15183774-connect-to-microsoft-365#h_cffabf2c6c)**.

**Do you have audit logging for compliance?**

Yes. All Graph API calls made by the connector are logged in your organization's Microsoft 365 audit log, which you can access through the M365 Compliance Center. These logs show the timestamp, user, operation performed, and resource accessed, with retention periods matching your Microsoft 365 audit policy. Additionally, Anthropic logs authentication and tool execution events. Content that label blocking refuses isn't recorded as a separate event in Claude's audit logs. For Enterprise organizations, connecting or disconnecting a Microsoft Entra tenant and changing blocked labels are recorded in your organization's audit logs.

**Can we revoke access if we discover unauthorized usage?**

There are multiple revocation methods:

- **Individual:** Users disconnect from their connectors

- **Admin-level**: On Team and Enterprise plans, Owners disable the connector in Claude organization settings (all team members affected).

- **Permission-level**: Revoke specific permissions in Microsoft Entra Admin Center

- **Tenant-level**: Revoke all permissions in Microsoft Entra Admin Center

---

## Personal Microsoft accounts

On Free, Pro, Max, and Ultra plans, people can connect a personal Microsoft account, such as an Outlook.com, Hotmail, Live, or MSN account. This option isn't shown on Team and Enterprise plans. Learn more in **[Connect to Microsoft 365](https://support.claude.com/en/articles/15183774-connect-to-microsoft-365)**.

- **Separate applications:** Personal accounts use their own Microsoft applications, which accept only personal accounts. Your tenant's applications and consent aren't involved.

- **Consent:** Each person consents for their own account. There's no admin step, and Microsoft Entra controls such as Conditional Access and app assignment don't apply.

- **Tools:** Personal accounts get the tools in Available capabilities, except the Teams tools, `chat_message_search`, `find_meeting_availability`, `outlook_find_available_time`, `outlook_create_filter`, `outlook_delete_filter`, and `outlook_set_vacation`. `read_resource` can't read Teams content, SharePoint sites or pages, or meeting transcripts. The `sharepoint_*` tools work on the person's own OneDrive, including shared items they've added to it, and don't use `Sites.Read.All`.

- **Write tools:** There's no admin setting, so write tools are available once connected. Attribution, rate limits, and the attachment restriction still apply. The "Always allow" limits in Available capabilities don't apply to personal accounts.

- **Permissions:** Personal accounts request these Microsoft Graph permissions: `User.Read`, `offline_access`, `Mail.Read`, `Mail.ReadWrite`, `Mail.Send`, `MailboxSettings.Read`, `MailboxSettings.ReadWrite`, `Calendars.Read`, `Calendars.ReadWrite`, `Files.Read.All`, `Files.ReadWrite.All`, and `People.Read`. Sign-in also requests `openid` and `email`, so Claude receives the account's email address.

- **Terms:** On Free, Pro, Max, and Ultra plans, this connection falls under Anthropic's **[Consumer Terms of Service](https://www.anthropic.com/legal/consumer-terms)** and **[Privacy Policy](https://www.anthropic.com/legal/privacy)**.

- **Access removal:** People disconnect from their connectors and can remove the permission in their Microsoft account.

- **Data handling:** The connector retrieves data on demand and doesn't cache file content. For some files and email attachments, Claude can request the original through the connector and save a copy outside Microsoft 365, in the cloud environment or on the computer where Claude is running. This is rolling out gradually and isn't available to everyone. Your original email and files stay in your Microsoft account, but content Claude retrieves becomes part of your chat. Credentials are encrypted and managed by Anthropic's backend infrastructure, and the connector doesn’t see or store passwords. Tool call results in stored chats are retained.

---

## Certifications

Anthropic has the following certifications:

- SOC 2 Type II (annual audit)

- ISO 27001 certified

- DPA available on Team and Enterprise plans

---

## Additional resources

- **[Set up the Microsoft 365 connector](https://support.claude.com/en/articles/12542951-)**

- **[Connect Claude to Microsoft 365](https://support.claude.com/en/articles/15183774)**

- **[Overview of Microsoft Graph permissions: Delegated permissions](https://learn.microsoft.com/en-us/graph/permissions-overview?tabs=http#delegated-permissions)**

- **[Microsoft 365 connector for Claude: architecture and data flows (Anthropic Trust Center)](https://trust.anthropic.com/resources?s=z7e632bdv3hjh3j4bufuzn&name=microsoft-365-connector-for-claude:-architecture-and-data-flows)**

- **[Block files and email from Claude by sensitivity label](https://support.claude.com/en/articles/18549037-block-files-and-email-from-claude-by-sensitivity-label)**