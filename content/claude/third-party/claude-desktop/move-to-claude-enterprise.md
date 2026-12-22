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

# Migrate Claude Desktop from a cloud provider to Claude Enterprise

> Migrate Claude Desktop from a cloud provider such as Amazon Bedrock to Claude Enterprise and keep each user's local chats, sessions, projects, tasks, and skills

Move Claude Desktop from your cloud provider to Claude Enterprise. These steps call the app on your cloud provider Claude (third-party), and after the move Claude Desktop's own messages call it `your other Claude setup`. After a configuration change, each user's work migrates when they sign in to Claude Enterprise on the same computer. You choose one option: move everyone to Claude Enterprise, or let each user switch between your cloud provider and Claude Enterprise at sign-in.

To migrate:

1. Check [what is migrated](#what-is-migrated) and [which security controls stop applying](#what-changes-for-your-security-controls).
2. [Prepare your computers and your organization's settings](#before-you-begin).
3. [Change the configuration](#migrate-your-fleet), on a few computers first.
4. Send users the [steps for each user](#steps-for-each-user).
5. [Check that each computer has finished migrating](#check-whether-a-computer-has-finished-migrating).

![Flow diagram: IT updates Claude Desktop, turns on two skills settings, and changes the configuration. Cloud provider controls don't apply in Claude Enterprise. Each user signs in to Claude Enterprise. Claude Desktop migrates earlier work (chats, sessions, projects, scheduled tasks), then adds skills, plugins, extensions, and local MCP servers. The user approves tools in scheduled tasks, adds their instructions and memory, and checks their skills.](https://mintcdn.com/claude-ai/C_MTUdJ2MQezIRgj/images/third-party/diagrams/move-to-claude-enterprise-flow.svg?fit=max\&auto=format\&n=C_MTUdJ2MQezIRgj\&q=85\&s=ee00e2da0e9d53a7cb6dc31015128713)

## What is migrated

The migration never changes or deletes the Claude (third-party) data. Nothing migrates until you turn the migration on, as described under [Migrate your fleet](#migrate-your-fleet).

**Migrated automatically:**

* Chats, which appear as tasks
* Tasks and projects, with their folders, except a few system or network folders and [folders that `allowedWorkspaceFolders` leaves out](#check-the-allowedworkspacefolders-list)
* Code sessions in folders that Claude Code on this computer trusts
* Scheduled tasks, on or off as before, except Code tasks in untrusted folders. Some scheduled tasks in the Claude tab can then [move to the cloud](#scheduled-tasks-that-move-to-the-cloud).
* Local MCP servers and desktop extensions, as before, except the desktop extensions that the **Not migrated** list names
* App preferences

**Migrated after one step:**

* Skills, and plugins users uploaded, after you turn on the [skills settings](#before-you-begin)
* Plugin marketplaces users added over HTTPS from github.com, gitlab.com, bitbucket.org, or a GitHub Enterprise host your organization connected to Claude, after the [skills settings](#before-you-begin). Claude must be able to access the repository. Users then install the plugins they want in [**Plugins**](https://claude.ai/customize/plugins) or **Customize > Plugins**, whichever the sidebar shows.
* Personal instructions the account doesn't have yet, after **Add instructions** in **Settings > Privacy > Import**
* [Memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory), after the [memory settings](#before-you-begin) and **Add to memory** in **Settings > Privacy > Import**. Claude saves what's useful to the user's memory, in its own words.
* Code sessions in untrusted folders on this computer, after the user trusts the folder and adds the sessions in **Settings > Privacy > Import**

**Migrated where Anthropic has turned on memory migration for your organization:**

* [Memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory) and [project memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-memory), copied word for word onto the same computer, as described under [How memory migrates](#how-memory-migrates)

**Not migrated:**

* Remote connectors, other plugin marketplaces, and plugins users didn't upload. Set them up again.
* Desktop extensions that users installed from the extension directory, and desktop extensions that have `"type": "uv"` under `server` in their `manifest.json`. An extension of this type downloads its Python packages with the uv tool when it is installed. Users can add both kinds again in **Settings > Desktop app > Extensions**, if your organization's extension policy allows them. To add an extension that came from a `.mcpb` file, the user needs that file.
* All desktop extensions, when desktop extensions are off for your organization, or when your Claude Enterprise configuration sets `isDesktopExtensionEnabled` to `false`, `isDesktopExtensionSignatureRequired` to `true`, or `developerModeEnabled` to `false`.
* Desktop extension settings that are marked sensitive, such as API keys. If the user had typed a value into such a setting, Claude installs the extension but leaves it off and notifies the user. The user types the value again in **Settings > Desktop app > Extensions** and then turns the extension on.
* The on/off switches of a desktop extension's tools. Users set them again after the migration.
* Skills with plugin components or an unreadable header, or over about 10 MB or 200 files
* Scheduled Code tasks in folders Claude Code doesn't trust
* Code sessions on SSH hosts, unless Claude Code on this computer trusts the session's matching folder in the user's home folder. For example, for a session in `/home/alice/work/repo` on the host, the matching folder is `~/work/repo` on this computer. Sessions that don't migrate stay in the Claude (third-party) data and on the host. A migrated session is a session on this computer, not on the host. The following sessions never migrate, even when the matching folder is trusted:
  * On a Mac, sessions in host folders under `/home`
  * Sessions in which the user continued an earlier conversation on the host with `/resume`, and sessions forked from those sessions
* A few system or network folders. The user can attach most of them again.
* Session and project folders that [`allowedWorkspaceFolders` leaves out](#check-the-allowedworkspacefolders-list)
* Live artifacts (interactive pages). The **Artifacts** page in Claude Enterprise doesn't list them. Their files stay on the computer, by default in [`~/Claude/`](https://claude.com/docs/third-party/claude-desktop/data-storage#data-shared-with-standard-claude-desktop).
* [Designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), and design systems that users added on their computers. They stay on the computer, in the [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) of Claude (third-party). If you move everyone to Claude Enterprise, first have users [export the designs and decks they need](#before-you-begin).
* [Project memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-memory), unless Anthropic has turned on the [migration of memory](#how-memory-migrates) for your organization. Where that migration is off, a migrated project starts without the memory that Claude kept for it in Claude (third-party), and **Notes from Cowork** in **Settings > Privacy > Import** doesn't include it.

Migrated sessions stay on the computer and don't sync to claude.ai. Continuing one sends its content to Anthropic. Uploaded skills, added instructions, added memory, plugin marketplaces, and the tool on/off switches of local MCP servers other than desktop extensions go to the user's account. Claude also sends standard usage data.

If [**Chat and Cowork unified**](https://support.claude.com/en/articles/17444462-set-up-and-manage-the-new-unified-claude-experience-for-your-enterprise-organization) is on for a user, Claude Desktop also moves their local projects to their Claude account, migrated ones included. A project's details, such as its name, description, and instructions, go to the user's Claude account, and its folders, files, and sessions stay on the computer. See [Local projects moved to your Claude account](https://support.claude.com/en/articles/14116274-organize-your-tasks-with-projects-in-claude-cowork#h_6a11f1ee1d). Claude Desktop can also move the user's scheduled tasks in the Claude tab, as described under [Scheduled tasks that move to the cloud](#scheduled-tasks-that-move-to-the-cloud).

### Scheduled tasks that move to the cloud

If a user can run tasks in the cloud, for example because [**Chat and Cowork unified**](https://support.claude.com/en/articles/17444462-set-up-and-manage-the-new-unified-claude-experience-for-your-enterprise-organization) is on for them, Claude Desktop can move their scheduled tasks in the Claude tab that are on, migrated tasks included, to run in your Claude Enterprise organization in the cloud. The move happens in the background. The user isn't asked first, and sees the change in the app afterward. If your organization has the [HIPAA configuration](https://claude.com/docs/cowork/hipaa-setup.md) applied, Claude Desktop doesn't move any tasks.

* **What leaves the computer**: the task's settings, such as its name, prompt, model, and schedule, and the paths of any folders and files the task uses, but not the files themselves. A paused copy of the task stays on the computer.
* **What a moved task's runs do**: each run reaches the task's folders through Claude Desktop on the user's computer, which must be open. A run can read and change files in those folders, and run commands on them in the sandbox on that computer. The contents of files that a run reads go to Anthropic.
* **Approvals during a run**: a run reads, changes, and runs commands on files in the task's folders without waiting for anyone's approval, whatever the task's permission mode. It deletes files there only after a person approves. A migrated task that uses folders or files on the computer arrives set to **Manually approve** and, where your organization allows the [**Automatically approve**](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode) mode, switches to **Automatically approve** when it moves.
* **How to keep tasks on users' computers**: before users first sign in to Claude Enterprise, in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities#claude-code-routines), turn off the **Scheduled tasks** toggle. Members then can't use tasks that run in the cloud on a schedule or from a webhook, whether from Claude or Claude Code. If you turn the toggle off later, tasks that already moved stop running, and their copies on the computers stay paused.

### How memory migrates

Anthropic turns on this part of the migration separately for each organization, and your Anthropic account team can tell you whether it's on for your organization. It runs only on computers where `importThirdPartyHistoryIntoOrgUUID` is deployed. On your side, deploying the key is the only approval, and Claude doesn't ask users first. If Anthropic turns it on after a computer has migrated, Claude still copies the memory on that computer, as long as the key is still deployed. With this part of the migration on:

* **What Claude copies**: the memory notes that Claude kept for the user in Claude (third-party), and the project memory of migrated projects. Claude copies the notes word for word, and the user doesn't choose or review them first.
* **Where the copies go**: into Claude Enterprise on the same computer, as the user's memory on that computer and as each migrated project's memory. Tasks in Claude Enterprise can read the copied notes, so the content of the notes can reach Anthropic with those tasks. This copy is separate from **Add to memory** in **Settings > Privacy > Import**, which saves notes to the user's Claude account in Claude's own words.
* **What Claude doesn't copy**: if the **Use memory in sessions** toggle in **Settings > Your Claude** is off in Claude (third-party) when Claude Desktop runs this copy, Claude copies no memory for that user and doesn't try again, even if the user turns the setting on later. Among other things, Claude also leaves out the user's **Instructions for Claude**, a note with the same name as one already in Claude Enterprise on that computer, memory that Claude can't confirm belongs to your organization, and the memory of a project whose memory Claude Desktop has already started to move to the user's Claude account.
* **Afterward**: with **Chat and Cowork unified** on, Claude Desktop can move migrated projects to the user's Claude account, starting soon after the user first opens Claude Enterprise.
  * **If the user's memory setting in Claude Enterprise is on when a project moves**: Claude Desktop 6.6395.0 or later first waits, for up to 30 days, until this copy has run. The project's memory, including the copied notes, then goes to the account with the project.
  * **If the user's memory setting is off**: the project moves without its memory, and the memory stays in Claude Enterprise on the computer. Anthropic can also turn on a later upload of that memory for your organization. With the later upload on, Claude Desktop 7.37095.0 or later adds the memory to the project in the user's Claude account once memory is on for the user. Claude Desktop doesn't add the memory if the user has shared or archived the project since it moved.
  * **In a HIPAA-ready organization**: a migrated project's memory doesn't go to the user's Claude account, whether the memory setting is on or off.

## Before you begin

1. **Keep idle chats and sessions.** If you set `chatSessionRetentionDays`, `taskSessionRetentionDays`, or `codeSessionRetentionDays`, Claude Desktop deletes chats and sessions that nobody has used for that many days. Deleted chats and sessions can't migrate. To keep idle chats and sessions so that they can migrate, set all three keys to `3650` before you update Claude Desktop. If your configuration has `coworkSessionRetentionDays`, the earlier name of `taskSessionRetentionDays`, set the value under that name. If it has both names, set both values. If your settings come from a bootstrap server or a Claude apps gateway, set the keys there. On a Claude apps gateway, use the name `coworkSessionRetentionDays`, and set the keys in the catch-all policy and in every other policy that sets any of them, as described under [Keep sessions for some users](https://claude.com/docs/third-party/claude-desktop/data-storage.md#keep-sessions-for-some-users).
2. **Update Claude Desktop.** Update every computer to Claude Desktop 4.16336.0 or later before the configuration change. Each user's work migrates on the version installed when they first open Claude Enterprise after the change. A computer that migrated on an earlier release writes the [status file](#check-whether-a-computer-has-finished-migrating) after it updates, if `importThirdPartyHistoryIntoOrgUUID` is still deployed. A computer that migrated before 3.1623.0 also adds plugin marketplaces after it updates, but doesn't add folders to the sessions and projects that it already migrated. If a user moved to a new computer with a [Claude Desktop export](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#move-data-with-an-export), update the new computer to 5.11492.0 or later before the configuration change. Earlier releases don't migrate the export's scheduled tasks, its projects that have no sessions, or the project instructions that the user accepted. Where Anthropic has turned on the [migration of memory](#how-memory-migrates) for your organization, update every computer to 6.6395.0 or later. Earlier releases can move a migrated project to the user's Claude account before Claude copies its memory, and then the project's memory isn't copied.
3. **Turn on the skills settings.** In [**Organization settings > Plugins & skills > Policy**](https://claude.ai/admin-settings/skills?tab=policy), turn on **User-created skills** and **Skill and plugin security scanning**. For custom roles, also give them the skills permissions in [**Organization settings > Roles**](https://claude.ai/admin-settings/roles). Skills need both settings. Plugins and plugin marketplaces need only **User-created skills**.
4. **Turn on memory.** For tasks to use each user's memory, turn on **Memory** and [**Chat and Cowork unified**](https://support.claude.com/en/articles/17444462-set-up-and-manage-the-new-unified-claude-experience-for-your-enterprise-organization) in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). Users turn on memory for themselves. When **Chat and Cowork unified** is on, Claude Desktop also moves each user's local projects to their Claude account and can move their [scheduled tasks in the Claude tab to the cloud](#scheduled-tasks-that-move-to-the-cloud), as described under [What is migrated](#what-is-migrated). Where Anthropic has turned on the [migration of memory](#how-memory-migrates) for your organization, make sure that each user's memory is on before they first open Claude Enterprise. Claude Desktop can start to move their migrated projects to their Claude account within minutes after that. A project that moves while the user's memory is off goes without its memory, as described under [How memory migrates](#how-memory-migrates). Unless memory is already on for your users, have them turn it on at claude.ai in a browser first, as the [steps for each user](#steps-for-each-user) describe.
5. **Replace the controls** listed in [What changes for your security controls](#what-changes-for-your-security-controls).
6. **Check the folder list.** If you set `allowedWorkspaceFolders`, follow [Check the `allowedWorkspaceFolders` list](#check-the-allowedworkspacefolders-list).
7. **Export designs and slide decks.** If you move everyone to Claude Enterprise, have users [export the designs and decks they need](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#use-design-and-slides) to files before the configuration change.

Special cases:

* If you use a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), keep it running until every user has migrated and Claude Code no longer uses it on any computer. To stop Claude Code from using the gateway, follow the step for Claude Code's managed settings under [Migrate your fleet](#migrate-your-fleet).
* If the policy or profile that carries your Claude settings sets [`requireCoworkFullVmSandbox`](https://claude.com/docs/third-party/claude-desktop/configuration#requirecoworkfullvmsandbox) to `true`, Claude Enterprise applies the key, although Claude (third-party) ignores it. Tasks then run only in the VM sandbox, and the migration waits until you remove the key. Remove the key as part of the configuration change, and keep it removed afterward. If you set it again, users can't continue their migrated tasks. If your organization needs tasks to run only in the VM sandbox in Claude Enterprise, ask your Anthropic account team before you migrate.
* If your organization needs HIPAA, make it HIPAA-ready before users first sign in. A HIPAA-ready organization migrates no skills, local MCP servers, extensions, plugins, or plugin marketplaces. In **Settings > Privacy > Import**, its users see no instructions or **Notes from Cowork** to add. Where Anthropic has turned on the [migration of memory](#how-memory-migrates) for a HIPAA-ready organization, Claude still copies memory and project memory into Claude Enterprise on the same computer, and tasks there can send the copied notes to Anthropic. In a HIPAA-ready organization, a project's memory doesn't go to the user's Claude account later.
* If your organization has the [HIPAA configuration](https://claude.com/docs/cowork/hipaa-setup.md#when-claude-desktop-deletes-cowork-tasks) applied, Claude Desktop deletes migrated chats, tasks, and Code sessions that are inactive for more than `cleanupPeriodDays` days (30 by default), starred ones included. For chats and tasks, the inactive days count from the migration. For a Code session, they count from its last activity in Claude (third-party), so Claude Desktop deletes Code sessions that were already inactive that long at its first check after the migration. Users see no message. The deletion removes only the copies in Claude Enterprise and doesn't touch the Claude (third-party) data on the computer.
* If **Skill and plugin security scanning** is locked off for your organization for a reason other than HIPAA, such as zero data retention or customer-managed encryption keys, skills don't migrate, but plugins and plugin marketplaces do. **Settings > Privacy > Import** doesn't offer the skills. Tell users to upload them in **Customize > Skills** instead.
* With the MSIX install on Windows versions before Windows 11 (build 22000), for example on Windows 10, update Claude in place. Uninstalling or resetting it can delete the [Claude (third-party) data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#other-data-locations-on-windows).
* On Linux, where Claude Desktop is in [beta](https://code.claude.com/docs/en/desktop-linux), the same steps apply, with the keys as JSON in the root-owned file [`/etc/claude-desktop/managed-settings.json`](https://claude.com/docs/third-party/claude-desktop/configuration-format#the-linux-configuration-file). If that file doesn't meet the ownership and permission rules described there, Claude ignores every key in it. Use an unlocked desktop keyring on each computer, such as GNOME Keyring or KDE Wallet, so that Claude can protect what it saves.

### Check the `allowedWorkspaceFolders` list

Unlike most cloud provider keys, [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) also applies in Claude Enterprise, and it limits which folders the migration brings. This applies to a list in the policy or profile itself. A list that only your bootstrap server sends doesn't reach Claude Enterprise until you copy it into the policy or profile.

Tasks in Claude Enterprise open without folders that are outside the list. The migration handles those folders this way:

* **Sessions** arrive without them
* **Projects** arrive with a new, empty folder instead, in the `Projects` folder of the [Claude files folder](https://claude.com/docs/third-party/claude-desktop/data-storage.md#data-shared-with-standard-claude-desktop)
* **Projects that are already directly inside that `Projects` folder** keep their folder, and projects that had no folder get one there
* **Scheduled tasks and Code sessions** keep their folders, but can't work in a folder that is outside the list

The files stay where they were. Changing or removing the list later doesn't bring back the folders that the migration left out, so users have to attach them again.

When the migration leaves folders out, `gaps` in the [status file](#check-whether-a-computer-has-finished-migrating) lists `sessions`, `projects`, or both. Claude also writes a warning with the words `left one or more folders unconnected` to `main.log`. The warning counts the folders but doesn't name them. A migration that ran on a release before Claude Desktop 7.37095.0 didn't write these `gaps` entries or this warning, so an empty `gaps` from that migration doesn't show that every folder arrived.

Before the configuration change, make the list cover the folders that hold users' work, but don't list a home folder:

* **Claude files folder**: by default `~/Claude`, or `~/Documents/Claude` on older installs. In Claude (third-party), **Settings > Desktop app** shows it under **Storage folder**. If the list doesn't cover it, sessions open without the project folders inside it.
* **Environment variables**: if the only entry uses a variable, such as `%OneDriveCommercial%`, that isn't set when Claude starts, Claude allows no folder, and the migration treats every folder as outside the list.

If users' work is in folders that you won't list, or you can't tell, keep the key out of the policy or profile for now. Until you add the key, it limits no folders in Claude Enterprise and doesn't turn on the command sandbox in Code sessions. Add it to a computer after its users have [finished migrating](#check-whether-a-computer-has-finished-migrating). From then on, sessions that run on the computer open without folders that are outside the list, so first have users move that work into a listed folder and attach it.

A list that you set under [**Allow workspace folders**](https://support.claude.com/en/articles/12622667-enterprise-configuration-for-claude-desktop) in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) can limit the migration in the same way. If you keep the key out, don't choose **Allow only the folders on the list** or turn the setting off until all users have [finished migrating](#check-whether-a-computer-has-finished-migrating).

## What changes for your security controls

While a user works in Claude Enterprise, most of your cloud provider settings in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md) don't apply to them, including permission, plugin, and browser limits. Claude shows no warning, even if the keys stay deployed. Set up replacements first:

* Telemetry and network egress of tasks: your organization settings.
* Code sessions' telemetry, SSH host limits (any host is allowed until you set a list), and session retention (`cleanupPeriodDays`): Claude Code's managed settings.
* Remote [managed MCP servers](https://claude.com/docs/third-party/claude-desktop/configuration.md#managedmcpservers): add them as connectors. The Microsoft 365 connector keeps working.

Telemetry opt-outs, the egress list for Code sessions, and locally run managed MCP servers have no replacement. The retention of tasks has no replacement unless your organization has the HIPAA configuration applied. In that case, `cleanupPeriodDays` also applies to tasks, including migrated chats, as described under the special cases in [Before you begin](#before-you-begin). Migrated plugins aren't scanned. Migrated skills and plugins arrive on or off as before, with their hooks and tool permissions.

The command sandbox in Code sessions stays on only where the policy or profile itself sets [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders). The same list decides which folders tasks keep, as described under [Check the `allowedWorkspaceFolders` list](#check-the-allowedworkspacefolders-list).

## Migrate your fleet

Update the policy or profile that carries your Claude settings: an `HKEY_LOCAL_MACHINE` policy on Windows (not `HKEY_CURRENT_USER`), a [configuration profile](https://claude.com/docs/third-party/claude-desktop/mdm.md) on macOS, or the root-owned [`/etc/claude-desktop/managed-settings.json`](https://claude.com/docs/third-party/claude-desktop/configuration-format#the-linux-configuration-file) on Linux.

**1. Remove or keep the cloud provider keys**

Choose one option for the keys that connect Claude to your cloud provider, such as keys that start with `inference` or `bootstrap`:

* **To move everyone to Claude Enterprise**, remove those keys. Also remove [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser), [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/mdm#restrict-a-device-to-one-deployment-mode), and [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid). If your settings come from a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), copy the keys you want to keep into the policy or profile itself.
* **To let each user switch between your cloud provider and Claude Enterprise**, keep those keys and `deploymentOrganizationUuid`. They must be in the same `HKEY_LOCAL_MACHINE` policy or configuration profile as `importThirdPartyHistoryIntoOrgUUID`, because on Windows Claude [reads one policy location](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration).

  Make sure [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser) isn't set in the policy or profile, or by your bootstrap server, and that [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/mdm#restrict-a-device-to-one-deployment-mode) is unset or `any`. Claude's welcome screen then offers **Or sign in with Claude.ai**.

  Your cloud provider settings still apply while a user works with your cloud provider. With your cloud provider and with Claude Enterprise, Claude uses some of the same folders on the computer, as described under [Data shared with standard Claude Desktop](https://claude.com/docs/third-party/claude-desktop/data-storage.md#data-shared-with-standard-claude-desktop).

For either option:

* Remove `requireCoworkFullVmSandbox`, unless your organization needs tasks to run only in the VM sandbox, as described under the special cases in [Before you begin](#before-you-begin).
* Before you keep `allowedWorkspaceFolders` or copy it from a bootstrap server, [check the list](#check-the-allowedworkspacefolders-list).
* Leave other keys in place. In Claude Enterprise, the desktop extensions feature is on unless [`isDesktopExtensionEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionenabled) is set to `false`.

**2. Set your organization ID**

For either option, copy the **Organization ID** from [**Organization settings > Organization and access**](https://claude.ai/admin-settings/organization). Set `importThirdPartyHistoryIntoOrgUUID` to this ID without braces, and in the registry or a profile without quotation marks. To keep Claude on these computers from using another organization or a personal account, where nothing migrates, you can also set `forceLoginOrgUUID` to the same ID. The app then blocks Claude accounts that aren't in that organization.

If you keep the cloud provider keys and users click **Sign in with Claude Console**, also add to `forceLoginOrgUUID` the ID of each Claude Console organization that you allow, as described under [Limit Claude Console sign-in to your organizations](https://claude.com/docs/third-party/claude-desktop/claude-api.md#limit-claude-console-sign-in-to-your-organizations).

> [tab] Windows
>
> Run these commands in an elevated PowerShell window:
>
> ```powershell theme={null}
> reg add "HKLM\SOFTWARE\Policies\Claude" /v importThirdPartyHistoryIntoOrgUUID /t REG_SZ /d "YOUR-ORGANIZATION-UUID" /f
> # Optional: keeps these computers on this organization
> reg add "HKLM\SOFTWARE\Policies\Claude" /v forceLoginOrgUUID /t REG_SZ /d "YOUR-ORGANIZATION-UUID" /f
> ```

> [tab] macOS
>
> Add these keys to a custom settings payload for the preference domain `com.anthropic.claudefordesktop`:
>
> ```xml theme={null}
> <key>importThirdPartyHistoryIntoOrgUUID</key>
> <string>YOUR-ORGANIZATION-UUID</string>
> <!-- Optional: keeps these computers on this organization -->
> <key>forceLoginOrgUUID</key>
> <string>YOUR-ORGANIZATION-UUID</string>
> ```

> [tab] Linux
>
> Add these keys at the top level of the existing object in `/etc/claude-desktop/managed-settings.json`, next to your other keys, with the ID in quotation marks as a JSON string. `forceLoginOrgUUID` is optional:
>
> ```json theme={null}
> {
>   "importThirdPartyHistoryIntoOrgUUID": "YOUR-ORGANIZATION-UUID",
>   "forceLoginOrgUUID": "YOUR-ORGANIZATION-UUID"
> }
> ```

**3. Check Claude Code's managed settings**

Claude Code has its own [managed settings](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy), separate from Claude Desktop's configuration. On Windows, for example, they can be in the `Settings` value under `HKLM\SOFTWARE\Policies\ClaudeCode`, or in `managed-settings.json` and the `managed-settings.d` folder in `C:\Program Files\ClaudeCode\`.

If you use a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), Code in Claude Enterprise can go on using it. This happens if Claude Code's managed settings set `forceLoginMethod` to `"gateway"` or set `forceLoginGatewayUrl`. It also happens if the computer has no Claude Code managed settings and the user signed in to the Claude apps gateway in Claude Code.

* **To move everyone to Claude Enterprise**, remove both keys from every place that sets them, and leave the other keys in place. If Claude Code then has no managed settings on the computer, add one: set `parentSettingsBehavior` to `"merge"`.
* **To let each user switch**, keep both keys if your gateway policy puts its Claude Code settings under the [`code`](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab) key, because Code sessions with your cloud provider need them in that case. Code sessions in Claude Enterprise then also use the Claude apps gateway. If your gateway policy doesn't use the `code` key, remove both keys as for moving everyone.

After you remove both keys, Claude Code in a terminal also stops using the Claude apps gateway and asks users to sign in again. This includes users who keep working with your cloud provider.

If Claude Code's managed settings set [`allowedProviders`](https://code.claude.com/docs/en/settings-reference#allowedproviders), make sure the list includes `"anthropic"`. Tasks need this value to start in Claude Enterprise, and so do Code sessions and Claude Code in a terminal that don't use the Claude apps gateway.

After you remove both keys or add `"anthropic"` to the list, Claude Code in a terminal also accepts sign-ins from Anthropic accounts outside your organization. To limit these sign-ins, see [Restrict login to your organization](https://code.claude.com/docs/en/authentication#restrict-login-to-your-organization).

**4. Roll out in stages**

Deploy to a few computers on each operating system, then to the rest. If the policy or profile sets `allowedWorkspaceFolders`, first open a migrated project and a session in it on those few computers, and check that their files are there. Send users the [steps for each user](#steps-for-each-user).

Afterward, keep `importThirdPartyHistoryIntoOrgUUID` deployed and keep the Claude (third-party) data. **Settings > Privacy > Import** needs both. Work done in Claude Enterprise stays there and doesn't appear in Claude (third-party).

### Roll back the migration

To roll everyone back, restore your earlier configuration, Claude Code's managed settings included. If users could switch, also set [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/mdm#restrict-a-device-to-one-deployment-mode) to `3p` and `disableDeploymentModeChooser` to `true` in the policy or profile. Claude then opens with your cloud provider for everyone.

### Nothing migrated

Claude shows no error on screen when nothing migrates. The app's `main.log` usually gives the reason. Check for each of these causes:

* `importThirdPartyHistoryIntoOrgUUID` didn't arrive as a device policy.
* Claude opened with your cloud provider instead of asking the user to sign in to Claude Enterprise. If you removed the cloud provider keys, one of them is still set. If you kept them, the user didn't click **Or sign in with Claude.ai** yet.
* The user signed in to another organization.
* Tasks run only in the VM sandbox in Claude Enterprise, so the migration waits. Claude doesn't show **Import** in **Settings > Privacy**, and writes `Cowork is not in host-loop mode` to `main.log` each time it opens. If [`requireCoworkFullVmSandbox`](https://claude.com/docs/third-party/claude-desktop/configuration#requirecoworkfullvmsandbox) is in the policy or profile, remove it as described under the special cases in [Before you begin](#before-you-begin), then have the user quit Claude fully and open it again. If the key isn't there, ask your Anthropic account team.
* If you kept the cloud provider keys and the welcome screen doesn't show **Or sign in with Claude.ai**, `disableDeploymentModeChooser` is still set or `deploymentMode` is `3p`. Remove both keys from the policy or profile, and `disableDeploymentModeChooser` from what your bootstrap server returns.
* On Linux, Claude rejected `/etc/claude-desktop/managed-settings.json`, for example because of its ownership, its permissions, or invalid JSON, and read none of its keys. Search `main.log` in `~/.config/Claude/logs/` for `managed-settings.json`.

### Check whether a computer has finished migrating

Claude Desktop 4.16336.0 and later write a status file, `history-import-status.json`, for each user and update it during the migration. The file's `schemaVersion` is `1`. Read it with a device-management script from the user's Claude data folder. This is the `Claude` folder that Claude Enterprise uses, not the `Claude-3p` folder:

* macOS: `~/Library/Application Support/Claude/`
* Windows: `%APPDATA%\Claude\`
* Windows, with the MSIX installer from Anthropic: `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Roaming\Claude\`, or `%LOCALAPPDATA%\Claude-Data\claude_pzs8sxrjxfjjc\` on computers where Claude moved its data out of the package
* Linux: `~/.config/Claude/`

A script that runs as SYSTEM or root must read each user's own folder.

Claude adds an entry under `imports` when a Claude account signs in to your organization in that Windows, macOS, or Linux user account. Each entry gives its `account` and `organization` IDs in lowercase. Check the entries whose `organization` is your organization ID. If there is no such entry, the user hasn't signed in to your organization yet, Anthropic has paused the migration, or one of the causes under [Nothing migrated](#nothing-migrated) applies. Each entry has:

* `state`:
  * `complete`: every migration step that applies on this computer has run. `completedAt` is the time Claude first found the entry complete.
  * `in_progress`: `pending` lists the steps that haven't run yet.
  * `nothing_to_copy`: Claude has nothing to migrate, and doesn't run the steps left in `pending`. `reason` says why.
  * `unknown`: Claude can't read its own record of the migration, and stops the migration for this user. Ask your Anthropic account team.
* `reason`, with `nothing_to_copy` or `unknown`:
  * `no_third_party_profile`: this user account has no Claude (third-party) chats or sessions folder.
  * `third_party_profile_removed`: that folder was removed after the migration began.
  * `third_party_profile_not_recognized`: Claude can't confirm that the folder belongs to Claude (third-party).
  * `no_third_party_sessions`: the folder holds no chats or sessions that Claude offers to migrate.
  * `import_record_unreadable`: the reason for `unknown`.
* `gaps`: the steps that found something and couldn't migrate all of it, such as a plugin that Claude couldn't install or local MCP servers left for **Settings > Privacy > Import**. A `complete` entry can still list gaps. If a user later uses **Settings > Privacy > Import** to add items that a step left behind, Claude doesn't remove the step from `gaps`. `gaps` never lists chats that a user starts with your cloud provider after the migration. It also never lists Code sessions that Claude doesn't offer to migrate, such as sessions in untrusted folders, or sessions on an SSH host whose matching folder on this computer isn't trusted. `null` means that an earlier release started the migration for this entry and didn't record gaps.
  * `memory`: some memory stays only in the Claude (third-party) data.
* `pending` and `gaps` use Claude's step names, such as `sessions`, `projects`, `scheduledTasks`, `memory`, `skills`, `plugins`, and `extensions`.

An entry has finished when its `state` is `complete` or `nothing_to_copy`. A computer has finished when it has at least one entry for your organization and every such entry has finished. After that, keep `importThirdPartyHistoryIntoOrgUUID` deployed and keep the Claude (third-party) data, even when `gaps` is empty. **Settings > Privacy > Import** needs both.

A finished entry can change later. A Claude Desktop update, or a new step that Anthropic turns on, can change a `complete` entry back to `in_progress`. An entry with `no_third_party_profile` or `no_third_party_sessions` changes if the user later creates chats or sessions with your cloud provider.

An entry can stay `in_progress`:

* Until the user opens Claude again
* While tasks run only in the VM sandbox, as described under [Nothing migrated](#nothing-migrated)
* While the [skills settings](#before-you-begin) are off
* While Anthropic has paused a step

Where **Skill and plugin security scanning** is locked off for a reason other than HIPAA, such as zero data retention or customer-managed encryption keys, an entry stays `in_progress` with only `skills` in `pending`. The entry stays like this even when the user's Claude (third-party) folder has no chats or sessions. Count this entry as finished.

In a HIPAA-ready organization, Claude Desktop 18.19841.0 and later doesn't leave the `skills`, `plugins`, and `marketplaces` steps in `pending`. Before Claude Desktop 18.19841.0, a HIPAA-ready organization's entry stays `in_progress` with `skills` in `pending`, and `pending` can also list `plugins` and `marketplaces`. When `pending` lists no other steps, count the entry as finished.

If you delete the file, Claude writes it again the next time Claude opens signed in to your organization.

## Steps for each user

If your IT team asked you to turn on memory first, sign in to [claude.ai](https://claude.ai) in a browser with your company account, and turn on [memory](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context#h_c9b905eb3f) in your settings. Then:

1. Quit Claude fully, including from the menu bar or system tray. Then open it again.
2. If Claude opens as before instead of asking you to sign in to Claude Enterprise, choose **Log out** from the account menu. Then, on the welcome screen, click **Or sign in with Claude.ai**. Claude restarts.
3. Sign in to your company's Claude Enterprise organization on this computer, in the same Windows, macOS, or Linux user account as before. If macOS asks for access to Documents, allow it, so that scheduled tasks can migrate.

Your chats (now tasks), sessions, projects, and scheduled tasks appear. Your Claude (third-party) work doesn't change. Then:

* If a scheduled task asks to use a tool, choose **Allow for all scheduled runs**.
* If a session or project is missing its folder, your files are still where they were. Attach the folder again. If Claude refuses it, ask your IT team which folders are allowed, and move the files there.
* On Windows, a migrated project can list a folder inside the Claude app's own data folder. Claude leaves such a folder out of every session in the project and doesn't show a message. To check a project, open it and hold the pointer over each folder name under **Context**. If the path of a folder contains `cowork-user-files\Projects`, add the folder that you want to use under **Context**. Then move any files from the incorrect folder into the new folder, and remove the incorrect folder from the project.
* Turn on [memory](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context#h_c9b905eb3f) in your settings, if it isn't on yet. You can add **Notes from Cowork** to your memory only while memory is on.
* In **Settings > Privacy > Import**, click **Add instructions** for each set of instructions listed, **Add to memory** until **Notes from Cowork** disappears, and **Import…** if a skill is missing from **Plugins** or **Customize > Skills**, whichever your sidebar shows. Claude may leave out notes on how it should respond, so add those to your [instructions](https://support.claude.com/en/articles/10185728-understanding-claude-s-personalization-features).
* Set up remote connectors and any missing plugin marketplaces again, install the plugins you want in [**Plugins**](https://claude.ai/customize/plugins) or **Customize > Plugins**, whichever your sidebar shows, and add any keys or sign-ins your plugins and extensions need.

If your IT team kept your cloud provider available, you can switch between it and Claude Enterprise:

* **To go back to your cloud provider**, choose **Log out** from the account menu, then quit Claude and open it again. Claude opens with your cloud provider whenever you start it while logged out of Claude Enterprise. Sign in to your cloud provider again if Claude asks. Your Claude Enterprise work is kept for when you return.
* **To return to Claude Enterprise**, choose **Log out** from the account menu. Then click **Or sign in with Claude.ai** on the welcome screen. Claude restarts. Sign in, and your work is where you left it. Projects and scheduled tasks that you created with your cloud provider also appear. In **Settings > Privacy > Import**, click **Import…** to add chats and sessions that you started with your cloud provider, and click **Add to memory** until **Notes from Cowork** disappears.

> [!WARNING]
>
> Don't click **Remove** on the home page banner or in **Settings > Privacy > Import**. It deletes your migrated chats, sessions, and projects, including any work you added after the migration.
