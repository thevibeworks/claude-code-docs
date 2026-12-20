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

# Data storage and retention

> Where Claude for M365 stores chat history, skills, and credentials on each user's device, why reinstalling or switching add-ins keeps that data, how long it is kept, and why the add-in asks users to sign in again.

Claude for M365 stores chat history, uploaded skills, connector registrations,
and sign-in credentials on each user's own device, in the browser storage of
the webview that Office provides. Anthropic does not back up this data, and
nothing syncs between devices or browsers, except a skill that a user saves to
their Claude account. Some of it still leaves the device while the add-in is in
use, as [What leaves the device](#what-leaves-the-device) describes.

A device that is rebuilt, reimaged, or handed to someone else loses this data
unless you export it first.

## Every Claude for M365 add-in shares one store

Users run more than one Claude for M365 add-in over time: the per-app store
listings, an enterprise sideload, or a custom manifest that points the add-in at
your own cloud. All of them are served from `https://pivot.claude.ai`, and
browser storage is keyed to that address. They therefore read and write the same
store on a given device.

![Separate Claude for M365 add-in installs, each with its own add-in ID, all served from pivot.claude.ai and sharing one store that holds the add-in's IndexedDB databases and local storage](https://mintcdn.com/claude-ai/Me8WDdsGcDilWlCG/images/office-agents/data-storage/storage-shared.png?fit=max\&auto=format\&n=Me8WDdsGcDilWlCG\&q=85\&s=afd83bb143c53d579782a7b3a81b06ce)

The reason is the ordinary web rule. Office reads the manifest, finds the
`<SourceLocation>` URL, and opens it in an embedded browser. From that point the
browser behaves as any browser does: it hands storage to the page's address,
meaning its scheme, host, and port. The add-in's ID, version, and display name
never enter the lookup, so a manifest is closer to a bookmark than to a
container. Deleting a bookmark does not delete the site's cookies.

Two consequences follow:

* A query string is not part of an address. A third-party manifest is built for
  one organization and carries that organization's configuration in a query
  string, so no two are alike. All of them still land in the same store as every
  other install.
* Changing the address does create a new, empty store. Serving the add-in from a
  different host, a different port, or over `http` instead of `https` gives it
  somewhere else to read and write. The previous store still exists, but nothing
  reads it.

The table below gives the result for each change users and administrators
actually make.

| Change | Result |
| - | - |
| Uninstall and reinstall the same add-in | Data intact |
| Move to a different store listing, or to one published with a new ID | Data intact. A new listing means a new add-in ID, not new storage |
| Move from a sideloaded manifest to a store listing, or the reverse | Data intact |
| Swap the standard manifest for the custom third-party manifest, or the reverse | Storage intact, but the history list changes, because the connection mode change is an identity change. See [what chat history is keyed to](#what-chat-history-is-keyed-to) |
| Run a store install and a sideloaded manifest at the same time | Shared storage. Two entries in Office, one history. Remove one to avoid confusion |
| Bump the manifest version, or issue a new ID to clear an Admin Center cache | Data intact |
| Serve the add-in from a different host or port, or over `http` | A new empty store |
| Rebuild, reimage, or wipe the profile on the device | Data destroyed. Export first |

## What Claude for M365 stores

The table below lists the add-in's IndexedDB databases and its local storage,
all inside the signed-in user's operating system profile, with what each one
holds and what it is scoped to.

| Store | Contents | Scoped to |
| - | - | - |
| `claude-chat-history` | Conversation transcripts with their titles and timestamps, and some files in full. A transcript includes the document, email, and calendar content that Claude read. The add-in keeps images, PDFs, `.pptx` files, and `.potx` files that a user attaches, and every file that a user attaches to the chat in Outlook, in a third-party platform deployment, or while code execution is off. It also keeps any other file that Claude downloads to the device to work with, the files of skills a conversation used, and files returned by connectors, as well as data that Claude saves while it works. These files and data can include document content and, in Outlook, email and calendar data from Microsoft Graph. Each saved conversation also keeps the name, type, and size of every attached file and, in Excel, Word, and PowerPoint, the document's file path or URL | One user, one organization, one Office app. See [What chat history is keyed to](#what-chat-history-is-keyed-to) |
| `claude-chat-history-second` | The same as `claude-chat-history`. The add-in uses it on a device where the browser couldn't create that database. Both can then hold conversations | The same as `claude-chat-history` |
| `claude-local-skills` | Skills the user uploaded, including any templates bundled with them, and skills Claude drafted that the user saved locally | The device profile, not the individual user |
| `claude-mcp-gateways` | Client registrations, and access and refresh tokens, for connectors the user has authorized. An entry made while signed in to an organization that [manages the add-in from the Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md) also holds the IDs of that organization and of the user's account | The connector's address, not the individual user. An entry that holds organization and account IDs is also scoped to that organization and account |
| `claude-mail-style` | Claude for Outlook only: learned writing style, draft preferences, and scratchpad | One user |
| `claude-memory` | Only with a Claude account sign-in, and only when memory is on: notes that Claude saves so it can use them in later conversations, such as the user's role, their feedback on Claude's work, and details of their projects. A note can include content from a document Claude read. Each note holds its file name, its text, the user's ID, and the time it was last changed | One user |
| `claude-office-inflight` | Crash-detection records. There is one record for each add-in pane that is running a tool call. It holds a random ID for the pane, the conversation's ID, the Office app and its version, the start time, the tool's name, the identifier of the add-in build that started the call, whether an extra protection for the scripts Claude runs was turned on for the pane, and, in Excel, Word, and PowerPoint, the document's file path or URL if it had one when the add-in opened. In place of the name of a connector's tool, or of a tool that the add-in does not have, it holds a fixed label, and it notes that the name was checked. [What the add-in reports when a tool call never finishes](#what-the-add-in-reports-when-a-tool-call-never-finishes) gives what the add-in sends from a record that it finds later. [Data retention](#data-retention) gives when each record is deleted | The device profile, not the individual user |
| `claude-office-snipped-results` | No conversation content from current versions of the add-in, which keep the parts of a conversation that were moved out of Claude's working context in memory and, for a saved conversation, with that conversation. Current versions store only the time of the last sign-out or account switch here. Earlier versions also kept those parts here. Those parts can include document content. [Data retention](#data-retention) gives when what earlier versions left is deleted | The device profile, not the individual user |
| Local storage | Settings, onboarding and terms flags, the active sign-in profile, a per-installation identifier and a one-way hash of the user's Entra ID object ID, either of which [chat history can be keyed to](#what-chat-history-is-keyed-to), and file identifiers for two markers: a file where the user started a new chat, kept until a message is sent or a saved conversation is opened there, and a file whose last conversation the pane is reopening, kept until it shows. In Word, while the add-in has Track Changes turned on to apply a batch of suggestions, also a copy of the identifier that it writes into the document as `claude.trackingSwitchedOn`, with the start time and the document's file path or URL if it has one. A copy that outlasts the batch stays, with no time limit, until the pane opens in a document that holds the same identifier or a later such batch replaces it. Where sensitivity label checks are on for your organization, also the IDs of the Microsoft Entra tenants linked to it, the IDs of the labels it blocks, and when the add-in last checked them. Versions of the add-in from early December 2026 also saved, in the settings, the ID of the Claude account and a one-way hash of the Entra ID object ID last seen on the device. Current versions do not use or update either, and both stay with the settings, after sign-out too | The browser profile |

Conversations, memory notes, and the Outlook writing style guide are scoped to
the individual user. Uploaded skills, connector registrations, crash-detection
records, and conversation parts that earlier versions of the add-in moved out
of Claude's working context are scoped to the storage location instead, so
anyone who reaches the same store shares them. The exception is a connector
registration that holds organization and account IDs: the add-in uses it only
while that account is signed in to that organization. The Windows and macOS sections below describe what splits a store
on each platform.

This only applies where people share a single operating system account. That
arrangement already shares the browser profile, saved sessions, and local files
between them, so the guidance is the same as for any browser-based tool: give
each person their own operating system account.

Apart from the edits a user asks Claude to make, Claude for M365 writes up to
two values into the Office document itself, as add-in settings, when it is used
in Excel, PowerPoint, or Word. The first, `claude.fileId`, written when the
task pane opens, is a random identifier that lets the add-in recognize the file
after a rename or a Save As, and reopen the user's most recent conversation in
that file when the pane next opens in it. A copy made with Save As keeps the
same identifier, so in a copy, or in the same file under another name or folder,
the pane offers the earlier conversation rather than reopening it. The second,
`Office.AutoShowTaskpaneWithDocument`, asks Office to open the Claude task pane
when the document opens. [Microsoft supports automatic opening](https://learn.microsoft.com/office/dev/add-ins/develop/automatically-open-a-task-pane-with-a-document)
only for add-ins that are centrally deployed or sideloaded, and only for people
who already have that add-in.

Claude for Word can write a third value, `claude.trackingSwitchedOn`. When the
add-in applies a batch of suggestions as tracked changes in a document that has
Track Changes off, it stores a random identifier under this name and turns
Track Changes on for those writes. It removes the value once Track Changes is
back off.

If the pane closes first, or Word does not turn Track Changes off, the value
stays until the pane next opens in that document with write access. The add-in
then removes it. It also turns Track Changes off, but only if all of these
hold:

* The pane runs in the same browser profile.
* The document is at the same path or URL.
* The batch started less than 10 minutes earlier.

None of these values holds user information or conversation content. Office
stores them in the file together with a reference to the add-in, so they travel
with the document if it is shared, and the file shows that the add-in was used
with it.

Once the user has signed in or connected and the chat has opened, the **In
this file** switch, under **Auto-open Claude** in the add-in's settings, shows
the value of `Office.AutoShowTaskpaneWithDocument` in the open file. Turning the
switch off stores `false` in the file, which is Microsoft's documented way to
turn automatic opening off, and it stays off until someone turns the switch on
again, which stores `true`. Any change to this setting takes effect once the
file is saved. The setting applies to anyone who opens the file with an add-in
that has the same add-in ID; add-ins with different IDs each keep their own
value. The add-in writes the value and shows the switch in every install,
including those where Office does not support automatic opening. In a file that
is open read-only, the add-in does not show **In this file** and leaves this
setting unchanged.

In a file where `Office.AutoShowTaskpaneWithDocument` has no value yet, the
user's **In files where you've opened Claude** switch, under **Auto-open
Claude** in the add-in's settings, decides what the add-in does when the chat
first opens in that file. While that switch is on, the add-in stores `true` and
**In this file** starts on. While it is off, the add-in leaves this value unset
and **In this file** starts off; the add-in still writes `claude.fileId`. A file
that already holds a value keeps it whatever this switch says.

The add-in saves the **In files where you've opened Claude** setting in local
storage with its other settings, so it applies only in the storage the add-in is
using. It does not follow the user to another device or browser, and it can
differ between Office apps on one device: on macOS each Office app has its own
storage, and on Windows two Office apps can have separate storage, as
[Sign-in and credentials](#sign-in-and-credentials) describes.

That setting is on until the user changes it. It starts off instead in two cases:
when an administrator has turned the default off with the
`auto_open.default_on` feature control described under
[Admin feature controls](https://claude.com/docs/office-agents/third-party-platforms.md#admin-feature-controls),
and when the add-in cannot confirm the administrator's settings for the
connection in use, such as a connection the user chose to keep when the
deployment named another. In both cases the user can still turn it on. A choice
the user has made stays in force if an administrator changes the default later.

Session logging is a setting in Claude for Excel that writes conversation
summaries into the workbook. It is off by default. A user turns it on in the
add-in's settings or by asking Claude. The setting is saved in local storage,
not in the workbook, so it applies to every workbook opened with that browser
profile. While it is on, Claude keeps a sheet named `Claude Log` as the first
tab of the workbook and adds a row for each exchange, with the date, a summary
of what the user asked, what Claude did, and the result.

The `Claude Log` sheet is ordinary workbook content. It travels with the file
when the file is shared, and it stays in the workbook after session logging is
turned off, until someone deletes it.

### What the add-in reports when a tool call never finishes

The add-in normally deletes a tool call's record in `claude-office-inflight`
when the call ends. When a Claude for M365 add-in that uses the same store next
opens and finds a record from a call that began more than 10 minutes earlier,
Office or the add-in usually closed during the call. The add-in sends a usage
event for that record, counts it in a metric, and deletes it.

The table below shows what each report adds to the fields that every usage event
or metric carries, which [What leaves the device](#what-leaves-the-device)
describes. Those common fields describe the pane that sends the report, which
can be in a different Office app from the pane that ran the call. Neither report
carries the document's path.

| Added field | Usage event | Metric |
| - | - | - |
| The Office app that ran the call | Yes | Yes |
| That app's version | Yes | No |
| The tool's name or its fixed label | Yes | Yes |
| The pane's and the conversation's IDs | Yes | No |
| The time from the call's start until the record was found | Exact time and one of six ranges | Range |
| Whether an extra protection for the scripts Claude runs was turned on for the pane | Yes | Yes |
| Whether the build that found the record is the build that started the call: yes, no, or unknown | Yes | Yes |

## Sign-in and credentials

Every store above holds only content, with two exceptions. Local storage holds
the signed-in user's identity: the credential the add-in presents to the model
endpoint you configured. `claude-mcp-gateways` holds an access token, and a
refresh token when the connector issues one, for each connector that your
deployment configures and the user has authorized.

Local storage also holds the Microsoft Entra ID tokens that Microsoft's sign-in
library keeps for the add-in, such as the token that Claude for Outlook uses to
call Microsoft Graph.

While a member is signed in to Claude for Outlook with an organization that
[manages the add-in from the Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md),
the library keeps new tokens for its Microsoft Graph calls only in memory. It
still saves the tokens from an Amazon Bedrock sign-in in local storage,
including a Microsoft Graph access token with the `User.Read` permission. The
library does not remove tokens that it saved in local storage earlier.

What the credential is depends on how users sign in:

* A Claude account sign-in stores an access token, and a refresh token that the
  add-in uses to get a new access token.
* A Vertex AI sign-in stores a Google refresh token with the `cloud-platform`
  scope, and the OAuth client ID and client secret that you configured.
* An Amazon Bedrock sign-in stores the user's Entra ID token and sign-in name,
  and short-lived AWS credentials. A Foundry sign-in through Microsoft Entra ID
  stores a short-lived Entra ID access token for the resource that your
  manifest's Entra scope names. A
  [Microsoft sign-in managed from the Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md#set-up-microsoft-sign-in-for-foundry-or-a-gateway)
  stores a short-lived token from Microsoft Entra ID for your gateway or Foundry
  resource, and Microsoft's sign-in library keeps that sign-in's tokens only in
  memory. The add-in renews all of these automatically.
* A gateway token or API key that you configure yourself is held until you
  change it. A gateway token from a bootstrap endpoint is fetched again each
  time the add-in loads, shortly before any expiry that the endpoint declares
  and then at growing intervals while that fetch fails, and after the gateway
  rejects a request as unauthorized.

Where Office provides storage for the add-in, the add-in also writes a second
copy of the sign-in there, and reads it back when the browser copy is missing.
An exception is a Claude account sign-in to an organization that manages the
add-in from the Enterprise Admin Console. The add-in keeps that sign-in only in
local storage, so members can be asked to log in again in another Office app.
Signing out deletes both copies of the sign-in, and the connector tokens, from
the storage that the add-in is using. Other Claude task panes that share that
storage sign out too. On macOS each Office app has its own storage, and on
Windows two Office apps can have separate storage. An Office app with its own
storage keeps its sign-in and connector tokens until the user signs out there
too. Signing out does not delete the tokens that Microsoft's sign-in library
keeps.

Signing out also asks Anthropic to revoke the Claude account sign-in that the
task pane holds, including a sign-in to an organization that
[manages the add-in from the Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md),
so that it cannot be used to get new access tokens. The add-in
sends this request once and does not try again if it fails. A separate Claude
sign-in in an Office app with its own storage is not revoked. Signing out does
not revoke any other credential with the service that issued it. That includes
the connector tokens, the tokens that Microsoft's sign-in library keeps, Vertex
AI, Amazon Bedrock, and Foundry sign-ins, and a gateway token or API key.

The add-in does not encrypt these credentials. The boundary protecting the
browser copy is the operating system account: a standard account on the same
machine cannot read it, an administrator account can, and disk encryption,
where the device uses it, covers the device at rest. Where the deployment signs
in to a cloud provider, the credential is obtained on the device and used from
the device. A gateway token
or API key that you issue centrally is distributed to every user's device, so
treat it as you would any other shared secret.

> [!WARNING]
>
> An export of a user's add-in data contains these credentials as well as
> conversation text, because the export copies local storage. Treat an export
> folder as a secret. It also holds the connector tokens from
> `claude-mcp-gateways`, so deleting only its local storage folder does not
> remove every credential. A rebuilt machine signs in again regardless.

## When users have to sign in again

A sign-in with a claude.ai account, including one to an organization that
[manages the add-in from the Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md),
expires 27 to 30 days after the user signed in, however often they use the
add-in. Users then sign in again. A sign-in can end sooner, for example when it
is revoked, or when the user signs out in a task pane that shares the same
storage.

If the add-in asks users to sign in with their Claude account each time they
open it or their browser, the browser or device is probably not keeping the
storage that holds the sign-in. Check for these causes:

* Blocked third-party storage: in Office on the web, where browsers treat the
  add-in's [storage as third-party](#where-the-data-sits-on-macos), a browser
  setting or policy that blocks third-party cookies or site data is likely to
  stop the add-in from saving the sign-in.
* Safari: in Office on the web, Safari is likely to drop the sign-in each time
  it quits, because it keeps an embedded site's storage only until then.
* Private browsing: in Office on the web, closing a private window is likely to
  remove the sign-in.
* Clearing on exit: a browser setting or policy that clears site data, or that
  uses temporary profiles, is likely to remove it each time the browser closes.
* Profile cleanup: on desktop, a virtual desktop that does not keep the user
  profile, or cleanup that deletes Office's add-in storage, is likely to remove
  it.

To keep the sign-in in Office on the web, use a normal window in a browser
other than Safari, with a profile that keeps site data and allows it for
embedded sites.

An Office app or Office account with
[storage of its own](#sign-in-and-credentials) needs its own sign-in.

## Where the data sits on Windows

On Windows the store is split by signed-in Office account. Local storage is one
database for the whole browser profile rather than one per address, which is the
main difference from macOS.

![Windows layout: the webview2 folder contains one folder per signed-in Office account, each holding an IndexedDB folder named after the add-in address and a Local Storage folder shared by every address](https://mintcdn.com/claude-ai/Me8WDdsGcDilWlCG/images/office-agents/data-storage/storage-windows.png?fit=max\&auto=format\&n=Me8WDdsGcDilWlCG\&q=85\&s=c26c373de5dc24f0e3860dab2946fdbc)

If chat history looks missing on Windows, check the signed-in Office account
before anything else. Signing back in to the original account restores the
history with nothing to copy or repair.

If the account is right and the history went missing after a Microsoft 365
update, see
[Chat history and skills missing after a Microsoft 365 update on Windows](#chat-history-and-skills-missing-after-a-microsoft-365-update-on-windows).

## Where the data sits on macOS

On macOS the store is split by Office app instead. Each app runs in its own
sandbox container, so Excel, Word, PowerPoint, and Outlook always keep separate
histories, and local storage sits inside the folder for a single address.

![macOS layout: each Office app has its own container holding one folder per address, each with a per-address LocalStorage SQLite file and an IndexedDB folder that holds one SQLite file per database](https://mintcdn.com/claude-ai/Me8WDdsGcDilWlCG/images/office-agents/data-storage/storage-macos.png?fit=max\&auto=format\&n=Me8WDdsGcDilWlCG\&q=85\&s=64e3ebedf8811892216ceb827d716ba3)

Office on the web behaves differently again. The add-in runs in a cross-origin
frame, so browsers treat its storage as third-party. Tracking prevention,
policies that block third-party cookies, and similar controls partition or evict
it. Browsers evict third-party storage on their own schedule, so treat chat
history on Office on the web as temporary.

## What chat history is keyed to

Sharing a store is not the same as sharing a history list. Each conversation is
stored against a user identity, an organization, and the Office app it was
created in. The list shows only the conversations that match all three for the
session in use.

In a third-party platform deployment without a Claude account sign-in, the
connection must match too: the gateway URL, Foundry resource, Google Cloud
project, or AWS account. See
[Change or update your gateway connection](https://claude.com/docs/office-agents/third-party-platforms.md#change-or-update-your-gateway-connection).

When users sign in with a Claude account, that account is the identity. That
includes deployments managed from the Enterprise Admin Console. In other
third-party platform deployments there is no Claude account, so the identity
comes from the Microsoft Entra ID sign-in already present in Office, as a
one-way hash of the directory object ID. The history key holds nothing about
the user in readable form. The hash is the same for that user on every device, and
usage events include it, as described in
[What leaves the device](#what-leaves-the-device).

Office builds without support for nested app authentication cannot supply the
Entra ID sign-in the add-in reads, and other builds sometimes fail to supply
it. When Office fails, the add-in uses the hash it saved in local storage the
last time Office supplied the sign-in. If Office has not supplied it since that
local storage was created, Claude for M365 falls back to a per-installation
identifier, also kept in local storage. It is the same random device identifier
that model requests, feature-flag requests, and usage events carry.

Conversations saved under that identifier stay on that device but belong to
the installation, not to the directory account. Once Office supplies the
sign-in, the add-in stops listing them. They remain on disk, and the add-in
does not move them to the Entra ID sign-in.

The table below gives the result for each case.

| Situation | Result |
| - | - |
| A user signs out of Claude and signs back in | In Excel, PowerPoint, and Word, the same conversations. Signing out does not change the identity. Outlook conversations in the same storage are deleted. See [Outlook data deleted when a sign-in ends](#outlook-data-deleted-when-a-sign-in-ends) |
| A different person signs in to Office on that device | They see their own conversations, not the previous user's. Where Office doesn't supply the Entra ID sign-in, both people can resolve to the same identity and share one list |
| The same person opens the add-in on a second device | No conversations. Storage is per device and does not sync |
| A user's organization changes, such as joining or leaving a team plan | Earlier conversations stop appearing. They remain on disk under the previous organization |
| A third-party platform deployment without a Claude account sign-in changes its connection, such as to a new gateway URL | Earlier conversations stop appearing until the earlier connection is used again. They still count toward the [50 that each app keeps](#data-retention), so the oldest are deleted as new ones are saved. Signing out to change the connection [deletes Outlook conversations](#outlook-data-deleted-when-a-sign-in-ends) |
| A deployment moves between a Claude account sign-in and a third-party platform, in either direction, other than the move in the next row | Earlier conversations stop appearing. They remain on disk under the previous identity, and the add-in has no path to reach them |
| A third-party platform deployment moves to the Enterprise Admin Console | After a member connects, conversations made through that same connection move to their Claude account the next time the add-in loads. Conversations tied to a Microsoft account wait until Office confirms that account. Conversations made through any other connection stop appearing and remain on disk. Signing out first, as the [member steps](https://claude.com/docs/office-agents/admin-console.md#sign-in-as-a-member) ask, deletes all Outlook conversations in the same storage |

Changing connection mode is an identity change, and the history list follows
the identity. It deletes nothing in Excel, PowerPoint, or Word. Outlook
conversations can be deleted, as described in
[Outlook data deleted when a sign-in ends](#outlook-data-deleted-when-a-sign-in-ends).

One store derives identity differently from chat history. The Outlook writing
style guide has no per-installation fallback. Where there is neither a Claude
account sign-in nor an Entra ID identity that Office can read, the add-in has no
per-user key to mark a style guide with. There it does not learn a writing style
from sent mail, does not offer the "Learn my writing style" button, and does not
send a style guide an earlier version built. Text the user types into the
Writing style field still works.

## Data retention

The table below shows how long Claude for M365 keeps each kind of local data.
Users can also delete their saved conversations at any time, as described after
the table.

| Store | Retention |
| - | - |
| `claude-chat-history`, `claude-chat-history-second` | In each, the 50 most recent conversations per user, per organization, per Office app. The add-in deletes older conversations automatically |
| Any store | When the browser profile runs out of storage quota, the oldest conversations are deleted to make room. In Office on macOS and in Safari, none are deleted this way: a conversation that no longer fits stops being saved, so messages after its last save are not kept |
| `claude-memory` | A note is kept until it is deleted or the browser profile is wiped. Claude can delete a note, for example when the user asks it to forget something. When Claude saves a note, the chat shows a notice with an Undo button, which removes the note or restores its earlier text. There is no setting to view or delete notes, and deleting saved conversations does not delete notes |
| `claude-office-inflight` | Each record is deleted when its tool call ends, or when the user stops Claude, starts a new chat, or opens a saved conversation. It is also deleted while Claude waits for the user to answer a question or approve an action, and written again afterwards. If Office or the add-in closes or reloads during the call, the record is deleted the next time a Claude for M365 add-in that uses the same store opens, once more than 10 minutes have passed since the call began |
| Crash-detection data from versions of December 3 to 7, 2026 | Those versions also kept one record in `claude-office-inflight` for each open pane, and left one marker in local storage for each pane that closed. A record held a random ID, the Office app, when the pane loaded and last updated the record, whether it was visible, and what it was doing, including the name of a running tool call. It also held whether a script that Claude ran had used one group of the add-in's PowerPoint helper functions, whether the pane held a browser lock, and whether the browser had announced that the pane was closing. A marker held only the random ID. Neither held document, conversation, or account details. Current versions keep neither, and delete any they find each time a Claude for M365 add-in that uses the same store opens |
| `claude-office-snipped-results` | Content that an earlier version of the add-in left here is deleted when the user starts a new chat, deletes all chats, or opens a saved conversation, and the first time in a new chat that Claude moves content out of its working context or asks for moved content back. In Excel, PowerPoint, and Word on macOS, the add-in can delete the whole store when the browser profile runs out of storage quota, to make room for conversations. Saved conversations are not affected, because each saved conversation holds its own copy of that content. Local storage holds the time of the add-in's last attempt to delete this store |
| Claude for Outlook data | Also deleted at a sign-out or an account switch. See [Outlook data deleted when a sign-in ends](#outlook-data-deleted-when-a-sign-in-ends) |
| Sensitivity label list in local storage | Removed when the user signs out. A list that is 7 days old is removed the next time the add-in reads it |
| Everything else | Kept until the user deletes it or the browser profile is wiped |

Users clear their own conversations from the add-in's settings. Under "Chat
history", "Delete all" removes every saved conversation for that user in that
Office app and starts a new chat. In Claude for Outlook, "Delete all" also
deletes what Claude has learned about the user's writing, as described next.

In Claude for Outlook, users can also delete what Claude has learned about their
writing. Under "Writing style" in the add-in's settings, "Delete what Claude has
learned about my writing" does the following on that device:

* Deletes the user's writing style guide, scratchpad, saved edits to drafts, and
  draft preferences from `claude-mail-style`.
* Empties the Writing style field, including text the user typed there.
* Removes from the Instructions field the draft preferences summary, unless its
  marker lines or the summary's opening words have been edited, or a line has
  been added between them, and the writing-style note that versions from
  April 13 to 17, 2026 added, with anything else between that note's marker
  lines.
* Stops a read of sent mail that is in progress, or keeps it from saving
  anything.
* Starts a new chat, because the open one holds scratchpad text. A chat that is
  open in another pane stays open, and can no longer save the scratchpad if it
  had read it.

It does not delete memory notes, or saved conversations, which can hold
scratchpad text and proposed writing style changes from earlier messages. It
cannot delete anything already sent to the model endpoint.

Where several users share a browser profile, data stored under another user's
key stays. The Writing style and Instructions fields are shared by all of them,
so both are changed for all of them. Data stored while the add-in had no
per-user key is deleted too, because it may be this user's.

If Office has not yet told the add-in which user is signed in, the add-in cannot
tell whether data stored under an earlier Office identity is this user's. If
that identity has data, the add-in leaves it and says that some of it could not
be deleted. The user can close and reopen the add-in, then delete again.

Apart from the sensitivity label list, there is no expiry by age. There is also
no administrator-configurable retention window.
Claude for M365 also does not inherit custom data retention settings configured
for your organization. If your policy requires a retention limit on this data,
the practical control is the device profile lifecycle, such as roaming-profile
cleanup or reimaging, rather than a setting in the add-in.

### Outlook data deleted when a sign-in ends

At a sign-out or an account switch, the add-in deletes Claude for Outlook data
from the storage that it is using. Deleted data cannot be recovered, because
no server keeps a copy to restore it from. The add-in deletes the following:

* Saved Outlook conversations and their attachments.
* The writing style guide, scratchpad, saved edits to drafts, and draft
  preferences in `claude-mail-style`.
* The text in the Writing style field, and the text that Claude added to the
  Outlook Instructions field.
* Everything in `claude-office-snipped-results` except the time of that deletion.

Conversations in Excel, PowerPoint, and Word are kept, and so are memory notes.
The table below shows when the deletion happens.

| Event | When the data is deleted | Whose data is deleted |
| - | - | - |
| The user signs out in Outlook, or in an Office app that shares its storage | Immediately, after the user confirms | Every user's |
| A different Claude account opens Claude for Outlook, and the previous account left conversations or writing style data | When the user selects "Delete and continue". Selecting "Use another account" signs out and deletes nothing | The previous account's |

The Writing style and Instructions fields are shared by all users of the
storage, so a deletion can change them for the signed-in user too.

A deletion that is interrupted is tried again when a task pane next opens, up
to five times. An account switch is noticed only if the previous account was
signed in on a version of the add-in that has this behavior.

If a Claude account sign-in is revoked, expires, or ends on a network failure,
nothing is deleted until one of the two events in the table happens. On a third-party platform connection, only signing out deletes this data, unless the organization manages the add-in from the Enterprise Admin Console. Both events apply to its members.

In Claude for Government, only signing out deletes this data.

## What leaves the device

The table below covers each category and its destination, so you can scope a
review to the paths that carry content off the endpoint.

| Data | Where it goes |
| - | - |
| Conversation text, attachments, and the document content Claude is asked to work with | The model endpoint your deployment is configured for. In third-party platform deployments that is your own Vertex AI, Bedrock, Azure, or gateway endpoint |
| Files that a user attaches, with a Claude account sign-in | Uploaded to Anthropic with the user's Claude sign-in when the user attaches them, before the message is sent. Each file expires 28 days after the add-in uploads it. If Anthropic does not accept an expiry for the user's organization, the add-in uploads the file with no expiry. The add-in does not delete files itself. Earlier versions of the add-in set no expiry on the files they uploaded. The add-in started setting an expiry on September 15, 2026. If the organization's Claude settings turn off "Code execution and file creation", or the add-in can't read those settings, the add-in does not upload files and Claude does not run code on Anthropic's servers. The add-in reads the files on the device and sends what Claude reads from them, and attached images, to the model endpoint |
| Dictated audio, with a Claude account sign-in | Streamed through Anthropic's server at `pivot.claude.ai` to Anthropic's transcription service while the user dictates. The transcribed text returns the same way. See [Use dictation in Claude for M365](https://claude.com/docs/office-agents/dictation.md) |
| Icon search words in PowerPoint, with a Claude account sign-in | When Claude searches Microsoft's icon library, the search words that Claude writes go through Anthropic's server at `pivot.claude.ai` to Microsoft's icon service. The add-in asks Claude for a single noun, such as "chart", but does not limit what Claude writes, so the words can reflect the conversation or the presentation. The request to Microsoft does not include the user's account or email address. Icon search is not available in third-party platform deployments. Earlier versions of the add-in offered it there too |
| Chat history, uploaded skills, and connector registrations | Not synced between devices and not backed up on any server. The exception is a skill that a user saves with **Save to claude.ai**, which the add-in stores in the user's Claude account and not in `claude-local-skills`. That option appears only when the add-in connects to claude.ai with a Claude account. The add-in still sends the contents of chat history and skills to the model endpoint when Claude uses them, as the rows above describe. Every chat request includes the name and description of each skill that is turned on. With a Claude account sign-in, it also includes the name and description of each plugin the user has turned on, with the names of its skills and connectors, and the organization's Claude settings can turn skills off, which stops both. When Claude uses a skill, the add-in also sends the skill's instructions and Markdown files. With a Claude account sign-in, files attached in a chat are also uploaded to Anthropic, unless code execution is off |
| Claude for Outlook writing style guide, draft preferences, and scratchpad | Not synced between devices and not backed up on any server. The add-in reads sent mail to build the style guide only when the user has just agreed to it, once for each agreement, and stores no standing agreement. It asks during setup if Claude can already reach the mailbox. Wherever the add-in has a per-user key to mark the guide with, as described in "What chat history is keyed to", Settings has a "Learn my writing style" button under Writing style. The button first says what Claude will read, and the read runs after the user confirms. Learning the style again takes the same button and the same confirmation. Nothing else starts this read: not loading the add-in, a new chat, a change of user, a timer, or an earlier attempt that failed. To build the guide, the add-in sends recent sent mail, with the first recipient's address of each message, to the model endpoint. Earlier versions built the guide without asking. When the chat pane finds such a guide and can tell that it is this user's, it asks whether to use it or delete it, and reads nothing either way. A guide that it cannot tell is this user's, such as one whose Voice pattern or Notes lines the user has edited, stays in the field and is not sent, and Settings says so. If the user has removed enough of a guide's labelled lines, the add-in treats what is left as the user's own text and sends it with chat requests. Learning draft preferences from the user's edits to drafts is off unless Anthropic turns it on. While it is on, the add-in saves the user's edits to drafts on the device, sends them to the model endpoint to build the draft preferences, and adds a summary of the draft preferences to the Instructions field in Settings. Turning it off does not delete edits to drafts or draft preferences already saved on the device, and does not remove a summary already added to the Instructions field. The user can delete that summary in Settings. When the user says in chat how drafts should sound, Claude can propose a change to one line of the Writing style field, or to one sentence of a long line. A card shows the new text and the text it replaces, and the change is saved only if the user allows it. Proposing or saving a change does not start a read of sent mail. Claude does not propose changes if the user has turned off "Let Claude suggest improvements" under Instructions in Settings. Every Outlook chat request includes the Instructions field and any text the user wrote or allowed in the Writing style field. It includes a guide built from sent mail only for the user who agreed to build it or to use it. Versions of the add-in from April 13 to 17, 2026 wrote a short writing-style note into the Instructions field between two marker lines, and chat requests leave that note out. The add-in puts the draft preferences summary on one line between two marker lines. While learning draft preferences is off, chat requests leave out a summary that is still in that form. If those lines have been edited, the add-in may not recognize the summary, and then sends it with the rest of the Instructions field. Every message the user sends in Outlook includes the scratchpad. The user can delete this data from the device, with the exceptions described in [Data retention](#data-retention) |
| Sign-in credentials | To the services the sign-in is for, with two exceptions described last. A Bedrock sign-in sends the Entra ID token to AWS, which exchanges it for short-lived credentials. A Claude account token also goes to `claude.ai` with feature-flag requests. While the user dictates, it also goes to Anthropic's server at `pivot.claude.ai`, which uses it to open the connection to Anthropic's transcription service. The exceptions: a credential that you put in the query string of the manifest URL also reaches Anthropic's server at `pivot.claude.ai` each time the add-in loads, and the server's request logs record it. A Vertex AI sign-in also returns Google's one-time authorization code to `pivot.claude.ai` in the query string, where request logs can record it. The code cannot be exchanged for a token without your OAuth client secret, so keep the client secret out of the manifest URL query string too. See [Keep credentials out of the manifest URL query string](https://claude.com/docs/office-agents/third-party-platforms.md#keep-credentials-out-of-the-manifest-url-query-string) |
| Identifiers on model requests | Each request for a model response carries the name of the add-in, a random identifier for the device, and a session ID. For a chat message, the session ID is the conversation's ID. The add-in also sends helper requests to the same endpoint. In every Office app, they summarize a long conversation, write the status line shown while Claude thinks, and, when memory is on, check an entry before Claude saves it. In Word and PowerPoint, they check how the document or a slide looks after Claude edits it, and in Word they also check Claude's reasoning before it edits legal language. In Outlook, they rewrite a passage the user selects in a draft, learn the user's writing style from recent sent mail each time the user agrees to it, and, while learning draft preferences is on, learn draft preferences from the user's edits to drafts. Each helper request carries a session ID made from the kind of helper request, the device identifier, and the date in UTC, so helper requests of one kind from one device on one day share a session ID. With a Claude account sign-in, requests also carry the user's account ID. In third-party platform deployments, requests carry no account ID and no email address. The short test requests that the add-in sends to check which models and features your endpoint supports, such as web search and code execution, carry none of these values |
| Feature-flag requests | In every deployment, the add-in asks `claude.ai` which features to show. Each request includes the device identifier, the Office app, and, when the user is signed in to Office, the Entra ID tenant ID. With a Claude account sign-in, it also includes the user's email address, account ID, and organization ID. In every deployment, the add-in sends a usage event for each feature variant it showed. With a Claude account sign-in, the add-in also sends each variant it showed directly to Anthropic, with the organization ID |
| Usage events | Sent to Anthropic's server at `pivot.claude.ai`, which forwards them to Anthropic's event logging service. Each event has a name and properties such as counts, durations, the model, and the Office app with its platform and version, with the device identifier and an ID for the task pane session. With a Claude account sign-in, events also carry the account and organization IDs. Before sending an event, the add-in removes the fields known to carry file names, file paths, error text, and the names of your connectors and their tools. The filter matches field names, so it does not remove such text from a field it does not name. Events that load an Excel workbook or a PowerPoint presentation carry an unsalted hash of the file's path or address. With a Claude account sign-in, a user can rate a response and add a comment. The comment reaches Anthropic's server, which forwards the comment's length but not its text. When a user types a job role that is not on the list, the server forwards that the user chose Other, but not the text |
| Identifiers from Office on usage events | When the user is signed in to Office, usage events also carry the Entra ID tenant ID, the domain of the user's email address, and the hash described in [What chat history is keyed to](#what-chat-history-is-keyed-to). The hash is unsalted, so anyone who knows the user's Entra ID object ID can match it |
| Outlook app and browser details on usage events | In Outlook, most events name which Outlook app is in use. Events sent when one of the add-in's databases is created, opens slowly, opens without its tables, or refuses to open, or when a page stops using one until the page reloads, carry the browser's family, such as Edge, and its major version. The event sent when an operation on saved chat history fails, such as a read, a save, or a delete, carries the browser's family. These events keep nothing else of the browser's user agent |
| Storage figures on a usage event | When an operation on saved chat history fails, such as a read, a save, or a delete, and the browser reports its storage estimate, the event for that failure carries two byte counts, unrounded, as the browser estimates them: how much the add-in has stored in the browser, and the most the browser lets it store |
| Memory figures on a usage event | The event sent when the browser cannot copy a conversation into storage carries the device's RAM as the browser rounds it, such as 8 GB, and the most memory the browser lets the add-in's scripts use, in 1 GB bands from under 1 GB to 4 GB or more. Only browsers built on Chromium report these two figures, including the WebView2 runtime that Office on Windows uses. In other browsers, including the one Office uses on Mac, the event gives them as unknown |
| Error reports sent to Sentry, with a Claude account sign-in | The user's account ID, the type of error, where in the add-in's code it happened, the name of the tool that failed, and other details about what failed, such as IDs and counts. A report also lists the hosts the add-in contacted, which can include a connector's host, and the add-in pages visited before the error. It also carries the browser's user agent string whole, which names the operating system and usually the browser and its version. Before sending a report, the add-in removes the error text, a failed tool's input, and the names of files, skills, and connectors from the fields known to carry them. The filter matches field names, so it does not remove such text from a field it does not name. Until November 2026, error reports also included the text of the error and those names, which could include conversation and document content |
| Error reports sent to Sentry, in third-party platform deployments | Once the add-in has loaded the user's sign-in, each report holds only the type of error, where in the code it happened, the add-in's version, the Office app with its platform and version, the sign-in type, and the name of the built-in tool that failed. Reports sent before that point, such as those from the sign-in page, also include other details about what failed, the hosts the add-in contacted, the add-in pages visited, and the browser's user agent string |
| Crash reports | A metric sent to Anthropic counts errors that the add-in did not catch, with the Office app and its platform and no identifiers. Crash log records go with the add-in's other logs, to Anthropic or your [custom collector](https://claude.com/docs/office-agents/opentelemetry.md). A crash log record includes the type of error, any HTTP status, where in the add-in's code it happened, the add-in's version, and a session ID, but not the error text. With a Claude account sign-in, the add-in sends the log record only when the organization's settings have loaded and allow third-party analytics. In third-party platform deployments, the add-in sends it unless you manage the add-in from the [Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md) |
| Diagnostic traces, logs, and metrics sent to Anthropic | Counts, durations, error types, the Office API call that failed, the model, request IDs, the names of built-in tools, the Office app and its platform, and a session ID. Metrics also say whether the open file is the sample file that opens when the add-in is installed and whether it is read-only. For that sample file in Word on Windows or Mac, they also give the view that Word shows it in, whether its address has changed since the add-in opened and, if so, whether the new address still looks like the sample file's, and the newest set of Word desktop APIs that this version of Word supports. In Word, they also give the file's Track Changes setting and the kind of list edit Claude attempted: a new bulleted list, a new numbered list, or an item added to a list. For a new list, they also say whether Word accepted the list's style and whether the new paragraphs came out as one list, each from a fixed set of values. In Outlook, when the user presses the button that opens or inserts an email draft that Claude wrote, and the draft isn't already saved in the mailbox, they also give the size of the draft's HTML as one of five ranges, whether it has a table, whether it has a bulleted or numbered list, and whether the add-in changed how its lines are written to fit Outlook's size limit. Traces also carry the Office version and, with a Claude account sign-in, the organization ID. Before sending traces and logs, the add-in removes every field that is not on an allowlist, so they exclude conversation text, document contents, file names, and the names of your connectors and their tools. Before sending metrics, the add-in removes a list of fields that includes file names and connector names |
| Diagnostic traces sent to Anthropic's API, with a Claude account sign-in | The add-in can also send its traces, with fewer fields, to `api.anthropic.com`. Those requests carry the user's Claude account token, which identifies the account. The add-in sends them only once it has loaded the organization's settings and they name no custom collector, and Anthropic's records show that the organization is not HIPAA-regulated. Claude for Government does not send them |
| Telemetry sent to a custom OpenTelemetry collector you configure | A collector set in the claude.ai admin console, in the manifest, in Entra ID claims, or by your bootstrap endpoint receives prompt content and tool inputs and outputs, as [What the collector receives](https://claude.com/docs/office-agents/opentelemetry.md#what-the-collector-receives) describes. That path skips the allowlist filter by design. A collector named in an administrator-managed settings document, such as the one the Enterprise Admin Console delivers, receives only the kinds of content that document selects, and no conversation or tool content if it selects none. While the add-in has a custom collector's settings loaded, traces and logs go only to that collector, and metrics still go to Anthropic. Until a collector set in the claude.ai admin console has loaded, and after a read of it fails until a later read succeeds, traces and logs go to Anthropic through the allowlist filter, as [Claude Enterprise organizations](https://claude.com/docs/office-agents/opentelemetry.md#claude-enterprise-organizations) describes. Once the add-in has loaded a collector address that it refuses, as [Address format](https://claude.com/docs/office-agents/opentelemetry.md#address-format) describes, it sends no traces or logs, to that collector or to Anthropic. Metrics are not affected. See [Audit and observability](https://claude.com/docs/office-agents/enterprise-readiness.md#audit-and-observability) |
| Office's language on a metric | Sent to Anthropic with the add-in's other metrics. In Word, the metric that counts Claude's edits says, for an edit to a list, which language Office's menus are in: a two-letter code with no region for the languages the add-in lists, and otherwise only `other` or `unknown`. No other metric carries it, and neither do usage events or the traces and logs sent to Anthropic. The metric value that says what Word's error message matches can show that Word's messages are in English |
| What Word's error message matches, on a metric | Sent to Anthropic with the add-in's other metrics. When Word refuses an edit that Claude makes with its text or list editing tools, or a suggestion from Claude, the metric that counts it says, from a fixed set of values, which sentence or error code on a fixed list Word's error message matches. Word translates its messages, so a matched sentence also shows that they're in English. For any other message, it says only that the message isn't on the list, or that it's an error code that isn't on the list. The metric doesn't include the message itself. Edits that Claude makes by running a script aren't counted this way. No other metric includes this, and neither do usage events or the traces and logs sent to Anthropic |
| How a draft goes into an open email, on a metric | Sent to Anthropic with the add-in's other metrics. In Outlook, when the user presses Insert on an email draft that Claude wrote, the metric that counts the press says, from fixed sets of values, whether the email being written is HTML or plain text, or that Outlook didn't say, and which Office call put the draft's text in or was refused. It also says, in broad ranges, how long before the press Outlook last reported that another item was open, or that it hasn't since the add-in loaded, and, in classic Outlook for Windows, which range of builds Office's build number falls in. Usage events and traces don't include these labels. They do include Office's version |
| Which limit a draft that didn't open is over, on a metric | Sent to Anthropic with the add-in's other metrics. In Outlook, when the user presses Open on an email draft that Claude wrote and Outlook doesn't open it, the metric that counts the press can say, from a fixed set of values, which of these the add-in counts as over Outlook's limits: the subject, the number of recipients, one recipient's name or address, or the draft's HTML. Usage events and traces don't include this label |
| Whether a saved draft that didn't open still exists, on a metric | Sent to Anthropic with the add-in's other metrics. In Outlook, when the user presses Open on a draft that Claude saved in the mailbox and Outlook refuses to open it, the add-in asks Microsoft Graph whether the draft still exists. If Graph doesn't say that the draft is gone, the metric that counts the press says whether Graph said that it still exists or the add-in couldn't find out. Usage events and traces don't include this label. If Graph says that the draft is gone, the metric and usage events say so |
| Details of Claude's scripts and failed tool calls, on diagnostic traces | For Office.js scripts that Claude asks to run in the Excel add-in's chat, including some that the user then declines, whether the script's text contains `.charts`. For a failed tool call in any add-in, where the error reports them, the Office API's error code, from a fixed list or `other`, and whether the error came from a chart object. These fields hold only those fixed values, never the script or the error's text. They go wherever the add-in sends its other traces. A collector named in an administrator-managed settings document also gets them on log records, even with traces off. The `agent.tool_execution` table in [Configure a custom OpenTelemetry collector](https://claude.com/docs/office-agents/opentelemetry.md) lists them |
| The pane's height on a metric | The add-in sends these values to Anthropic with its other metrics. The metric that counts permission prompts shown in the conversation says how tall the add-in's pane and the conversation in it are, each as one of a few ranges of pixels, and how much of the prompt's heading and buttons is in view. It also says how the prompt's buttons are laid out and whether the prompt is of a more sensitive kind: one that shows a tool's input, carries a security warning, or lists a destructive or security-flagged operation or a search of the mailbox. The metric that counts answered prompts says whether the answer came from a mouse, finger, or pen, from a key pressed on one of the prompt's buttons, or from a key pressed elsewhere in the pane. It also says whether the Enter key was pressed while the prompt was open and no control in the pane had the keyboard's focus. These are fixed values, never the prompt's text. No other metric carries the heights, how a prompt was answered, or whether Enter was pressed, and neither do usage events |
| Browser, memory, and storage details on metrics | Sent to Anthropic with the add-in's other metrics. Metrics for a database that is created, opens slowly, opens without its tables, or refuses to open, for a page that stops using one until the page reloads, and for a failed operation on saved chat history, carry the browser's family. For a database that refuses to open, and for a page that stops using one, they also carry the browser's major version. The metric for a conversation that the browser could not copy into storage carries the device's RAM as the browser rounds it, and the memory limit for the add-in's scripts in 1 GB bands. When the browser refuses to save a chat for lack of room, a metric carries how much the add-in has stored in the browser, in broad ranges, not exact figures. No metric carries the storage byte counts |

When you
[manage the add-in from the Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md),
members sign in with a Claude account. The following applies to them:

* Feature-flag requests, usage events, and the session records that Sentry
  keeps, which count sessions and crashes, carry the identifiers described for
  a Claude account sign-in.
* The identifiers on these members' model requests include no account ID and no
  email address. With Microsoft sign-in, the token that the add-in sends to your
  gateway or Foundry resource identifies the member.
* Once a member has connected to your provider, error reports follow the row for
  third-party platform deployments. Before that, they follow the row for a
  Claude account sign-in.
* Files that these members attach are not uploaded to Anthropic, and dictation
  and icon search are not available to them.
* The add-in does not send these members' diagnostic traces to
  `api.anthropic.com`.
* Your organization's setting that turns off third-party analytics does not
  apply to these members.

Until September 23, 2026, Anthropic's server sent usage events to Segment, a
third-party analytics service. These included the text of rating comments and
any job role a user typed during onboarding or in a later survey.

With a Claude account sign-in, the add-in stops sending error reports and most
usage events for an organization whose Claude settings turn off third-party
analytics. Usage events go to Anthropic rather than to a third party. The
add-in applies the setting once it has loaded the organization's settings, so
events from before that point, such as those during sign-in, can still be sent.

The setting does not stop the following:

* A small set of usage events that can stay on after the add-in loads the
  organization's settings. These carry no conversation content, file contents,
  or file names.
* Session records sent to Sentry before the add-in has loaded the organization's
  settings. These records count sessions and crashes. They can include the
  user's account ID, and the add-in sends each with the browser's user agent
  string.
* Feature-flag requests, and the feature variants the add-in sends directly to
  Anthropic.
* The identifiers on model requests.
* The traces, logs, and metrics sent to Anthropic, other than crash log records.

In third-party platform deployments, including those managed from the
Enterprise Admin Console, no add-in setting stops usage events or error reports.
You can block the Sentry host listed in the
[network allowlist](https://claude.com/docs/office-agents/third-party-platforms.md#network-allowlist).
Blocking it does not stop the crash reports sent to Anthropic.

## Chat history and skills missing after a Microsoft 365 update on Windows

After the September and October 2026 Microsoft 365 updates for Windows,
Version 2608 and 2609, Office can open the Claude add-in on a new, empty
storage folder. The add-in then no longer lists earlier chat history or
uploaded skills, and it can ask the user to sign in or show its first-run
screens again. The Instructions field in
Settings is empty too, and in Outlook so is the Writing style field. Nothing is
deleted: the earlier data stays on the device in the folder Office used before,
but the add-in can't reach it and support can't restore it into the add-in.
The add-in can also open with empty storage after a later update.
Anthropic is working with Microsoft on this behavior. In the meantime, these
are the best options:

* Don't clear the Office add-in cache. Clearing it deletes the earlier data.
* Save uploaded skills you rely on to your Claude account: in the **Skills**
  menu, hover over a skill you uploaded and click the cloud icon, **Save to
  claude.ai**. The icon appears only when the add-in connects to claude.ai
  with a Claude account. In third-party platform deployments, including those
  managed from the Enterprise Admin Console, and in Claude for Government,
  there is no cloud icon, so keep the original file of each skill you upload,
  and copy the text of a drafted or edited skill from **Edit skill**.
* Keep a record of any conversation you need with **⋮ > Download Transcript**.
  You can't load the file back into the add-in. For a long conversation, the
  file can hold summaries in place of some earlier messages.
* Keep a copy of your Instructions in a document, so that you can enter them
  again after an update empties them. Each Office app keeps its own: in each
  app you use, open **⋮ > Settings** and copy the text under **Instructions**.
  In Outlook, also copy the text under **Writing style**.
* Ask your IT team to restore the earlier store with the steps below.

### Restore the earlier store on Windows

These steps are for IT administrators, run on the affected PC in a PowerShell
session signed in as the user. They copy the earlier store and leave its own
folders unchanged. They rename the current store's folders rather than replace
them, so the swap can be undone. Undoing the swap takes the copies out of the
add-in, with anything the user created in them, as
[Undo the swap on Windows](#undo-the-swap-on-windows) describes.
The add-in reads one store at a time, so while the earlier store is in
place, chats created since the update don't appear.

The steps restore only the add-in's IndexedDB databases: chat history, uploaded
skills, and the other databases listed in
[What Claude for M365 stores](#what-claude-for-m365-stores). They do not
restore settings, which the add-in keeps in local storage. Settings include the
text in the Instructions field and, in Outlook, the Writing style field. The
steps leave the current local storage as it is, so settings entered since the
update stay, and the user enters earlier ones again, from a copy if they kept
one.

In a third-party platform deployment without a Claude account sign-in, earlier
conversations can stay unlisted after the swap, for any of these reasons:

* They were saved under a per-installation identifier, which
  [What chat history is keyed to](#what-chat-history-is-keyed-to) describes. The
  update gave the add-in a new local storage with a new identifier, so these
  conversations stay on disk but the add-in doesn't list them.
* They were saved under the Entra ID sign-in, and Office has not supplied the
  sign-in since the new local storage was created. The add-in lists them once
  Office supplies it. An Office build without nested app authentication never
  does, as [What chat history is keyed to](#what-chat-history-is-keyed-to)
  describes.
* They were saved under a different connection, such as an earlier gateway URL.
  The add-in lists them when that connection is used again. Signing out to
  change the connection
  [deletes Outlook conversations](#outlook-data-deleted-when-a-sign-in-ends),
  including restored ones.

Leave the current Local Storage folder in place, and don't copy the earlier one
over it. Local storage is one database for the whole browser profile, so the
earlier folder also holds the earlier sign-in, if there was one, and the data
of every other address that uses the profile.

**1. Back up and list the stores**

Close every Office app, including Outlook, and run the export script from
[Export a user's data before a device is rebuilt](#export-a-user%E2%80%99s-data-before-a-device-is-rebuilt)
with an output folder outside the Office folder. Use a new one each time,
because the script replaces an earlier export. Then list every folder
under `%LOCALAPPDATA%\Microsoft\Office\16.0\Wef\webview2` whose name
starts with `https_pivot.claude.ai_0`, with its size and most recent
write:

```powershell theme={null}
Get-ChildItem -Recurse -Depth 8 -Directory -Force "$env:LOCALAPPDATA\Microsoft\Office\16.0\Wef\webview2" |
  Where-Object Name -like 'https_pivot.claude.ai_0*' |
  ForEach-Object {
    $files = Get-ChildItem -Recurse -File -Force $_.FullName
    $newest = ($files | Sort-Object LastWriteTime -Descending | Select-Object -First 1).LastWriteTime
    "{0}`n  {1:N0} bytes, newest file {2}" -f $_.FullName, ($files | Measure-Object Length -Sum).Sum, $newest
  }
```

A store in the older format is a pair of folders whose names end in
`.indexeddb.leveldb` and `.indexeddb.blob`. The WebView2 runtime may
instead keep a store in the newer format: one folder named exactly
`https_pivot.claude.ai_0` inside an `IndexedDB` folder.

The export script copies only stores in the older format, and it can skip
one that it doesn't recognize. Before you open any Office app, also copy
every listed folder, with everything in it, into the output folder. Use one
new subfolder for each `IndexedDB` folder, and note the path it came from.

[Treat the output folder as a secret](#sign-in-and-credentials).

The listing also shows `.blob` folders, and names that end in `.bak` if
these steps were run before. Compare the `.indexeddb.leveldb` folders and
any folders named exactly `https_pivot.claude.ai_0`: the earlier store is
the one last written just before the history stopped appearing. If it is
a folder named exactly `https_pivot.claude.ai_0`, these steps can't
restore it, so stop here.

**2. Find the folder Office uses now**

Open only the affected Office app and the Claude pane, send a test
message, and with the pane still open run:

```powershell theme={null}
Get-CimInstance Win32_Process -Filter "Name='msedgewebview2.exe'" |
  Select-Object -ExpandProperty CommandLine |
  Select-String -SimpleMatch 'Wef\webview2'
```

The `--user-data-dir` value in the output is the folder in use. Its store
is in the `Default\IndexedDB` folder inside it. A store in the older format
is the `https_pivot.claude.ai_0.indexeddb.leveldb` folder, with attachments
in the matching `https_pivot.claude.ai_0.indexeddb.blob` folder. A store in
the newer format is the folder named exactly `https_pivot.claude.ai_0`.

**3. Swap in the earlier store**

Close every Office app again. In that `Default\IndexedDB` folder, check
that no name ends in `.bak`. If one does, folders from an earlier swap are
still there: stop, and don't rename or copy anything.

Then add `.bak` to the name of each of these folders that is there:

* `https_pivot.claude.ai_0.indexeddb.leveldb`
* `https_pivot.claude.ai_0.indexeddb.blob`
* `https_pivot.claude.ai_0`

The last one holds a store in the newer format. If you copy the earlier
store's folders in beside it, the WebView2 runtime can delete that store
the next time the Claude pane opens. Check that each rename worked before
you copy anything in. If one fails, remove `.bak` from the folders you
renamed in this step, and stop.

Then copy the earlier store's `.leveldb` and `.blob` folders in under
their original names.

Open the Office app and the Claude pane: the earlier skills
appear, and so do the earlier chats. In a third-party platform deployment,
some chats [can stay unlisted](#restore-the-earlier-store-on-windows).
Have the user download the transcripts they
need right away and, where the **Skills** menu offers **Save to
claude.ai**, save each uploaded skill there, because Office can change the
folder again after a later update.

While the swap is in place, the copied folders hold the earlier chats and
skills and everything the user creates from then on, and the renamed
folders hold the chats and skills created between the update and the swap.

### Undo the swap on Windows

Undoing the swap takes the earlier chats and skills out of the add-in again,
along with those the user created or changed while the earlier store was in
place. You can't always put that work back, so first have the user download the
transcripts they need and save each skill to claude.ai, where it stays.

Where the menu doesn't offer **Save to claude.ai**, the user can upload each
skill's original file again with **Upload skill**. A skill that Claude drafted
or that the user edited has no up-to-date file, so have the user copy its text
before the undo: in the **Skills** menu, hover over the skill and click the
pencil icon, **Edit skill**.

The menu offers none of these actions if your organization turns off skill
authoring, such as with `skills.authoring` in
[`disabled_features`](https://claude.com/docs/office-agents/third-party-platforms#admin-feature-controls)
or on the Enterprise Admin Console's Office Agents page. In that case, keep the
folders that you move below.

**1. Check for the renamed store**

Close every Office app and go to the `Default\IndexedDB` folder where you
renamed the folders. If it has neither
`https_pivot.claude.ai_0.indexeddb.leveldb.bak` nor
`https_pivot.claude.ai_0.bak`, stop, and don't move or rename anything.

**2. Move the swapped-in store out**

Create a folder on the same drive, outside the Office folder. Move into it
every folder whose name starts with `https_pivot.claude.ai_0` and doesn't
end in `.bak`, including any that appeared during the swap. If a move
fails, try it again, and don't continue until none is left.

**3. Rename the folders back**

Remove `.bak` from the renamed folders. If a rename fails, try it again,
and don't move any more folders. Check that no name ends in `.bak` before
you open an Office app.

The moved folders hold a copy of the earlier store and the only copy of what the
user created during the swap. That includes chats, skills, connector tokens, and
Claude's memory notes. In Outlook, it also includes the learned writing style,
draft preferences, and scratchpad. A downloaded transcript isn't a backup of the
memory notes or those Outlook items.

[Treat the folders as a secret](#sign-in-and-credentials). Signing out doesn't
delete anything in them. Delete them only after the user confirms that they no
longer need anything in them.

If the moved folders include a `.leveldb` folder, you can put that store back.
Use that folder and any moved `.blob` folder as the earlier store, and follow
every step under
[Restore the earlier store on Windows](#restore-the-earlier-store-on-windows)
again, because Office can change its folder after an update.

A moved folder named exactly `https_pivot.claude.ai_0` holds a store in the
newer format, which those steps can't restore. Don't copy it in.

## Export a user's data before a device is rebuilt

The `claude-for-msft-365-install` plugin includes read-only export scripts for
macOS and Windows. They read Office's storage and write only to the folder you
name, and running them with no arguments reports what was found without copying
anything. See
[Deploy the add-in for your organization](https://claude.com/docs/office-agents/third-party-platforms.md#deploy-the-add-in-for-your-organization)
for installation, then run `/claude-for-msft-365-install:export-data`.

Export before any of the following:

* A device is rebuilt, reimaged, or handed to another person.
* Anyone clears the Office add-in cache on Windows. The storage sits inside the
  same `Wef` folder as the manifest cache, so deleting that folder destroys chat
  history along with the manifest.
* Roaming-profile or FSLogix cleanup runs against the user's profile.
* A browser policy such as `ClearBrowsingDataOnExit` is applied to the device.

The export doesn't cover Office on the web, on either platform, or new Outlook
on Windows. Have their users
[save their skills, transcripts, Instructions, and Writing style text](#chat-history-and-skills-missing-after-a-microsoft-365-update-on-windows).

On macOS, the script skips `claude-mail-style` and `claude-chat-history-second`.
To keep them, close Office and also copy each app's storage folder, such as
`~/Library/Containers/com.microsoft.Outlook/Data/Library/WebKit/WebsiteData`.

On Windows, the script can miss a store and still finish without an error, and
it replaces an earlier export in the same folder. Before any of these events on
a Windows device, follow these steps.

**1. Copy the stores in the Office folder**

Follow the "Back up and list the stores" step under
[Restore the earlier store on Windows](#restore-the-earlier-store-on-windows),
which copies every store in Office's `Wef\webview2` folder.

**2. Copy any folders that an undo moved out**

[Undoing a swap](#undo-the-swap-on-windows) moves a store out of the Office
folder. Search the drive for folder names that start with
`https_pivot.claude.ai_0`, and skip the Office folder and the output folder.
Copy each set you find into its own new subfolder of the output folder, and
note the path it came from.

On both Windows and macOS, keep the copies off the device and outside the user's
profile, and [treat them as a secret](#sign-in-and-credentials).

If the device is going to another person, confirm that the off-device copy holds
every folder you copied. Then delete any folders that an undo moved out and, if
it is on the device, the output folder. The add-in's own storage stays until you
remove the user's operating system profile or wipe the device, and it
[can hold credentials](#sign-in-and-credentials).

## Related

The pages below cover the deployment and security topics that reference this
data.

* [Security, admin auditability, and analytics](https://claude.com/docs/office-agents/enterprise-readiness.md)
* [Use Claude for M365 with third-party platforms](https://claude.com/docs/office-agents/third-party-platforms.md)
