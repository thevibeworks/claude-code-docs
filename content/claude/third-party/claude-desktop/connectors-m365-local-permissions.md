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

# Local Microsoft 365 connector permissions

> Choose what Claude can read and change through the local Microsoft 365 connector with Microsoft Graph scopes, tool approvals, and sensitivity labels.

You control what Claude can read and change through the [local Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md) in the connector's `managedMcpServers` entry. You can [change the read scopes](#configure-scopes), [grant write scopes](#grant-write-scopes), and [block content by sensitivity label](#block-content-by-sensitivity-label).

> [!NOTE]
>
> For the remote connector, see [Control write actions on the remote connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#control-write-actions-on-the-remote-connector).

## Configure scopes

With no `scope` field, the connector requests the standard read set at sign-in:

| Scope | Purpose |
| - | - |
| `User.Read` | Read the signed-in user's profile |
| `Mail.Read`, `Mail.Read.Shared` | Read mail in the user's and shared mailboxes |
| `Calendars.Read`, `Calendars.Read.Shared` | Read events in the user's and shared calendars, and find meeting times |
| `Files.Read.All` | Read files the user can access in OneDrive and SharePoint |
| `Sites.Read.All` | Read SharePoint site content the user can access |
| `Chat.Read` | Read Teams chat messages the user can access |
| `OnlineMeetings.Read` | Read the user's online meetings |
| `offline_access` | Refresh tokens without re-prompting |

To request a different set, list scopes in the entry's `scope` field (**Access** in the admin console and the in-app configuration window). The connector then requests exactly that list (plus `User.Read` and `offline_access`, which are always included), so to add [optional read scopes](#optional-read-scopes) or [write scopes](#grant-write-scopes), also list the standard scopes that you want to keep. Whatever you list must also be consented on the [app registration](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#set-up-the-local-connector). Keep the two lists in sync.

Once **Access** differs from the default scopes, the form shows the link **Approve in Microsoft Entra**, with which a Microsoft Entra administrator can consent to everything under **Access** at once. To send the link to that administrator, click **Copy link**. The admin console shows the link, and so does the in-app configuration window in Claude Desktop 20.10192.0 or later.

Check these before you add a scope:

* **Admin consent**: grant admin consent for `ChannelMessage.Read.All`, `OnlineMeetingTranscript.Read.All`, `User.Read.All`, or a OneNote scope in Microsoft Entra before you list it in `scope`. While the connector requests one of these scopes without consent, Microsoft Entra refuses the whole token request (`AADSTS65001`) instead of leaving that scope out.
* **Scope name**: the `scope` field accepts only scopes the connector can use. An entry containing an unrecognized scope name is rejected as a whole at configuration load, with an error in the app's main log listing the valid names, and the connector does not appear.
* **App version**: `User.Read.All` and the four OneNote scopes (`Notes.Read`, `Notes.Read.All`, `Notes.ReadWrite`, `Notes.ReadWrite.All`) require Claude Desktop 19.9903.0 or later. An earlier version rejects the whole entry, so add these scopes once every device has updated.

> [!NOTE]
>
> Narrowing or removing `scope` shrinks what the connector requests at the next sign-in, but it does not narrow the tokens that the registration can already obtain: Microsoft Entra issues tokens carrying every scope previously consented for the app, regardless of what is requested. To revoke access, go to **Enterprise applications** in the Microsoft Entra admin center, open the connector's app, and remove the consent under **Permissions**.

### Optional read scopes

These read scopes aren't in the standard set:

| Scope | Purpose |
| - | - |
| `ChannelMessage.Read.All` | Search Teams messages, including 1:1 and group chats, and list a channel's messages. Requires tenant-admin consent |
| `OnlineMeetingTranscript.Read.All` | Read meeting transcripts. Requires tenant-admin consent |
| `MailboxSettings.Read` | Read the user's mailbox time zone so that dates in requests follow the user's local time rather than UTC |
| `People.Read` | Search for people, which resolves a name to a user before starting a Teams chat. The results include each person's phone numbers, department, office, and company |
| `User.Read.All` | Add each person's manager to the results of a people search. Has no effect without `People.Read`. Requires tenant-admin consent |
| `Notes.Read` | List the OneNote notebooks, sections, and pages in the user's own OneDrive, and read a page |
| `Notes.Read.All` | List and read the OneNote notebooks of a team, a SharePoint site, or another user, where the user can open them |
| `Team.ReadBasic.All`, `Channel.ReadBasic.All` | List the user's teams and their channels, to find the IDs that the channel-message tools take |

Until `ChannelMessage.Read.All` is granted, Teams message search returns an error with an admin consent link, including for 1:1 and group chats. Claude can still list chats (`teams_list_chats`) and read their messages (`read_resource`) with `Chat.Read`. Until `OnlineMeetingTranscript.Read.All` is granted, transcript requests return a permission error.

Claude finds a OneNote page by its notebook, section, title, and date, because OneNote has no search over page text. OneNote isn't available where `azureCloud` is `us-gov-high` or `us-gov-dod`. If the entry has a [`sensitivityLabels` list](#block-content-by-sensitivity-label), the connector refuses every OneNote page.

### Read and search tools

The connector provides these read and search tools:

| Tool | What it does |
| - | - |
| `outlook_email_search` | Search Outlook mail |
| `outlook_calendar_search` | Search calendar events |
| `find_meeting_availability` | Find free meeting times |
| `outlook_find_available_time` | Find open time slots for a meeting between the user and specific participants |
| `chat_message_search` | Search Teams messages in 1:1 chats, group chats, and channels (needs `ChannelMessage.Read.All` as well as `Chat.Read`) |
| `sharepoint_search`, `sharepoint_folder_search` | Search SharePoint and OneDrive |
| `sharepoint_find_site` | Find a SharePoint site. Requires Claude Desktop 19.39161.0 or later |
| `sharepoint_get_lists`, `sharepoint_get_list_items` | Find the lists and the pages library of a SharePoint site, and read a list's items |
| `sharepoint_list_sharing_links` | List the sharing links that a file has: what each link allows, who it works for, and when it expires. The tool doesn't return a link's address |
| `onenote_list_notebooks`, `onenote_list_pages` | List OneNote notebooks with their sections, and the pages of a section (need `Notes.Read` or `Notes.Read.All`) |
| `read_resource` | Fetch a specific item, such as a message, event, file, or OneNote page |
| `teams_list_chats` | List the user's Teams chats and their members, to find a chat to read or post in |
| `get_me` | Return the signed-in user's own profile |
| `get_granted_scopes` | List the scopes that Microsoft Entra grants the connector for the signed-in user |
| `search_people` | Search for people by name or email address, with their contact details (needs `People.Read`) |
| `teams_list_teams`, `teams_list_channels` | List the user's teams and a team's channels (need `Team.ReadBasic.All` and `Channel.ReadBasic.All`) |
| `teams_list_channel_messages` | List a channel's messages, or the replies in one conversation (needs `ChannelMessage.Read.All`) |

## Grant write scopes

With only read scopes granted, the connector is read-only. To let Claude take actions in Microsoft 365, grant write scopes: add them to the entry's [`scope` field](#configure-scopes) and consent them on the [app registration](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#set-up-the-local-connector).

Each write tool appears only when its scope is in the entry's list, so granting a subset of the write scopes exposes a matching subset of the tools, and removing the write scopes from the list returns the connector to read-only.

| Scope | What it enables |
| - | - |
| `Mail.Send` | Send mail, send drafts, and forward mail |
| `Mail.ReadWrite` | Create, update, and delete drafts; trash, untrash, and delete messages; apply and remove categories on messages. In Claude Desktop 19.39161.0 or later, mark messages as read or unread |
| `Calendars.ReadWrite` | Create, update, delete, and respond to calendar events |
| `Files.ReadWrite.All` | Create, update, rename, move, copy, and delete files and folders the user can edit in OneDrive and SharePoint. Make a sharing link for a file. With `Sites.Read.All`, publish an HTML page on a SharePoint site and change the page later |
| `Sites.ReadWrite.All` | Create, update, and delete items in SharePoint lists |
| `Notes.ReadWrite`, `Notes.ReadWrite.All` | Create, update, and delete OneNote pages: `Notes.ReadWrite` in the user's own notebooks, and `Notes.ReadWrite.All` in the notebooks of a team, a SharePoint site, or another user |
| `MailboxSettings.ReadWrite` | Create and delete mail filters, manage categories, and configure automatic replies |
| `ChatMessage.Send` | Post messages in existing Teams chats |
| `ChannelMessage.Send` | Post and reply to messages in Teams channels |
| `Chat.Create` | Start 1:1 and group Teams chats |

Sending drafts and forwarding mail also require a mail read scope (one of `Mail.Read`, `Mail.ReadWrite`, or `Mail.Read.Shared`) for the pre-send checks; the standard read set already includes one.

By default, Claude asks the user before each call to a write tool outside Auto mode. In a Code session in bypass permissions mode, Claude Desktop 20.12914.0 or later calls every write tool except the eleven named below without asking. The prompt can offer [an approval that lasts](#approvals-that-last-for-write-tools), except for eleven tools: `outlook_delete_event`, `outlook_respond_to_event`, `outlook_set_vacation`, and the eight [send tools](#approvals-for-send-tools). Administrators can change a tool's approval state with [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers).

In Claude Desktop 19.39161.1 or later, a task in Auto mode can call the other write tools without a prompt. In Claude Desktop 20.12914.0 or later, so can a Code session in Auto mode. New Code sessions start in Auto mode by default, even if you never set `autoModeEnabled`. Claude still asks the user before each call to one of the eleven tools, unless your `toolPolicy` allows the tool. To keep the prompt for another write tool, follow [Write tools in Auto mode](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#write-tools-in-auto-mode) before devices update.

> [accordion] The write tools that can run without a prompt
>
> To keep the prompt for these 31 tools, set each one to `"ask"` in the entry's `toolPolicy`. Leave out each tool that you block, because `"ask"` under a tool's exact name overrides a `"blocked"` for `"*"` or a wildcard.
>
> * **Mail**: `outlook_batch_delete_messages`, `outlook_batch_modify_labels`, `outlook_create_draft`, `outlook_create_filter`, `outlook_create_label`, `outlook_create_reply_all_draft`, `outlook_create_reply_draft`, `outlook_delete_draft`, `outlook_delete_filter`, `outlook_delete_label`, `outlook_modify_labels`, `outlook_modify_thread_labels`, `outlook_trash_thread`, `outlook_untrash_thread`, `outlook_update_draft`, and `outlook_update_label`
> * **Files and lists**: `sharepoint_copy_item`, `sharepoint_create_folder`, `sharepoint_create_list_item`, `sharepoint_create_sharing_link`, `sharepoint_delete_item`, `sharepoint_delete_list_item`, `sharepoint_move_item`, `sharepoint_rename_item`, `sharepoint_update_file`, `sharepoint_update_list_item`, and `sharepoint_upload_file`
> * **OneNote and Teams**: `onenote_create_page`, `onenote_delete_page`, `onenote_update_page`, and `teams_create_chat`

### Approvals that last for write tools

In Claude Desktop 20.12914.0 or later, the user can approve a write tool other than the eleven for more than one call. What the prompt offers depends on where Claude calls the tool:

* **A task or a chat**: **Allow for this task** covers the tool for the rest of the task. **Allow for all tasks** also covers later tasks and, unless you set [`mcpScheduledTaskApprovalLifetimeDays`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpscheduledtaskapprovallifetimedays), the runs of scheduled tasks in the Claude tab.
* **A Code session**: **Always allow** adds an allow rule for the tool to the user's Claude Code settings, so it covers every project. On an SSH host or in WSL, an approval covers only that session. In a scheduled task's run in the Code tab, an approval covers only that run, and an **Always allow** from another session doesn't count. In bypass permissions mode, Claude calls the tool with no prompt.

> [!WARNING]
>
> After such an approval, text that Claude reads, such as an email, can lead Claude to use the tool again with nobody asked. These tools include the ones that delete mail and files, create mail filters, and make sharing links. The approval stays when the user disconnects the connector or signs in with another account.

To limit these approvals, set one of these before devices update:

* **To have Claude ask before every call, in every mode**: set the tool to `"ask"` in [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#tool-permissions-for-managed-mcp-servers)
* **To limit an approval to one task or Code session**: set [`mcpWriteToolsAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpwritetoolsalwaysallowenabled) or [`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) to `false`. Claude Desktop then doesn't use an **Always allow** that a user already gave in a Code session. If you set only `mcpWriteToolsAlwaysAllowEnabled` after devices update, scheduled tasks in the Claude tab still use each **Allow for all tasks** that a user already gave. Neither key adds a prompt in Auto mode or bypass permissions mode

In these cases, Claude still asks before every call in a Code session:

* The session is on an SSH host that runs a Claude Code version earlier than 2.1.301.
* Your `toolPolicy` allows the tool only by a wildcard such as `outlook_*`. In a task, the prompt then offers **Allow for this task** as the longest approval.

### Approvals for send tools

The send tools are `outlook_send_mail`, `outlook_send_draft`, `outlook_forward_mail`, `outlook_create_event`, `outlook_update_event`, `teams_send_chat_message`, `teams_send_channel_message`, `teams_reply_channel_message`.

In Claude Desktop 18.57950.1 or later, these rules decide whether an `allow` for a send tool takes effect:

* **An `allow` that names the tool exactly**: in the Claude tab, Claude calls the tool without asking the user. In Code, Claude's calls to the tool then go by the user's permission mode and approvals, as for a tool with no `toolPolicy` entry. The `allow` counts only if it comes from device management (on Windows, machine policy under `HKLM` and not user policy under `HKCU`), from a bootstrap server that device management names, or from the Enterprise Admin Console
* **An `allow` for `"*"` or for a wildcard such as `outlook_*`**: resolves to `ask` for the send tools, so each call needs approval

An `allow` that you set earlier takes effect when a device updates. To keep the approval on each call, set the tool to `ask` before devices update.

### Let Auto mode decide on sends and calendar changes

By default, Claude asks the user before each call to a [send tool](#approvals-for-send-tools), `outlook_delete_event`, `outlook_respond_to_event`, or `outlook_set_vacation`. To let Auto mode's safety classifier decide instead, set those tools to `allow`. What an `allow` does depends on where Claude calls the tool:

* **A task in Auto mode**: the classifier checks each of Claude's calls. A call that passes runs without a prompt, so Claude can send an email that nobody has read. A call that doesn't pass is refused. After the classifier refuses several calls in a row, Claude asks the user.
* **A task in Manual or Accept edits, and every [Chat](https://claude.com/docs/third-party/claude-desktop/chat.md) conversation**: Claude calls the tool with no prompt and no check by the classifier. This applies to every user who gets the entry.

> [!WARNING]
>
> Tasks offer Auto mode only if [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `true`. If it isn't, an `allow` removes the prompt and nothing checks the calls. An `allow` also lets a [mod's own calls](https://claude.com/docs/third-party/claude-desktop/code-mods.md#tool-calls-that-a-mod-makes) to the tool run with no prompt and no check, in Auto mode too.

Allow the tools by name in the connector's entry. For the send tools, the `allow` counts only from [some configuration sources](#approvals-for-send-tools). List only the tools you want this for:

```json theme={null}
{
  "toolPolicy": {
    "outlook_send_mail": "allow",
    "outlook_send_draft": "allow",
    "outlook_forward_mail": "allow",
    "outlook_create_event": "allow",
    "outlook_update_event": "allow",
    "outlook_delete_event": "allow",
    "outlook_respond_to_event": "allow",
    "outlook_set_vacation": "allow",
    "teams_send_chat_message": "allow",
    "teams_send_channel_message": "allow",
    "teams_reply_channel_message": "allow"
  }
}
```

### Sharing links and SharePoint lists

A sharing link (`sharepoint_create_sharing_link`) works only for people in your organization, after they sign in. The link is view-only unless the user asks for an edit link. Microsoft 365 refuses a link that your tenant's or the site's sharing settings don't allow.

Claude Desktop 19.9903.0 adds write tools under scopes that your entry may already list: `sharepoint_create_sharing_link` under `Files.ReadWrite.All`, and `sharepoint_create_list_item`, `sharepoint_update_list_item`, and `sharepoint_delete_list_item` under `Sites.ReadWrite.All`. The tools appear when a device updates. If the entry's `toolPolicy` sets `"*"` to `"allow"`, Claude calls them without asking the user in the Claude tab. To keep a tool off, set it to `"blocked"` before devices update.

### HTML pages on SharePoint sites

In Claude Desktop 19.9903.0 or later, Claude publishes a page by saving the file in the site's pages library with `sharepoint_upload_file` or `sharepoint_update_file`. The site's owner may first have to allow HTML files in that library.

An `"allow"` for either tool, by name or by `"*"`, also lets Claude publish without asking. An `"allow"` that you set earlier has this effect when a device updates. To limit publishing, use `toolPolicy`:

* **To have Claude ask first**: set both tools to `"ask"`.
* **To stop publishing and keep saving files**: set `sharepoint_get_lists` to `"blocked"`, which also takes away the SharePoint list tools.

### Files saved from the device

In Claude Desktop 19.9903.0 or later, Claude can save a file of up to 7 MB from the device to SharePoint or OneDrive by giving `sharepoint_upload_file` or `sharepoint_update_file` the file's path. Claude Desktop then sends the file's content. Claude can name a file in the session's folders, and in a task also a file that the user attached. Claude can't send files this way in Code sessions on an SSH host or in WSL, or in a [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans) organization on the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).

Claude Desktop refuses to send this way a file whose name marks it as a credential file, such as `.env`, or a file that a `Read` deny rule covers. The check covers only this way of saving: Claude can still put content that it has read into the call.

If your `toolPolicy` sets one of the two tools to `"allow"`, Claude saves the file without asking the user in the Claude tab, and can replace a shared file with content that Claude hasn't read.

## Block content by sensitivity label

You can keep Claude from reading or changing content that carries certain Microsoft Purview sensitivity labels. You add the labels to the local connector's configuration. The connector then checks the label of a file or email before the connector gives the item to Claude or changes the item, and blocks the request if the label is on your list.

The connector blocks this content when it carries a listed label:

* **Files**: Word, Excel, PowerPoint, PDF, and MP4 files in SharePoint and OneDrive. The connector identifies the file type by its extension.
* **Email**: Outlook email, including drafts. When an email is blocked, so are its attachments.
* **Attachments**: a Word, Excel, PowerPoint, or PDF attachment that carries a listed label itself, even if its email doesn't. Attachments in the older `.doc`, `.xls`, and `.ppt` formats aren't checked for a label of their own.

Once you set a list, the connector also blocks all OneNote, Loop, and Whiteboard items, and any item it checks whose label it can't read, such as a password-encrypted file. Results of a file search or a whole-mailbox search also stop showing text excerpts.

With or without a list, the connector refuses to overwrite a Word, Excel, PowerPoint, PDF, or MP4 file that Microsoft reports as labeled, because replacing the content could remove the label.

### Set up the label list

Update Claude Desktop first. Files are checked starting with version 2.37337.1, and email starting with version 5.1231.0. Versions before 2.37337.1 ignore the list. Devices on the [`staggered` release channel](https://claude.com/docs/third-party/claude-desktop/updates#switch-to-a-slower-release-channel) get releases later.

> [!WARNING]
>
> If a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) serves your Claude Desktop settings, upgrade every gateway replica to Claude Code v2.1.321 or later before you add `sensitivityLabels`. An earlier gateway won't start if the field is there. In the gateway's policy, write `managedMcpServers` as a YAML list, not as one quoted string. If more than one policy has a Microsoft 365 entry, add the labels to each.

**1. Find the label GUIDs**

You list each label by its GUID, not its name. Connect to [Security & Compliance PowerShell](https://learn.microsoft.com/en-us/powershell/exchange/connect-to-scc-powershell) and run this command:

```powershell theme={null}
Get-Label | Format-Table DisplayName, Name, Guid
```

Listing a parent label doesn't block its sublabels, so list each sublabel you want blocked.

**2. Add the labels to the connector's entry**

In the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) or the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#what-you-can-configure), go to **Connectors** and open your Microsoft 365 server. Under **Sensitivity labels**, click **Add** for each label. Paste the GUID into **Label GUID**, and make sure that **Effect** is set to `block`.

If you write the JSON, plist, or registry value yourself, add `sensitivityLabels` inside the Microsoft 365 entry in `managedMcpServers`:

```json theme={null}
{
  "name": "Microsoft 365",
  "server": "microsoft365",
  "tenantId": "DIRECTORY_TENANT_ID",
  "clientId": "APPLICATION_CLIENT_ID",
  "sensitivityLabels": [
    { "labelId": "LABEL_GUID_1", "effect": "block" },
    { "labelId": "LABEL_GUID_2", "effect": "block" }
  ]
}
```

You can list up to 48 labels. With a label list, the entry's `tenantId` must be your tenant's GUID, not `common`, `organizations`, or `consumers`. If you have more than one local Microsoft 365 entry, add the list to each, because a list covers only its own entry.

**3. Restart and test**

The list takes effect when Claude Desktop restarts. On one device, ask Claude to read a file that carries a listed label and a file that doesn't. If the list works, Claude can't read the first file but can read the second. The connector's log is the file `mcp-server-office365-builtin.log` in [Claude Desktop's logs directory](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#troubleshoot-the-local-connector) on the device. That log also has a line with `"event":"local_label_policy_loaded"`, where `"labelCount"` is the number of labels you listed.

If the list isn't valid, the connector stays turned off until you fix it. If the list is in the wrong place or its field name is misspelled, nothing is blocked and managed devices show no error. In both cases, the file `main.log` in Claude Desktop's logs directory says what is wrong. See [Troubleshoot label blocking](#troubleshoot-label-blocking).

### What label blocking doesn't cover

The list doesn't block the following:

* **Other file types**: such as text files, images, and archives, whether they're in SharePoint or OneDrive or attached to an email that isn't blocked
* **Other Microsoft 365 content**: Teams messages, SharePoint site pages and list items, meeting transcripts, and calendar events. A calendar event isn't blocked even when its invitation is blocked as an email.
* **Quoted email**: a reply or forward that quotes a blocked email, unless it carries a listed label itself
* **Names**: Claude can still see file and attachment names in listings, the names of OneNote notebooks and sections, and file names and email headers, such as the subject and sender, in search results
* **Files inside a folder**: when Claude moves, copies, or deletes a folder, the files inside aren't checked
* **Other routes to Claude**: files users upload, folders on the device, and other connectors
* **The remote Microsoft 365 connector**: if a Claude Enterprise organization has connected your tenant, a remote connector entry follows the labels that organization blocks. See [Block files and email from Claude by sensitivity label](https://support.claude.com/en/articles/18549037)
* **Claude for Excel, PowerPoint, Word, and Outlook**: see [Block documents and email by sensitivity label](https://claude.com/docs/office-agents/sensitivity-labels.md)
* **Devices without a device-management profile**: the user can edit the configuration and remove the list

When enabled, Claude is restricted from reaching files with specific Purview labels, even if the user has access to them normally. Not all files or surfaces are covered, so this setting should not replace your organization's own access controls.

### Troubleshoot label blocking

To find the logs, or if the connector is missing from settings, see [Troubleshoot the local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#troubleshoot-the-local-connector).

#### Claude reads content that carries a listed sensitivity label

Check for these causes:

* The list is inside `toolPolicy`, on another kind of entry, or under a misspelled field name
* The device runs an earlier Claude Desktop version
* Microsoft reported no label, or a different label, for the item

Look in `main.log` for a line that names the list's field as you spelled it. Then find the `read_sensitivity_labels_observed` line (files) or the `mail_sensitivity_label_checked` line (email) in the connector's log, and compare its `observedLabelIds` with your list. If a file shows no label, check that [sensitivity labels are enabled for SharePoint and OneDrive files](https://learn.microsoft.com/en-us/purview/sensitivity-labels-sharepoint-onedrive-files).

#### The connector blocks content that carries no listed sensitivity label

The connector couldn't read the item's label. Find the `read_blocked_by_sensitivity_label` line (files) or the `mail_blocked_by_sensitivity_label` line (email) in the connector's log. Its `code` names the cause.
