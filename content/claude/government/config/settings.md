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

# Available settings

> Config page settings in Claude for Government, such as session timeouts, network and folder access, tool approvals, connectors, plugins, telemetry, and updates.

> **Who this is for:** Tenant administrators and organization owners who set product behavior for the people they manage.

Find each setting on the **Config** page in the admin portal under its category in that page's sidebar. Each setting can be set at both the tenant and organization level unless noted otherwise. To set a value for a directory group, see [Group-specific settings](https://claude.com/docs/government/config/overview.md#group-specific-settings). For how the levels combine, what locking does, when a change reaches members, and how to compare and preview, see [How Config works](https://claude.com/docs/government/config/overview.md).

Where **Applies to** gives a version, earlier versions ignore the setting. The **Config** page can show settings that are not listed here.

## Product availability

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| **Claude Desktop** | Makes Claude Desktop available. | On | Claude Desktop |
| **Claude Desktop home** | Chooses what members see in Claude Desktop: **Standard** (Chat and Cowork combined), **Simple** (Chat), **Chat only** (Chat without Advanced file analysis), or **Off** (Code only). **Separate settings** leaves it to the Chat, file analysis, and Cowork switches. Any other choice your agency makes overrides them, unless a level above has locked one. | Set by Anthropic | Claude Desktop 1.52386.0 or later |
| **Chat in Claude Desktop** | Lets members chat with Claude in Claude Desktop, for quick questions and drafting. Without Chat, members cannot open their existing chats. [One exception applies](#members-with-cowork). | On | Claude Desktop |
| **Advanced file analysis in Chat** | Lets Claude run code in a sandbox for data analysis in Chat. Only takes effect where **Shell commands** and **Chat in Claude Desktop** are both on. Without this setting, Claude cannot read Word, Excel, or PowerPoint files that members attach in Chat or keep in a skill. [One exception applies](#members-with-cowork). | On | Claude Desktop |
| **Cowork in Claude Desktop** | Lets members give Claude longer tasks, such as research, analysis, and drafting documents, which it works through on its own in Claude Desktop. Without Cowork, members cannot continue their Cowork tasks. Claude Desktop versions earlier than 1.30096.1 can still show Cowork while it is off, but do not run its tasks. | On | Claude Desktop |
| **Code in Claude Desktop** | Lets members use Claude Code inside Claude Desktop to write and run code. Without Code, members cannot continue their existing Code sessions. | On | Claude Desktop |
| **Scheduled tasks** | Lets members set up [tasks that Claude runs on a schedule](https://claude.com/docs/third-party/claude-desktop/configuration.md#scheduledtasksenabled). Turning it off also turns off scheduling in Claude Code, such as `/loop`. | On | Claude Desktop 2.110.0 or later, Claude Code |
| **Artifact types > Design** (beta) | Lets members ask Claude for [a design](https://claude.com/docs/government/desktop/design-and-slides.md), such as a mockup, poster, or web page, and edit it with Claude. While it is off, members cannot start new designs. Turning it off does not delete the designs they have. | Off | Claude Desktop 6.6395.0 or later |
| **Artifact types > Slides** (beta) | Lets members ask Claude for [a slide deck](https://claude.com/docs/government/desktop/design-and-slides.md) and edit it with Claude. While it is off, members cannot start new decks. Turning it off does not delete the decks they have. | Off | Claude Desktop 6.6395.0 or later |
| **Export and import between computers** | Lets members [export their Claude Desktop data to a zip file and import it on another computer](https://claude.com/docs/government/desktop/import.md#move-your-data-to-another-computer). The zip file [isn't encrypted](https://claude.com/docs/government/security/security-and-data-handling.md#can-users-export-their-data-to-another-device). | Off | Claude Desktop 6.6395.0 or later |
| **Inline visualizations** | Lets Claude draw interactive charts, diagrams, and question forms in its replies, without asking first. The drawings run on the member's computer, can include links, and have no network access by default. At most, they can reach [cdnjs, jsDelivr, unpkg, esm.sh, and Google Fonts](https://claude.com/docs/third-party/claude-desktop/telemetry.md#drawings-and-charts-in-conversations), each only if [**Allowed network hosts**](#allowed-network-hosts) allows it. | Off | Claude Desktop 19.9903.0 or later |
| **Claude Code** | Makes the [Claude Code command-line tool](https://claude.com/docs/government/deploy-claude-code/configure.md) available. | Off | Claude Code |
| **Claude for Microsoft 365** | Makes [Claude for Microsoft 365](https://claude.com/docs/government/deploy-microsoft-365/configure.md), the add-in for Excel, Word, and PowerPoint, available. | Off | Claude for Microsoft 365 |

Turning off **Claude Desktop**, **Claude Code**, or **Claude for Microsoft 365** stops the members the setting applies to from using that application. An organization cannot turn on a product that the tenant has turned off. These switches turn applications off, not accounts, and are not a security boundary: to cut one member off from everything at once, deactivate their account (see [Deactivated users](https://claude.com/docs/government/org-admin/users.md#deactivated-users)).

From November 10, 2026, members whose settings give them Cowork get the [**Standard** home](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude) in Claude Desktop 4.29.0 or later: turning off Chat or Advanced file analysis has no effect for them. To change the home, use the **Config** page, not `desktopHome` in a device management profile.

What these pages and the **Config** page call Cowork, Claude Desktop 19.28495.0 or later calls tasks.

### Turn on export and import between computers

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/RX1lCTztp1MNSuoW/images/government/videos/admin-11-export-and-import-between-computers.mp4?fit=max&auto=format&n=RX1lCTztp1MNSuoW&q=85&s=f7e375df707deb884e7da241c4c282d7" aria-label="Video walkthrough: Export and import between computers" />

Video: Export and import between computers (1 min 31 s). Narrated with an AI-generated voice, with on-screen captions.

[Transcript](https://claude.com/docs/government/video-walkthroughs.md#export-and-import-between-computers)

To let members [move their Claude Desktop data to another computer](https://claude.com/docs/government/desktop/import.md#move-your-data-to-another-computer), go to **Settings > Config > Product availability** in the admin portal, expand [**Export and import between computers**](#export-and-import-between-computers), turn on its switch, and click **Save changes**.

## Sessions and access

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| **Session idle timeout** | How long a member can stay inactive before being signed out, from 15 to 40,320 minutes (28 days). An organization or group can only shorten the tenant's value, or the default when the tenant has none. Tenants that were using the earlier 24-hour default kept it as a saved value of 1,440 minutes. | 720 minutes (12 hours) | All products |
| **Maximum session length** | The longest a member can stay signed in, even while active, before they have to sign in again, from 60 to 525,600 minutes (365 days). Each level can set or shorten the maximum but not lengthen it past what the level above allows. | No maximum | All products |
| [**Allowed network hosts**](#allowed-network-hosts) | A list of hostnames that tools may reach, for example to install packages or fetch web pages. | **None listed** | Claude Desktop, Claude Code |
| **IPv6 in the sandbox** | Lets tools in the sandbox [reach IPv6-only hosts](https://claude.com/docs/third-party/claude-desktop/configuration.md#workspacevmipv6enabled) through the computer's own IPv6 connection. **Allowed network hosts** still applies. | Off | Claude Desktop 1.52386.0 or later on macOS and Windows |
| [**Allowed workspace folders**](#allowed-workspace-folders) | Which folders members can pick as a project folder in Claude Desktop. | **Any folder** | Claude Desktop |
| **Block reads outside workspace folders** | Stops Claude's file tools in Code sessions in Claude Desktop from reading files outside the session's project folder and any folders listed in **Allowed workspace folders**. Its effect on the shell commands Claude runs [differs by operating system](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#where-the-sandbox-runs). | Off | Claude Desktop 1.46388.1 or later |
| **Attach files to chat**, on the **Microsoft 365 features** card | Lets members attach files to chat by picking, dragging, or pasting them. | On | Claude for Microsoft 365 |
| **Accept all edits**, on the **Microsoft 365 features** card | Lets members switch to **Accept all edits**, where Claude makes most edits to the open file without asking. Turning it off also turns off **Skip all permissions**. | On | Claude for Microsoft 365 |
| **File access rules (Microsoft 365)** | Rules that block Claude on files with chosen Microsoft Purview sensitivity labels, or block attaching them. On a blocked file, members see "Claude is unavailable for this document". A rule can **Block** matching files or **Allow only matching files**. If the add-in cannot read a file's label, the file counts as blocked for every feature that has a rule covering it. | None | Claude for Microsoft 365 |
| **Request headers (Claude for Microsoft 365)** | Extra headers Claude for Microsoft 365 sends with each request to Claude. Each member's add-in receives them. Headers are hidden after you save them. | None | Claude for Microsoft 365 |

**Maximum session length** always counts from when the member originally signed in, so a session that is already older than the new maximum ends when it [picks up the change](https://claude.com/docs/government/config/overview.md#when-changes-take-effect) and the member is prompted to sign in again. Your identity provider decides whether that sign-in asks the member to authenticate again or passes them straight through.

If members are asked to sign in more often than you intend, check which level set their **Session idle timeout** and **Maximum session length**. On the **Config** page, select [**Compare config across levels**](https://claude.com/docs/government/config/overview.md#comparing-settings-across-levels) and choose a member to see each level's value and the one that applies to them. [How long sessions last](https://claude.com/docs/government/account/sessions.md#how-long-sessions-last) lists other reasons members are asked to sign in.

### Allowed network hosts

The list covers [web fetch and shell commands](https://claude.com/docs/third-party/claude-desktop/configuration.md#allowedegresshosts) in Chat and Cowork, [inline visualizations](#inline-visualizations), the [sandboxed shell commands](https://claude.com/docs/government/security/security-and-data-handling.md#code-in-claude-desktop) of Code sessions on macOS and Linux, and those of the Claude Code command-line tool while [**Shell command sandbox**](#shell-command-sandbox) is **On**. Web search, connectors, and the app's own connections do not use this list.

On Claude Desktop 6.6395.0 or later, the list also limits the Code tab's preview: once your agency has saved a list at any level that applies to a member, even an empty list, previewed pages load content only from the listed hosts and `localhost`. To see whether a saved list applies to a member, look up the member in [**Compare config across levels**](https://claude.com/docs/government/config/overview.md#comparing-settings-across-levels) and select **Final only**. **Set by** reads **Anthropic default** when your agency has saved no list for them.

Entries are hostnames or wildcard patterns such as `*.example.com`, not IP addresses or ports, and match by name, not by the address a name resolves to. Claude Desktop ignores a name with no dot, such as `intranet`, and a wildcard for a top-level domain, such as `*.gov`, so list each full domain name and its subdomains, as in `example.gov` and `*.example.gov`. The list holds up to 200 entries, including each hostname that **Add package registries** adds. **Allow all** adds `*`, which allows every host. On macOS and Linux, Claude Desktop then does not turn on the [sandbox](https://claude.com/docs/government/security/security-and-data-handling.md#code-in-claude-desktop) for shell commands in Code sessions while [**Allowed workspace folders**](#allowed-workspace-folders) is **Any folder**, its default.

### Allowed workspace folders

Check **Block all workspace folders** to allow none, in which case Claude can still work in Chat and Cowork in folders it creates inside its own sandbox. Subfolders of a listed folder are included. The setting does not stop the shell commands Claude runs in a Code session from reading files elsewhere on the device, and [Code in Claude Desktop](https://claude.com/docs/government/security/security-and-data-handling.md#code-in-claude-desktop) describes what confines those commands on each operating system.

* **Windows and Mac**: a list with only Windows entries leaves Mac users with no allowed folder, so include a Mac path as well, or one that starts with `~`, which stands for each member's home folder on both Windows and Mac.
* **Synced folders**: on Windows, `~/Documents` refers to the local Documents folder in the user profile, not one redirected to OneDrive. For that one, use [a variable](https://claude.com/docs/third-party/claude-desktop/configuration.md#allowedworkspacefolders) such as `%OneDriveCommercial%` or `%OneDrive%`. For Code sessions and other work that creates many files, consider listing a local folder that is not synced, such as `~/ClaudeWork`.

## Claude Code

Claude for Government delivers these settings to the command-line tool after a member signs in, and in Claude Desktop 2.9939.2 or later they can also reach Code sessions. While Claude Code is in [early access](https://claude.com/docs/government/deploy-claude-code/configure.md), the section appears once your agency has access.

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| **Blocked shell commands** | Command names, such as `curl` or `ssh`, that Claude Code applies as [deny rules](https://code.claude.com/docs/en/permissions#bash) for its Bash and PowerShell tools. | None blocked | Claude Code |
| **Managed hooks** | [Hooks](https://code.claude.com/docs/en/hooks) that run in every member's Claude Code sessions, such as a command that writes an audit record after a tool use. | None | Claude Code |
| **Member-added hooks** | Whether hooks and custom status lines that members set up in their own or their projects' settings run as well. Managed hooks still run, and in Claude Desktop so do hooks inside plugins. | **Blocked** | Claude Code |
| **Plugin sources** | Which [marketplaces](https://code.claude.com/docs/en/plugins/org#restrict-what-users-can-install) members can install Claude Code plugins from, one of **None**, **Approved sources only** with an **Approved plugin sources** list, or **Any source** with a **Blocked plugin sources** list. | **None** | Claude Code |
| **Sideloaded plugins** | Whether members can load plugins, agents, or connector files with a command-line flag. | **Blocked** | Claude Code command-line tool |
| **Minimum Claude Code version** | Claude Code below this version does not start and tells the member to update. | No minimum | Claude Code |
| **Maximum Claude Code version** | Claude Code above this version does not start. | No maximum | Claude Code command-line tool |
| **Opening from the browser** | Whether Claude Code sets itself up to open from links in web pages and editors, with a prompt filled in. | **Blocked** | Claude Code |
| **Shell command sandbox** | Turns [Claude Code's sandbox](https://claude.com/docs/government/security/security-and-data-handling.md#code-in-claude-desktop) on or off. **On** takes effect in the command-line tool on macOS, Linux, and WSL devices that can run the sandbox, and holds sandboxed shell commands to [**Allowed network hosts**](#allowed-network-hosts). On a device that cannot run the sandbox, shell commands can run outside it. | **Left to the device** | Claude Code |

Two switches under [Integrations](#integrations) narrow **Any source**: while **Let members add plugin marketplaces** is off, members install only from marketplaces the **Approved plugin sources** list allows, and while **Let members add their own plugins** is off, they cannot add their own marketplace from a file or folder on their machine.

Settings in other categories govern Claude Code too, such as **Scheduled tasks** under [Product availability](#product-availability) and **Member-added connectors** under [Integrations](#integrations).

## Claude behavior

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| **Organization instructions** | Instructions Claude follows for everyone in your organization, in every product. | None | All products |

Organization instructions guide how Claude responds, and they are not an enforced restriction. Members do not see the instructions in their applications. Instructions set at the organization level replace the tenant's instructions for that organization rather than adding to them. A change takes effect from each member's next message.

## Appearance

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| **Claude Desktop banner** | A persistent banner shown at the top of Claude Desktop. | Off | Claude Desktop |
| **Show the Claude for Government Web import banner** | Shows a banner on Claude Desktop's home screen inviting members to [import their conversations and projects from Claude for Government Web](https://claude.com/docs/government/desktop/import.md). Members see the banner only in organizations where Anthropic has enabled the import. | Off | Claude Desktop 2.9939.2 or later |

The system-use notification shown at sign-in is separate from the **Claude Desktop banner**. It is fixed text and cannot be edited.

## Integrations

The tool and connector cards and related settings cover connectors, plugins, and the tools Claude can use.

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| **Web search** | Lets Claude search the web. Turning it on asks you to acknowledge a short description of [how search works](https://claude.com/docs/government/security/security-and-data-handling.md#web-search-and-web-fetch). | Off | Claude Desktop, Claude Code |
| **Require approval for each search** | Requires approval each time Claude uses web search. When this is off, each member chooses whether to approve each search or allow searches automatically. | On | Claude Desktop, Claude Code |
| **Microsoft 365** | The Microsoft 365 connector, which is separate from the Claude for Microsoft 365 add-in, lets members reach [your agency's Microsoft 365 content](https://claude.com/docs/government/connectors/microsoft-365.md), including SharePoint, OneDrive, Outlook, and Teams, from Claude Desktop. Each member signs in with their own Microsoft account. | Off until you enter a **Tenant ID** and **Client ID** | Claude Desktop |
| **Connectors** | [Connectors](https://claude.com/docs/government/connectors/overview.md) that let Claude reach your systems. Each is defined once and applied to the products you choose. | None | All products |
| **Member-added connectors**, on the **Connectors** card | Which other connectors members can use in Claude Code, beyond web search and the ones you add: **None**, **Only these** with an **Allowed connectors** list, or **Any connector**. | **None** | Claude Code, Claude Desktop 2.2553.0 or later |
| **Blocked connectors**, under **Any connector** | Connectors to block in Claude Code. Entries by server URL also apply to plugins' servers in Claude Desktop. An entry by **Server name** matches [the name a connector is given](https://code.claude.com/docs/en/managed-mcp#how-servername-entries-match), not the server it reaches. | None | Claude Code, Claude Desktop 2.16120.0 or later |
| **Plugins** | [Plugin packages](https://claude.com/docs/government/config/plugins-and-connectors.md) you upload and deliver to members in Claude Desktop. | None | Claude Desktop |
| **Let members add plugin marketplaces** | Lets members add plugin marketplaces and install plugins from them. While it is off, it also narrows [**Plugin sources**](#plugin-sources) in Claude Code. Marketplaces that members added earlier are hidden while it is off, which needs Claude Desktop 2.16120.0 or later. | Off | Claude Desktop 1.37937.0 or later, Claude Code |
| **Let members add their own plugins** | Lets members upload plugin files or have Claude create a plugin for them. While it is off, it also narrows [**Plugin sources**](#plugin-sources) in Claude Code. Plugins that members uploaded or created earlier stay installed. | Off | Claude Desktop 1.37937.0 or later, Claude Code |
| **Let members add their own connectors** | Lets members add connectors of their own in Claude Desktop, as local MCP servers under **Settings**, then **Developer**. While the switch is off, Claude Desktop ignores connectors that members already added under **Developer**. | Off | Claude Desktop |
| **Let members create skills** | Lets members [create or upload skills](https://claude.com/docs/third-party/claude-desktop/configuration.md#skillcreationenabled) of their own. In Claude Desktop they use [**Create a plugin** and **Upload plugin**](https://claude.com/docs/government/desktop/skills.md#create-and-manage-skills), which add only skills while **Let members add their own plugins** is off. Skills that members already made keep working. | On | Claude Desktop 1.25927.0 or later, Claude for Microsoft 365 |
| **Web fetch** | Lets Claude fetch web pages. See [**Allowed network hosts**](#allowed-network-hosts). | On | Claude Desktop, Claude Code |
| **Require approval for each fetch** | Requires approval each time Claude uses web fetch. When this is off, fetches in Chat and Cowork run without asking, and Code sessions follow [Claude Code's usual permission rules](https://code.claude.com/docs/en/permissions). On Claude Desktop 5.11492.0 or later, members can still [set **Web fetch** to Always ask or Blocked for themselves](https://claude.com/docs/third-party/claude-desktop/web-tools.md#user-settings-for-web-tools). | Off | Claude Desktop, Claude Code |
| **Shell commands** | Lets Claude run shell commands during tasks. Turning this off also turns off **Advanced file analysis in Chat**. | On | Claude Desktop, Claude Code |
| **Require approval for each command** | In Claude Desktop, asks the member before Claude uses its shell tool. When this is off, commands [can run without asking](https://claude.com/docs/government/security/security-and-data-handling.md#approvals-and-auto-mode). | Off | Claude Desktop, Claude Code |
| **Terminal panel tools** | Lets Claude run commands in the Code tab's Terminal panel in Claude Desktop. These commands [run as the user outside of Claude's sandbox](https://claude.com/docs/government/security/security-and-data-handling.md#code-in-claude-desktop). Turning off **Shell commands** turns these tools off as well. On macOS and Linux, Claude Desktop 4.23118.0 or later lets Claude only read the panel in local sessions wherever **Allowed network hosts** or **Allowed workspace folders** restricts access. | On | Claude Desktop |
| **Bypass-permissions mode** | Whether members can use the mode that skips permission prompts: bypass-permissions mode in Claude Code, **Skip all permissions** in Claude for Microsoft 365. | **Blocked** | Claude Code where your agency has its [section](#claude-code), Claude Desktop 1.46388.1 or later, Claude for Microsoft 365 where it has the [**Microsoft 365 features**](#microsoft-365-features) card |
| **Auto mode** | Whether members can switch to [Auto mode](https://code.claude.com/docs/en/permission-modes). [Approvals and Auto mode](https://claude.com/docs/government/security/security-and-data-handling.md#approvals-and-auto-mode) says which sessions start in it. | **Blocked** | Claude Code, Claude Desktop |

* **Member-added connectors**: in Claude Desktop it also governs connectors delivered inside plugins. A plugin's connector can connect only under **Any connector** or when listed under **Only these**, by server URL in Chat and Cowork.
* **Member-added connectors** and **Auto mode** take effect once your agency has the [**Claude Code**](#claude-code) section.

## Compliance and telemetry

These settings cover usage telemetry export to your own collector and Claude Desktop updates.

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| [**Telemetry endpoint**](#telemetry-endpoint) | The base address of your [OpenTelemetry](https://opentelemetry.io/) collector, such as `https://otel-collector.example.gov:4318`. Each product adds its own paths and sends OTLP over HTTP, not gRPC, directly from members' devices, so the collector must be reachable from their networks. | Empty, which turns telemetry off | All products |
| **Telemetry headers** | Headers each product sends with every telemetry request, such as an Authorization header carrying your collector's token. Each member's app receives these headers and sends its telemetry directly, so use a credential that can only send data to your collector. | None | All products |
| **Telemetry content capture** | [Content](https://claude.com/docs/third-party/claude-desktop/telemetry.md#content-capture) each product adds to the telemetry it sends to your collector: **Prompts**, **Claude's responses**, **Tool inputs**, **Tool results**, and **Full requests and responses**. Captured content goes only to your collector and is never sent to Anthropic. | No content captured | All products |
| **Application event level (Claude Desktop)** | How much of [Claude Desktop's own event log](https://claude.com/docs/third-party/claude-desktop/configuration.md#otlpdesktoploglevel) is sent to your collector, in addition to usage telemetry: **Off**, **Errors only**, **Warnings and errors**, **Informational**, or **Debug**. | **Errors only** | Claude Desktop |
| **Telemetry resource attributes** | Labels added to every telemetry record each product sends, such as your agency or environment name, so your collector can tell where each record comes from. | Not set | All products |
| **Telemetry traces** (beta) | Adds [traces](https://claude.com/docs/third-party/claude-desktop/telemetry.md#traces-beta), so that the events of one request can be followed together. Traces carry message and tool content only for the categories selected in **Telemetry content capture**. | Off | All products; Claude Desktop 1.22209.0 or later |
| **Block automatic updates** | Stops Claude Desktop from downloading and installing updates automatically. Turn this on only if your organization distributes Claude Desktop updates itself. For devices where no member is signed in, and for Linux, see [Automatic updates](https://claude.com/docs/government/deploy-desktop/configure.md#automatic-updates). | Off | Claude Desktop on macOS and Windows |
| **Check for updates on releases.claude.com** | Makes Claude Desktop [check for updates on `releases.claude.com`](https://claude.com/docs/third-party/claude-desktop/configuration#updateviaupdateshost) instead of `api.anthropic.com`. If your network blocks `api.anthropic.com` and you leave automatic updates on, turn this on and allow `releases.claude.com` for the check and `downloads.claude.ai` for new versions. | Off | Claude Desktop 1.26832.0 or later |
| **Restart deadline for updates** | How long a downloaded update can wait before Claude Desktop restarts to install it, from 1 to 72 hours. | [Claude Desktop's default](https://claude.com/docs/third-party/claude-desktop/configuration.md#autoupdaterenforcementhours) | Claude Desktop |
| **Restart deadline for configuration changes** | How long a member can put off restarting Claude Desktop after the app detects a configuration change, from 0 to 336 hours (14 days). | [Claude Desktop's default](https://claude.com/docs/third-party/claude-desktop/configuration.md#relaunchenforcementhours) | Claude Desktop 1.40609.0 or later |

* **Telemetry headers**: the headers you enter replace all of the saved ones when you save, so enter every header again when you add or change one.
* **Telemetry content capture**: **Tool results** adds tool output only while **Telemetry traces** is on. **Full requests and responses** can carry tool output with traces on or off.
* **Application event level (Claude Desktop)**: at **Informational** and **Debug**, the application events also include each conversation's title, and the title text is sent only when **Prompts** is selected in **Telemetry content capture**.
* **Telemetry resource attributes**: a list set at an organization or group replaces the inherited list, so repeat any attributes that should still apply.

### Telemetry endpoint

Once a member has signed in and the app has loaded their configuration from Claude for Government, it takes its telemetry settings from that configuration alone and ignores any set on the device itself. Claude Desktop keeps working when the collector refuses requests or cannot be reached, and members see no error. For what the collector must accept, and how to confirm that telemetry is arriving, see [Set up the export](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#set-up-the-export). For Claude for Microsoft 365, the collector must also accept [cross-origin requests from your Claude for Government host](https://claude.com/docs/government/deploy-microsoft-365/configure.md#before-you-begin).

To send a credential to your collector, enter it in [**Telemetry headers**](#telemetry-headers). Claude for Government does not deliver `otlpHeadersHelper` or `otlpAuthMode`, the keys that [Set up the export](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#set-up-the-export) lists for a credential.

Each record [identifies the member](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution). See what [Claude Desktop](https://claude.com/docs/cowork/monitoring.md#events), [Claude for Microsoft 365](https://claude.com/docs/office-agents/opentelemetry.md#what-the-collector-receives), and [Claude Code](https://code.claude.com/docs/en/monitoring-usage) send.

## Admin Console

Only tenant administrators can change **Let organizations manage their own seat tiers** and **Compliance API**, which are read-only for organization owners.

| Setting | What it does | Default | Applies to |
| - | - | - | - |
| **Let organizations manage their own seat tiers** | Lets organization owners create and edit self-managed seat tiers on the [Tiers](https://claude.com/docs/government/org-admin/seat-tiers.md) page, in addition to the Anthropic-managed ones. When it is off, the **Reset usage limits** action on the [Users](https://claude.com/docs/government/org-admin/users.md) page is also unavailable. | On | Admin Console |
| **Compliance API** | Controls whether the [Compliance API](https://claude.com/docs/government/org-admin/compliance-api.md) is available. When this is off, requests are refused and existing keys stay listed so you can revoke them. | On | Admin Console |
| **Organization Analytics connector** | Makes the Organization Analytics connector available to organization owners in Claude Desktop. When this is off, requests to it are refused. | Off | Claude Desktop |
| **Analytics API** | Controls whether the [Analytics API](https://claude.com/docs/government/org-admin/analytics-api.md) is available to an organization's keys. When this is off, their requests are refused and existing keys stay listed so you can revoke them. Saving this as off for an organization can also [exclude it from tenant usage keys](https://claude.com/docs/government/tenant-admin/usage-keys.md#organizations-that-a-tenant-usage-key-reads). | Off | Admin Console |
| **Tenant usage keys** | Lets tenant administrators create [keys that read usage and estimated cost across organizations](https://claude.com/docs/government/tenant-admin/usage-keys.md). Saving this as off for an organization [excludes it from what the keys read](https://claude.com/docs/government/tenant-admin/usage-keys.md#organizations-that-a-tenant-usage-key-reads), unless the tenant has locked this on. Turning this off doesn't hide the organization's usage from tenant administrators. | Off | Admin Console |
