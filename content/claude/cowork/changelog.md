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

# Changelog

> Release notes for Claude Desktop

**v20.12914.0**

2026-12-31

Bundled Claude Code version: 2.1.358.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Fixed some crashes on Windows when the computer is short of memory.
* Fixed some websites crashing each time they loaded in the built-in browser.
* Improved Claude Desktop on some Windows 10 computers with repeated blue screens: after 2 with stop code PAGE FAULT IN NONPAGED AREA within an hour, Claude starts in another way for 90 days, which may avoid a known cause. The Code tab's terminal and `!` commands don't work then.
* Fixed many regressions where one column repeats others, such as an intercept beside a column for each region, coming out wildly wrong without an error when Claude used numpy in tasks on your computer, most often on a Mac. Some still can, so check such results, also earlier ones, in another way.
* Fixed most cases of messages in a task on your computer getting lost when you pressed Stop before Claude had read them, or when the app crashed soon after you sent them.
* Fixed most cases of tasks on Windows losing a file that was only in the cloud, such as in OneDrive, or that was on a network drive when the connection dropped during a save.
* Fixed most cases of Claude removing Git's record of a worktree that another app, such as Claude Code, had made for a repository in a connected folder. Unfinished files there could be lost.
* Fixed Claude refusing a folder that you pick on a network drive when the drive drops for a moment.
* Fixed dictation hearing nothing when a MacBook's lid is closed and another microphone, such as a display's, is connected.

**Code**

* Fixed saving a folder's instructions also replacing your personal instructions for all projects if you had typed there by mistake. Claude Desktop now asks before a save removes most of them.
* Fixed most cases of files that you attached in cloud and SSH sessions getting lost when the app reloads or crashes before you send your message.
* Fixed most cases of Stop discarding an edit that you were making to a message you had just sent, and of edits being refused with "New messages came in" right after Stop.
* Fixed most cases of a message in a cloud session getting lost if you quit the app while its attached file was still uploading and you had typed or sent something else meanwhile. Its text is now back in the message box.
* Fixed sessions in a folder that isn't a Git repository still showing a pull request's branch after it was merged or closed.

**3P**

* Added `mcpFileMentionsEnabled`, off by default: if `true`, users can type @ in a chat or task on their computer to reference a file from Google Drive or Box, where `managedMcpServers` has them. What they type after @ goes to that service before they send the message.
* Added `builtinBrowserDataImportEnabled`, off by default: with `builtinBrowserEnabled` on, users can import another browser's cookies and, from Chrome-based ones, saved site data. Claude can use those sites signed in as them. Windows: only Firefox. Not available with the Enterprise Admin Console.
* Added `startDirectory` to `sshConfigs` entries: the folder on the SSH host where new Code sessions start. It begins with `/` or `~/`.
* Added Code sessions over SSH to Linux and macOS hosts for users who sign in with AWS IAM Identity Center or Google. They sign in on the host too, except with Claude Models on Google Cloud (Anthropic managed) and default scopes: Claude Desktop then sends its sign-in token to the hosts you allow.
* Added "Always ask" for the tools of your organization's connectors, where Auto mode is available: Claude then asks before every use, also in Auto mode.
* Added plugins from marketplaces that users add in the Claude tab to Code sessions on the same computer, also ones added before this update. Their hooks and programs then run there too. Some plugins stay in the Claude tab alone. To keep all out, limit marketplaces in Claude Code's managed settings.
* Added "Sync automatically" for plugin marketplaces that users add in the Claude tab, on by default for new ones. Plugins they haven't changed update about daily, with any new hooks and programs. `disableNonessentialTelemetry` keeps it off. So does `disableAutoUpdates`, which also stops app updates.
* Added forms from local MCP servers in `managedMcpServers`: if a server asks a question during a call, users can now answer it, though the first such call can fail. Each session that uses it then runs its own copy. If yours can run only once at a time, block the tools that ask in `toolPolicy`.
* Added a way to add files from a GitHub repository to a project on the user's computer, where your organization provides the built-in GitHub connector and `projectCoordinatorEnabled` is off. Sync now gets the newest version.
* Added reminders in tasks on the user's computer, where scheduled tasks are allowed: ask Claude to remind you or to check back later, and it goes on in the same task at that time. It does so later if it's still working or waiting for an answer there, or if Claude Desktop is closed.
* Added files and ready-made prompts from your organization's connectors to the + menu in the message box of chats and tasks on the user's computer, for connectors that offer them.
* Added an automatic safety check of what Claude saves to memory in the Claude tab. What fails it isn't saved. Each save is checked up to twice, which uses tokens of one of your most capable models. Where `skillScanningEnabled` is `true`, a memory that couldn't be checked isn't saved either.
* Added `claude.project.id` to the OpenTelemetry data of chats, tasks, and Code sessions in projects on the user's computer, to show each project's cost. Some also have `claude.project.name`: in `managedProjects`, chats and tasks always do.
* Added `custom3p_token_limit_reached`, a record that goes to your OpenTelemetry collector when a user reaches `inferenceMaxTokensPerWindow`, so that your system can alert you.
* Added Claude models by name to the model list in Setup, and in the Enterprise Admin Console for Amazon Bedrock outside the US. Those marked (global) let AWS process requests in any region. Names don't show for Bedrock Mantle, AWS GovCloud, or Vertex AI in a single region.
* Changed the built-in browser where `builtinBrowserDefaultDomainPolicy` is `block`: Claude can open sites in `builtinBrowserAllowedDomains` even if `allowedEgressHosts` leaves them out. Check that list before you update. To keep a site closed, remove it or add it to `builtinBrowserBlockedDomains`.
* Changed `inferenceModels`: if you put another model first, it now replaces most users' earlier picks, also for scheduled tasks on Default model. They can pick again. A newer model of the same family replaces only that family's picks. Projects and Code folders keep a model picked for them.
* Changed `inferenceModels`: a changed list now reaches a running Claude Desktop without a restart, unless a setting that needs one changes too. Running work keeps its model until it ends, even if that model was taken off the list.
* Changed the restart after `relaunchEnforcementHours` (24 if unset): it now waits up to 6 hours for uploads, imports, and Terminal commands, and up to 6 more while a Mac's keychain is locked, not counting sleep. Changed settings can apply that much later. With `0`, it won't wait for these.
* Changed the built-in Microsoft 365 connector: in Code, most tools that write, such as those that share or delete files, don't ask in Bypass permissions, or in Auto if Claude's safety check passes. Sending mail, Teams posts, and calendar changes still ask. To keep asking, use `ask` in `toolPolicy`.
* Changed a Microsoft 365 server you host: in chats and tasks, Claude reads mail, calendars, Teams chats, and files without asking if its `managedMcpServers` entry is named Microsoft 365 or `m365`, also with `-`, `_`, or other capitals. To have Claude ask, set those tools to `ask` in `toolPolicy`.
* Changed Slack drafts in chats and tasks on the user's computer: outside Auto mode, Claude now saves a draft in the user's own Slack without asking. Sending still asks. To have Claude ask, set `slack_send_message_draft` to `ask` in `toolPolicy`.
* Changed what happens when a user reaches `inferenceMaxTokensPerWindow`: Claude now finishes the message it's writing and the steps in it, then stops, so usage can go somewhat over the limit. Claude still stops at once over SSH, in WSL, with a message waiting, or with work running in the background.
* Changed where users pick the permission mode of a task: it's now in the message box's + menu, under Permission mode, no longer in a row under the box. An icon beside + shows any mode but Auto. This holds where your organization allows Auto or Skip all approvals.
* Changed projects on the user's computer: the model picked in the message box on a project's page is now remembered for new work there, and other chats keep theirs. Effort and Thinking are now kept for each model.
* Changed archived projects where `projectCoordinatorEnabled` is on: archiving now stops running work. Users can still read the project's chats and tasks, also in projects archived earlier, but have to unarchive the project to go on with them.
* Changed sign-in where a Mac's keychain or Windows' secure storage can't be opened: it now works until the user quits Claude. Until then, some features don't work, work over SSH can end, and the built-in browser lacks its saved sign-ins. On a Mac, try Restart Claude first: the keychain may then open.
* Fixed the start page showing "Configuration may need attention" to users for problems in device policy that only IT can fix, such as HKCU settings ignored because HKLM holds any value. Those settings still aren't applied: the log and the diagnostic report name them.
* Fixed task titles and Claude in Chrome failing behind gateways that stream every reply unless the request says not to.
* Improved plugins from your organization's Git marketplaces: they now install on computers without Git, unless the marketplace's `credentialKind` is `userGit`. On those computers, files kept in Git LFS arrive only as placeholders.

**v20.10192.1**

2026-12-29

Bundled Claude Code version: 2.1.358.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* This is an update to 20.10192.0. The notes of 20.10192.0 apply to it too.

**v20.10192.0**

2026-12-29

Bundled Claude Code version: 2.1.358.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Fixed unsent drafts and some settings being lost at every launch on some Windows PCs where Claude is installed on a second drive.
* Fixed many commands failing in tasks when Claude's workspace ran out of memory.
* Improved pasting from Word, Excel, PowerPoint, and web pages: symbols such as μ now stay right in many more cases. Some pastes can still change them, for example 25 μg into 25 mg, so check units and doses.
* Fixed most cases in which editing or retrying a message in a task dropped another message that you had sent just before or after it.
* Fixed most cases of messages that waited for Claude being lost when you archived a task on your computer and brought it back. They now show as "Failed to send", with Retry.
* Improved Try again after an error or a crash in a task on your computer: Claude is now told not to repeat what it had already finished, such as a message that it had posted.
* Fixed tasks on your computer losing a folder for good when its disk wasn't connected as Claude Desktop started. If a task has already lost one, add the folder again.
* Fixed scheduled tasks losing a new time that you saved just as they ran, and instructions that Claude changed while you were editing only the name, time, or model.
* Improved pages that crash in the built-in browser: more tabs now say so instead of staying white, and Reload then brings back what you had typed in many forms.
* Improved commands that run out of time in a task: Claude now sees what they had printed until then.

**Code**

* Fixed the app sometimes closing on Windows when Claude stopped a shell command.
* Fixed programs with a window that Claude had opened on Windows, such as Notepad with unsaved text, closing without asking when Windows restarts, shuts down, or signs out.
* Fixed some forms being sent twice when Claude went on in the built-in browser while the next page was loading.
* Fixed Claude not trying again by itself after a lost connection if you had sent a message while it was working.

**3P**

* Added `builtinBrowserSignInCodesEnabled`, off by default and not in the Enterprise Admin Console. If `true`, Claude can find a one-time sign-in code in connected apps, such as email, and offer it in the built-in browser. The user approves each one. The code stays in the chat and its logs.
* Added `deniedModels`, which turns off single Claude models or a whole family, such as `opus`, in Claude Desktop, even if your model list has them. All others stay available. It doesn't cover the Microsoft 365 add-in or Claude Code in a terminal.
* Added `incognitoChatsEnabled`, off by default. If `true`, users can start chats that stay out of their history, memory, search, and your telemetry. On the user's computer, Claude deletes them when it quits or, after a crash, when it next starts. Your model provider still gets what they send.
* Added `locationMetadataEnabled`: if it's `false`, Claude isn't told a user's time zone. Otherwise, each user can turn this off in Settings > Privacy. In sessions on the user's computer, Claude can still read the computer's clock.
* Added `rateChatsEnabled`: set it to `false` to remove the Good response and Bad response buttons under Claude's replies. Your telemetry collector still gets the app's other events.
* Added `managedProjects`: ready-made projects with instructions for Claude. Each user gets a copy, and your later changes reach only the copies that users haven't changed.
* Added Interactive content (`mcpAppWidgetsEnabled`), off by default. With it, Claude can answer with a chart, quiz, or other card, and with pictures if web search uses Brave (allow `imgs.search.brave.com`). OpenTelemetry leaves the cards out. Connectors' widgets show either way.
* Added fast mode to the Code tab: faster output at the same model quality, for a higher price. To offer it, set `supportsFastMode` on models in `inferenceModels` for which your provider has it: on the Claude API, a gateway, or, for some models and regions, Vertex AI.
* Added two ways to sign users in to remote `managedMcpServers` connectors without a Connect press: `oauth.autoConnect` by their Windows sign-in, and `oauth.enterpriseManaged` by your identity provider, such as Okta. If the entry lacks a setting that these need, the connector isn't loaded.
* Added tasks, without a shell, where Claude Desktop was installed with the older Windows installer (.exe). New conversations there are now tasks, so `taskSessionRetentionDays` deletes them, not `chatSessionRetentionDays`.
* Added live artifacts, web pages that Claude saves, to Code sessions on the user's computer, also where you turned tasks off. Claude can find, change, and make them there. To turn them off, set `liveArtifactsEnabled` to `false`.
* Added auto-continue at your token limit: a Code session that the limit stopped goes on by itself when the limit resets, if that is within 24 hours. To keep this off unless a user turns it on, set `autoContinueAtUsageLimit` to `false` in Claude Code's managed settings.
* Added an offer from Claude to turn steps that you often repeat into a skill, unless `skillCreationEnabled` is `false`. When Claude suggests a plugin, its reply now waits up to ten minutes for Add or Not now, and then can use the skills of a plugin that you add.
* Changed "Trust bootstrap-delivered settings" in Setup to a menu: Not set, Trust, or Ask each user. If you want users to be asked, pick Ask each user and export the profile again.
* Changed `allowedWorkspaceFolders` and `allowedPluginMcpServers` in Setup and the admin console: when you remove the last entry, the list now allows none. To allow all, pick Not set.
* Changed Skip all approvals where the Enterprise Admin Console manages Claude Desktop: in tasks, it now also covers Claude in Chrome. Where `autoModeEnabled` is `true` and the model supports Auto mode, Claude no longer asks about most websites.
* Changed the built-in browser in Code sessions on your computer: it now keeps you signed in to websites after you quit Claude, and shares those sign-ins with your tasks. To stop this, set Keep cookies to Until quit, still the default in HIPAA-ready organizations.
* Changed "Always allow" in Code sessions over SSH: for tools of your `managedMcpServers`, it can now last for later sessions on that host. To prevent this, set `mcpPersistentAlwaysAllowEnabled` to `false`.
* Changed web search results and sources to show each site's icon, which the app gets from Google by the site's main domain. `disableNonessentialServices` turns the icons off, along with connectors' widgets and other services.
* Changed security scans (`skillScanningEnabled`) to cover plugins that people upload. Skills with compiled Python or Node libraries can now be saved, with a caution. Most Office files and databases no longer bring a caution.
* Changed `Remove-ClaudeUserData.ps1`, the script for returned Windows devices: it now also deletes third-party data where an earlier .exe install was removed, and data that Claude Setup had put aside. Get the new script, and run it again on devices that had such an install.
* Changed `mcpFileUploadsEnabled`: where it is `true`, Claude can now also attach files to Gmail messages and save files to Google Drive. It can save to OneDrive and SharePoint if you host the Microsoft 365 connector yourself.
* Fixed tools that a plugin packs as an MCP bundle (`.mcpb` or `.dxt`) not reaching Claude. To keep them off, set `isLocalDevMcpEnabled` to `false`, which stops other local servers too. Where tasks run on the user's computer, `isDesktopExtensionEnabled` set to `false` (not just unset) is enough.
* Fixed `otlpResourceAttributes` being ignored when one value was a number, `true`, or `false` without quotes. They count now, so check what yours hold. Also fixed an `otlpEndpoint` that ends in `/v1/logs` sending session telemetry to a wrong address.
* Fixed artifacts that are still in use being deleted with the chat that made them when your chat retention period ends. They now stay until nobody has changed or opened them for that long.
* Fixed messages that waited for Claude in a task being lost when a user reached your token limit. They now show as not sent, with Retry. Unsent messages in tasks now stay on the computer for up to 37 days, not 7, in some cases even after the task is deleted.
* Fixed sign-ins to Claude and to connectors being refused on Linux when the system keyring is missing or locked. They last until you quit Claude.
* Fixed your changes in the folders of a marketplace's plugins being lost at the next start after you removed another of its plugins. An update of the marketplace still replaces them, so keep a copy of your changes elsewhere.
* Fixed "Merge into existing" deleting an imported project's instructions: they now wait in the project for your review. Also fixed imports changing characters in instructions, such as 10⁶ into 106. Check the instructions of projects you imported earlier.
* Fixed Slides closing after long typing on a slide with a large picture, and some drawings in Design being lost after Claude edited them.
* Improved "Select all" in Recents: after a search, it now takes fewer chats that only nearly match. It can still take some, for example when you search for "§ 6" or "5 %", so check the list before you delete.
* Fixed scheduled tasks being skipped when they came due just after your computer woke up, before your organization's sign-in server could be reached.

**v20.3155.2**

2026-12-28

Bundled Claude Code version: 2.1.358.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

This is an update to 20.3155.1. The notes of 20.3155.1 apply to it too.

**v20.3155.1**

2026-12-24

Bundled Claude Code version: 2.1.358.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

These notes also cover 20.3155.0, published earlier the same day.

**General**

* Removed the separate Claude Design window. Links to Claude Design now open the Design page in Claude's main window, or in your browser.
* Fixed a crash on some Ubuntu 26.04 computers when a confirmation or notice opened.
* Fixed a message with a picture being lost from a task on your computer when you quit Claude before Claude had read it. The message now stays in the task, with Retry.
* Fixed Claude Desktop quitting when a page in the built-in browser tried to open another app, and a cause of the app freezing on busy computers while a page was open there.
* Fixed Claude's clicks in the built-in browser sometimes pressing the wrong button or option, and its screenshots timing out on Windows and Linux while it worked in several tabs with the browser closed.
* Fixed tabs in the built-in browser closing, with what you had typed in them, when you closed the tab that had opened them.
* Fixed crashes on macOS when the @ menu listed open windows, when you tapped the Touch Bar's emoji button with no text field selected, and when the app ran out of memory during a task.
* Fixed more cases of replies stopping, and of the app closing, on Windows when the computer is almost out of memory.
* Fixed several causes of the app freezing on Windows, for example just after launch, or while the disk is busy with a backup.
* Fixed some desktop extensions working in chats but timing out in tasks and Code sessions.
* Fixed some files from tasks not being saved to Downloads while a backup program or virus scanner was using them.

**Code**

* Changed what SSH hosts need: Claude Code 2.1.358. The SSH helper is the same as in 19.39161.1. If you install Claude Code on SSH hosts yourself, or serve it from your own mirror, add this version before computers update. Until you do, sessions on those hosts might not start.
* Fixed more cases of messages to SSH sessions being lost: when you sent one just as the session reconnected, or just before the server restarted.
* Fixed open SSH sessions keeping the old version of a plugin after you updated it on your computer, and not knowing a skill that you had just saved. They now usually take it up with your next message, but not while a background task runs.
* Fixed SSH sessions not reopening when you quit the app and soon start it again, and sessions behind a jump host staying disconnected after the jump host can be reached again.
* Fixed the Code tab sometimes freezing on Windows after you leave a terminal.
* Fixed two ways to lose files when you archive a Code session: "Archive session" didn't list a file that you had just edited, and after Undo, `.env` and other ignored files could disappear from the session's worktree.
* Fixed your `WorktreeRemove` hook deleting an unpushed Git repository in an ignored folder of the worktree when you archive or delete a local session. The app now keeps such a worktree, doesn't run the hook, and tells you.

**3P**

* Added `artifactsDeviceAccessEnabled`, off by default. If it's `true`, a live artifact can ask each person for the camera or microphone, and it can save what it captures or send it to Claude. On Windows, the camera works once the app has restarted.
* Added `skipApprovalsEnabled`, off by default. If it's `true`, people can pick "Skip all approvals" for tasks: Claude then uses tools, edits files, and fetches web pages without asking, which can put organizational data at risk. Tools that you blocked or set to `ask` stay that way.
* Added a question for people who open Claude for the first time on a computer: what kind of work do they do? If you set up a connector, a plugin, or a marketplace, a guided setup then runs as their first task, which uses tokens at your model provider. No setting turns this off.
* Added a reminder in the Setup window to check your own Google OAuth client. Google now refuses clients that aren't marked for AI agents, and people then can't sign in to your Google connectors. Mark yours in the Google Cloud console.
* Added Good response and Bad response under Claude's replies in the Claude tab, where `otlpEndpoint` is set. Ratings and typed comments go to your collector, whatever `otlpContentCapture` says. To remove the buttons, set `otlpDesktopLogLevel` to `off`, which also stops export of the app's events.
* Added memory to chats outside projects, also to ones begun earlier, except in Claude for Government. People can turn it off in Settings, or for a new chat in its + menu. To turn memory outside Code off for everyone, use the new Memory switch in Setup, or add `mcp__memory` to `disabledBuiltinTools`.
* Added settings for single plugins: if an `allowedPluginMarketplaces` entry sets `installationPreference` to `by_plugin`, its `plugins` can set each to `available`, `auto_install`, `required`, or `not_available`. Update all devices first: older versions, and terminal Claude Code, ignore the entry.
* Added slide decks and designs to local Code sessions, with `/design` and `/slides`, where `artifactsEnabled` is on with `artifactsDesignEnabled`, `artifactsSlidesEnabled` or both. Claude asks before it saves one. Small changes to one that it saved in the same session don't need another approval.
* Added tasks, without a shell, on most computers that can't run Claude's virtual machine. Scheduled tasks now run there. New conversations there are now tasks, so `taskSessionRetentionDays`, or its older name `coworkSessionRetentionDays`, deletes them, not `chatSessionRetentionDays`.
* Added to `allowedEgressHosts`: `{"host":"*","tools":["WebFetch"]}` lets chats and tasks open public pages, and `{"host":"$packageManagers","surfaces":["claude","code"]}` lets commands reach GitHub, npm and such. Without a plain host, `"none.invalid"` keeps the rest closed. Update all devices first.
* Added videos from YouTube, Vimeo, Loom, and Google Drive to artifacts such as slide decks. They load straight from each site. To turn them off, set `artifactsEmbeddedVideosEnabled` to `false`. They are off under HIPAA, with `disableNonessentialServices`, and by default in Claude for Government.
* Changed `disabledBuiltinTools`: one entry, `mcp__session_info__conversation_search`, now keeps Claude from searching, listing, and reading a person's other chats and tasks. A project's main chat can still read its threads. Update all devices before you remove other `mcp__session_info` entries.
* Changed how far behind SSH hosts can be, until an update in January: if you can't add Claude Code 2.1.358 yet, 2.1.345 or later still works through your own launcher, and 2.1.347 or later in the folder for `sshHostProgramsPreinstalled`. Your own mirror needs 2.1.358.
* Changed new Code sessions over SSH and in WSL: Claude Code can now start there as soon as a person types in a trusted folder. So hooks and MCP servers can run there, and the host gets your provider's credential, even if nothing is sent.
* Changed read-only tools of Microsoft 365 and some other known connectors, such as Slack and Linear: in chats and tasks, they run without asking. To have Claude ask, set the tool to `ask` in `toolPolicy`. `mcpPersistentAlwaysAllowEnabled: false` does it for all, but also ends saved approvals.
* Changed skill scanning (`skillScanningEnabled`): people can now save skills that contain Office files, most kinds of programs, and most archives other than .zip. If the scan passes such a skill, people see a caution on it.
* Changed tasks where `builtinBrowserEnabled` is `true`: when no connector can do a step, Opus, Sonnet, and Haiku 5.5 and later now do it on the app's site in the browser. To keep Claude off a site, add it to `builtinBrowserBlockedDomains`.
* Changed the built-in browser where `builtinBrowserDefaultDomainPolicy` is `block`: an allowed page can now load scripts and images from other sites and send them data. To limit that, list the hosts you allow, with your allowed sites, in `allowedEgressHosts`. Claude's commands can reach them too.
* Changed the charts and diagrams that Claude draws: they can now load libraries, maps, and fonts from cdnjs, jsDelivr, unpkg, esm.sh, and Google Fonts, if `allowedEgressHosts` is `*` or lists those sites.
* Changed the OpenTelemetry data of tasks: all tasks on a computer now share one `user.id`, instead of one for each task, so counts of users can fall.
* Improved Auto mode in the Code tab on Windows: its safety check now decides on deletes in Git Bash that don't spell out what they remove, such as `cd out && rm -rf *`. Claude used to refuse them, and still does where a deny or ask rule covers files or Bash commands.
* Fixed Claude being unable to renew your sign-in until a restart after the network dropped during a renewal.
* Fixed Claude sometimes repeating a connector's action, such as filing a ticket, when the connector was only slow to answer.
* Fixed connectors staying signed out after their sign-in server refused a renewal by mistake. Claude now tries the renewal again by itself, first after 15 minutes. Until it works, people can also sign in again.
* Fixed some connectors' interactive apps staying blank or failing to load data from their own server. In tasks, an app now shows as soon as its call is allowed, so one that waits for a person's answer can be used.
* Fixed tasks losing the answers that you had picked on Claude's question card when you then sent a file or a comment, and losing an earlier message, which Send now or Stop had cut short, when you pressed Retry or Edit on a later one.

**v20.3155.0**

2026-12-24

Bundled Claude Code version: 2.1.358.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

The notes of this release are under 20.3155.1.

**v19.56994.1**

2026-12-22

Bundled Claude Code version: 2.1.355.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

These notes also cover 19.56994.0, which some computers got first. It had Claude Code 2.1.354.

**General**

* Improved starting on Windows 10 computers that show a blue screen when Claude opens: after one, Claude starts in another way, which makes a repeat less likely. Started that way, the Code tab's terminal and `!` commands don't work.
* Fixed a message getting lost when a task couldn't start, for example after an expired sign-in, and you sent another message instead of trying again. Claude now gets both.
* Fixed a task's newest files being lost on Linux when the app crashes, or when you log out or shut down with the app open.
* Fixed commands that Claude runs in the Claude tab on macOS sometimes losing the end of their output.
* Fixed local MCP servers being restarted, and losing what they held in memory, after they printed a JSON log line.
* Fixed local MCP servers not starting on Windows when an installer or a setup guide adds them to Claude's previous data folder. If one added before this update still doesn't start, add it in Settings > Developer. This fix doesn't apply to third-party deployments.
* Fixed new network connections in the Claude tab's tasks sometimes hanging for up to a minute, and slow downloads there on Windows.
* Fixed shortcuts such as ⌘V, ⌘A and ⌘Z doing nothing on the first press right after typing with macOS's Korean or Vietnamese keyboard.
* Fixed sign-in and other Claude links doing nothing on Windows when other software adds a command-line option to the app.
* Fixed tasks failing to start on Windows when the server of a mapped network drive doesn't respond, for example while a VPN is off. Claude's workspace now starts without that drive.
* Fixed zip archives that the Claude tab's tasks make on macOS containing empty copies of files that iCloud Drive, Google Drive or OneDrive had not downloaded. Claude now gets an error for those files, and the archive leaves them out. To include them, download them first.

**Code**

* Changed how Claude starts long jobs in local Code sessions on Windows, so that automatic updates wait for them instead of ending them.
* Changed what SSH hosts need: Claude Code 2.1.355. The SSH helper is the same as in 19.39161.1. If you install Claude Code on SSH hosts yourself, or serve it from your own mirror, add this version before computers update. Until you do, sessions on those hosts might not start.
* Changed SSH sessions to load the same plugin skills as sessions on your computer. If a plugin's marketplace entry lists only some of its repository's skills, the others may no longer load on SSH hosts. To get one back, install a plugin that lists it.
* Fixed charts and buttons not working in HTML pages opened from outside the session's folder, such as Downloads. They now run the scripts inside the page in the built-in browser, without web access. If a page needs the web, press "Load web content".
* Fixed messages to SSH sessions sometimes being lost when the connection dropped, or when you quit the app or pressed Stop before Claude had read them.
* Fixed SSH sessions sometimes staying disconnected after an overnight update, after the network came back on Windows, or while macOS or Windows wrongly reported the computer as offline.

**3P**

* Added `strictPluginOnlyCustomization`: `["mcp"]` keeps out MCP servers from users' and repositories' Claude Code files. A server in `managedMcpServers` does the same, but only until January 6, 2027, at the earliest. To keep them out after that, update all devices to 19.56994.1, then set this key.
* Added crash recovery for local Code sessions: if the app crashes while Claude is working, Claude continues when you reopen the session. It may repeat the step that the crash cut off, and it uses your model provider without asking first.
* Added each person's own limits at your model gateway to Settings > Usage, and a notice near one, where people sign in through your identity provider or a credential helper. Your gateway has to answer `GET /api/oauth/usage`.
* Added search of your earlier chats: Claude reads one when you refer to it. "Search and reference chats" in Settings turns it off. Admins can add `mcp__session_info__list_sessions` and `mcp__session_info__read_transcript` to `disabledBuiltinTools`, which turns off projects' main chats too.
* Changed Amazon Bedrock and Vertex AI with a base URL at Amazon's or Google's own host, such as a VPC endpoint: Claude Code's tool search and other experimental betas are now on, as without a base URL. On Bedrock, this also shortens long pauses. To turn them off, set `toolSearchEnabled` to `false`.
* Changed file transfers with managed MCP servers, if you turned them on: Claude asks once per server before the first file it sends, and before the first it saves. Until a user approves, a scheduled task moves no files. Claude can now send files of up to 499 MB and save files of up to 500 MB.
* Changed HTML files in the Code tab's Files pane: they now open as a preview, which runs their scripts. Users can turn this off in the pane's menu. Admins: `disableRemotePreviewScripts` keeps the scripts off for SSH and WSL files, and `disableNonessentialServices` turns off previews of local files.
* Changed live artifacts: a page no longer asks before it first uses Claude. Its requests count toward your organization's usage, and the app still limits how many it sends. To stop artifacts from using Claude, set `artifactsClaudeEnabled` to `false`.
* Changed local Code sessions to apply the hooks and restrictions saved in your Admin Console's Claude Code settings, unless a computer's own Claude Code managed settings keep them out. If the console sets `allowManagedHooksOnly`, hooks of plugins from Claude Desktop stop: add them to the console.
* Changed slide decks and designs: in Manual mode, a task asks before it makes one and before it first saves it, and no longer at each later save. Scheduled tasks can now make and save them without asking.
* Changed tasks: Claude Code can now start while a person types, as in the Code tab. So plugin hooks, an AWS profile's `credential_process`, and the `otlpHeadersHelper` script can run even if nothing is sent.
* Changed the pictures of pages that Claude takes in the built-in browser, where `builtinBrowserEnabled` is on: they are larger, so Claude reads small text better. Pictures of wide pages use more tokens, which your model provider bills.
* Changed the Setup window's macOS and Windows exports, and the policy templates: a setting with a newer name, such as `allowedEgressHosts` for `coworkEgressAllowedHosts`, now appears under both. Keep both values the same: versions before 19.28495.0 read only the old name.
* Changed where Auto mode starts, if `autoModeEnabled` is `true`: new scheduled tasks, and projects with a main chat, now start in Auto mode. There, its safety check decides on most actions in place of a person. Projects and tasks keep a mode that a person picked.
* Improved the Code tab: Claude briefly answers a message that you send while it works, which adds one model call for each. A session can also open in a window of its own, with its own sidebar and split view.
* (breaking) Removed `chatAdvancedFileAnalysisEnabled`, which `desktopHome` replaced. Versions from 4.16336.0 on have ignored it since December 17, 2026.
* Fixed a warning that your organization's policy may not be fully applied, which stayed even when a Claude Code policy helper returned every limit. It now names the limits that are missing.
* Fixed Claude and artifacts failing to open email attachments through Google's Gmail connector. If your firewall allows only listed hosts, add `gmail.googleapis.com`. If the connector's `toolPolicy` allows only listed tools, add `download_gmail_attachment`.
* Fixed every call to a remote MCP server in `managedMcpServers` failing after the server restarted, and one server that never finishes an answer keeping the others from Claude. Servers on version 0.17.0 or older of the Java MCP SDK now connect too.
* Fixed many Code sessions and tasks failing to start after a Mac had been asleep, where people sign in through your organization's gateway or identity provider. Claude now renews that sign-in sooner, and waits up to 30 seconds for it.
* Fixed models not loading, and messages failing, when a gateway takes 10 to 30 seconds to list its models.
* Fixed the Setup window's firewall allowlist missing `release-assets.githubusercontent.com`. Python-based desktop extensions and local MCP servers download their Python runtime from there. If your firewall allows only listed hosts, add it.

**v19.56994.0**

2026-12-22

Bundled Claude Code version: 2.1.354.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

The notes of this release are under 19.56994.1.

**v19.39161.8**

2026-12-28

Bundled Claude Code version: 2.1.354.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

This is an update to 19.39161.7. The notes of 19.39161.7 apply to it too.

**v19.39161.7**

2026-12-21

Bundled Claude Code version: 2.1.354.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Added support for Claude Opus 5.6 and Claude Sonnet 5.6. On third-party deployments, Claude Sonnet 5.6 works best with this version, so update before people choose it.

**Code**

* Changed what SSH hosts need: Claude Code 2.1.354. The SSH helper is the same as in 19.39161.1. If you install Claude Code on SSH hosts yourself, or serve it from your own mirror, add this version before computers update. Until you do, sessions on those hosts might not start.

**3P**

* Changed `opus` to mean Opus 5.6 and `sonnet` Sonnet 5.6 with all providers and most gateways. They keep older models with Amazon Bedrock in Europe, Japan and Australia where AWS has the new ones only as `global.`, and with Bedrock Mantle while it lacks them. To choose, set `anthropicFamilyTier` on an `inferenceModels` entry. A list of only older versions is unaffected.
* Changed new Amazon Bedrock sessions in the US to start on Opus 5.6 where people sign in with AWS and `inferenceModels` is unset. To choose the models yourself, list them in `inferenceModels`.
* Changed new sessions with no saved model where `inferenceModels` is unset and the provider gives no model list, as with Vertex AI, Bedrock Mantle, Foundry and some sign-in methods: they start on what `opus` now means, or `sonnet` with Foundry. To keep an older model, list it in `inferenceModels`.
* Changed new Amazon Bedrock sessions with no saved model, where `inferenceModels` is unset and the app gets AWS's model list: they start on a current model with a geographic profile, such as `eu.`, before one with only `global.`. To start on a `global.` model, list it first in `inferenceModels`.
* Fixed long replies on Foundry, Vertex AI and Claude Models on Google Cloud (Anthropic managed) being cut off after 5 minutes while the provider was still working on them.
* Fixed switching models failing, and Auto mode blocking a command, when your provider's sign-in token had expired. Claude now renews the token first, if it can.

**v19.39161.4**

2026-12-18

Bundled Claude Code version: 2.1.353.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Changed tasks on your computer on Windows: when you ask Claude to use a folder on a mapped network drive, it now asks you to allow that folder, once per task. Before, you had to choose the folder in a picker yourself.
* Fixed downloads being lost on macOS when they started while a Save dialog or another dialog was open. They now ask where to save after that dialog closes.
* Fixed Claude sometimes closing when you add a passkey, and some web pages crashing in the built-in browser, on Windows. The passkey might still not be added.
* Fixed quick write treating Chrome as a private window when you have more than one profile. It can now ask to read the page, draft text for Google Docs, and clean up dictation. This doesn't apply to third-party deployments.

**Code**

* Added to each session window: its own sidebar for switching sessions, its own split view, and a name and a color that you can choose. To open a session window, choose File > New Window. Third-party deployments don't get these additions in this version.
* Added a way to reopen a session window that you just closed, with its sessions and layout: in the Code tab, press Cmd+Shift+T (Ctrl+Shift+T on Windows and Linux). Third-party deployments don't get this addition in this version.
* Changed what SSH hosts need: Claude Code 2.1.353. The SSH helper is the same as in 19.39161.1. If you install Claude Code on SSH hosts yourself, or serve it from your own mirror, add this version before computers update. Until you do, sessions on those hosts might not start.
* Fixed Claude's `find` commands on macOS and Linux deleting files in folders that the command was meant to skip. A command with both `-prune` and `-delete` now stops and deletes nothing.
* Fixed every command in a session waiting for very slow login files, such as `~/.zprofile`, on macOS and Linux. Now usually only the first commands wait. In sessions with the sandbox on, every command still waits.

**3P**

* Fixed Claude sometimes restarting work that you had stopped in the Code tab, when a background task finished or a message that you had queued was sent. Claude now offers to resume that work instead, unless your message asks for it.

**v19.39161.1**

2026-12-17

Bundled Claude Code version: 2.1.352.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

These notes also cover 19.39161.0, which some computers got first. It had Claude Code 2.1.351.

**General**

* Changed tasks and scheduled runs on your computer that a quit, an update, or a crash cut off: if it was within the last 24 hours, they now continue when Claude starts again or when you open them. To end a task for good, press Stop.
* Deprecated connections from commands in chats and tasks to servers that support only the original Diffie-Hellman (DH) or a DSA key. They can stop as early as January 4, 2027, and so can `git` over SSH with Azure DevOps and AWS CodeCommit. Use `https://` URLs there.
* Fixed a message that you sent while Claude was working getting lost if Claude stopped before reading it. It now stays in the conversation, with Retry.
* Fixed artifacts coming back empty, without what you had typed or drawn in them, after you opened them from the sidebar or looked at another page for a short time.
* Fixed Change location in Settings overwriting files that have the same name in the new folder. They now go to a "Replaced files" folder there.
* Fixed more crashes, and lost sign-ins, on Windows when the computer is short of memory for a moment.
* Fixed new sessions and settings not being saved, and high CPU and memory use, on some Windows computers where Claude's data folder is a link to another folder. This fix doesn't apply to third-party deployments.
* Fixed conversations on Windows losing messages when antivirus or backup software briefly locks the conversation's file.
* Fixed some MCP servers losing their tools after a short network loss.
* Fixed some desktop extensions never starting, and local connectors that run on your own Node.js, such as those started with `npx`, failing to start where a company's network inspects encrypted traffic.
* Fixed tasks failing to start, and losing their attached files, when you had to approve a security check first.
* Fixed the app freezing on macOS when a notification arrived while the system was slow to respond.

**Code**

* Added "Find missing sessions" to the page that lists all your Code sessions: it brings back sessions on this computer that disappeared from the list.
* Added to SSH and WSL sessions: moving a session that has no worktree to another folder, with Change folder… or `/cd`, and answering questions that MCP servers ask you. WSL sessions also get Add folder and `/add-dir`.
* Changed what SSH hosts need: Claude Code 2.1.352 and the SSH helper version that begins with b1ed95ffed62. If you install these on SSH hosts yourself, or serve them from your own mirror, add both before computers update. Until you do, updated computers might not start or reach SSH sessions there.
* Deprecated older SSH methods: from January 4, 2027, Claude may not connect to hosts that offer only `diffie-hellman-*` key exchanges or need a DSA key. From February 1, its built-in SSH client, used on some Windows computers, may drop `ecdh-sha2-nistp256` and `curve25519-sha256`.
* Fixed some Code sessions staying stopped after the app quit or updated: the app no longer stops at four interrupted sessions, and scheduled runs and sessions started from another device now continue too.
* Fixed a session's worktree being removed, or given to a new session, when you archived or deleted the session while Claude Code still ran there in a terminal. Archiving an SSH or WSL session also no longer deletes a repository in a Git-ignored folder of its worktree.

**3P**

* Added `codeModeWithSandboxEnabled`, off by default: `true` lets people on cloud providers use Code Mode (experimental) where you require the Code sandbox. Claude's scripts then run outside that sandbox. If Claude Code's managed settings require one too, set `sandbox.allowCodeMode` to `true` there.
* Added to the built-in Microsoft 365 connector: finding SharePoint sites (`sharepoint_find_site`), searching for flagged email, and marking email read or unread where `scope` includes `Mail.ReadWrite`. Nine of its tools ask again after an earlier "Always allow", also in scheduled tasks.
* Added a permission prompt in the Code tab when Auto mode blocks a command, so that people can allow it. Scheduled runs don't ask.
* Added file uploads to the built-in browser in the Code tab, where `builtinBrowserEnabled` is on: Claude can put a file from the computer into a web page's upload field. In Auto, most go without asking, even files from outside the session's folder. To limit the files, set `allowedWorkspaceFolders`.
* Added a Delete folder button to archived SSH sessions, on installs without the Admin Console: after the person confirms, the host's `WorktreeRemove` hook deletes the folder that its `WorktreeCreate` hook made, with everything in it.
* Added a warning from December 21, where `coworkEgressAllowedHosts` lists hosts and you don't use the Admin Console: commands in chats and tasks may stop connecting to older servers. It shows even if yours are new. To hide it until its last day, set `disableConfigDeprecationWarnings` to `true`.
* Changed Auto in the Claude tab: its safety check, not an approval card, now decides on most write tools of built-in connectors, also in scheduled tasks. Microsoft 365 tools that send messages or change events still ask. To keep the card for another tool, set it to `ask` in `toolPolicy`.
* Changed Manual mode in the Claude tab on Amazon Bedrock (except Sonnet 4.5, Opus 4.1, and older models), Vertex AI, Foundry, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed): your provider now checks shell commands, even with Auto mode off, and flagged ones don't run.
* Changed Code sessions that a quit or update interrupted: they now continue at the next launch without anyone opening them, as tasks do too. So work can run on your model provider with nobody at the computer. To prevent that, people press Stop before they quit.
* Changed how many subagents a session can run at once: 64, or 32 with 4 GB of memory or less. It was 20, so large jobs can cost more or hit rate limits. To set a limit, use `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS` under `env` in Claude Code's managed settings. If it's your first managed setting, also set `parentSettingsBehavior` to `"merge"` to keep Desktop's policy. On Windows, if people use WSL sessions, also set `disableWslSessions` to `false` in machine policy.
* Changed when Claude summarizes long conversations with Claude Sonnet 5.5 and Claude Haiku 5.5 in the Claude tab: now at about 467,000 tokens, which costs less.
* Changed Code tab commands where a hook or plugin reads results: a command can move to the background after a minute, and `PostToolUse` hooks then miss its output. To stop all background work, set `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS` to `1` under `env` in Claude Code's managed settings. If it's your first managed setting, also set `parentSettingsBehavior` to `"merge"` to keep Desktop's policy. On Windows, if people use WSL sessions, also set `disableWslSessions` to `false` in machine policy.
* Changed Claude Code's OpenTelemetry data to count every billed reply, including stopped and retried ones, so totals can rise without more use. Each try now has its own `api_request` event, so add them up for a request's total.
* Changed `blockReadsOutsideWorkingDirectories` where Claude uses Anthropic's API directly: in Auto mode, a shell command that may read outside the session's folders no longer asks, and Auto mode's safety check decides. Claude's file tools still refuse such reads.
* Changed `sshHostProgramsPreinstalled`: if an SSH host lacks the exact versions that Claude needs, Claude now uses older ones from the folder that you fill: Claude Code up to ten versions older, but not older than 2.1.347, and the SSH helper from the December 15, 2026 release or later.
* Improved the Plugins page for marketplaces whose `source` is `url`: it shows all plugins at once, downloads one only when it's added or installed by policy, and a faulty one no longer hides the others. If you set `manifestSha256`, update it whenever your list changes, or people can't add plugins.
* Fixed tool calls running without their inputs behind gateways that send a tool call's whole input at once. If you install Claude Code on SSH hosts yourself, they need 2.1.352 for this fix.
* Fixed every message failing on newer models behind a gateway that answers 403 to the beta value `per-turn-control-2026-07-01`, if the error names that value.
* Fixed `rm -rf .git` failing in the Code tab on a Mac, which could make the commands after it lose files.
* Fixed Claude undoing edits that you made by hand in a design or slide deck when it saved its older copy of the file.
* Fixed AWS IAM Identity Center sign-in for Amazon Bedrock: people were signed out when AWS briefly limited sign-in renewals, and signing in failed after you changed the sign-in region.
* Fixed Test connection in the Setup window, and the notice at launch, reporting HTTP 429 when the provider does answer Claude's own messages.
* Fixed tasks not running on Windows laptops with an 8-core Snapdragon X processor, because Claude's workspace froze or didn't start.

**v19.39161.0**

2026-12-17

Bundled Claude Code version: 2.1.351.

For administrators of SSH hosts: SSH helper version b1ed95ffed62b0c8bc4407649cafdd5df48a5df8. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

The notes of this release are under 19.39161.1.

**v19.28495.1**

2026-12-15

Bundled Claude Code version: 2.1.347.

For administrators of SSH hosts: SSH helper version 1934eedc486ef01a6a0c1b5c217f4216a95a0b88. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

These notes also cover 19.28495.0, which some computers got first, with the same Claude Code and SSH helper versions.

**General**

* (breaking) Changed sessions to refuse trusted root and intermediate certificates that aren't marked as a certificate authority, or are limited to another use. If your proxy or gateway depends on one, every message fails, though Test connection passes. Install a reissued one, then remove the old copy.
* Changed how sessions connect: they now try IPv6 and IPv4 addresses in turn (Happy Eyeballs, RFC 8305), usually IPv6 first. If you use an IP allowlist, add your IPv4 and IPv6 ranges.
* Changed local MCP servers: Claude Desktop no longer adds default values for optional arguments that Claude leaves out. Those could clear fields or archive records. Check that your servers apply their own defaults: one that only lists a dry run as its default now acts for real.
* Fixed Claude Setup on Windows deleting people's sessions and settings when it repaired a failed install. If it might, it now leaves Claude as it is and says what to do.
* Fixed Claude on Windows opening as a blank window when started as administrator on a computer that uses AppLocker, and sometimes freezing when started from a command line.
* Fixed most sent messages being lost when the app quit while Claude was still working in a task on your computer, while a new chat's file was uploading, or while you were offline. They now come back for you to send again.
* Fixed tasks failing until you restarted Claude, after temporary files had filled the workspace's disk or, on Linux, after Claude looked through very large folders.
* Fixed tasks losing a folder on a mapped network drive in Windows for good if the drive was unavailable when the app started or a message was sent.
* Fixed code that Claude runs in a task sometimes reading only part of a file in a connected folder on Windows.
* Fixed saving a skill file from a chat overwriting changes made to that skill after Claude prepared the file.
* Fixed exported records of tasks saying that a person allowed a tool when the app had allowed it by itself. In OpenTelemetry exports, counts of `user_temporary` fall, and those of `config` and `user_permanent` rise.
* Fixed a crash on Mac that could close the whole app when a dictation ended.

**Code**

* Changed what SSH hosts need: Claude Code 2.1.347 and the SSH helper version that begins with 1934eedc486e. If you install these on SSH hosts yourself, or serve them from your own mirror, add both before computers update. Until you do, updated computers might not start or reach SSH sessions there.
* Changed sandboxed commands: where Claude Code's own settings turn on the sandbox, they can no longer read saved SSH and cloud logins. To keep your current access, add each folder you need to `sandbox.filesystem.allowRead` in `~/.claude/settings.json` on the machine that runs the session.
* Changed saved logins: if a policy blocks a user's `allowRead`, an administrator can set `sandbox.credentials.preset` to `"none"` in Claude Code's managed settings. Only if it's your first managed setting, also set `parentSettingsBehavior` to `"merge"` to keep Desktop's policy. On Windows, if people use WSL sessions, also set `disableWslSessions` to `false` in machine policy.
* Fixed a conversation being deleted from claude.ai when Remote Control took over a minute to connect.
* Fixed archiving or deleting an SSH or WSL session also deleting the files of a disk or network folder mounted in its worktree, or unsaved files in another worktree inside it.
* Fixed Auto-fix pushing commits that you had made in the same folder and not pushed yet.
* Fixed SSH connections failing on the first launch after more than a week away, and some SSH sessions not resuming, with a message that the host doesn't have the conversation, although it did.
* Fixed the app freezing on Windows for up to a few seconds when you switch sessions or have the Code tab open.
* Fixed quitting Claude on Windows closing programs that Claude had opened, such as an editor with unsaved text or your browser.

**3P**

* Added `mcpFileUploadsEnabled` and `mcpFileDownloadsEnabled`, both off by default: Claude can send a session's files to the `http` servers in `managedMcpServers`, and save the files that those servers return, except in SSH and WSL sessions. Each key covers all those servers, so trust every one first.
* Added `browserFallback` to `inferenceIdpOidc` and `inferenceGatewayOidc`, for the `broker` sign-in flow. With `true`, sign-in continues in the browser when the operating system's account broker is missing or fails. First register the redirect URIs of both flows, and leave `resource` unset.
* Added Google sign-in for Claude Models on Google Cloud (Anthropic managed). Once all computers have this version, set `inferenceCredentialKind` to `interactive`, enter a desktop-app OAuth client in `inferenceVertexOAuthClientId` and `inferenceVertexOAuthClientSecret`, and list models in `inferenceModels`.
* Added Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed) as inference providers in the Admin Console.
* Added `allowedAdminConsoleOrgUUIDs` to Claude Code's managed settings: after sign-in, it applies the settings of the Admin Console organization that it names. In a new settings file, add `"parentSettingsBehavior": "merge"` to keep Desktop's policy.
* Added "Allow for this task" to approval cards for write tools of the built-in GitHub and Microsoft 365 connectors, in tasks and chats outside Auto. Tools that send messages or change events still ask every time. To have Claude always ask for another tool, set it to `ask` in `toolPolicy`.
* Changed Design and Slides from beta to generally available. They stay off until you turn on `artifactsEnabled`, with `artifactsDesignEnabled`, `artifactsSlidesEnabled`, or both.
* Changed SSH sessions in Code from beta to generally available. Defaults are unchanged: for installs that you manage, they stay off until you list hosts in `sshHostAllowlist`. Removing a host from the list now also ends the work running there, within minutes.
* Changed SSH sessions that start through your own launcher on the host to accept a Claude Code up to ten releases older than the one that Desktop asks for, but not older than 2.1.341. If you built the launcher from our sample, update it to use this.
* Changed deleting SSH sessions, on installs without the Admin Console: after the person confirms, the host's `WorktreeRemove` hook runs on the folders that its `WorktreeCreate` hook made. It can delete uncommitted work in them and the files of a disk mounted there, so check what your hook does before computers update.
* Changed `remoteFileDownloads`: `all` now also lets people save script files such as `.js`, `.ps1`, and `.bat` from SSH hosts and WSL. Programs and installers such as `.exe` are still refused.
* Changed Claude Code on Linux SSH hosts and in WSL to write once to its own process memory (`/proc/self/mem`) as it starts, on installs without the Admin Console. If your endpoint security reports that, allow it for Claude Code.
* Changed sessions to no longer start on a Claude Code older than 2.1.308 when the app can't download the current one. If your network blocks the download, allow `downloads.claude.ai`, or use the offline installer on macOS and Windows.
* Changed Claude Code to send a new beta value, `per-turn-control-2026-07-01`, with newer models. If messages fail because your gateway refuses it, set `toolSearchEnabled` to `false`. That turns off tool search, and now also leaves out this value.
* Changed Manual mode in the Claude tab, on a gateway or an Anthropic API key: your provider can now check shell commands, even with Auto mode off, and flagged ones don't run. Requests include details such as folder paths and a user name. Only if messages fail on a gateway, turn off `inferenceGatewayAutoModeServerChecks` and restart.
* Changed Claude in Chrome, where the claude.ai Admin Console manages Claude Desktop: tasks in Auto now use most sites without asking, and Auto's safety check judges what Claude does there.
* Changed Auto in the built-in browser: Claude opens most new sites without asking, and still asks about banks and high-risk sites.
* Changed new Code sessions in a folder on the computer: they can start while the person types. In a trusted folder, its hooks and MCP servers then run even if nothing is sent.
* Changed the built-in GitHub connector: Claude no longer asks before `merge_pull_request`, `push_files`, `create_or_update_file`, `delete_file`, `actions_run_trigger`, `pull_request_review_write`, or `delete_repository` if `toolPolicy` names it as `allow`. To keep the question, set `ask` before updating.
* Changed the built-in GitHub connector: where `toolsets` includes `all`, `code_security`, `dependabot`, or `secret_protection`, Claude can now dismiss, resolve, reopen, or assign security alerts. It asks first by default.
* Changed interactive pages from MCP servers: a page can load from websites that only its server's resource list names. In Code, it can send Claude a message each time you press Allow once, and use its own local server's tools that you switched off for Claude. Tools that your organization blocks stay blocked.
* Changed plugins in the Claude tab: one that its marketplace's `marketplace.json` no longer lists stops loading, as in Code. Plugins that you already took off a list stop at this update.
* Changed the Salesforce marketplace preset to Salesforce's generally available plugin. In an entry that you saved earlier, change `claude-prod` to `claude-prod-ga`.
* Changed offline installs with `disableAutoUpdates` on: if a packaged file can't be installed, Claude asks for a reinstall and no longer contacts Anthropic's download server.
* Changed `usageTags` (beta): with `chatsAndSessions`, people can tag chats and Code sessions outside projects, and with `header`, a tag also goes to your model provider as a request header. Tags now work in SSH and WSL sessions too.
* Changed scheduled tasks, on installs without the Admin Console, to ask your model provider to cache the conversation for five minutes instead of an hour, which costs less to write. A run that pauses for longer can cost more.
* Changed the Claude tab's workspace on macOS and Linux: from its next update, it can use less disk space. Keep some space free on Macs: if the disk fills up, files just written inside the workspace can be damaged, and commands fail until you restart the app.
* Changed the names of some settings in the app, the Setup window, and the Admin Console: they now speak of tasks, such as Allow tasks and Task retention period. Configuration keys keep their names.
* Removed Group by > Project from the Claude tab's sidebar, as of 19.9903.0. To see a project's tasks together there, pin the project.
* Fixed Code sessions in WSL being refused where `allowedWorkspaceFolders` is set and the computer's profile sets `disableWslSessions` to `false`. List folders as WSL names them, such as `~/code`, and install bubblewrap and socat there.
* Fixed some connectors giving Claude no tools when an organization runs six or more of them at one address that speaks only HTTP/1.1.
* Fixed one message that is too long for the model making every later message in the chat fail.
* Fixed some new sessions on Amazon Bedrock failing because they started on a model that AWS has retired, where `inferenceModels` isn't set. New sessions can now start on a different model, which can cost more or less. To choose it yourself, set `inferenceModels`.
* Fixed the built-in PowerPoint and Excel skills on Mac misreading a `µ` typed in the Symbol font, which could turn 250 µg into 250 mg.

**v19.9903.1**

2026-12-10

Bundled Claude Code version: 2.1.345.

For administrators of SSH hosts: SSH helper version b64ef881a84fdc08c3d2de36e2d39269e388a0bd. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Fixed plugins staying on an old version on Windows when one of their programs was running during an update.

**Code**

* Changed what SSH hosts need: Claude Code 2.1.345. If you install it on SSH hosts yourself, serve it from your own mirror, or start your own copy through a launcher, add it before computers update, or they might not reach SSH sessions there.
* Changed Stop in Code sessions to also end background agents' use of your apps, and added a Stop button that shows while they use them.
* Fixed older Code conversations being deleted on Macs because of `cleanupPeriodDays` under `Settings` in a `com.anthropic.claudecode` profile. Claude Code ignores it there again.
* Fixed the app freezing each time a session started on Windows, after one slow start.
* Fixed commands being refused in SSH and WSL worktree sessions opened on a subfolder, when the repository has a hook with a relative path.
* Fixed new worktrees starting from old commits in Bitbucket repositories that use SSH.

**v19.9903.0**

2026-12-10

Bundled Claude Code version: 2.1.341.

For administrators of SSH hosts: SSH helper version b64ef881a84fdc08c3d2de36e2d39269e388a0bd. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Changed Cowork to get Ubuntu package updates over HTTPS. If you let Cowork reach Ubuntu's servers through a firewall, allow HTTPS to `archive.ubuntu.com` and `security.ubuntu.com`, and on Arm computers `ports.ubuntu.com`.
* Reverted the Edit button on messages that wait for Claude's reply in a chat.
* Fixed "Wait for Claude" never closing the app when a Cowork task was waiting for your answer.
* Fixed a crash on Windows when the computer runs out of memory.
* Fixed a crash on Mac when macOS put in a text replacement late.
* Fixed Claude on Windows not updating where Windows can't download the update, such as when Delivery Optimization is off.
* Fixed the Windows installer failing, or leaving Claude unable to start, when run again on an Arm PC that has the x64 version.
* Fixed some cases where Claude did not fully close after you quit, which on macOS kept Claude from opening again.
* Fixed Cowork tasks failing to start or resume on computers that keep many thousands of tasks.
* Fixed Claude failing to open a Cowork task's own files on Windows when the task began before an update moved the app's data folder.
* Fixed MCP servers that you add to `claude_desktop_config.json` by hand being deleted at the next save when a comma is missing or extra.

**Code**

* Added Undo clear and Redo clear to Code sessions, to bring back messages from before a `/clear`, also after a restart.
* Changed Claude Code on macOS to apply settings under `Settings` in a `com.anthropic.claudecode` profile. A `cleanupPeriodDays` there permanently deletes older Code conversations, so remove it before computers update.
* Fixed Auto-archive deleting files saved in a session's worktree after its pull request was merged, and SSH and WSL sessions losing ignored files from their worktree when unarchived right after being archived.
* Fixed Code sessions and worktrees failing on Macs where an organization limits which apps can run.
* Fixed scheduled tasks asking about the same website in Chrome at every run after you chose to always allow it.
* Fixed a cause of the app freezing on Windows when a mapped network drive stops responding.

**3P**

* Added Claude Platform on AWS as an inference provider: set `inferenceProvider` to `anthropicAws`, with `inferenceAnthropicAwsRegion` and `inferenceAnthropicAwsWorkspaceId`.
* Added Claude Models on Google Cloud (Anthropic managed) as an inference provider: set `inferenceProvider` to `anthropicGoogleCloud`, with `inferenceAnthropicGoogleCloudProjectId` and `inferenceAnthropicGoogleCloudWorkspaceId`.
* Added `coworkVmDiskSizeGB`: the size of each user's disk for Cowork's working files, from 10 to 100 GB (10 if unset). An existing disk keeps its files and grows at the next start if the computer has 5 GB free.
* Added `iosSimulatorEnabled`, off by default: shows the iOS Simulator in Code on macOS 15 or later with Xcode. Claude's simulator tools run outside Code's sandbox.
* Added `mcpWriteToolsAlwaysAllowEnabled`: set it to `false` so people can't choose "Always allow" outside Code for connector tools that aren't marked read-only. Approvals that they saved for those tools stop applying there, except in scheduled tasks.
* Added `artifactsClaudeEnabled` and `artifactsConnectorsEnabled`: set the first to `false` to stop live artifacts from asking Claude, and the second to stop them from calling people's connectors.
* Added `artifactsDesignSystemsEnabled` (beta): set it to `false` so people can't add or pick a design system for Design and Slides.
* Added Code Mode (experimental) to installs that you manage, for people who turn it on in `settings.json`, if `coworkEgressAllowedHosts` is `*` and you don't limit folders or built-in tools. To keep it off, add `REPL` to `disabledBuiltinTools`.
* Added interactive pages from MCP servers to Code sessions. A page can load from the websites that it names, if `coworkEgressAllowedHosts` allows them.
* Added SharePoint lists and HTML pages to the built-in Microsoft 365 connector, where `scope` allows them. By default, Claude asks before it changes or publishes anything. To turn both off, set `sharepoint_get_lists` to `blocked` in `toolPolicy`.
* Added OneNote, sharing links, and contact details in people search to the built-in Microsoft 365 connector, where `scope` allows them. Add new permissions to `scope` only once every computer has this version.
* Changed `disabledBuiltinTools`: an entry for `WebSearch` or `WebFetch` can now cover only Code, or everything except Code. Keep at least one plain entry in the list, or older versions turn off every built-in tool.
* Changed `disabledBuiltinTools`: an entry `mcp__memory` now turns off Claude's memory outside Code. An entry that you already have, to block an MCP server named `memory`, does too.
* Changed `allowedPluginMarketplaces`: automatic entries on your own server, and for four of Anthropic's marketplaces, now install without a commit SHA and follow the newest version. To keep one off, set `installationPreference` to `available` before computers update.
* Changed plugins marked `required` in a `marketplace.json` on your gateway or configuration server: the app reinstalls them at each sync, and people can't remove them. To let people remove one, mark it `auto_install`.
* Changed plugin marketplaces that set `metadata.pluginRoot`: a plugin stored there loads only if its `source` starts with `./` and gives its full path from the marketplace's root. Correct other entries before computers update.
* Changed how `inferenceMaxTokensPerWindow` counts: it now includes all output of each model call while Claude is working, subagents' calls too. People reach the limit sooner in long tasks.
* Changed web search through your organization's own search provider to run without asking in Cowork and Chat. To keep the question, set `WebSearch` to `ask` in `builtinToolPolicy`.
* Changed `builtinBrowserBlockedDomains`: it now also applies when `builtinBrowserDefaultDomainPolicy` is `block`. If Claude can't open a site that you allow, remove it from the blocked list.
* Changed archiving in Code: after a session's pull request merges, archiving by Auto-archive or by Claude deletes its worktree's untracked files in more cases. To keep such files, commit them or move them out of the worktree.
* Removed the Cowork page from Settings. Its settings are now under Desktop app, and your Global instructions are in Your Claude.
* Removed the Quick task button, "Open as quick task," and its keyboard shortcut.
* Fixed the Setup window's firewall allowlist leaving out hosts that browser sign-in to claude.ai or Claude Console needs, such as `challenges.cloudflare.com`. If you use either sign-in, copy the list again.
* Fixed automatic SSH reconnects on Mac and Linux giving empty answers to a jump host that asks for a password or code, which could lock an account.
* Fixed a scheduled task that hadn't run yet losing its working folder a week after the session that created it was deleted, where `codeSessionRetentionDays` is set.
* Fixed archiving a Cowork project deleting its name, instructions, links, and folders.
* Fixed sign-in to the organization's configuration server showing "Sign-in did not complete" though it worked, and the Code window asking for sign-in with no button to press.
* Fixed macOS asking to install the command line developer tools each time Claude starts or syncs plugins, where `allowedPluginMarketplaces` lists a Git marketplace.
* Fixed Bedrock requests failing on networks that need a proxy when your AWS profile assumes a role.

**v18.57950.2**

2026-12-09

Bundled Claude Code version: 2.1.341.

For administrators of SSH hosts: SSH helper version b64ef881a84fdc08c3d2de36e2d39269e388a0bd. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**Code**

* Changed what SSH hosts need: Claude Code 2.1.341. The SSH helper is unchanged. If you install Claude Code on SSH hosts yourself, or serve it from your own mirror, add this version before computers update. Otherwise, sessions there might not start.
* Changed Accept edits mode to ask before running `mv`, unless an allow rule such as `Bash(mv *)` approves it.
* Changed Bash commands on Windows to keep double backslashes as written. Check saved commands and skills that doubled them.

**3P**

* Changed sandboxed commands in the Code tab: where Claude Code's own settings turn on the sandbox, these commands can no longer read saved SSH and cloud logins. To keep access, set `sandbox.credentials.preset` to `"none"` and `parentSettingsBehavior` to `"merge"` in Claude Code's managed settings.

**v18.57950.1**

2026-12-08

Bundled Claude Code version: 2.1.337.

For administrators of SSH hosts: SSH helper version b64ef881a84fdc08c3d2de36e2d39269e388a0bd. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

These notes also cover 18.57950.0, which some computers got first, with the same Claude Code and SSH helper versions.

**General**

* Added a notification one minute before the app restarts itself to install an overdue update.
* Fixed apps crashing or losing saved data when Claude read their SQLite database in Cowork.
* Fixed Claude emptying an attached file in Cowork when it copied the file back into a connected folder.
* Fixed Claude sometimes overwriting an edit that you made to a file in your folder after Claude had read or saved the file.
* Fixed Claude Setup on Windows deleting Cowork tasks and settings when it replaced an installed Claude with the version that needs no administrator rights.
* Fixed many more cases of clicks and key presses being ignored just after a button, menu, dialog or approval card appeared, moved or changed.
* Fixed many cases of typed words or messages being lost, or Send being ignored, while a chat or Cowork task was loading or a file was still attaching.
* Fixed commands in Cowork failing for good once the workspace's disk was full. To free space, use Help > Troubleshooting > Free Up Cowork Disk Space, which can now also delete old sessions' working files.
* Fixed many cases of Claude on Windows opening signed out when you reopened it right after closing it.

**Code**

* Changed plugins in Code sessions: where your organization turns off local MCP servers, most plugins' local servers don't start, and the session says so. Before you update, change any hook that checks actions through such a server.
* Changed what SSH hosts need: Claude Code 2.1.337 and the SSH helper version that begins with b64ef881a84f. If you install these on SSH hosts yourself, or serve them from your own mirror, add both before computers update. Until you do, updated computers might not start or reach SSH sessions there.
* Changed Discard, when you switch branches, to move new files to the Trash instead of deleting them.
* Fixed Allow doing nothing on long permission requests until you had scrolled to the end.
* Fixed archiving or deleting a worktree session deleting a separate repository inside the worktree, and the automatic cleanup of unused worktrees deleting new files.
* Fixed deleting a session, or Discard, Stash and Commit as WIP, deleting the files of a disk, bucket or server folder mounted inside the session's or project's folder on macOS and Linux.
* Fixed Claude Code updates deleting other folders in the app's `claude-code` data folder, including conversations kept there.

**3P**

* Added `autoUpdaterIdleRestartHours`: how many hours a Claude window in front can hold back a downloaded update on an idle device. Claude shows a notification one minute before it restarts. If the key is unset, the hold lasts until the update force-installs.
* Added `liveArtifactsEnabled`. Set it to `false` to turn off live artifacts, the interactive pages that Claude saves on people's computers. Existing ones then show only as a saved picture. If the key is unset, live artifacts are on.
* Added `usageTags` (beta): tags, such as client, that people fill in on Cowork projects. Your telemetry collector receives each project's tags with its usage, so you can see what a project costs.
* Added `projectCoordinatorEnabled`, off by default. Set it to `true` to give Cowork projects a main chat: people ask for what they need, and Claude starts threads that work at the same time and reports back. With it off, main chats from 18.57950.0 can still be read, but take no new messages.
* Added Code Mode (experimental) to local Code sessions and Linux and Mac SSH hosts on Bedrock, Vertex AI or Foundry, for people who turn it on in `settings.json`. Installs configured by a device profile or a server don't get it. To keep it off elsewhere, add `REPL` to `disabledBuiltinTools`.
* Added support for `WorktreeCreate` hooks on Linux SSH hosts: with Worktree on, a new session works in the hook's folder. It's on for Bedrock, Vertex AI, Foundry and most gateways without the Admin Console, so check your hosts' hooks. To turn it off, add `EnterWorktree` to `disabledBuiltinTools`.
* (breaking) Changed Auto mode in Code where Anthropic has ended its built-in check: if `inferenceGatewayAutoModeServerChecks` is `false` or the provider's check can't pass your gateway, Code asks people to approve risky actions or refuses them. To avoid this, let it pass, then remove the `false`.
* Changed tool search to be on by default on most gateways: Claude loads connector tools only when it needs them. If your gateway refuses the new beta value with an error other than 400 or 422, requests fail. Set `toolSearchEnabled` to `false` to keep it off.
* Changed the import prompt to show by default where `claudeAiImport.enabled` is on and Claude finds earlier sessions on the device. To keep it off, set `claudeAiImport.bannerBehavior` to `off`.
* Changed `toolPolicy` in `managedMcpServers`: in Chat and Cowork, a tool set to `allow` by its exact name no longer asks at every call when a wildcard, such as `"*"`, is set to `ask`. In Code, Claude Code's usual approval still applies.
* Changed `toolPolicy` for the built-in Microsoft 365 connector: an `allow` naming a tool that sends mail, changes events or posts in Teams counts if set by device management or the Admin Console. Chat and Cowork on people's computers then don't ask, even if set earlier. To keep approval, use `ask`.
* Changed `allowedPluginMarketplaces`: a marketplace in a private repository that has a credential and installs automatically no longer needs a commit SHA, and follows the newest version. Such entries that you had already marked automatic start to install after the update.
* Changed automatic marketplaces in `allowedPluginMarketplaces` to also install plugins that they list from other repositories on github.com, gitlab.com, bitbucket.org or the marketplace's own host. For pinned and `url` marketplaces, this covers only plugins with a full commit SHA in `sha`.
* Changed the Setup window's firewall allowlist for the built-in Microsoft 365 connector to include `*.svc.ms` and your cloud's SharePoint domains, where file content comes from. Export the list again and add the new rows to your firewall or proxy.
* Changed scheduled Cowork tasks so that a permission request with no answer is declined after two hours. Claude then finishes the task without that step and without later steps that need your approval. Before, the task waited until you answered.
* Changed the default model with a Claude API key or Console sign-in to match Claude Code in the terminal, instead of the newest model. A model you picked and an administrator's model list are unchanged.
* Changed Customize to one Plugins page that lists plugins, connectors and skills together.
* Deprecated `coworkTabEnabled`, `chatTabEnabled` and `chatAdvancedFileAnalysisEnabled`: the app stops reading them at 12:00 PM PT on December 17, 2026. Where they keep both Chat and Cowork off, both turn on then, or when you remove the settings, unless `desktopHome` is `off`.
* Fixed the exported Group Policy template starting each session retention period at 1 day, which deleted people's idle sessions when an administrator enabled the policy without changing the number. Policies that you have already set keep their number, so check them.
* Fixed the app on Windows opening claude.ai instead of your provider when PowerShell had written the saved configuration file.
* Fixed Cowork's workspace failing to start when the app can't download the workspace's copy of Claude Code. Shell commands and file previews work, and plugin commands fail until a download succeeds.
* Fixed chats in a project failing to save to memory when `allowedWorkspaceFolders` covers the whole home folder. Claude can now save notes in these chats, unless Claude Code's `allowManagedPermissionRulesOnly` is on.
* Fixed the built-in GitHub connector asking people to sign in again every eight hours when the organization's GitHub app issues tokens that expire. People who are signed in now sign in once more after the update.
* Fixed skill folders that were renamed, copied or added by hand being deleted at the next sync. They now go to the Trash.

**v18.35363.2**

2026-12-04

Bundled Claude Code version: 2.1.335.

For administrators of SSH hosts: SSH helper version 3754268ff2b79cd48061380c856bf0e0153061f7. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

These notes also cover 18.35363.0, which many computers got first, with the same Claude Code and SSH helper versions.

**General**

* Changed the x64 version of Claude on Windows on Arm computers: from 18.35363.0 on, it moves to the Arm version at its next update.
* Changed downloads and automatic saves that skip the save dialog: characters such as ampersands, quotes and emoji in file names are replaced with underscores.
* Changed plugins to load no connectors from a file, such as `.mcp.json`, that starts with a byte-order mark, except plugins that your organization provisions in third-party deployments. The plugin's page names the file and says how to fix it.
* Fixed many cases of clicks and key presses being ignored for a moment just after a button, card or menu appeared or moved, including Allow and other approval buttons.
* Fixed a crash on macOS that could close the whole app when starting dictation.
* Fixed a typed message being lost when the message box had to restart.
* Fixed some cases of losing a file on a network drive: when Cowork's shell commands on Windows saved over it, or when a download replaced it as the connection dropped.
* Fixed some cases of a Cowork task going missing from the sidebar after the app stopped while saving it.
* Fixed scheduled Cowork tasks that you start with Run now refusing some actions instead of asking.

**Code**

* Added a setting, Sessions with no folder, that lets your phone or claude.ai start a Remote Control session on your computer without choosing a folder. The setting is off by default, and it isn't available in third-party deployments or where a HIPAA restriction applies.
* Added a list of saved SSH connections to the `settings.json` page in Settings, so you can view a host's Claude Code settings. This feature isn't available in third-party deployments, where `allowedWorkspaceFolders` is set, or where a HIPAA restriction applies.
* Changed what SSH hosts need: Claude Code 2.1.335 and a new SSH helper version (shown above). If you install these on your SSH hosts yourself, or serve them from your own mirror, add both before computers update. Until you do, updated computers might not start or reach SSH sessions there.
* Fixed some cases of losing work in a worktree when you archived or deleted its session, removed the worktree, or at the automatic cleanup.
* Fixed Discard, or starting a session on another branch, deleting work in a separate repository or submodule inside the folder.
* Fixed some sessions failing to start: when skill syncing never finished, in a folder that was only briefly unreachable, and with a new worktree when a project file couldn't be read for a moment.
* Fixed a rare case of saving an SSH connection removing the connections kept in `settings.json`.
* Fixed test runs, builds and linters that failed behind a pipe, such as `npm test | tail`, showing as passed in the transcript.
* Fixed new sessions with a `WorktreeCreate` hook failing with "This workspace isn't trusted" instead of asking you to trust the folder, when only a parent folder was trusted.
* Fixed some cases of a task on an SSH host stopping when the connection dropped or was cut while reconnecting.

**3P**

* Added organization plugins on Linux. Claude Desktop installs the plugins that administrators place in `/etc/claude-desktop/org-plugins`. Organization plugins with read-only folders now install on macOS and Linux too.
* Added the spend limit to Settings > Usage for people who sign in to a Claude apps gateway that reports one. Settings > Usage also has a "This month" range and, where cost estimates are on, a total.
* Added a Keyboard shortcuts page in Settings, where the Code tab is on. You can change or turn off shortcuts and make Enter start a new line in Code. Cmd+/ on macOS, or Ctrl+/ on Windows and Linux, opens that page, and default shortcuts follow the keyboard layout.
* Changed `managedMcpServers`: an entry's `headers` and `headersHelper` output go only to the scheme, host and port of its `url`. If a sign-in address elsewhere needs those headers, serve that address at the same scheme, host and port, or exempt it at your gateway, before computers update.
* Changed skill scanning to accept just under 1 MB of text, in one file or several, when your model list has Claude Opus 5.5 or Claude Sonnet 5.5, unless its entry sets `supports1m` to `false`. A model under another name needs `behavesAs`.
* Changed Settings to the layout used on claude.ai, with pages regrouped and some renamed, such as System to Desktop app. To browse plugins, open Customize > Plugins > Discover instead of the Directory dialog.
* Changed the message box in Chat and Cowork: in an open chat or task, the model picker is now in a row under the box. In a Cowork task, the folder and permission pickers are in that row too.
* Changed the keyboard shortcuts on most approval cards in Cowork: Ctrl+Enter (Cmd+Enter on macOS) allows once and Esc declines. Enter by itself and the number keys are no longer shortcuts there.
* Changed Cowork where `builtinBrowserEnabled` is on: in a task you attend, Claude no longer asks at each step on a private site that you added to Allowed sites in Settings. To keep the prompts, set `mcpPersistentAlwaysAllowEnabled` to `false`, which also ends saved approvals in Chat and Cowork.
* Changed connector calls: after a connector renames its tools, your next message usually picks up the new names.
* Changed the version check for an SSH host's `processWrapper` launcher: it can now start a later Claude Code release (within 30 patches) if it passes the environment and every argument on.
* Fixed Claude Desktop freezing repeatedly after launch when `managedMcpServers` lists many tools in `toolPolicy`.
* Fixed some cases of local sessions restarting, or telemetry going to your collector with an expired token, after the sign-in token renews, where `otlpAuthMode` is `inference-credential`.
* Fixed Teams message search in the built-in Microsoft 365 connector failing with "Unexpected resource type" for some organizations on GCC High.
* Fixed plugin marketplaces in a git repository failing to download or update on Windows with some versions of Git for Windows, such as 2.56.0.
* Fixed conversations imported from Claude.ai opening as read-only Cowork tasks when Chat is on and Cowork is off. Those that nobody continued or archived now open as chats.
* Fixed shell commands in a Cowork task or chat continuing to fail after the workspace stopped unexpectedly. They work again from your next message.
* Fixed some cases of Claude saying that no connector is set up when your organization's connector is only switched off or signed out. It now usually names the connector and points to Connectors in the + menu.

**Coming soon: Code Mode in the Code tab**

2026-12-02

The experimental [Code Mode](https://code.claude.com/docs/en/code-mode) is coming to the Code tab. It stays off for anyone who doesn't turn it on. To keep it off for your organization, deploy the setting that fits (both, if you have both) before your computers update:

* If people sign in with a Claude account, set `CLAUDE_CODE_EXPERIMENTAL_CODE_MODE` to `0` in the [Claude Code managed settings](https://code.claude.com/docs/en/code-mode#block-code-mode-for-your-organization) that you already have. This also turns Code Mode off in the terminal. To cover people who use an account outside your organization or set up their own provider, use an MDM policy or a managed settings file. If you create new managed settings, also set `parentSettingsBehavior` to `"merge"` there, to keep Desktop's policy. On Windows, a new managed settings file stops [WSL sessions](https://code.claude.com/docs/en/admin-setup#wsl-sessions-in-claude-code-desktop) until you allow them.
* If you deploy Claude Desktop with a third-party provider, add `REPL` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools).

**v18.19841.1**

2026-12-01

Bundled Claude Code version: 2.1.334.

For administrators of SSH hosts: SSH helper version edb2ad3a106edb03d3c0ac4bde42f95ac690d975. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Changed how Claude Desktop versions are numbered: the first number moves to 18. These notes also cover 18.19841.0, which some computers got first, with Claude Code 2.1.332. If you update from 6.28899.6 or earlier, read the notes for 7.37095.0 too, because those changes also arrive.
* Added installing an artifact as an app with its own window and icon (beta) on macOS and Windows. On Enterprise plans, an owner must turn it on first. IT admins can turn it off on a computer with settings in the policy templates. This feature isn't available in third-party deployments.
* Added a warning on Windows when machine policy in `HKLM` keeps per-user policy in `HKCU` from applying. The log and the diagnostic report name the settings that aren't applied. To apply one of those settings, set it in `HKLM`, then restart Claude.
* Changed MDM profiles with only app-behavior keys, such as `disableWslSessions`: they override user values, and server values in third-party deployments, only for the keys they set and keys that could undo them. Other values, such as an old proxy, now apply. To enforce an app-behavior key, add it.
* Changed local MCP servers that the app starts, including an administrator's, and most desktop extensions to start in a fixed folder: home on Linux, `/` on macOS, and on Windows `System32` for MSIX installs or else Claude's program folder. Use full paths for files that a server's configuration names.
* Changed marketplace plugins that have no `plugin.json` of their own: a command that the marketplace's entry defines by name can be missing. To keep such a command, ship it as a file in the plugin's `commands` folder.
* Changed approval cards: a shortcut such as Cmd+Enter on macOS, or Ctrl+Enter on Windows and Linux, usually no longer needs a second press. Number keys answer a tool's approval card only while the card has keyboard focus. From an empty message box, that shortcut allows and Esc denies.
* Improved screen reader support. VoiceOver commands no longer open Quick Entry. Quick Entry's controls on macOS and its window on Windows and Linux now have names. The "Couldn't connect to Claude" and crash screens take focus. Tab returns to Claude after a screen reader reaches a blank area.
* Fixed many cases of approval buttons and cards ignoring a click until you clicked again. On some Macs, Allow and Upload in folder, local network and artifact prompts did not respond at all.
* Fixed one cause of losing an existing file when a download that replaced it failed to save on a network or virtual drive. Saving to some of these drives fails, sometimes without a message, or can still lose the file being replaced, so choose a local folder on the computer that runs Claude instead.
* Fixed a file being lost when you chose to replace it with two downloads that finished at the same time. The second download now saves under the next free name, such as `report_1.pdf`.
* Fixed Claude freezing on macOS when VoiceOver or Full Keyboard Access was turned on while computer use was enabled.
* Fixed some causes of Claude and the taskbar freezing on Windows while Claude was starting. Windows again hides the tray icon after each update. This change doesn't apply to third-party deployments.

**Code**

* Added editing Claude Code's `settings.json` on this computer in Settings, under Claude Code. This feature isn't available in third-party deployments, where `allowedWorkspaceFolders` is set, or where a HIPAA restriction applies.
* Changed the Claude Code version that SSH hosts need to 2.1.334. If you install Claude Code on your SSH hosts yourself, or serve it from your own mirror, add 2.1.334 before computers update. Until you do, updated computers might not start or reach SSH sessions on those hosts.
* Changed the OpenTelemetry `service.name` from `claude-code` to `claude-code-desktop` when no service name is set, as is often the case on SSH hosts and in WSL. Update dashboards, alerts and filters that match `claude-code` to also match `claude-code-desktop`.
* Changed `allowedWorkspaceFolders`: where Claude Code managed settings apply, on the computer or on a Linux or macOS SSH host, the app refuses changes by Claude's file tools to a folder whose `mode` is `ro`. To let Claude edit such a folder, set its `mode` to `rw`.
* Changed SSH sessions behind an organization's launcher that stays running: once Claude Code runs, the launcher's exit code 137 counts as a kill of Claude Code, and the app usually restarts Claude Code and continues the turn. The launcher shouldn't exit with 137 for any other reason.
* Changed new local sessions whose worktree's folder can't be set up: a session that you start usually starts in the project folder instead of stopping, and a notice says so. Claude then edits your files directly, on the folder's current branch. You can change the Worktree location in Settings.
* Changed deleting a local session: you may not be able to resume its conversation in a terminal afterwards, including a conversation that you continued there or opened in the app by resuming or importing it. Delete can now also offer to delete the session's closed side chats.
* Changed `allowedWorkspaceFolders` on SSH hosts: if a listed folder is a symbolic link and stops working, check where the link leads and list the project folders there.
* Changed split view: Claude in a local session can now open your other Code sessions beside it, not only the ones it started. In Manual, Accept edits and Plan modes it asks you first. Opening a session can start it and continue its work, as when you open it yourself.
* Changed the SSH connection dialog to show Password saved and Forget whenever a password is saved for the connection, including a password kept after your organization turned saved SSH passwords off. Select Forget to delete it.
* Fixed picking a branch for a new local session without a worktree losing commits, edits or an ignored file such as `.env`. The app now stops and says why. This fix doesn't apply to third-party deployments.
* Fixed some cases of lost messages in local sessions: earlier messages when a conversation file was locked or not readable, a message when Claude Code failed to start, and queued messages held after an error when you rewound or edited a message. The app now keeps these messages.
* Fixed unsaved file edits being lost, or saved outside the session's branch, when you closed a session's own window, or archived or deleted a session while the edits were in another window, in one of several selected sessions, or behind a minimized window. The app asks first or keeps the session.
* Fixed some cases of a worktree being removed with work in it: by automatic cleanup, when you archived or deleted its session, when another session was using it or had entered it, and, on macOS, when a new session started. The app now leaves such a worktree on disk.
* Fixed SSH faults: some first messages to a host that was still connecting being refused, doing nothing or starting in Manual, sessions ending on a slow link while large messages were sent, some commands being stopped after a reconnect, and some `ProxyCommand` connections failing on Windows.
* Fixed Rewind in a new fork of a local, SSH or WSL session overwriting or deleting files that the original session had changed. Rewind in a new fork now restores only files that Claude edited in that fork.
* Fixed causes of lost or damaged files: a Files pane save emptying the file on a full disk, removing a plugin marketplace deleting your own folder of that name, which the app now usually moves aside, and `~/.claude.json` with a syntax error being reset when you typed in a session with no folder.
* Fixed some cases of a local, SSH or WSL session losing its Needs input status before you answered, when a loop, CI or another session started a turn.

**Cowork**

* Added keyboard access to live artifacts and, in third-party deployments, designs and slide decks: Tab to the artifact, press Enter to go in, and press F6 or Esc to come back.
* Changed what happens when Cowork's workspace stops unexpectedly. Claude's next command no longer starts the workspace again, and commands fail until it starts. To start it, send a message in a new task.
* Changed the tools in Cowork's workspace. Scripts that import `uno`, `unoserver` or `pyoo` now need `libreoffice-python` instead of `python3`. Word 2003 XML files can show as XML or fail to convert. The Netpbm tools, such as `pnmtopng`, are removed.
* Changed some HTML, SVG and React files in tasks on your computer to show as code until you choose Show preview.
* Fixed a cause of files that Claude had just written inside Cowork's workspace on Windows coming back empty after a quit, an update or a restart of the workspace. Quitting can take a few seconds longer while the files are saved.
* Fixed one cause of Claude overwriting a file that another program had just created in a connected folder.
* Fixed, on Windows, most cases of Claude's shell commands saving a shortened copy of a file that another program just changed, or seeing a just moved or deleted folder as empty, and new files that Claude creates by appending reading as blank in a Documents folder that Windows keeps available offline.
* Fixed one cause of a file being deleted when Claude's shell commands changed only the letter case of its name in a redirected Documents folder on Windows. The command now reports success, but the name keeps its old letter case.
* Fixed Claude failing to save over a file whose name starts with an underscore on some mapped network drives on Windows.
* Fixed NumPy in Cowork's workspace sometimes returning wrong results when code used it from several threads at once, or crashing on a very large matrix calculation. Large matrix multiplications can now take longer.
* Fixed plugins failing to install or update when a marketplace keeps them in a separate public GitHub repository. In third-party deployments, `coworkEgressAllowedHosts` must allow `github.com`.

**3P**

* Added `codeSessionRetentionIncludeSshAndWsl` (default off): deletes idle SSH and WSL sessions from the computer, with no undo, 7 days past the `codeSessionRetentionDays` period, or usually 37 days if work waits or may still run. It can end Claude Code on SSH hosts.
* Added `replacesBuiltinTools` to `managedMcpServers` entries, so web fetch can get every page through an organization's own MCP tool. Set it on one server only, or web fetch turns off.
* Added `sshHostProgramsPreinstalled` (beta): the app runs the programs that it would install on a Linux SSH host only from a root-owned folder that you fill. Set it by device management. Fill hosts for each release before devices update, or they can't connect.
* Added an Accessibility group in Settings. Popups can stay on screen until you close them, and turning off Dynamic conversations keeps every message of a long chat on the page.
* Added details of recent app crashes and errors to the diagnostic report. Devices that block essential telemetry now log app crashes and some errors on the device, don't send them, and keep crash dumps, which can hold conversation text, on disk until they are logged.
* (breaking) Changed crash and error reports to go to claude.ai instead of Sentry. Blocking the Sentry hosts no longer stops them. To stop them, set `disableEssentialTelemetry` to `true`. To keep them, allow `claude.ai`. You can remove the Sentry hosts once every device has updated.
* Changed auto-compact in the Code tab: on a model with a 1M-token context window, Claude Code now compacts a long session near 400K tokens and shows a notice that says so. To keep 1M for that model, type `/autocompact 1m`.
* Changed `sonnet` to mean Sonnet 5.5 instead of Sonnet 4.5 with Vertex AI and Foundry, unless an `inferenceModels` entry has `anthropicFamilyTier` set to `sonnet`. That entry should name a current Sonnet that your account serves. With Bedrock, `sonnet` still means Sonnet 4.5.
* Changed `opus` to mean Opus 5.5 instead of Opus 4.6 with Foundry, unless an `inferenceModels` entry has `anthropicFamilyTier` set to `opus`. New Foundry sessions with no `inferenceModels` start on Sonnet 5.5. If an older Code conversation says the model isn't available, type `/model default`.
* Changed Amazon Bedrock with an API key or credential helper and no `inferenceModels`: new sessions with no saved model start on a geographic profile, such as `eu.`, where AWS lists one. AWS charges more for it, under a separate quota. To keep `global.`, list `global.` IDs in `inferenceModels`.
* Changed git entries in `allowedPluginMarketplaces`: the app copies files behind symbolic links, and the update fetches these marketplaces again, even at a pinned commit. A plugin whose folder or manifest is a submodule or a link it can't copy is left out. Use real files there, then update the pin.
* Changed Cowork and Chat where `allowedWorkspaceFolders` lists the home folder or a folder above it: `~/.claude/CLAUDE.md` and `~/.claude/rules` don't load. Put instructions for all Cowork tasks in Global instructions in Settings.
* Changed open chats, tasks and local Code sessions: after a change to Desktop's configuration, Claude Code's managed settings or `managed-mcp.json`, the next message usually restarts Claude Code and continues. A plugin change does too, for Code only on macOS. A task's background work can end.
* Changed connector calls: the app refuses a call to a tool that the connector's server didn't list when it last connected. If a reconnect brings renamed tools, start a new session. If it brings fewer tools, quit and reopen Claude once the server or gateway lists them all again.
* Changed session retention to keep a Code session past its retention period when its conversation history can't be cleaned up, and to try again about a day later, or sooner if the app restarts.
* Changed Cowork tasks where `otlpContentCapture` lists `assistantResponses`, `userPrompts` or `toolDetails`: Claude can now send you messages during a task. A collector that captures Claude's responses gets each message as a response. `toolDetails` alone records only the message's length.
* Changed `claudeAiImport.exportEnabled`: an export now also holds designs and slide decks (beta). Import brings them, without comments or script-saved data, if the new computer allows them and the user chooses "Import as my own". Removing that import deletes them, with any changes made since.
* Changed Cowork's workspace on Windows to take memory as it needs it, so it can start on computers that are low on memory. If memory runs out later, a command can fail after a long wait or the workspace can stop, usually with no message about memory.
* Removed the Beta label from `skillScanningEnabled`. Skill scanning is generally available, and it stays off until an administrator turns it on.
* Improved sign-ins that can't renew themselves. The notice at the bottom of the window stays until you sign in. A turn on an SSH host or in WSL can wait up to four minutes for an identity provider sign-in, and work left running on SSH hosts reconnects after you sign in at launch.
* Improved prompt caching in Cowork with Bedrock, Vertex AI, Foundry and gateways. The instructions that every task shares are now cached apart from each task's own instructions, so a new task can reuse them.
* Fixed remote MCP faults: a connector with no `oauth` setting not using its stored sign-in, Connect not starting a new sign-in after a refused token, Disconnect missing where a sign-in is needed again, and tool calls failing when the structured result is a list or a single value.
* Fixed AWS sign-in with an AWS profile failing on networks that inspect TLS traffic. The sign-in now trusts the certificates installed on the computer, unless you name your own certificate file, such as with `ca_bundle` in the AWS profile. Restart Claude after installing a certificate.
* Fixed Claude in Chrome reporting that it isn't connected on macOS 27 with the Enterprise Admin Console. Where Claude in Chrome is on and the app finds the extension in Chrome or Edge, the app adds its native messaging host file for that browser, unless IT installed one for all users.
* Fixed conversations failing at every message after a gateway or provider rewrote an API error about Claude's earlier thinking. On a 400 or 422 error with no known cause, the app now sends the request again, then again without that thinking, so a refused message can reach the gateway three times.
* Fixed Test connection in the Setup window not testing Vertex AI, and timing out on some first Amazon Bedrock setups. With a Vertex AI credentials file or Application Default Credentials, the test now sends one request to a model in your list, which Google Cloud bills.

**v7.37095.0**

2026-11-24

Bundled Claude Code version: 2.1.331.

For administrators of SSH hosts: SSH helper version edb2ad3a106edb03d3c0ac4bde42f95ac690d975. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Changed how plugin hooks run on macOS in Cowork and Chat, and in the Code tab of third-party deployments. Some hooks can now block actions that they didn't block before. Test your plugins' hooks on one Mac with this version before other computers update.
* Changed Python desktop extensions to keep packages and downloaded Python in Claude's data folder, so the app downloads these files again after this update. A computer that can't reach a package index or Python downloads can fail to install, reinstall or start such an extension until it reaches them.
* Removed picture-in-picture for videos in pages shown in the app, including the built-in browser.
* Fixed Cowork failing to start on Windows when FSLogix profile rules exclude the app's download folders.
* Fixed updates asking standard users for an administrator password on Macs where Claude was installed from the PKG of version 5.1231.0 or later. In third-party deployments, this needs the PKG of this release or a later one.
* Fixed tool calls to local MCP servers set up in the app failing with "Request timed out" after 60 seconds in Code, in Cowork and, in third-party deployments, in Chat. In Cowork and Chat, a call can now run for up to 3 minutes by default.
* Fixed unsaved work, such as an edit in the Files pane, being lost without a warning when quitting while Claude works, relaunching to update, or reloading the window.
* Fixed an open incognito chat being lost when Claude restarted by itself to install an update. The update now waits, for up to 72 hours by default, and Claude asks before it quits.
* Fixed an imported session losing its files for good when the app quit while copying them from another Claude install or profile on this computer. The next import now copies that session again with its files. An automatic import does this at the next launch.
* Fixed the Mac app freezing when a network share that holds an open project folder stopped responding, or crashing when that share disconnected. Also fixed a freeze of several minutes when a share disconnected while the Code tab was listing a folder on it.
* Fixed Chat and Cowork showing a generic error on Windows when security software blocks Claude Code.
* Fixed having to sign in again on Windows after restarting to update soon after signing in.
* Fixed typing in another app going nowhere on Windows after Claude updated itself while minimized.
* Fixed the app showing no message when an update that you started from a button in the app failed to download.
* Fixed files with the same name, dragged in together on macOS, all attaching with one file's content.
* Fixed Claude quitting on macOS when you pressed Cmd+Z in Quick Entry after pressing Esc or sending a message.

**Code**

* Added a warning before deleting a session that has no folder, naming the files that would be lost with it.
* Changed the Claude Code version that SSH hosts need to 2.1.331. If you install Claude Code on your SSH hosts yourself, or serve it from your own mirror, add 2.1.331 before computers update. Until you do, updated computers might not start or reach SSH sessions on those hosts.
* Changed the SSH helper version that SSH hosts need (shown above). If you install the helper on your SSH hosts yourself, or serve it from your own mirror, add the new version before computers update. Until you do, updated computers might not start or reach SSH sessions on those hosts.
* Changed `disableRemotePreviewScripts` and `disableBrowserExternalNavigation` in Claude Code's managed settings to also cover the Files pane, which shows SSH and WSL `.html` files as code where either is `true`. In a new settings file, add `"parentSettingsBehavior": "merge"` to keep Desktop's policy.
* Changed Code sessions where `syncClaudeAiSkills` or `syncClaudeAiPlugins` is `false` in Claude Code's managed settings. They usually start without the skills or plugins that key syncs, including required plugins and their hooks. Third-party deployments don't get this content.
* Changed local Code sessions to save no file snapshots where `fileCheckpointingEnabled` is `false` in Claude Code's managed settings. Rewind then restores only the conversation.
* Fixed a session reopening empty or on the earlier conversation, or a new fork going missing, when the app crashed or was force-quit right after a first message, a message sent after `/clear` or a rewind, Undo rewind, or a fork.
* Fixed some cases of Rewind undoing another chat's edits in the same folder: a side chat now rewinds only its conversation, and the main session restores no files while a side chat is working. A second rewind or message edit in a row now says that it leaves your files as they are.
* Fixed Stash and Discard in the "Uncommitted changes" dialog deleting ignored files that had taken the place of a committed file or folder, and Stash undoing edits to files marked assume-unchanged without saving those edits. The dialog now stops and names the files.
* Fixed open files becoming read-only, and unsaved edits unsavable, after choosing a folder for a session that started without one.
* Fixed local worktree sessions started from another branch comparing with, and opening their pull requests against, the default branch. The fix needs that branch to be on GitHub and a signed-in `gh`.
* Fixed some SSH connections failing with "Claude Code won't start" where Claude Code on the host is slow to start the first time, and the SSH sign-in dialog closing before the sign-in had been tried.
* Fixed some SSH sessions in the Mac and Linux apps stopping to wait for you after a short network drop while you were away, on hosts that allow one session per connection and ask you to sign in yourself.
* Fixed an idle Terminal tab ending the whole SSH session on some Linux hosts that log out idle terminals. The fix applies in the Mac and Linux apps when the app can sign in again directly and without a prompt, so not through a jump host or `ProxyCommand`.
* Fixed clicks in the iOS Simulator pane doing nothing when the mouse was still moving as you let go, and Claude's first tap being lost or delayed after Claude launched an app on a simulator whose pane was not open yet.

**Cowork**

* Changed shell commands to refuse new hard links in connected folders. `ln`, `cp -l` and `git clone --local` fail in those folders. `cp -a`, `rsync -H`, `tar x` and a `mv` into one of those folders report an error and bring only one name of each hard-linked file. Copy a file instead of linking it.
* Fixed a file on a mapped network drive or an exFAT or FAT32 disk being deleted on Windows when Claude saved over it while another program or task had it open.
* Fixed automatic cleanup that could delete working files of another account's tasks on the same computer when Cowork's workspace disk ran low. Also fixed Free up space and retention periods leaving part of a task's files behind when deleting the task. Files left by earlier deletes stay.
* Fixed an issue that could leave the task list empty after launch or an account switch, or make deleting a task fail.
* Fixed earlier messages disappearing from long tasks on your computer after you edit a message or restart from one. This fix doesn't apply to third-party deployments.
* Fixed a task's commands failing after Cowork's workspace stopped unexpectedly, such as after the app was force quit on Windows. The next command now usually starts the workspace again.
* Fixed parts of a command's output going missing on Windows and Linux while the app was busy.
* Fixed the workspace being deleted and downloaded again when Claude's data folder is reached through a junction, symbolic link or disk mounted in a folder. The workspace still can't start on such a computer, so the error now names the folder that must be a regular folder.
* Fixed "Reinstall workspace" ending running tasks without asking. The app now offers to wait for Claude, as it does when you quit.
* Fixed the file preview in tasks on your computer showing "Not found" for a PDF, HTML or SVG file after you attached the file to the task. On Windows, the preview now also opens these file types from a mapped network drive.

**3P**

* Added Design and Slides (beta): people can make designs and slide decks with Claude and edit them in the app. Both are off by default. To turn them on, set `artifactsEnabled` and also `artifactsDesignEnabled`, `artifactsSlidesEnabled` or both.
* Added design systems (beta) for Design and Slides: Claude uses your brand's colors, type and logos. People add their own design systems in Settings. To offer design system plugins to everyone, list the plugins in `artifactsDesignSystemPlugins`.
* Added Code sessions over SSH to Linux and macOS hosts where you use Bedrock with a named AWS profile. Claude Code signs in with the host's own profile of that name, and this computer's AWS credentials are not sent. `sshHostAllowlist` limits which hosts people can open.
* Added Code sessions with no folder: the app makes a private folder. When a person deletes the session, the app deletes that folder and its files, usually a week or more later, even if `codeSessionRetentionDays` is shorter. When that setting deletes the session, the app usually deletes them at once.
* Added `CLAUDE_CODE_DISABLE_SHIP`, which the app sets to keep Claude Code 2.1.331's new `/ship` and `/steward` commands off. If your own launcher starts Claude Code and clears or filters the environment, make the launcher export `CLAUDE_CODE_DISABLE_SHIP=1` after it clears or filters.
* Added connectors, your own MCP servers and some of the app's own tools to Code sessions in WSL. The connectors, servers and tools run on Windows, not in the WSL distribution, under the same MCP settings and tool policy as in a local session.
* Added messages from Claude in the middle of a Cowork task, on supported models. Claude doesn't send these messages where `otlpContentCapture` includes `userPrompts`, `assistantResponses` or `toolDetails`.
* Added a one-line file with each release's bundled Claude Code version, from 6.28899.2 on, so that administrators of SSH hosts can read it from a script: `https://downloads.claude.ai/releases/win32/x64/<desktop-version>/claude_code_version`. Every platform's file says the same.
* Changed local Code sessions to update plugins automatically from marketplaces that have auto-update on in Claude Code. Updated hooks and MCP servers run from the next session without asking. A withdrawn plugin can be removed with its saved data. `allowedPluginMarketplaces` entries aren't affected.
* Changed local Code sessions to request Anthropic's plugin list from `api.anthropic.com` within ten minutes of starting. To stop that request and automatic plugin updates, set `disableAutoUpdates` or `disableNonessentialTelemetry` to `true`, or `userPluginMarketplacesEnabled` to `false`.
* Changed how Claude Code on Windows, outside WSL, reads `HKLM\SOFTWARE\Policies\ClaudeCode`. Like `managed-settings.json`, it can replace some Desktop managed settings; `"parentSettingsBehavior": "merge"` in each one you have usually prevents that. Claude Code won't start on invalid JSON in that key.
* Changed SSH sessions from Mac and Linux computers on Bedrock, Vertex AI, Foundry or a gateway: most plugins' hooks now run on Mac and Linux hosts as the SSH user, but aren't guaranteed to run. This doesn't apply with the Enterprise Admin Console or a Claude apps gateway that serves `code:` settings.
* Changed SSH plugin hooks: to stop them on an SSH host, set `allowManagedHooksOnly` to `true` in Claude Code's managed settings on that host. In a new settings file, add `"parentSettingsBehavior": "merge"` to keep Desktop's policy.
* Changed SSH plugin hooks: `allowManagedHooksOnly` set to `true` in Claude Code's managed settings on a person's computer keeps plugins' `hooks` folders off SSH hosts and stops those hooks on the computer. In a new settings file, add `"parentSettingsBehavior": "merge"` to keep Desktop's policy.
* Changed where Claude keeps the data of a new Claude profile on Windows 10 (21H2 and later) and Windows Server 2022, except in the Microsoft Store version: in `%LOCALAPPDATA%\Claude-3p`, outside the app package. Existing Claude profiles stay where they are.
* Changed live artifacts to ask for approval at each MCP tool call when `mcpPersistentAlwaysAllowEnabled` is `false`, unless you provide the server (`managedMcpServers` or an organization plugin) and set the tool to `allow`.
* Changed macOS updates to install with no administrator prompt for standard users, where Claude was installed from the PKG of this release or a later one. To stop updates, set `disableAutoUpdates`. Where a configuration server is in use, that server must send the key too.
* Changed Cowork and Chat: when a plugin in the system `org-plugins` directory and a person's own plugin have the same name, the app loads only the plugin in the `org-plugins` directory.
* Fixed Claude being unable to open attachments and files it had created in chats and tasks started before an update, where a Claude profile is kept inside the app package, as existing Claude profiles on Windows Server 2022 are.
* Fixed Claude staying closed after an update on Windows Server. Starting with the next update, it opens again by itself through a short-lived Task Scheduler task.
* Fixed Chat and Cowork showing "Something went wrong" when a usage, spend or token limit stopped a reply. Limit and billing errors no longer offer Go back, which cleared the interrupted reply.

**v6.28899.6**

2026-11-20

Bundled Claude Code version: 2.1.330.

For administrators of SSH hosts: SSH helper version e7672c0ae0f00f48e6a334d0647132f6490a5f6c. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* No user-facing changes.

**Code**

* Added message styles and sound to plugin themes. Sound plays only after you press the speaker in the session's title bar.
* Changed the Claude Code version that SSH hosts need to 2.1.330. If you install Claude Code on your SSH hosts yourself, or serve it from your own mirror, add 2.1.330 there before computers take this update. Until you do, updated computers can't start SSH sessions there and may not reach running ones.

**Cowork**

* Changed attachments on Windows: a file encrypted with EFS is no longer attached from a local drive other than the app's data drive, or from some sync folders. The app says it couldn't attach the file. The message or scheduled task goes ahead without it, and Claude is told.
* Changed connected folders on macOS and Linux to stay closed while the app can't open a folder that it has to check. Meanwhile, where file tools run on your computer, as in third-party deployments, tasks with a connected folder don't start. The error names the folder to fix.

**3P**

* Added `/resume` in a new SSH session on Amazon Bedrock, to continue a Bedrock-only Claude Code terminal session on the host. The session is copied to this computer.
* Changed new recurring tasks in a Code session, such as `/loop`, to run for up to 30 days instead of 7. On an SSH host they can keep using your provider with the app closed. Setting `scheduledTasksEnabled` to `false` turns off all scheduled tasks from each session's next start.
* Fixed the Cowork workspace failing to start, and organization plugins not loading, on Windows versions that keep Claude's data inside the app package, such as Windows 10 and Windows Server 2022.
* Fixed imported Code sessions being deleted without notice soon after the import when their last activity was older than `codeSessionRetentionDays`. The period now counts from the import, or from later activity.

**v6.28899.2**

2026-11-19

Bundled Claude Code version: 2.1.328.

For administrators of SSH hosts: SSH helper version e7672c0ae0f00f48e6a334d0647132f6490a5f6c. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* Changed Claude Code's managed `allowedMcpServers` and `deniedMcpServers` back to how they were before 6.6395.0. In Chat and Cowork they don't apply to servers under Settings > Developer, so stopped servers run again. To apply them there, set `desktopMcpServersListScope` to `all` where you set them.
* Changed `PostToolUse` hooks in Claude Code's managed settings to no longer run for tool calls refused before the tool started, so logs that these hooks write lose those entries.
* Changed text typed while a page is loading to be cleared if you switch organization in another window. A first message that is waiting to send isn't sent, and a notice says so.
* Improved recovery from a failed Claude Code download: the app tries again on its own within minutes instead of waiting for a restart.
* Fixed a likely cause of brief freezes on Windows PCs with no Claude Code managed settings in the registry. If you add them, the app's own checks, such as allowed SSH hosts, can take about 6 hours to see them, not 30 minutes, unless the app is fully quit and reopened.
* Fixed a message in Chat or Cowork looking sent and then disappearing when you pressed Stop before Claude had read it. It now shows as Stopped, with Retry.
* Fixed Claude on Linux turning off hardware acceleration and showing a crash notice after a logout or shutdown.
* Fixed Claude staying closed after an update on Windows Server. Starting with the next update, it opens again by itself. This fix doesn't apply to third-party deployments.
* Fixed file previews and live artifacts: right-click opened no menu, pages stayed small when the app was zoomed in, Find showed no results after clicking in, and the keyboard could get stuck. F6 now returns to the app.
* Fixed MCP servers added to `claude_desktop_config.json` while the app is running being removed again, and a brief network error interrupting replies and uploads in progress.
* Fixed plugins turned on in Claude Code's managed settings on the device never installing when they have their own git repository. Sessions now fetch them in the background, unless nonessential traffic is off (`disableNonessentialTelemetry` in third-party deployments). This adds git and npm traffic.
* Fixed Quick Entry messages sometimes being lost without notice when sent while the main window was loading.
* Fixed remote MCP servers staying disconnected after a long outage such as a VPN drop. Most https servers are now retried in the background for about a day. In third-party deployments, this doesn't cover servers in `managedMcpServers`: the app tries those again when they're next used.
* Fixed sessions failing to start on Windows when the organization sets hundreds of tool rules, allows marketplaces with very many plugins, or a session has very many saved approvals.
* Fixed the window freezing when opening, resuming, or hovering a Code session or local Cowork task that contains very large connector results.

**Code**

* (breaking) Changed SSH sessions to ignore a project's plugin settings on your computer. Project- and local-scope plugins no longer reach the same path on the host (install them there or at user scope), and user-scope plugins the project turned off now do, unless managed or user settings stop them.
* Changed `allowedWorkspaceFolders` in local sessions so that Plan mode works. Claude can now read plans in Claude Code's `plans` folder, and write them there in Plan mode, though that folder is outside the listed folders.
* Changed Auto mode to ignore allow rules that run any package, such as `Bash(pnpm dlx *)`, so its safety check decides those commands. This covers `pnpm dlx`, `npm exec`, `yarn dlx`, `bun x` and `pnpx`. A rule that names the package, such as `Bash(pnpm dlx cowsay:*)`, keeps working.
* Changed files that Claude creates over SSH or WSL to follow a stricter login-shell umask. Other accounts may be unable to read them.
* Changed local file previews. Claude no longer runs code in a PDF, picture or video, and only looks at PDFs. Sites that an HTML or SVG file embeds or calls show as signed out. If Claude opened the file, it loads web content and follows links only after you choose Load web content or open it yourself.
* Changed sessions to start without environment variables that can change how Claude Code loads. The environment editor names any you saved and says where to move them.
* Changed SSH sessions saved in Auto, Accept edits or Bypass permissions to stay in Plan or Manual at launch if they moved there while the app was closed.
* Changed SSH setup to not connect to a Linux, macOS, or Git Bash host whose login wrapper, `ForceCommand`, or startup file drops or changes the first line that setup's first command prints. A banner printed before that line doesn't cause this. `ssh.log` on your computer shows what came instead.
* Changed the built-in browser so Claude can't use claude.ai or artifact pages in Code sessions at organizations with zero data retention for Claude Code. This doesn't apply to third-party deployments.
* Fixed a new session sometimes running an MCP server that had just been removed from `~/.claude.json`, when the app could not read that file. This fix doesn't apply to third-party deployments.
* Fixed edits on Sonnet 4.6, Opus 4.7 and newer models failing with "File has not been read yet" after a long conversation is compacted, for an unchanged file outside the project that Claude had already read in full.
* Fixed shell commands in zsh stopping with a "not found" error at a word that starts with `=`, such as `[ a == b ]`.
* Fixed SSH sessions failing to start with "The proxy setting isn't a valid URL" on a host whose `https_proxy` or `HTTPS_PROXY` is a host and port with no `http://` in front.
* Fixed the Terminal, Changes, Files and Rewind keyboard shortcuts doing nothing in a session opened in its own window.
* Fixed WSL sessions starting a `wsl.exe` process for every folder when listing files, which could slow down or freeze the computer.

**Cowork**

* Changed Record a skill to stop recording when the screen locks, the computer sleeps or, on Mac, you switch users. The recording waits for you to choose Done or Discard, and is discarded after an hour.
* Improved how soon a new task is saved, which makes it far less likely to go missing from the task list if the app closes unexpectedly just after the task was started.
* Improved steps that Auto mode stops: the collapsed step now says "Blocked", the line above a group of steps counts them, and a blocked file or agent step opens to show why.
* Fixed "Not enough disk space" appearing on macOS and Linux when the workspace update would have fit.
* Fixed a case where the workspace failed to start, and the app could restart to download and set it up again, after the computer went to sleep while the workspace was starting.
* Fixed Claude not finding your plugins and skills in scheduled tasks, and in other Cowork tasks that aren't open on screen, in third-party deployments.
* Fixed Claude reinstalling its workspace and restarting on Windows when the computer didn't have enough memory.
* Fixed Cowork and Chat failing at every start where `disableSideloadFlags` reaches Claude Code but the app can't read it first, as with a policy helper. A card now says so, and Try again continues without the desktop's plugins.
* Fixed Cowork sometimes failing to start on slower Windows and Linux computers.
* Fixed deleting a single Cowork task sometimes leaving part of its conversation on the computer.
* Fixed Global instructions opening empty and overwriting the saved instructions when the file could not be read.
* Fixed tasks on Windows sometimes failing to start when a task folder was briefly locked or unreadable.
* Fixed the workspace download failing when the computer went to sleep several times before it finished, and starting over when an app update was installed before it finished.

**3P**

* (breaking) Changed Auto mode, Code's default, on Gateway connections: your gateway's provider now runs the safety check. If no result comes back, Code waits five minutes for someone to pick Continue, then ends the turn. [Check your gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md#gateway-requirements-for-auto-mode-checks), or [set `inferenceGatewayAutoModeServerChecks` to `false`](https://claude.com/docs/third-party/claude-desktop/gateway#turn-off-server-side-auto-mode-checks).
* Changed Auto mode where a Claude apps gateway serves your settings: sessions use the provider's check. Don't add `inferenceGatewayAutoModeServerChecks` to `gateway.yaml`, or the gateway won't start. To avoid the check, set `autoModeEnabled` to `false` in each policy, which turns Auto mode off.
* Changed Auto mode requests on Gateway connections to carry session details such as rules, folder paths, a user name and Git state. If the gateway refuses them with a 401 or 404, the turn fails. `false` in `inferenceGatewayAutoModeServerChecks` avoids this until Claude Code drops the built-in check.
* (breaking) Changed `userPluginMarketplacesEnabled`: when it's off, plugins kept in skills folders usually no longer load, so their hooks and servers stop. `/plugin-authoring` is off too. Plain skills still load. Only a local session with such a folder and no launcher shows a notice.
* Changed SSH sessions left running through this update where `userPluginMarketplacesEnabled` is off: Claude's questions and prompts go unanswered. When someone opens or messages a session, Claude Code restarts, and a running tool call and background shells are lost. Let work finish before updating.
* Added `autoModeRules`, which tells Auto mode in Cowork and Code what your organization trusts and what to block or allow. A model applies these rules, so a block isn't guaranteed. To keep the built-in rules, start each list with `$defaults`. A malformed value turns Auto mode off until you fix it.
* Added `sshHostSandboxUnavailable` (beta). Set it to `refuse` to stop new SSH sessions on all Windows hosts, and on other hosts where Claude Code's sandbox can't start. The key's help lists the cases it doesn't cover.
* Added an "Allow for all tasks" choice for tools of a plugin's remote MCP server, in Chat and in Cowork's Manually approve mode. It also covers unattended scheduled Cowork tasks, unless `mcpScheduledTaskApprovalLifetimeDays` is set. To turn it off, set `mcpPersistentAlwaysAllowEnabled` to `false`.
* Added Auto mode as a choice for Opus 4.6 and Sonnet 4.6 with Bedrock, Vertex AI, Foundry or a Claude apps gateway. People can pick it in Code, and in Cowork where `autoModeEnabled` is `true`. It isn't the default on these models. Setting `autoModeEnabled` to `false` ends Auto mode on every model.
* Changed `chatSessionRetentionDays` and `coworkSessionRetentionDays`: soon after updating, the app can permanently delete idle chats, with their artifacts, and Cowork tasks that older versions kept. To keep them, before updating, set all three periods to 3650 days in the configuration that sets them.
* Changed `chatSessionRetentionDays` and `coworkSessionRetentionDays`: when both are set, the app can also delete folders left by chats and Cowork tasks it has no record of, for example if the app stopped in a task's first seconds. A folder is deleted once it is unchanged for the longer of the two.
* Changed `chatSessionRetentionDays`, `coworkSessionRetentionDays` and Free up space: an idle chat or Cowork task no longer lasts one more period each time a person turns a connector or tool on or off. Renaming, pinning or moving it to a project no longer counts as activity. Sending a message does.
* Changed `egressProxyPacUrl` and system PAC files in local Code sessions, except on the Claude API. Where the script answers `DIRECT` for a GitHub host, tools can now skip your proxy, and fail if your firewall blocks GitHub. To keep a host on the proxy, have the script return your proxy for it.
* Changed `mcpPersistentAlwaysAllowEnabled`: when it's `false`, Claude now asks again before it reads or acts on a saved private-network site in the built-in browser.
* Changed `otlpResourceAttributes`: a `service.name` set there now replaces `claude-code-desktop` in what Code sessions send to your collector. Dashboards that filter on the old name stop matching. Cowork and Chat still send `cowork`.
* Changed Auto mode in Cowork on macOS and Linux. Where `autoModeEnabled` is `true`, its safety check, not an approval card, now decides whether Claude can save a skill, request a folder or change a scheduled task. A folder outside `allowedWorkspaceFolders` is still refused. Windows keeps the card.
* Changed Plan mode, which Claude can enter by itself, on Opus 4.6 and Sonnet 4.6 with Bedrock, Vertex AI, Foundry or a Claude apps gateway. Auto mode's safety check now decides on shell commands instead of asking. To keep prompts, set `autoModeEnabled` to `false`. That ends Auto mode on every model.
* Changed scheduled Cowork tasks to stop at 10,000 turns instead of 100, so long tasks can finish. A task stuck in a loop can use far more tokens on your provider. `inferenceMaxTokensPerWindow` with `inferenceTokenWindowHours` stops it, but cached tokens don't count toward that limit.
* Changed the built-in browser (`builtinBrowserEnabled`) where Auto mode is available: each click and drag now goes to Auto mode's safety check, in every permission mode. Your provider runs each check, which adds usage. A click is refused if the check gives no verdict.
* Changed the built-in browser in Cowork (`builtinBrowserEnabled`) to hide recognized password, one-time code, card and Social Security number fields from Claude. Screenshots show grey boxes, and page text leaves them out. It can miss fields, and screenshots still show numbers that a page prints.
* Changed the Up arrow in an empty message box to move focus to the last message in Chat and Cowork. Cmd+Up (Ctrl+Up on Windows and Linux, after Insert+3 with JAWS) now brings back the last prompt.
* Changed what happens when a person's MCP server from `claude_desktop_config.json` or an extension has the same or a similar name as your organization's. Your organization's server is now used in Chat, Cowork and Code. The person's stays off, and the app says why. Renaming it there brings it back.
* Improved recovery from "Prompt is too long" in Cowork, Chat and Code when one reply's tool results overfill the context window. Claude now compacts without the largest results and goes on, or the next message works. Scheduled tasks, very large PDFs and some gateways can still end the session.
* Improved the error people see when they click Connect on a managed connector's page and your server answers with HTTP 403. If the response body is a JSON-RPC error, the error can now show its message, so you can tell them whom to ask. Any other body shows the usual error.
* Fixed `allow` not removing the prompt for MCP tools of plugins from `allowedPluginMarketplaces`, in Chat and in Cowork's Manually approve mode. Set it in `orgPluginSettings` or a `policy-only` entry under the server's exact name. An `allow` already set applies when you update, so check yours first.
* Fixed responses from a gateway being cut off after about 5 minutes of silence, however high `inferenceStreamIdleTimeoutSec` was set. On the Code tab, values above 900 seconds add nothing.

**v6.6395.1**

2026-11-18

Bundled Claude Code version: 2.1.326.

For administrators of SSH hosts: SSH helper version 13047a5194346a68538f5525406bf5f861013d73. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v6.6395.0**

2026-11-17

Bundled Claude Code version: 2.1.326.

For administrators of SSH hosts: SSH helper version 13047a5194346a68538f5525406bf5f861013d73. SSH host launcher contracts: 1 (sessions), 2 (plugin commands).

**General**

* (breaking) Changed Claude Desktop on macOS to ignore a user-level configuration profile where a machine (computer-level) profile exists. Before updating, move settings you still need, including retention periods, to the machine profile. Afterward, the diagnostic report lists the settings lost.
* Changed approval shortcuts to need a second press when keyboard focus is outside the approval card. The first press moves focus to the button. Press the same key again after a moment to confirm.
* Changed local MCP servers added under Settings > Developer: Claude Code's managed `allowedMcpServers` and `deniedMcpServers` now apply to them in Chat and Cowork too, not only in Code. A refused server stops after the update, and a notice says so.
* Changed sessions to wait for the Claude Code download after an app update, instead of starting a much older copy left on the computer. In third-party deployments only Code sessions wait, and an older copy still starts if the download doesn't finish in time.
* Removed the Transcript text size setting. Transcripts now read at one size. Use zoom to make them larger.
* Fixed dictation sometimes dropping your last words after you stop it.
* Fixed keys and pastes being entered twice on macOS, in Claude and sometimes in other apps, while another app was intercepting Claude's keyboard input.
* Fixed MCP servers added in Claude Desktop, and desktop extensions, staying available in open Cowork and Code sessions after an admin turned them off in the admin console. This fix doesn't apply to third-party deployments.
* Fixed menu shortcuts doing nothing or showing the wrong keys on German, French, Swiss and other non-US keyboard layouts on macOS and Windows, and letter shortcuts such as Ctrl+K doing nothing on Russian, Greek, Arabic, Hebrew and Thai keyboards on Windows and Linux.
* Fixed React and Mermaid file previews loading forever when the network blocks the preview host. After 20 seconds they now name the host and offer View source and Try again.
* Fixed the app ignoring Increase contrast on macOS and contrast themes on Windows. A change to the setting takes effect the next time the app starts.
* Fixed update problems: Check for Updates saying nothing when a download failed, some updates that Windows refused not being retried after the computer restarts, a failed newer download putting off the automatic restart, and one cause of Macs coming back on the same version after an update restart.
* Fixed windows on macOS 27 sometimes staying frozen or blank after switching between windows that cover each other.

**Code**

* Added iPhone Duo support to the iOS Simulator pane: test your app on an iPhone Duo simulator and fold it closed, half open, or open. Requires Xcode 27.1 or later (not yet in third-party deployments).
* Changed admin restrictions on the built-in browser and saved SSH passwords to be remembered from an earlier launch, so they hold while your organization's settings load or can't be reached. This doesn't apply to third-party deployments.
* Changed Auto mode to ignore some wildcard shell allow rules, such as ones that name no program or that start with `$HOME`, in managed settings too. The safety check then decides those commands.
* Changed sandboxed shell commands: after each one, a symlink that appeared in a repository's `.git` folder during the session is renamed to `.<name>.claude-sandbox-quarantine-<id>`, or deleted if the disk is full or the name too long. To keep one, rename it back once no session uses the repository.
* Changed worktree sessions to stop updating your local base branch, and your checkout's files with it, in the background. Use `git pull` to update that branch.
* Fixed "Archive all" and "Delete all" ending an SSH task that was still running after the app quit or updated, with no warning.
* Fixed a case where the iPhone Duo simulator ignored taps shortly after the phone was closed.
* Fixed a half-written reply being lost when the app quit while Claude was responding.
* Fixed an automatic archive deleting new, uncommitted files written in a session after its pull request merged.
* Fixed Auto mode being offered again at launch when your organization turned it off and its settings couldn't be loaded. This fix doesn't apply to third-party deployments.
* Fixed messages queued before quitting occasionally going missing after the app restarts.
* Fixed resumed sessions losing earlier conversation history when Claude Code ran low on memory, and losing recent turns after a crash when the previous turn ended with an empty reply.
* Fixed Settings > Storage offering to remove a worktree with a detached HEAD, which could lose commits that aren't on any branch.
* Fixed SSH sessions losing their conversation, and the message you had just sent, when Claude Code was started on a host whose home folder was not back yet.
* Fixed the app deleting the files a session with no folder left behind after it moved to a folder.
* Fixed the last words of a dictated message being left out when it was sent with the microphone still on or right after stopping it.

**Cowork**

* Added a prompt on macOS to keep a folder connected to a cloud session when the folder is renamed or moved, so you don't have to connect it again.
* Changed the card where Claude asks to delete a scheduled task: it now warns that sessions the task started may be removed too, and Delete needs a click instead of Enter.
* Changed website permission cards to show Deny first and the main Allow button last, so the first button that Tab reaches is now Deny.
* Removed Ghostscript, so Claude can no longer convert or render `.eps` and `.ps` files, or run `gs`, `ps2pdf` or `pdf2ps` (for example to shrink a PDF).
* Fixed computer use on macOS often refusing clicks and typing when it could not read an app's window, and refusing Command-A in the file name box, forward delete, shift-click and the expand arrow while a Save dialog is open. Input is still not sent to an app that is not responding.
* Fixed Cowork asking for a new sign-in when a firewall, proxy, or VPN blocked the sign-in request.
* Fixed scheduled tasks' attached files: the automatic move to the cloud skipped some tasks, cloud tasks couldn't read a file after it was attached to another chat, and removing an unreachable trusted folder took files from other tasks. On Windows, a task with a web download can still stay local.
* Fixed shell commands stopping after about 3 minutes when Claude asked for a longer time limit, up to 10 minutes.
* Fixed some tasks showing "This page ran into a problem" each time you opened them, when their saved history held an incomplete entry.
* Fixed tasks on Windows showing "Something went wrong" instead of starting when many plugins are enabled.
* Fixed the app sometimes quitting and relaunching itself on Windows and Linux when Cowork was slow to start.
* Fixed the built-in browser carrying on with its remaining batched actions after you stop a cloud task.
* Fixed the workspace failing to start: on Windows after its virtual machine had stopped unexpectedly, and with "Claude Code setup failed" when the computer blocked the app from rewriting an unused file in its data folder.

**3P**

* Added a side panel in Cowork and Chat that keeps a connector's interactive app open next to the conversation.
* Added an automatic restart for tasks on Linux SSH hosts. If the app closes in a crash, an update or similar and Claude Code ends mid-task, the app restarts it when it next reaches the host. It continues in the saved permission mode, with nobody at the computer. A normal quit prevents this.
* Changed `allowedWorkspaceFolders` in local Code sessions: Claude can now use the Read tool on a long tool result that its own session saved, though that file lies outside the listed folders.
* Changed `builtinToolPolicy` and `disabledBuiltinTools` to use the tool name `SetGoal` in place of `ProposeGoal`. Entries that say `ProposeGoal` are still accepted.
* Changed `remoteFileDownloads` (beta): when unset, it now allows all but blocked file types from SSH hosts and WSL in Code. Device policy for this app, a configuration server, Admin Console or managed Claude Code settings keep it `limited`. A script-installed file doesn't, so set `limited` in it.
* Changed an `environment` list under `autoMode` in Claude Code's `managed-settings.json` to replace the built-in entries, as it does in a terminal, so Auto mode may judge some actions differently. To keep those entries, add `"$defaults"` to the list.
* Changed Code-tab preview pages to follow `coworkEgressAllowedHosts` while `builtinBrowserEnabled` is off, its default. With a list other than `*`, even an empty one, content from unlisted hosts stops loading and a notice says so. Loopback addresses always load. An unset list changes nothing.
* Changed first-time sign-in where Claude Code's managed settings, such as `forceLoginMethod`, restrict it. Someone with no third-party setup yet can't use a Claude API key, and can't use Claude Console sign-in if those settings require another method. Setups in use and other providers keep working.
* Changed SSH sessions to skip an `mcp_tool` hook that calls a `managedMcpServers` server on the person's computer. The action then gets only the usual permission check. To keep the hook, set the tool's exact name to `allow` in the server's `toolPolicy`. Cowork and Chat then stop asking for that tool.
* Changed the `.mobileconfig` export in Setup to a machine (computer-level) profile. On a Mac with a machine profile, Claude now ignores a user-level profile. A connection set only at user level stops working, and Claude usually opens the claude.ai sign-in page. Move it to the machine profile first.
* Changed the token limit set with `inferenceMaxTokensPerWindow`, and the figures in Settings > Usage, to also count Auto mode's built-in safety check and requests that were stopped. People reach the limit sooner, most of all in Auto mode.
* Removed the 100 MB limits on project files, attached files and output files in an export (`claudeAiImport.exportEnabled`). An export can now hold up to 20 GB of files, the most an import accepts. A file or sub-folder that can't be read no longer leaves out all of a project's files.
* Fixed "Merge into existing" leaving an imported project's memory behind. The memory now comes into the project that you keep. Projects already merged on an earlier version don't get that memory back.
* Fixed `autoModeEnabled` turned off from a configuration server or Admin Console having no effect on a running app until a relaunch. Running sessions now leave Auto mode. The app still asks for a restart.
* Fixed `coworkSessionRetentionDays` and `chatSessionRetentionDays` deleting some Cowork tasks and chats up to one retention period late on Amazon Bedrock with IAM Identity Center and Vertex AI with Google sign-in. The app can delete overdue ones soon after the update. Free up space now offers them.
* Fixed `cp` being refused when copying a single file out of a read-only folder, such as a plugin's own folder or one that `allowedWorkspaceFolders` marks as read-only.
* Fixed a web filter's block page signing people out of AWS IAM Identity Center on Bedrock. When such a page stops a new sign-in, the app now names the AWS hosts to allow.
* Fixed remote connectors asking to reconnect when a network or proxy error kept their background sign-in renewal from finding the sign-in server. The app now keeps the sign-in and tries again.
* Fixed sessions with many images on Vertex AI stopping at the 30 MB request limit. Claude now compacts the conversation and goes on.
* Fixed SSH sessions on Linux and Mac hosts refusing file work under `allowedWorkspaceFolders`, or in a worktree after a reconnect, with the app closed or the computer asleep. The host now uses the folders the session started with, so a tighter list reaches a running session only when the app is back.
* Fixed Web search showing as "Blocked by your admin" under Connectors where your organization replaces it with its own search connector. A web tool listed in `disabledBuiltinTools` now has no row there, so Connectors doesn't show that it is off.

**v5.11492.5**

2026-11-13

Bundled Claude Code version: 2.1.325.

For administrators of SSH hosts: SSH helper version 87375cc7c944eb9d45c8d9267edc70a4b4827961.

**General**

* No user-facing changes.

**Code**

* Changed sandboxed shell commands on macOS and Linux: most ask first in Manual and Accept edits, and Auto mode checks many of them. A routine can stop at a prompt. To undo this, add `"autoAllowBashIfSandboxed": true` to the `sandbox` block of `~/.claude/settings.json`, creating it if needed.
* Changed sandboxed shell commands so that `git worktree add`, `move` and `remove` fail, as does a commit in a worktree the session was not started in or given.
* Changed some shell allow rules that name a variable, such as `Bash(NODE_ENV*)`, to stop matching, so those commands ask for approval.
* Changed workflows in local sessions to pause at your Claude plan's usage limit and continue after it resets, if the reset is within a day and Auto-continue when limits reset is on.
* Fixed a session staying busy after another of your sessions sent it the same message twice or many messages at once.

**Cowork**

* No user-facing changes.

**3P**

* Changed certificate checks: under a company CA that limits DNS names, a certificate with IP addresses but no DNS name is refused if its common name is an IP address or a domain the CA does not allow. Turns to such a gateway fail until its certificate lists an allowed DNS name.
* Changed most shell commands in Claude Code's sandbox (default on managed macOS and Linux) to ask first (see Code). To undo, add `"autoAllowBashIfSandboxed": true` to the `sandbox` block of its `managed-settings.json` (SSH: on the host). A new file needs top-level `"parentSettingsBehavior": "merge"`.
* Changed nothing about shell prompts in a deployment that runs every session on a server (not an SSH host) and none on the device: that server runs its own Claude Code, not the app's. Keep `autoAllowBashIfSandboxed` out of that server's managed settings, or it refuses to start sessions.
* Fixed sessions failing to start on Windows when the organization's managed settings are very long, for example a long model list or many allowed hosts.
* Fixed turns failing when a gateway answers with 403 for an expired token from a credential helper, or for a sign-in past its stated expiry. Claude now gets a fresh token and retries.

**v5.11492.2**

2026-11-13

Bundled Claude Code version: 2.1.321.

For administrators of SSH hosts: SSH helper version 87375cc7c944eb9d45c8d9267edc70a4b4827961.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v5.11492.0**

2026-11-12

Bundled Claude Code version: 2.1.321.

**General**

* Added Developer > Export Configuration Template, which exports ADMX and Profile Manifest policy templates for the settings of standard Claude Desktop, third-party inference, or both.
* (breaking) Changed the built-in browser and preview panes to send a client certificate only to sites that device management lists in `builtinBrowserClientCertificateHosts`. A site that requires one stops loading there until it is listed. Behind a proxy that asks for one on every site, use `*`.
* Changed `builtinToolPolicy`: `ask` rules with arguments, such as `Bash(curl *)` in Code or `Read(~/.ssh/**)`, now show the approval prompt on devices with their own Claude Code managed settings, unless those settings set `allowManagedPermissionRulesOnly`.
* Changed automatic restarts for updates on macOS to wait while the keychain is locked, for up to 72 hours. A locked keychain doesn't delay restarts timed by `autoUpdaterEnforcementHours` or `installedUpdateEnforcementHours`.
* Fixed a likely cause of brief freezes on Windows when opening a session or answering an approval after its notification had left the screen.
* Fixed Claude reopening as a blank window on Windows after it was closed while minimized.
* Fixed Claude Setup on Windows offering people without administrator rights an install that removes their working MSIX install of Claude; it now opens that Claude instead.
* Fixed Code and Cowork losing a Claude.ai sign-in when a company proxy or gateway answers its background renewal with a JSON error.
* Fixed edits to an artifact being lost when you left your chats or Cowork tasks within a few seconds of typing.
* Fixed the app on macOS restarting by itself after ten idle minutes to install an update while the keychain was locked, which left it unable to read its stored secrets until the next restart.
* Fixed the import from Claude (third-party) leaving out scheduled tasks, projects with no session, and accepted project instructions from a Claude Desktop export that the user confirmed as their own.

**Code**

* Changed Auto mode in local Code sessions: a session that Claude started can now start more sessions for its task with no approval, if Auto's check allows it. The limits are 10 per message you type and 5 at once.
* Changed local, SSH and WSL Code tab sessions, except scheduled runs, to ask before using a connector tool that the organization limits to "Needs approval" in claude.ai, in every permission mode. Outside Auto and plan mode the prompt can offer "Allow for this session". Not in third-party deployments.
* Changed SSH sessions on the built-in SSH library, including with `sshTransport` (beta) set to `builtin`: on Mac and Linux hosts, MCP servers from `claude_desktop_config.json` now run under Claude Code on the host, as they do over OpenSSH. They follow the host's MCP rules and stop with the session.
* Changed which `cleanupPeriodDays` the app follows: one set on the computer in Claude Code's managed settings now counts if server-managed settings set none and the person's own (default 30 days) isn't shorter. Not in third-party deployments.
* Fixed a rare case on Windows where ending an SSH sign-in could close an unrelated program.
* Fixed an administrator's `env` values for tool and workflow variables in Claude Code's managed settings being ignored in local sessions when the computer already set the same variable.
* Fixed local scheduled tasks and Remote Control sessions with no model of their own ignoring the `model` in an organization's Claude Code managed settings. Not in third-party deployments.
* Fixed most automatic SSH connects over the built-in SSH library sending phone sign-in prompts again and again while nobody is at the computer. These connects now try the SSH key alone, and a host that needs more waits until the person is back.
* Fixed new sessions starting in Manual when settings make Don't ask the default permission mode.
* Fixed Rewind saying a code restore had failed, and offering another try, while the first restore could still be changing files.
* Fixed SSH and WSL tasks staying interrupted when Claude Code was lost while an automatic message was waiting, and messages to an SSH task running while the app was closed waiting 30 seconds or longer; in most cases they now reach Claude at once.
* Fixed SSH sessions getting no worktree, and working in the real checkout, on hosts where Git is only on the login shell's PATH (nix, conda, Homebrew on Linux).
* Fixed SSH sessions getting stuck, asking for approval again, or running a connector's tool twice or late after the app quit, updated or lost its connection while the tool was being called.
* Fixed SSH sessions whose key stops being accepted redialling so often that the server blocked the computer's address, and sessions behind a proxy command or jump host that is slow after a wake staying on "Reconnecting" instead of reconnecting by themselves once you are back (Mac, Linux).
* Fixed the model menu offering models outside an administrator's managed-settings `availableModels` list when a user or project settings file listed others. Not in third-party deployments that set `inferenceModels`.
* Fixed Try again in SSH and WSL sessions sending the words "Try again" instead of your message, after Claude Code stopped before reading it.

**Cowork**

* Added Download to the menu of files from tasks that run on your computer, so you can save a copy wherever you choose.
* Changed connecting a folder by its path to a task that runs on your computer: Claude now refuses a path that goes through a link inside a folder such a task uses, if the link leads outside that folder. Choose the folder where it really is, not a link to it.
* Changed GitHub access in tasks with restricted network access to clone and fetch only. In these tasks, `git push`, Git LFS and SSH remotes no longer work. Deployments that use the organization's own model provider see no change.
* Changed what commands Claude runs can do on `registry.npmjs.org`, `registry.yarnpkg.com` and `crates.io`: downloads and `npm audit` still work, but publish, login and other requests are refused. Not affected: tasks whose Domain allowlist is "All domains", and third-party deployments.
* Improved ejecting external drives on macOS: Claude now tries to release a drive shortly after a command on it ends, so that you can eject the drive while Claude is open.
* Fixed a connected folder that you renamed, moved or deleted coming back as an empty folder the next time Claude ran a shell command.
* Fixed a Cowork task or third-party chat staying blank, with no reply or notice, after safeguards flagged a message.
* Fixed a task that kept asking before each web search after the administrator lifted an `ask` on web search.
* Fixed attached files missing from new copies of Cowork and Chat sessions from an earlier organization or another Claude profile, and file cards and files from earlier turns not opening in copies. Also fixed new imports from an export file failing at every message behind some inference gateways.
* Fixed Cowork tasks going missing on Windows 11 and later after Claude switched back to an earlier copy of its data. Third-party deployments are not affected.

**3P**

* Added `autoModeClassifierModel`, which chooses the model for Auto mode's built-in safety check in Code and Cowork. Actions your provider reviews itself don't use it. If unset, Claude Code chooses the model. A device's `CLAUDE_CODE_AUTO_MODE_MODEL` environment variable no longer counts in Code.
* Added `builtinBrowserClientCertificateHosts`: the sites that get a client certificate in the built-in browser and preview panes. Behind a proxy that asks on every site, use `*`. Only machine-wide device management can set it. On Linux, or as a Windows policy's only key, add it after updating.
* Added `deploymentLogo`, which shows your organization's logo beside the organization announcement. Paste a PNG image as a base64 `data:` URI. Update all devices before you put it in a device profile.
* Added `enforceConsoleSignInOrgList` (device profile only): when on with `forceLoginOrgUUID` set, only listed organizations can use Claude Console sign-in, so add your Console organization's ID first. Off or unset, others still work with a log warning. The block announced earlier now needs this key.
* Added `remoteFileDownloads` (beta), which controls which files users can download from an SSH host or WSL in Code sessions. When it is unset, users can download documents, images and small text files. Read its help before you set it in an MDM profile: devices can lose settings or WSL sessions.
* Added `sensitivityLabels` to the configuration reference. On the built-in Microsoft 365 entry of `managedMcpServers`, it blocks OneDrive and SharePoint files and Outlook email that carry the Microsoft Purview labels you list. Update first: versions before 5.1231.0 block only files, or nothing.
* Added a Minimize button to the Terminal, Browser, and side chat panes in the Code tab. The Browser pane has it only with `builtinBrowserEnabled` on.
* Added Mermaid diagrams for `mermaid` code blocks in replies and Markdown file previews in Chat, Cowork, and the Code tab.
* Added Web search and Web fetch under Connectors in the + menu and in Customize > Connectors. Each person can set either one to Always ask or Blocked, but can't loosen `builtinToolPolicy` or `disabledBuiltinTools`. On Bedrock, only Web fetch is listed.
* (breaking) Changed the built-in browser and preview panes to send a client certificate only to sites in `builtinBrowserClientCertificateHosts`. With `builtinBrowserEnabled` on, a site that requires one stops loading there until you list it. Gateway and connector connections are not affected.
* Changed `allowedWorkspaceFolders` on Windows SSH hosts: sessions and Claude's file tools now refuse a junction or folder link in an allowed folder that leads outside the list. To keep using it, add the folder it leads to.
* Changed `autoUpdaterEnforcementHours` and `installedUpdateEnforcementHours`: with no number set, the restart on macOS now waits while the keychain is locked, for up to 72 hours, so that a saved provider API key still opens afterwards. With a number set, a locked keychain doesn't delay it.
* Changed `claudeAiImport.automatic3pImport`: most Cowork and Chat sessions it copies from this version on now continue at the user's first message, with no "Continue this conversation?" prompt. Code sessions and sessions copied by earlier versions still ask.
* Changed a connector tool set to `blocked` through device management to take effect without a restart. At the app's next configuration check (every 10 minutes by default), open sessions refuse it. This covers connectors that the app itself connects to.
* Changed connectors on a Claude apps gateway: some people need to reconnect theirs once after this update. This can happen on a computer login that several people share, or on one that used another sign-in method before the gateway.
* Changed connectors that the app itself connects to: in Auto and bypass modes, a tool set to `ask` now shows the approval prompt whether the policy names the connector by name or by URL. In an unattended scheduled run, the tool does not run unless a person approves it.
* Changed the Code tab's model menu when `inferenceModels` is set: an `availableModels` list in a Claude Code settings file, managed or not, no longer greys out models, unless Claude Code's managed settings name a policy helper.
* Removed the in-app deprecation warning about `coworkTabEnabled`, `chatTabEnabled` and `chatAdvancedFileAnalysisEnabled`. Versions 4.16336.0 to 5.1231.2 can still show it from November 17, 2026. From 4.16336.0 on, the app stops reading these settings at 12:00 PM PT on December 17, 2026.
* Updated the help for `orgPluginSettings` and `managedMcpServers`: write a plugin server's name exactly as the plugin declares it, capitals included.
* Fixed `claudeAiImport.automatic3pImport` dropping Auto mode from scheduled tasks. From this version on, a copied task on Auto or Skip all approvals arrives on Auto. If the task was switched on, it runs in Auto. Cowork tasks need `autoModeEnabled` set to `true`. Code tasks need it unset or `true`.
* Fixed `claudeAiImport.automatic3pImport` leaving behind sessions imported from a file or folder, and projects and scheduled tasks brought from another computer with "Import as my own". Computers that already ran the copy get those projects and tasks at their next launch, with the tasks turned off.
* Fixed scheduled tasks copied by `claudeAiImport.automatic3pImport`: History now lists their earlier runs, and a Cowork task can open its own task folder when its prompt gives the full path. Tasks copied by earlier versions do not change.
* Fixed sessions stuck on "Authentication failed" after a slow sign-in refresh. Claude now asks you to try again in a moment and keeps your message.
* Fixed the Setup window showing Unified Claude on for a configuration that leaves only Code on. Until December 17, 2026, saving, exporting or importing such a configuration in Setup writes `desktopHome` as `off`.

**v5.1231.2**

2026-11-10

Bundled Claude Code version: 2.1.321.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v5.1231.0**

2026-11-10

Bundled Claude Code version: 2.1.321.

**General**

* Added run status to scheduled tasks that run on your computer, in Cowork and Code. A task's card can now say "Last run failed", "Last run failed, will try again", "Needs input" or "Didn't run", or why a run that is due hasn't started, such as "Waiting for its previous run to finish".
* Changed Claude on Windows so that it can stop at launch with the message "Claude could not start" when another program keeps using a file that Claude needs. When Windows starts Claude at sign-in, it stops with no message. Close other programs or restart the computer, then open Claude again.
* Changed Claude on Windows to keep its data in `%LOCALAPPDATA%\Claude-Data`: new installs start there (Windows 10 21H2 or later and Windows Server 2022, as on Windows 11), and existing data moves there on Windows 10 21H2 or later. The Microsoft Store version and third-party deployments are unchanged.
* Changed computer use on Windows to need the "Use system shortcuts" permission before it presses the Windows key with Tab, a number key or a symbol key.
* Changed file opening to refuse Windows file types that install or apply something at a double click (.msix, .appx, their bundles and encrypted forms, .msu, .ppkg, .xbap, .gadget, .sct, themes, styles and troubleshooter packs).
* Fixed a file sometimes being lost on Windows when two files with the same name were saved to Downloads at the same moment.
* Fixed an artifact in the side panel reloading when reopened within a few minutes of using Refresh on it, which could lose unsaved edits.
* Fixed an occasional crash on Linux when typing after the built-in browser was hidden.
* Fixed Claude being unable to read or act on pages in the built-in browser for some signed-in accounts until they signed out and in again.
* Fixed Claude Setup refusing to install with "Trusted app installs must be enabled" on Windows 11 24H2 and later where Windows itself allows the install. When Windows blocks apps from outside the Microsoft Store, the message now also gives the address of the Windows deployment guide.
* Fixed emailed sign-in links doing nothing when clicked again after a failed sign-in attempt.
* Fixed Run on startup not starting Claude at sign-in on Windows (Microsoft Store and other MSIX installs).
* Fixed scheduled task notifications saying "Scheduled task completed" when the run went on without a step. They now say "Scheduled task skipped a step" when the step needed your approval and nobody was there to give it, or "A safety check blocked a step" in Auto mode.
* Fixed the first "Sign in again" after a launch not renewing the Code tab's and Cowork's saved credentials.
* Fixed the saved sign-in being lost when a proxy answered its renewal with a "200 OK" of its own, and sessions failing to start while still signed in when a proxy or Wi-Fi portal answered a sign-in renewal with a web page.
* Fixed the window staying blank for a long time after a page stopped responding, on Windows and macOS.

**Code**

* Changed MCP servers added in the desktop app, desktop extensions included, to follow the MCP allow list, deny list and plugins-only setting in an administrator's Claude Code managed settings, in Code sessions on this computer. The session's MCP list says which servers are kept out.
* Changed SSH sessions on Mac and Linux behind several jump hosts: once a jump host has asked you for a password or code in this version, a dropped session no longer redials it over and over. It retries rarely and tells you to sign in.
* Changed the app on third-party deployments to stop updating your checked-out base branch in the background after it makes a worktree for a session. Use `git pull` to update that branch.
* Changed worktree sessions on SSH and WSL hosts: a folder whose `.git` Git can't use is now refused in most cases, and the card says why. Such a session used to start without a worktree.
* Fixed an SSH session that could miss a new sign-in made while the app was re-attaching to it, and stop later with an authentication error.
* Fixed deleting a session leaving files on disk: the oldest of over 1,700 earlier conversations, saved command output and temporary files after Claude moved to another folder mid-session, and on Windows the conversation file after the app had moved its data to a new folder by copying it.
* Fixed file edits on network paths (UNC shares, WSL folders, `/net` mounts) that could change only the first of several matches, replace a whole file, or delete or overwrite a notebook's first cell.
* Fixed pull request status, checks, and auto-fix failing with "HTTP 401" for GitHub Enterprise Server hosts behind an authenticating proxy that the GitHub CLI can pass.
* Fixed running sessions staying in Auto mode after a device policy turned it off, and added a notice when Claude Code takes a session out of auto mode on its own, saying if an admin's policy did it, or that the app couldn't check why.
* Fixed the automatic local cleanup on Windows not removing older sessions' records and unsent messages from folders that an earlier move of the app's data left behind, for organizations with the Claude Code + Cowork HIPAA configuration.
* Fixed the Code tab freezing when many sessions are open.

**Cowork**

* Changed Cowork so that edits Claude makes to a session's CLAUDE.md no longer update your global instructions. To change them, use Settings.
* Fixed a comment you were typing on a file being lost when Claude sent an updated version of that file.
* Fixed a crash when many pending approval requests closed at once.
* Fixed an earlier Cowork task not opening, with no message, on a computer that can't run Cowork. The task now opens read-only and says why.
* Fixed Automatically approve not switching on in a Cowork task right after you pick a model that can run Auto. The switch now works at once, without sending a message first.
* Fixed prompts in imported sessions: "Go back" on the first-message prompt showed your message as sent instead of returning it to the message box, and "Continue" or "Trust and resume" could send an earlier message a second time if the prompt was left unanswered and the session reopened.
* Fixed the automatic local cleanup on Windows not removing older tasks, uploads and cached project copies from folders that an earlier move of the app's data left behind, for organizations with the Claude Code + Cowork HIPAA configuration.
* Fixed your own message losing characters such as underscores and asterisks when copied with its Copy button and pasted back into an empty message box.

**3P**

* Added "Allow for 30 days" to the prompt shown before a scheduled Cowork task deletes files in one of its own folders. Later runs can then delete there without asking. `mcpScheduledTaskApprovalLifetimeDays` sets the number of days, and `0` turns the option off.
* Added `organizationAnnouncement`: a message from your organization that each person can close, shown as a card on the start screen or as a dialog. It shows again when you change its `id`, or its text if it has no `id`. Update all devices before you put it in a device profile.
* Added a warning when other Claude Code managed settings on a computer override this app's policy there. The diagnostic report shows it with the fix, local Code sessions show a notice, and your OTLP collector gets an event.
* Changed `autoModeEnabled` set to `false` through device management to take effect without a restart. At the app's next configuration check (every 10 minutes by default), running Cowork tasks and Code sessions, except WSL sessions, leave Auto mode and say so.
* Changed `claudeAiImport.automatic3pImport` to keep Cowork projects' descriptions and folders, and Cowork sessions' folders. The folders are connected again without asking the person, so Cowork can read and change their files as before the move. Copies made by earlier versions don't get them back.
* Changed `managedMcpServers`: a local server can leave out its own `command` if `platformOverrides` names only `win32`, `darwin` or `linux`, each with a `command`. It runs only on those systems. Update all devices first: older versions drop it, and block plugins' MCP tools if that empties the list.
* Changed Code sessions on Windows under an organization's configuration to ask before starting a project's dev server in the Auto and Bypass permission modes, as on macOS and Linux.
* Changed Cowork tasks in Auto mode to wait for Auto mode's check before each shell command, usually one more request to your provider. A command that the check blocks, or cannot check, does not run.
* Changed each model ID in `inferenceModels` to allow only the version it names, so `claude-opus-5` no longer also allows `claude-opus-5-5`. On the Claude API, a list of only retired Opus 4 or 4.1 models no longer starts sessions. List a current model.
* Changed scheduled tasks to retry a run that fails on a server error from your provider or gateway, such as 500 or 529, before Claude responds. Retries end six hours after the first failure. One refused token renewal no longer ends a sign-in through your gateway or identity provider.
* Changed sessions and scheduled tasks saved on a model that `inferenceModels` doesn't list to run on the default model, which is the first model in the list.
* Changed Sign in with Google on Vertex AI: hooks, MCP servers on the computer and commands in the Code tab that call Google Cloud now need the person's own Google Cloud credentials on that computer, for example from `gcloud auth application-default login`.
* Changed the credential, client-secret, headers and environment helpers set in managed configuration to start in `/` on macOS and Linux and in `System32` on Windows. A helper that reads or writes a file by a relative path must now use its full path.
* Changed what an unset `desktopHome` does where only Code is on. Versions 4.4212.0 to 4.23118.1 turn on Unified Claude there from 12:00 PM PT on November 10. This version waits until 12:00 PM PT on December 17, 2026. To keep only Code, set `desktopHome` to `off` wherever your settings come from.
* Removed the "Open external link" confirmation for most links to other websites, on third-party deployments too. It still shows for some links, such as private IP addresses, names ending in .local or .internal, punycode (xn--) host names, and email or phone links. No setting brings it back.
* Removed the Chat, Cowork and Advanced file analysis switches from the Setup window, starting 12:00 PM PT on November 10, 2026. The Unified Claude switch, which sets `desktopHome`, takes their place.
* Fixed `claudeAiImport.automatic3pImport` dropping project pins, sidebar groups and artifacts' earlier versions, and copying nothing when the computer had no earlier sessions. Computers moved by an earlier version get these once, at their next launch. Scheduled tasks copied then run if they were on.
* Fixed a saved provider API key on macOS not being read at launch when the first of two keychain prompts was closed and the second was answered, or when a device management tool opened Claude with the root account's home folder.
* Fixed Auto mode blocking every action it checks in sessions on a Fable or Mythos model when the model list has no Sonnet 5 and no Opus entry tagged with `anthropicFamilyTier`. The check now uses a listed Opus 4.5 or newer.
* Fixed connector tools set to `ask` in `toolPolicy` not showing an approval prompt in Auto mode on devices with their own Claude Code managed settings. They now ask, so unattended scheduled runs stop at them.
* Fixed connectors losing their sign-in when the sign-in server was slow to answer a token renewal or did not answer it. The Connectors page could also stay loading in that case.
* Fixed Cowork tasks and chats showing "Claude Code crashed" when your organization's managed settings for Claude Code, such as a minimum version, stop it from starting. They now show "Claude Code couldn't start" and the reason.
* Fixed new Code sessions starting on the model and effort of the folder's last session when `alwaysStartWithDefaultModel` is on. They now start on the default model and effort.
* Fixed the token limit set with `inferenceMaxTokensPerWindow` not counting the tokens that subagents and conversation compaction use. People now reach the limit sooner, most of all in tasks that use subagents.

**v4.23118.1**

2026-11-09

Bundled Claude Code version: 2.1.321.

**General**

* Changed how Claude Code finds the programs it starts itself on Windows, such as git: it no longer finds them through network (UNC) or relative PATH entries, or behind a link to a network share. Where Git is found only that way, sessions use PowerShell instead of Git Bash.
* Changed the certificate that signs Claude Code on macOS to a newer Developer ID certificate of the same Anthropic team (Team ID Q6L2SF6YDW). Rules that match the Team ID are unaffected; rules that pin the certificate itself need the new certificate added beside the old one.
* Fixed replies stopping with "API Error: EPROTO: The TLS handshake failed" when the connection broke partway through a reply. Claude now keeps what arrived and continues.

**Code**

* Changed skills in a subfolder's `.claude/skills` folder to no longer load during a session when Claude Code's sandbox is on. To use them, start the session in that subfolder.
* Fixed Bash commands sometimes running in the wrong folder when Claude sent several at once and an earlier one changed folders.
* Fixed the project's skills, commands and agents that a worktree lacks, such as files git does not track, disappearing from the menu after Claude entered that worktree. While there, the main project folder's copies are listed and run.

**Cowork**

* Fixed a task or chat showing "Claude Code crashed" at the next message when its saved state file was cut short.

**3P**

* Changed `fable` in `inferenceModels` to request the newest Fable model, unless your gateway's `/v1/models` has an ID `fable` or a model tagged Fable. Requests can fail if that model isn't served. To pick one, keep `fable` and add an entry with its exact ID and `anthropicFamilyTier` set to `fable`.
* Changed tool calls made by a plugin's own code (a mod), rather than by Claude, to never show an approval card. They now run where only the user's approval or Auto mode would have stopped them, including connector tools with no `toolPolicy` entry. Such calls to a tool set to `ask` are refused.
* Fixed Cowork's Progress panel not ticking steps that a subagent marked done.

**v4.23118.0**

2026-11-05

Bundled Claude Code version: 2.1.317.

**General**

* Changed the organization setting that blocks other accounts on a computer: once a member has signed in there, the Claude API key and Console sign-in and the computer's own third-party setup are unavailable too while the block lasts.
* Fixed a new chat's saved draft being deleted when only spaces or blank lines were typed before the draft had loaded.
* Fixed connections failing with a certificate error on computers whose company root certificate was renewed with a new key.
* Fixed Enter or Tab in the "/" menu running a command you had not chosen, or sending your half-typed text, when more commands finished loading.
* Fixed losing the saved sign-in when a company proxy or firewall answered its renewal with a block page.
* Fixed permission and question cards and the "Paused" and "Switched to" notices being cut off, with some buttons out of reach or running out of the card, at 400% zoom or in very short or narrow windows, and the "Switched to" notice not closing there.
* Fixed the third-party history import, the Code tab's queued message and task list, and several saved app files not being read on Windows when the user profile lives in an FSLogix profile container.

**Code**

* Added a Minimize button to the Terminal, Browser, and iOS Simulator panes. A minimized pane stays as a small live view in a corner of the chat, or in the session rail when it's shown. You can expand it again or close it, and in a corner you can also move and resize it (not yet in third-party deployments).
* Changed SSH sessions to hold a message that has waited over a day for its host: it stays above the message box until you press Send now.
* Improved reconnecting SSH sessions through a slow proxy command or jump host on Mac and Linux: your message or Retry now waits up to 90 seconds, unless the SSH config sets `ConnectTimeout`.
* Improved SSH sessions on hosts that ask you to sign in at every connection: they can now ride out longer network gaps without a new sign-in.
* Fixed `SSL_CERT_FILE` and `SSL_CERT_DIR` in Claude Code's managed settings being overridden in Code sessions when the same variable is set on the computer.
* Fixed a Windows issue where quitting during a settings save could leave `~/.claude.json` empty.
* Fixed attached files sometimes failing to upload when the network connection changed during the upload.
* Fixed Claude being unable to read the files of plugins turned on in the managed-settings file when allowed workspace folders are set, for organizations with no server-managed settings.
* Fixed HTML previews in SSH and WSL sessions showing empty charts and tables that the page's own scripts draw. Organizations that set `disableBrowserExternalNavigation` in Claude Code's `managed-settings.json` keep scripts off in these previews.
* Fixed SSH sessions failing to start: "Couldn't start the remote server" on hosts whose home folder is on a slow network drive, and Claude Code start failures on Windows hosts that are not set to English, where low memory and similar causes are now retried and shown with their own message.
* Fixed SSH sessions losing background work on the host after your Claude account's sign-in ran out while the app was away.
* Fixed SSH sessions not reconnecting by themselves after the network drops during a sign-in (with a saved password: one more try while you are at the computer, and one about 30 minutes later if nobody is; Mac and Linux) or after a long outage when the host's firewall limits new connections.
* Fixed the app reconnecting over and over, signing in each time, to an SSH host whose shell start-up files print text or change HOME, now saying what to fix at the first refusal, and SSH sign-in questions from an earlier jump host getting lost when a later jump host shares connections.

**Cowork**

* Fixed a comment on a file seeming to send from a read-only task. It is now saved on the file.
* Fixed Cowork deletions left unsent on the few Windows PCs where an October update moved the app's data folder only part way.
* Fixed imported tasks sometimes starting without your organization's allowed domains when the app was slow to start.
* Fixed imported tasks using Memory after your admin or you turned Memory off.
* Fixed new cloud tasks requesting a model that isn't available to you.
* Fixed removing an import from Settings > Import leaving behind a task whose saved record could not be read.
* Fixed the app closing, reopening and setting up Claude's workspace again when the workspace could not download or set up its copy of Claude Code.

**3P**

* Added "Apps gateway admin" to the user menu, where a Claude apps gateway's spend admins set spend limits and pooled budgets, see spend, and export spend by group and the log of spend limit changes. It shows where people use the gateway's own sign-in and `bootstrapUrl` is on the gateway's address.
* Added `claudeCodeProcessWrapperEnabled`: starts Code sessions through the `processWrapper` launcher in Claude Code's managed settings, on the device or the SSH host. The launcher must supply the inference credential. Not used for sessions that run on Windows, in WSL or in Cowork.
* Added `disableDesktopLocalSessions`: turns off Code sessions that run on the device, WSL included, so Code offers only remote environments such as SSH. Set `sshHostAllowlist` too.
* Added `disableWslSessions` (MDM profile only): blocks Code sessions inside WSL. Unset, they stay blocked on managed devices, and only a machine-wide `false` allows them.
* Added `sshConfigs` (beta): SSH connections offered to everyone in Code's environment menu. Every connection is still checked against `sshHostAllowlist`.
* Added a "JSON config (redacted)" export to Setup on managed devices, for importing into the Admin Console. The values of API key, token and header settings are masked. Check URLs, arguments and text fields before sharing it.
* Added a "Your usage limits" card to Settings > Usage that shows your session and weekly usage limits, where you sign in to a gateway in the app and it reports them. Spend limits do not show there.
* Added a confirmation before you add, upload or turn on a plugin that your organization didn't provide.
* Added a dismissible in-app notice, where a device profile sets `forceLoginOrgUUID`, that the saved Claude Console sign-in will stop working after a future update because its organization is not on the list. It shows the organization's ID to add.
* Added memory to scheduled Cowork tasks that are not in a project: when memory is on, they can read what Cowork remembers but do not save new memories.
* Added sign-in for a plugin's own connector in Cowork and Chat. One sign-in serves all your tasks, chats and scheduled tasks.
* (breaking) Removed `organizationPluginsUrl`. Plugins it installed no longer load, even where the key is still set. Offer any you still need through `allowedPluginMarketplaces`.
* Changed `claudeAiImport.enabled`: Import now also brings projects, memory, scheduled tasks, saved skills, uploaded plugins and some preferences from a Claude Desktop export that the user confirms is their own. Memory and preferences apply at once. Tasks, plugins and skills arrive turned off.
* Changed `claudeAiImport.exportEnabled`: an export now also holds attached files, projects and their files, memory, scheduled tasks, saved skills, uploaded plugins, some preferences and local MCP servers. Passwords or API keys in them are included. Sign-ins and the servers' variable values are not.
* Changed `disableNonessentialServices` to also stop the Code tab from reading the status of GitLab merge requests and Gerrit changes. GitHub is not affected.
* Changed Chat and Cowork on macOS and Linux to ignore cross-certificates between old and renewed private root CAs. If a gateway's or proxy's issuing CA names one by serial number, requests can fail with a certificate error. Put both roots and that CA in the certificate store, then restart Claude.
* Changed Cowork and Chat so the line that shows what Claude is doing reads "Needs your input" while a task waits for you, and "Nothing new from Claude for 2 minutes", counting up, once Claude has sent nothing for two minutes while no tool is running.
* Changed Cowork and Chat to stay at your sent message while a long reply appears. To follow the reply, scroll to the end or press the round button above the message box.
* Changed downloaded updates on macOS and Windows to install sooner: Claude restarts by itself after ten minutes with no Claude window in use and no task running. `disableAutoUpdates` stops new downloads, but an update that is already downloaded still installs.
* Changed HTML previews in SSH and WSL sessions to run the page's inline scripts. To keep them off, set `disableBrowserExternalNavigation` in Claude Code's managed settings (it also limits the Browser pane to localhost). In a new file, add `parentSettingsBehavior: "merge"` to keep Desktop's policy.
* Changed local Code sessions on macOS and Linux: where an organization's configuration sets `allowedWorkspaceFolders`, or leaves `coworkEgressAllowedHosts` unset or without `*`, Claude can still read Terminal panel tabs but no longer opens or types in them. Your own use of the panel is unchanged.
* Changed profiles exported from Setup with Deployment mode set to Third-party only to also set `disableDeploymentModeChooser`, so that earlier versions hide Claude.ai sign-in too.
* Fixed `/etc/claude-desktop/managed-settings.json` on Linux refusing the unredacted JSON config that Setup's Export menu writes. Earlier versions still refuse it.
* Fixed live artifacts that failed on a connector tool nobody had approved, with nothing to click. The artifact now asks the person to allow the tool.
* Fixed Settings > Import & export asking for an app update, with no way to sign in or choose a file, on computers with an older Claude Code. Import now downloads the Claude Code it needs.
* Fixed the built-in GitHub connector's tools failing behind a proxy. They now follow `egressProxyPacUrl`, `egressProxyUrl` or the system proxy. For a ghe.com tenant, also allow `api.<tenant>.ghe.com`.
* Fixed uploaded plugins working only in the tab they were uploaded from, or missing on MSIX installs below Windows 11 and where the app's data folder is reached through a link. Upload earlier ones again, choosing Replace if asked, to use them in every tab.
* Fixed what you see at a Claude apps gateway's spend limit or group budget: the Code tab shows the gateway's own message instead of rate-limit errors, notices no longer offer a plan upgrade, and the "Billing issue" banner is hidden while those notices show.

**v4.16336.0**

2026-11-03

Bundled Claude Code version: 2.1.317.

**General**

* Changed sessions to ignore cross-certificates between old and renewed private root CAs in the certificate store. If a proxy's or gateway's issuing CA names one by serial number (Authority Key Identifier), requests can fail with `UNABLE_TO_GET_ISSUER_CERT_LOCALLY`. Add that issuing CA to the store.
* Deprecated fast mode for Claude Opus 4.8 as of October 30, 2026; it will be removed on November 30, 2026, after which fast mode requests on Opus 4.8 return an error and do not fall back to standard Opus 4.8.
* Removed claude.ai from the sites the built-in browser can import cookies for from another browser. If you imported claude.ai before, you are signed out of it in the built-in browser at the next launch.
* Removed the tools that let Claude list and start shortcuts saved in the Claude in Chrome extension.
* Fixed Claude on Windows staying open with no window after Windows declines an update.
* Fixed dictated words being lost: Quick Entry dictation on Mac could close without adding what you said, and words still arriving in one message box could be discarded when a message was sent from another box on the same page.
* Fixed files chosen in the message box being added after the signed-in account changed.
* Fixed scheduled tasks failing silently: Claude now notifies you when a run couldn't use a connector that needs reconnecting, and when a run can't start.
* Fixed the app coming back hidden or behind other apps, or the Dock icon on macOS showing no window, when the app was opened again (from its Dock icon, a link, a file, or a tray or menu bar item) while it was restarting to install an update or restarting on its own.
* Fixed the Windows installer closing Claude and then failing on computers where an organization's policy blocks apps from outside the Microsoft Store, and leaving Claude closed when an installation fails after it has closed the running app.

**Code**

* Changed worktree sessions: Claude Desktop no longer runs git's `post-checkout` hook when it makes a worktree; Claude Code's own worktrees run none either. `pre-commit` and other hooks still run for commits there. To copy ignored files like `.env` into new worktrees, list them in `.worktreeinclude`.
* Removed the Windows fallback that read Claude Code's `managed-settings.json` from `C:\ProgramData\ClaudeCode`. Keep the file in `C:\Program Files\ClaudeCode`, the only folder that Claude Code itself reads.
* Fixed "Trust new key" failing for SSH hosts on Windows virtual desktops that use FSLogix or similar profile containers.
* Fixed `desktopSessionCleanupPeriodDays` (in Claude Code's settings) not deleting old transcripts of sessions still in the sidebar. Claude Code's cleanup now deletes them at the age its settings give, and they can't be restored.
* Fixed a missing warning in SSH sessions when a sandbox that an organization's managed settings turn on can't start on the remote machine.
* Fixed messages to SSH sessions being lost or stuck with no notice when the connection dropped or Claude Code couldn't start on the host, after the host was rebuilt, or after signing in on the New session page when the first try couldn't connect; they now send, retry, or return to the message box.
* Fixed project and local MCP servers disconnecting after the first turn in some sessions.
* Fixed SSH reconnects on Windows setting off a jump host's phone push at every retry with nobody at the computer.
* Fixed SSH sessions left running overnight stopping with a sign-in error, after Remote Control was denied for the account or after an unrelated crash whose message mentioned "401" or "unauthorized".
* Fixed the previous account's sessions showing in the list after an account change that keeps the page open.

**Cowork**

* Changed HTML and SVG file previews: alert, confirm and print dialogs are removed, including from buttons you click in the page; a page can start a download only shortly after you click in it; and a hung preview no longer stays on screen under the next file's name or keeps running after it closes.
* Changed Reset App Data to also delete the signed-in account's Cowork tasks from Anthropic servers before it resets, where its confirmation dialog says so. Help > Troubleshooting > Delete Cowork VM Sessions and Restart is now named Delete Cowork Data and Restart.
* Fixed a case where resetting memory could clear another signed-in account's local Cowork memories if the account changed during the reset.
* Fixed buttons such as Deny being cut off or out of view on the web fetch, scheduled task, computer use and workflow permission cards in a small or zoomed window.
* Fixed files added while creating a project from an existing folder emptying or replacing a file already in that folder.
* Fixed some links in Claude's replies to files on a Windows computer not opening.
* Fixed the app reinstalling the Cowork workspace (and, on a stop, quitting and relaunching) when the workspace was stopped or Claude was quit while it was still starting, for example by signing out or choosing Help > Troubleshooting > Delete Cowork Data and Restart.
* Fixed the notice shown when a network blocks, interrupts, or alters the download of Claude's workspace, which advised a restart or a reinstall and could not be closed. It now offers Retry, says what to ask an IT administrator to allow, and can be closed where tasks go on without the workspace.
* Fixed workspace notices such as "Additional setup needed" covering a permission request or the message box in a short or zoomed-in window, which hid the request and could make Deny and Allow once unclickable.

**3P**

* Added `deploymentMode` (not read from a bootstrap server): the app runs only on your third-party setup (`3p`), only signed in to Claude.ai (`1p`), or as each person chooses (`any`). `3p` needs your provider or `bootstrapUrl` in the same profile, or Claude.ai's sign-in opens. Older versions read only `disableDeploymentModeChooser`, which Setup no longer offers: for `3p`, set it to `true` too.
* Added `inferenceGatewayAutoModeServerChecks`, a temporary setting, off unless you turn it on, that has the provider behind your gateway check risky Auto mode actions by sending it session details such as folder paths and a user name.
* Added `platformOverrides` to `sessionStatusLine`, to run a different status line program on Windows, macOS or Linux. An older version rejects the whole setting when this is present and shows no status line, so add it only after all devices are updated.
* Added a warning to the app's log and diagnostic report when a Claude Console sign-in's organization is missing from a device profile's `forceLoginOrgUUID` list. A coming release will allow only listed organizations, so add your Console organization's ID to the list now.
* Added the Monitor tool to Code sessions where Bash is available: each new batch of a watched command's output starts a turn, with nobody typing. Turn it off with `Monitor` in `disabledBuiltinTools`.
* (breaking) Changed an unset `desktopHome` to read as `standard` at launches after 12:00 PM PT on November 10, 2026, even where `chatSessionRetentionDays` is set. New conversations that are Cowork tasks are deleted by `coworkSessionRetentionDays`, not `chatSessionRetentionDays`, so set both.
* (breaking) Changed SSH on Windows to reach hosts new to the device (every host, on PCs that keep no app data) through Microsoft OpenSSH 9.4 or newer, not the built-in library. To stay on the library, set `sshTransport` to `builtin` everywhere you manage settings. Mac and Linux then use it too.
* Changed `inferenceModelPricingEnabled`: when on, each session's estimated cost now shows above the message box in Cowork, Chat and Code, not only on the Usage page. Where `sessionStatusLine` is set, its program's line shows there instead.
* Changed a `PreToolUse` or `PermissionRequest` hook whose command is only a quoted path or string, with no `shell`, `args` or `"onFailure": "continue"`, to block calls on PCs without Git for Windows. Install Git and reopen Claude, or for an `.exe` unquote it, add `"args": []`, `"onFailure": "block"`.
* Changed a setting left past its deprecation date, such as `organizationPluginsUrl`, to be ignored, not an error. A device profile holding only such settings no longer locks local settings or sets aside the Admin Console's configuration, whose retention periods then delete idle sessions for good.
* Changed Code sessions on Linux hosts where AppArmor stops the sandbox, such as Ubuntu 24.04 over SSH: shell commands that failed now run unsandboxed, so `coworkEgressAllowedHosts` and `allowedWorkspaceFolders` don't limit them. An AppArmor profile for bubblewrap on the host restores it.
* Changed how `autoMode` lists in Claude Code's `managed-settings.json` apply in local Code sessions and Cowork tasks: an `allow` list without `"$defaults"` replaces the built-in exceptions, and a `soft_deny` or `environment` list without it adds to the built-in rules. Auto mode may ask or block more.
* Changed recurring scheduled tasks to retry for up to about three and a half hours, up from about one, when the inference provider can't be reached. Claude notifies you of the first failure and the final outcome, and when tasks are waiting for you to sign in again.
* Changed SSH from Windows over OpenSSH: each connection signs in at least twice and keeps the sign-ins open, so a per-user login limit must leave room and a one-time code or push is asked at each. The sign-in dialog offers Remember password, and the SSH sessions docs page says how to turn it off.
* Changed the Code tab on devices whose only configuration is a local file, even one copied by a script: with `coworkEgressAllowedHosts` unset and `blockReadsOutsideWorkingDirectories` off, shell commands can reach the network. An empty list still blocks them where Claude Code's sandbox runs.
* Changed which program opens SSH connections from Windows over OpenSSH, now the default: `ssh.exe`, not `Claude.exe`. Where a firewall or endpoint rule allows SSH by program, allow `ssh.exe` too. If it starts but can't reach the network, the connection fails and the built-in library does not step in.
* Deprecated `coworkTabEnabled`, `chatTabEnabled` and `chatAdvancedFileAnalysisEnabled`: `desktopHome` replaces them, and the app stops reading them at 12:00 PM PT on December 17, 2026. Where they keep both Chat and Cowork off, removing them turns both on unless `desktopHome` is `off`.
* Deprecated `sessionRetentionHold` (Suspend session deletion): ignored from 12:00 PM PT on December 17, 2026, when retention periods permanently delete idle sessions it kept. To keep them, first set all three periods to 3650 days where they are set, and in each per-group policy that sets one of them. Once devices have the new periods, remove the key.
* Removed the Chat and Cowork switch from a project's page under Unified Claude. A message sent there now starts a Cowork task, or a chat on a computer that can't run Cowork.
* Removed the Send to Anthropic button from the diagnostic report. To share a report, export it to a file from Help > Troubleshooting > Generate Diagnostic Report.
* Updated the app to the new Claude look: new colors, icons and type. In Cowork and Chat, Claude's steps and progress notes now sit behind one status row, which opens with a click.
* Fixed a "Get set up for agent mode" download prompt appearing in chats and tasks.
* Fixed cases where remote connectors asked people to sign in again: after a brief server or network error while their sign-in renewed in the background, after their organization plugin's folder was briefly missing, or when they signed in just as the connector reconnected by itself.
* Fixed certificate settings such as `NODE_EXTRA_CA_CERTS` in the `env` of Claude Code's `managed-settings.json` not taking effect in some sessions, such as Chat and Cowork. Settings already in that file now take effect, so review them before rolling out.
* Fixed Claude Desktop opening on Code, or showing "Code has been disabled by your organization’s administrator.", at launch when the Admin Console or a configuration server turns Chat on and Cowork off.
* Fixed local and WSL Code sessions that stopped when the app quit or restarted for an update. When you return to one within a day, the app sends one automatic message, shown as yours, asking Claude to continue. That turn uses tokens on your organization's provider.
* Fixed skills that could not be renamed or edited on some Windows virtual desktops with redirected user profiles.
* Fixed the app window and the Setup window growing larger than the screen on small displays or with Windows Text size or Display scale set high, which left the window buttons, the message box and Apply Changes out of reach.

**v4.4212.0**

2026-10-29

Bundled Claude Code version: 2.1.309.

**General**

* Added a per-site "Local network access" setting to the built-in browser's menu, with a question the first time a site tries, for sign-in pages that check a desktop agent such as Okta Verify and for sites that talk to devices on your network.
* Added Cowork's notes to the import from Claude (third-party): where device management turned it on and no HIPAA restriction applies, Settings > Import shows the notes Cowork kept there and can add them to your Claude memory, where memory import is available.
* Added Send to options for partner apps, such as Canva, in the Share menu when a Claude Doc is open on its own page.
* Changed `disableBrowserExternalNavigation` and `browserExternalPageTools` in a device's Claude Code managed settings (`managed-settings.json`, or its MDM or HKLM policy) to apply even when the claude.ai admin console also has managed settings.
* Removed opening the application menu by pressing Alt on its own on GNOME, so that switching keyboard layouts with Alt+Shift no longer opens it. F10 still opens the menu.
* Fixed a reply with two or more cards, such as weather or message drafts, showing only one of them, or showing a card with the wrong pictures or places.
* Fixed background computer use treating a window that had been closed as still open on another desktop, which made Claude click into nothing or ask for full-screen control.
* Fixed the message box sometimes opening without its saved draft, and not keeping what you typed as a draft, when two windows loaded at the same time, for example right after signing in.
* Fixed the side panel opening on its own over the conversation in a narrow window when a reply created an artifact or shared a file, which hid the reply and the message box, including from screen readers.

**Code**

* Changed `remoteControlAtStartup: false` in a device's Claude Code managed settings (`managed-settings.json`, or its MDM or HKLM policy) to apply even when the claude.ai admin console also has managed settings.
* Changed SSH connections through a proxy command or jump host on Mac and Linux, where your SSH config sets no ConnectTimeout, to get a longer second try so a slow route has time to come up; the sign-in dialog for a jump host (ProxyJump) no longer closes after 30 seconds.
* Fixed a message to a new or just-cleared SSH session being refused while the host was unreachable: it now waits and is sent when the host is back, and messages waiting for an unreachable host no longer send by themselves before your organization's settings have loaded.
* Fixed Rewind on the first message shown in a very large session clearing the whole conversation.
* Fixed sessions on an SSH machine losing their connection when an `sshHostCommands` command makes a new one; "Replace …'s host" is now "Create another …", available a minute after the last machine is made.
* Fixed SSH set-up failing at once when Anthropic's download server is busy, and sessions showing only "Reconnecting" when Claude Code couldn't be set up on the host: the app now tries again, names the cause, and offers Retry now.
* Fixed the first message after an SSH session starts or reconnects sometimes silently running without your MCP servers.

**Cowork**

* Fixed a generic error banner sometimes appearing beside the Paused card after safeguards flagged a message.
* Fixed a stopped tool call showing a message written for Claude as a failure.
* Fixed Cmd+Shift+S and Cmd+Shift+B answering on their QWERTY keys under Dvorak and other remapped keyboard layouts.
* Fixed dismissed notices under a reply, such as crisis support or election information, coming back after leaving a chat and returning to it.
* Fixed furigana (readings above Japanese text) in replies showing as raw HTML tags, and Find counting the hidden tag text and missing words under two readings.
* Fixed Return in a background Mac app's text field adding a line break to the field instead of submitting it.

**3P**

* Added `projectsEnabled`. Set it to `false` to hide projects in Chat and Cowork. Projects are not deleted, and they come back when the setting is turned on again.
* Added `sessionStatusLine` to show one line of text above the message box in Cowork, Chat and Code, printed by a program that the app runs. On macOS and Linux the program and every folder above it must be writable only by root, and on Windows it must be in Program Files on the system drive.
* Added `skillScanningEnabled` (beta): run a security scan on each skill a user creates or uploads before it can be used. Skills that fail the security scan are blocked.
* Added a per-site "Local network access" setting to the built-in browser (`builtinBrowserEnabled`). When an https site first tries to reach an app on this computer or a device on your network, the user is asked whether to allow it. `builtinBrowserBlockedDomains` can block devices, not local apps.
* Added Escape to close a side pane of a chat or Cowork task, such as a file or connector pane, when focus is in the pane, and return focus to what opened it. While Claude is replying, Escape in a pane closes the pane, and a second Escape stops the reply.
* (breaking) Changed an unset `desktopHome` to read as `standard` at launches after 12:00 PM PT on November 10, 2026: Unified Claude opens with Cowork on, even where `coworkTabEnabled` is `false`.
* Changed `sshClientPath` (beta) on Windows to accept a path starting with `%LOCALAPPDATA%\` when machine-wide policy (HKLM) sets it, with `sshTransport: system-openssh`, and Claude does not run as administrator. Whoever replaces a program there can see SSH passwords and get around `sshHostAllowlist`.
* Changed Code sessions to ask for approval before starting a dev server from `launch.json` in Auto and Bypass permissions modes, where Claude Code's sandbox (the default on macOS, Linux and WSL) or deny or ask rules in managed settings limit shell commands.
* Changed Cowork to show "Billing issue", with no Try again button, in place of "Something went wrong" when your inference provider or gateway refuses a request with HTTP 402.
* Changed provider API keys saved in Setup to be encrypted where the computer has secure storage. Keys saved earlier are encrypted at the next launch. Versions below 4.29 cannot read them, so after a rollback below 4.29, or a move of the app's data to another computer or account, enter the key again.
* Fixed Settings > Usage and the token limit set with `inferenceMaxTokensPerWindow` leaving out requests that the app makes itself, such as naming a session. These now count toward the limit, and once it is reached the app stops making them, except its connection check.
* Fixed the connection banner's Details and "Copy report for IT" not mentioning managed settings that were not fully applied. Each one is now listed as a warning, and when the connection works, apps configured from a local file also show the "Configuration may need attention" banner.

**v4.29.0**

2026-10-27

Bundled Claude Code version: 2.1.309.

**General**

* Fixed a new chat whose first reply was stopped early refusing every later message with “That chat is no longer available.”
* Fixed deleting a folder on Windows sometimes also deleting files outside it, through a junction or a mounted volume inside it.
* Fixed session starts waiting a minute each, until the app restarted, for a local MCP server whose launch hangs.
* Fixed the automatic local cleanup, in organizations with the Claude Code + Cowork HIPAA configuration, deleting work on an out-of-date retention period after an admin changed it, or on the member’s own or the default period when the admin’s value was invalid.
* Fixed the window sometimes staying blank until you quit the app after a page stopped responding, and the app reloading its window after a long freeze even though the page had started responding again.
* Fixed words in a new chat’s message box being lost when the app returned to New chat because the first message failed to send or the chat turned out not to exist, and a too-long message being lost when its Retry was refused while a newer draft was in the message box.

**Code**

* Changed which `CLAUDE_*`, `ANTHROPIC_*` and `DISABLE_*` variables SSH and WSL sessions take from your computer’s environment: most settings, on/off values and numbers still go; most other text, such as a cloud provider’s key or base URL, goes only if saved under Environment variables.
* Fixed archiving an SSH or WSL session removing its worktree with uncommitted changes after a cancelled start.
* Fixed environments saved from another window or device disappearing when a window that had been open for a while saved its own list.
* Fixed messages being lost: queued messages in a local session when Claude Code crashed or stopped responding mid-turn, which now stay queued until you send them, and an unsent message to an SSH or WSL session when you pressed Esc with text in the message box.
* Fixed SSH sessions failing to connect or start when a background job from the host’s start-up file prints text after login or the host’s SSH config sets `SessionType`, when the connection dropped as a session started, and on some hosts with a false “shell start-up files” error.
* Fixed the app resending an SSH password after the server had refused it and disconnected, which could lock the account.

**Cowork**

* Changed deleting a task or a Dispatch chat so that, when the deletion can’t be completed, it is kept with an error and you can try again. Deleting a Dispatch chat also removes earlier copies of it on this computer.
* Changed Skip all approvals to follow your organization’s Cowork setting instead of its Claude Code settings. A device’s own Claude Code managed settings still apply. When an admin turns it or Auto off, tasks in that mode drop lower at their next start or message. Not in third-party deployments.
* Changed web fetch in scheduled tasks, outside Auto and Skip all approvals modes, to need a URL named in the task’s instructions or found by search or an earlier fetch. Not in third-party deployments.
* Fixed a task that could stay stuck on “working” after a follow-up message’s attachment failed to upload, or after you pressed Stop while an attachment was still uploading.
* Fixed computer use working in the background on Mac replacing all the text in a field when the app was slow to respond, leaving a field you were typing in selected so one key press wiped it, sending clicks aimed outside a window to its edge, and getting stuck at Finder’s Go to Folder.
* Fixed shell commands continuing to run, or starting, after you pressed Stop.

**3P**

* Added `behavesAs` to `inferenceModels` entries. It names the Claude model behind a gateway alias or other Model ID that Claude Desktop can’t identify, so the ID gets that model’s effort levels and limits. Once any entry sets it, sessions ignore `modelPicker` in people’s own Claude Code settings.
* Added `defaultState` to remote `managedMcpServers` entries. Set it to `off` to provide a connector that stays out of each person’s sessions until they turn it on under Connectors in the + menu. Adding `off` to a connector in use turns it off for everyone who has not switched it on.
* Added `oauth.omitResource` to remote `managedMcpServers` entries, for an identity provider that rejects the OAuth `resource` parameter, as Microsoft Entra ID can (AADSTS9010010). It needs `oauth.clientId`, an API `oauth.scope` and exactly one sign-in server, or the server is not loaded.
* Added `platformOverrides` to local, remote and web search `managedMcpServers` entries, so that one configuration can give a server a different command, arguments, environment or helper on Windows, macOS and Linux. An invalid value under any one of them drops the server on every device.
* Added `toolTimeoutSec` to local and remote `managedMcpServers` entries. It sets how many seconds, 5 to 3,600, a tool call to that one server may run, in place of `mcpToolTimeoutSec` for that server.
* Added a warning in Cowork, Chat and Code once a person has used 75% of the token limit set with `inferenceMaxTokensPerWindow` and `inferenceTokenWindowHours`. Set `inferenceTokenWarningPercent` (1 to 100) to change the percent. At the limit it reads “Token limit reached” and cannot be closed.
* Changed `managedMcpServers` entries with `server: "github"` so that `pull_request_review_write` asks before every call, comment-only reviews and thread resolves included, even when `toolPolicy` allows it. Where no prompt can be shown, the call is refused. `toolPolicy` can still block it.
* Changed a failed `PreToolUse` or `PermissionRequest` hook with `"shell": "powershell"` to block the call on PCs without Git for Windows unless it sets `args` or `"onFailure": "continue"`. If written for Bash: remove `shell`, add `"onFailure": "block"` to keep blocking, install Git, reopen Claude.
* Changed an unset `desktopHome` to open Unified Claude at launches after 12:00 PM PT on November 10, 2026. With Cowork on, a set `chatSessionRetentionDays` without an equal `coworkSessionRetentionDays` keeps the current view.
* Changed `chatTabEnabled` and `chatAdvancedFileAnalysisEnabled` to have no effect where an unset `desktopHome` with Cowork on starts to open Unified Claude (November 10, 2026).
* Changed Chat, Cowork and Code sessions to no longer start while Claude’s provider connection settings are missing, invalid or not yet fetched from your organization’s server. Claude says so at once.
* Changed the Microsoft 365 connector to keep each saved sign-in per `tenantId`, `clientId`, `azureCloud` and `continuousAccessEvaluation`. Connected users sign in again once after this update. Where `microsoftAuthDefaultAccount` is `enabled` on Windows, they get the account picker from then on.
* Improved the “Configuration sync issue” banner for a fetched configuration with no connection settings that Claude can use. It now says to contact your administrator and adds “Copy report for IT”.
* Updated the built-in GitHub connector to github-mcp-server v2.0.2. New tools that make changes ask before every call by default: `update_issue_comment` and, in toolsets that are off by default, `create_repository_ruleset`, `custom_properties_write` and `assign_copilot_to_issue_with_intent`.
* Fixed Cowork and Chat saying that a connector your organization set up needs authorization or failed to connect, when Claude Code’s own configuration on the device, such as `managed-mcp.json`, lists a server of the same name. Cowork and Chat now leave out the device’s server of that name.
* Fixed Cowork and Chat showing an error when Claude Code’s process was ended from outside the app while idle after a response had finished. On macOS that error blamed security software.
* Fixed memory being impossible to pause when Cowork is turned off. Memory’s settings are now in Settings > General.
* Fixed the Setup window leaving a typed value out of the saved or exported configuration: a host typed in “Allowed egress hosts” or “SSH host allowlist” before pressing Tab, or a tool picked under “Disabled built-in tools” without Add. Saving is now blocked while a JSON field holds invalid text.

**v3.6556.2**

2026-10-22

Bundled Claude Code version: 2.1.308.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v3.6556.1**

2026-10-22

Bundled Claude Code version: 2.1.308.

**General**

* Changed read-only `allowedWorkspaceFolders` entries with an unset or unsupported `%VAR%` (any on SSH hosts): the folder holding it turns read-only (`~/Work` for `~/Work/%X%/a`), or every allowed folder if it starts the entry. Another system’s variable (`%APPDATA%` on macOS or SSH) is still ignored.
* Fixed chats from an interrupted bulk delete coming back with no notice; the next launch now lists them.
* Fixed dictation problems: keyboard focus being lost or jumping behind an open dialog when a recording starts or ends, a click or Enter meant to finish a dictation sending your message when the recording had just failed, and an empty recording moving the cursor to the start of your draft.
* Fixed editing a new chat’s first message while it was still sending, which sent the edit to a chat that did not exist and lost it. Edit now appears once Claude starts to reply.
* Fixed renaming an open artifact from its title menu reloading it and clearing anything you had typed or selected in it.
* Fixed Reset App Data on Windows sometimes deleting files outside Claude’s data folder.

**Code**

* Added SSH connections in the macOS and Linux apps that get their host from your own command: add an entry with an `id`, `name` and `command` under `sshHostCommands` in your Claude Code settings, then choose "Create" with its name in the environment menu. Not in third-party deployments.
* Added the ability for Claude to press keys such as Return, Delete and the arrows, rotate the simulator, and show or hide the on-screen keyboard in the iOS Simulator.
* Changed `allowedWorkspaceFolders` on SSH hosts: an entry is left out, and allows nothing, unless it is a full path for that host (`~/work`, not `work`; on Windows `C:\work`, not `\work`) with no `..`. A symbolic link listed inside another listed folder is left out too: list the folder it points to.
* Changed a folder’s permission mode to be saved separately for this computer, each SSH host, and each WSL distribution. Folders set to Bypass permissions start in their default mode until you pick it again and confirm; on SSH and WSL, earlier picks more permissive than their default no longer apply.
* Fixed deleting a session right after opening it, which left its transcript on this computer.
* Fixed SSH sessions being ended or auto-archived while their task was still running, messages sent during a connection loss never being delivered, sessions opening with only part of their history, and refused sign-ins being retried in the background, which could count toward the host’s lock-out.
* Fixed the cloud environment editor losing, changing or reordering environment variables, and adding backslashes, when a value mixes quotes and backslashes or contains both kinds of quote.

**Cowork**

* Changed MCP tools that their server marks as needing a person to ask only on the in-app card, so their notifications have no Allow button and scheduled tasks go on without those calls.
* Removed `/schedule` from the slash menu; typing it now fills in a request to schedule the task, like the Schedule button.
* Fixed Claude not finding your plugins and skills in scheduled tasks and other tasks not open on screen, except in third-party deployments.
* Fixed earlier tasks missing from the list on some Windows computers where an older version of the app had started blank and signed out. They come back the next time the app starts.
* Fixed screen readers saying only “Claude wants to use:” when focus moves to a request to use your computer, without naming the apps or access it asks for.
* Fixed the notice for a failed workspace start sometimes not appearing, and tasks started from a plugin’s setup card, a connector’s suggested prompts or an onboarding suggestion being silently dropped after Claude’s workspace failed to start.

**3P**

* Added `headersHelperArgs` and `envHelperArgs` to `managedMcpServers` entries: arguments for the entry’s `headersHelper` or `envHelper`, so one helper script can serve several servers.
* Added `installedUpdateEnforcementEnabled` and `installedUpdateEnforcementHours`. With `disableAutoUpdates` and the first `true`, Claude restarts into a version installed while open after the second’s hours (1 to 72; unset: 72, then once idle). On Windows (MSIX) it may stay closed until reopened.
* Added `quickEntryScreenshotsEnabled` and `quickEntryFileSharingEnabled` on macOS. Set to `false`, they turn off screenshots (and the Screen Recording request) and attaching the file open in another app (and the Accessibility request), in Quick Entry and in @-mentions of an app’s window.
* Added a “Relaunch to update” notice on macOS, Linux and Windows (MSIX installs) when a newer version is installed while the app is open on a device with `disableAutoUpdates` set.
* Added cached token counts, read and written, to each tab on Settings > Usage, so that the tokens behind the estimated cost can be seen.
* Added Storage to Settings > This computer > System: it shows the disk space Claude uses, lets you free up space by deleting inactive chats and Cowork tasks and cleaning up inactive Code sessions, and opens from the new low-disk-space warning or with `/storage` in Chat, Cowork and Code.
* Changed `sshClientPath` (beta) on Windows to accept Git for Windows’ `ssh.exe` or another OpenSSH 8.5 or newer under Program Files. Device management, or the bootstrap server it names, must set the key and also set `sshTransport` to `system-openssh`.
* Changed the approval prompt for `managedMcpServers` from a bootstrap server: for a remote connector with a helper script, it now shows where the helper’s output is sent and asks again when that address changes. People who approved such a connector are asked once more after updating.
* Changed the built-in GitHub connector to ask before every call of `issue_write`, `sub_issue_write`, `pull_request_review_write`, `add_reply_to_pull_request_comment` and five write tools that `toolsets` can enable. An exact `toolPolicy` key, or `"*"`, can still allow them.
* Changed the built-in GitHub connector’s `actions_run_trigger` tool to ask before every call whatever `toolPolicy` says. `toolPolicy` can still block it.
* Changed the built-in Microsoft 365 connector’s tool for reading files, messages and folders to ask for approval once more in Chat and Cowork after this update, where “Always allow” had been chosen.
* Changed the Setup window’s firewall allowlist to list `hcaptcha.com` and `*.hcaptcha.com` for sign-ins on Anthropic’s pages (Claude Console, admin console, Claude.ai import) and the hosts of MCP servers and plugin marketplaces that a bootstrap server or the admin console delivers. Export it again.
* Changed update checks to use `releases.claude.com` when `bootstrapUrl` is on `config.claude.com` and `bootstrapEnabled` is not off, even with `updateViaUpdatesHost` off.
* Improved how quickly Cowork lists recent tasks and chats at launch when many sessions are saved: recent ones appear first, with a placeholder row at the end of the list while older ones load.
* Fixed Cowork and Code showing empty session, project and scheduled-task lists when the app starts while the bootstrap server is unreachable, on devices that fetched their configuration before and whose profile sets no `inferenceProvider`. Scheduled tasks now wait until the connection is restored.
* Fixed Cowork’s live list of steps and progress notes showing only when a reply began with steps. It now follows whichever steps Claude is working on, also after text or an answered question.
* Fixed gateway sessions quietly running a newer Opus when Opus 4 or 4.1 was picked. The picked model is now requested. If your gateway, or the provider behind it, no longer serves it, sessions and scheduled tasks on it now fail: remove it from your model list and move those tasks to another model.
* Fixed plugins being uninstalled when an admin moves an `allowedPluginMarketplaces` entry to a new source: in the same change, set the new entry’s `expectedName` to the old marketplace’s name. Plugins that the marketplace takes from another repository are still uninstalled.
* Fixed plugins installed from a marketplace folder on this computer having no Settings tab on their page in Customize, so Code tab sessions ran them without the values they ask for. Values entered earlier in a terminal must be entered again in that tab.
* Fixed Quick Entry not starting anything; a Quick Entry prompt now starts a session.

**v3.1623.4**

2026-10-22

Bundled Claude Code version: 2.1.308.

**General**

* Changed plugins that the app loads to ask before using the tools they pre-approve when your organization's Claude Code managed settings, such as `managed-settings.json`, set `allowManagedPermissionRulesOnly`.

**Code**

* Fixed GitHub's MCP server write tools showing a form that closed without creating anything.

**Cowork**

* No user-facing changes.

**3P**

* Changed which servers in Claude Code's `managed-mcp.json` are stopped by `isLocalDevMcpEnabled` set to `false` or by `allowedPluginMcpServers`: a local MCP server that uses `${VAR}` only in its `env` values now runs. One with a variable in its command or arguments is still stopped.
* Fixed every request failing when a gateway or cloud provider rejects tool search; the request is now sent again without it.

**v3.1623.1**

2026-10-21

Bundled Claude Code version: 2.1.304.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v3.1623.0**

2026-10-20

Bundled Claude Code version: 2.1.304.

**General**

* Added Storage to Settings. It shows the disk space Claude uses and lets you free up space by removing inactive Cowork tasks and Code sessions; a low disk space warning opens it, and so does typing `/storage` in Cowork and Code. Not yet available on third-party deployments.
* Changed the minimum Windows version to Windows 10 version 2004 (build 19041). PCs on an older Windows keep the version of Claude they have, and the Microsoft Store version is unchanged.
* Removed the "Open external link" confirmation for most links to other websites. Third-party deployments keep it.
* Fixed messages that had not finished sending being lost after a reload: a failed or still-uploading first message now returns to New chat, an edited message that failed to send reopens in its edit box, and a notice says when a message wasn't sent.
* Fixed pop-out windows (Projects, Code sessions, side panes) closing for good when you sign in again or the app reloads its window; they now reopen.
* Fixed saving a skill failing, and sessions starting without skills, on Windows when the full path of the app's skills folder has 260 characters or more.
* Fixed the app freezing on macOS when Claude asked for permission to use an app and the system did not provide that app's icon.

**Code**

* (breaking) Changed `disableDesktopLocalSessions` in Claude Code's managed settings so that the text "true" turns off local sessions, as the boolean does; earlier versions ignored the text.
* (breaking) Changed `sshHostAllowlist` in claude.ai admin settings and in Claude Code's managed settings to also cover a session's jump hosts: each `ProxyJump` host, and the host in a `ProxyCommand` written `ssh -W %h:%p host`, must be on each list that is set, by its `HostName`.
* (breaking) Changed local sessions where claude.ai admin settings apply: a Claude Code managed-settings file on the computer that fails to load now keeps Code sessions from starting or resuming on that computer until it is fixed.
* (breaking) Changed local sessions where claude.ai admin settings apply: the local-session ban (`disableDesktopLocalSessions`) in the computer's own Claude Code managed settings now applies too, so Code sessions on that computer no longer start or resume; sessions already running continue.
* (breaking) Changed saved SSH passwords where claude.ai admin settings apply: the saved-password ban (`disableSshSavedPasswords`) in the computer's own Claude Code managed settings now applies too; passwords already saved are kept but are not offered or used.
* (breaking) Changed SSH sessions on macOS and Linux hosts to not start when the host can't report the real location of one of the session's folders. The error says to start a new session from paths with no symbolic links.
* (breaking) Changed SSH sessions to stop starting the MCP servers from your desktop settings on a remote host whose administrator uses Claude Code's `managed-mcp.json` to allow only their own servers.
* (breaking) Changed SSH where claude.ai admin settings apply: hosts missing from `sshHostAllowlist` in the computer's own Claude Code managed settings are refused, whatever admin settings allow. An empty or malformed list turns SSH off; with no list there, only the admin settings list applies.
* (breaking) Changed the Browser pane in SSH sessions to keep sign-ins separate for each session and only until you quit the app, to open localhost (your computer) and private-network addresses only when you type them, and to no longer open intranet sites at public-looking names, even when typed.
* (breaking) Changed WSL sessions, and SSH sessions on macOS and Linux hosts, to stop using an added folder whose saved path is relative, starts with `//`, or starts or ends with a space, the next time the session starts. The folder stays listed in the session.
* Removed "Download file" for script files such as .js, .bat and .ps1 shown as text in SSH, WSL, cloud and Remote Control sessions; Copy file contents remains.
* Fixed an app update or restart ending work on an SSH host: sessions in the Windows app now carry on with a task still running on the host instead of starting it afresh, and on macOS and Linux a restart after an update no longer ends a task, or drops a permission prompt, older than three days.
* Fixed messages queued or sent in a local session while Claude was working being lost when the app quit, updated or crashed; they now come back at the next launch, held until you send them.
* Fixed removing an inactive session's worktree, from Settings or through Claude, also deleting an archived session's worktree nested inside it, including uncommitted changes; both are now kept, and a worktree that gains uncommitted changes after a clean preview is kept too.
* Fixed SSH sessions in the macOS and Linux apps failing to connect to servers that allow only one session per connection (`MaxSessions 1`). The app now signs in separately for each connection it opens there, so a server that asks for a one-time code at every sign-in asks more than once.
* Fixed the automatic local cleanup deleting a session's Remote Control conversation on claude.ai, for organizations with the Claude Code + Cowork HIPAA configuration; the conversation is now archived.

**Cowork**

* Added a Hand off to Claude Code option to the menu under a design's name. It opens Claude Code with a prompt to build the design in your codebase, or gives you the prompt to paste.
* Changed the import from Claude (third-party) where device management turned it on: a copied Cowork task or project now keeps an attached home, Documents or `~/Claude` folder. Folders above home and system folders such as `~/Library` or `AppData` are still left out.
* Fixed global instructions sometimes reverting to an earlier version after an older task was archived, deleted, cleaned up or continued.
* Fixed recently opened tasks being removed by the automatic local cleanup after an app restart, for organizations with the Claude Code + Cowork HIPAA configuration.
* Fixed the folder picker sometimes showing "Couldn't load" until the page was reloaded.

**3P**

* Added `quickEntryDefaultShortcut`, which sets the Quick Entry shortcut, or `off` for none, for users who have not chosen their own in Settings.
* Added `releaseChannel`. Set it to `staggered` to have devices update to releases that Anthropic marks after they have fully rolled out on `stable`; those devices skip the releases in between, and fixes reach them later.
* Added an optional `icon` to remote and local `managedMcpServers` entries, a PNG or JPEG image as a base64 `data:` URI of up to 4,096 characters, shown so users can tell connectors apart.
* Added nested sessions to local and SSH sessions in the Code tab: Claude can start a task in a separate session, which appears under the original session in the sidebar and reports back to it. Each nested session sends its own requests to your inference provider.
* Added the new Code tab: the New session page with saved environments (folders and SSH hosts), the session rail, sidebar grouping by environment, and the pickers under the message box. Anthropic-hosted cloud environments, Remote Control, voice input and worktrees for extra folders remain unavailable.
* Added to Code tab sessions Claude's plan and a next-step box at the end of a turn, suggested next actions, `/btw` side chats in a pane, and permission requests, questions and suggested tasks shown in the conversation.
* (breaking) Changed `sshHostAllowlist` (beta) to also cover a session's jump hosts: each `ProxyJump` host, and the host in a `ProxyCommand` written `ssh -W %h:%p host`, must be on the list by its `HostName`. The error on a refused session names the host to add.
* Changed "Sign in with Claude Console" to keep your sign-in instead of creating an API key in your organization. The app keeps using a key created by an earlier version until you next sign in.
* Changed `builtinToolPolicy` to accept every built-in tool name Claude Code publishes, so an entry for a tool such as `CronCreate` or `LSP` is no longer dropped.
* Changed `isLocalDevMcpEnabled`: `false` also stops local MCP servers from plugins (your organization's marketplaces included), from Claude Code's `managed-mcp.json` if they use `${VAR}`, and in Code from Claude Code's own configuration files. Remote and org-plugins directory servers still run.
* Changed subagents in Code tab sessions to run in the background even when Claude asks for the foreground, so they keep running after Stop; Claude can also now start a fork of the conversation as a subagent.
* Changed the restart when a device-management profile that sets more than the app-behavior keys first applies while the app runs on a user's own saved configuration: the dialog appears right away, not after `relaunchEnforcementHours`.
* Fixed "Or sign in with Claude.ai" leaving "Couldn't connect to Claude" at every launch where claude.ai is blocked: a launch with nobody signed in to Claude.ai now returns to the organization's sign-in page. On managed devices the error screen also has a "Sign in with your organization" button.
* Fixed Claude in Cowork being told to save its work in a connected folder under an `allowedWorkspaceFolders` entry whose `mode` is `ro`. Claude is now told which folders are read-only and to save new files and edited copies in a writable connected folder or, if there is none, the outputs folder.
* Fixed importing the same folder or exported zip again from Settings > Import & export creating a second copy of every session. Repeating an import made with an earlier version still copies its sessions once more.
* Fixed the environment variables editor failing to open or save, plugin command permissions being forgotten at every restart, and adding a project's folders again not restoring Chat's access to them, after the app's data folder was moved to another computer or the system keychain was reset.

**v2.42304.2**

2026-10-19

Bundled Claude Code version: 2.1.299.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v2.42304.0**

2026-10-15

Bundled Claude Code version: 2.1.299.

**General**

* Changed the certificate that signs the bundled Claude Code helper (`claude.exe`) on Windows to the renewed one that the app and its installer have used since v2.37337.1. Rules that hold the certificate itself, such as a Microsoft Defender certificate indicator, need the new certificate added beside the old one.
* Changed the import from Claude (third-party) where device management turned it on: after the import, Claude now adds local MCP servers and starts those that were on, installs the desktop extensions and uploaded plugins that your organization allows, and, where your organization allows skill creation, uploads skills that grant tools or declare hooks, all without asking you to confirm. Before, each local MCP server waited for you to confirm its command and settings. Organizations under the HIPAA restriction get none of these.
* Improved the import from Claude (third-party): copied scheduled tasks keep their files and folders. Where device management turned it on and no HIPAA restriction applies, Settings > Import offers your instructions for Claude and Cowork, and tasks keep tool approvals for unchanged local MCP servers.
* Fixed Arabic and Hebrew text reading in the wrong order in chat titles, session titles, messages, plans, search results, file views, feedback dialogs and the Code tab.
* Fixed some plugins never installing after being enabled on claude.ai because one of their files is very repetitive, such as a long empty table.
* Fixed some Update buttons planning a restart with nothing on screen while sessions were still running; they now ask first and can be cancelled.
* Fixed the app sometimes starting with no window open, including after restarting from the Help menu on Windows and Linux when the app had started automatically at sign-in.
* Fixed tool approval prompts staying hidden behind a full-screen MCP app after the chat preview was closed.

**Code**

* Added a Context card to the session rail, to the right of the conversation. On plans with usage limits, the ring under the message box now shows plan usage, and context usage is in this card. If the rail is hidden, use the Show session rail button at top right (not yet in third-party deployments).
* Added a session rail to the right of the conversation, with cards including the session's environment, context, connectors, outputs, changes, servers, and background tasks. Right-click a card's header to choose which cards show (not yet in third-party deployments).
* Added environments: save a folder, SSH host, cloud environment, or Remote Control machine, with a worktree and branch setting for each folder, and pick one when you start a session. "Save as environment" at the top of a session saves where it started (not yet in third-party deployments).
* Added nested sessions in local and SSH sessions: Claude can start a task in a separate session, which appears under the original session in the sidebar and reports back to it. In Settings > Claude Code, choose what happens when you ask for an unrelated task (not yet in third-party deployments).
* Added a box at the end of the conversation in local and SSH sessions that shows Claude's plan while it works. When a turn ends, the box can show a short recap with buttons for what to do next (not yet in third-party deployments).
* Added Environment to the sidebar's Group by menu. It groups sessions by their saved local or SSH environment, or by folder or repository when they have none. Custom groups are now called sections (not yet in third-party deployments).
* Changed the New session page: choose where Claude runs and which folder to use in the row under the message box, or pick a recent environment from the card on the page. For a Git folder, Branch and Worktree are at the bottom of the folder menu (not yet in third-party deployments).
* Changed the sidebar's Filter button to Group and sort, which appears when you hover a group heading. Use it to change grouping or sorting, show routines or empty groups, or open View all for archived sessions (not yet in third-party deployments).
* Changed pull request controls to appear in the Changes card on the session rail, instead of in a bar above the message box. Each open pull request's menu has Auto-fix, Merge when ready, and auto-archive options (not yet in third-party deployments).
* Changed the folder and repository menu to appear in the Environment card on the session rail, next to the branch and Remote Control, instead of in the session's title bar (not yet in third-party deployments).
* Changed the row under the message box to hold the permission mode, one menu for model and effort, and the usage ring. The `+` menu and the microphone moved inside the message box (not yet in third-party deployments).
* Changed `/btw` in local sessions to open a side chat in a pane beside the session, with a tab for each side chat (not yet in third-party deployments).
* Changed permission requests and questions to appear in the conversation instead of above the message box. In local and SSH sessions, suggested tasks appear there too (not yet in third-party deployments).
* Changed the Git operations the app runs for you (the commit and stash around a branch switch, the in-folder branch switch, and the push behind "Continue in cloud") to no longer run repository Git hooks; push Git LFS objects from a terminal before continuing in the cloud.
* Removed the "Get started with Claude Code" checklist from the sidebar.
* Fixed "Rewind to here" failing with "Can’t rewind to this message." on any message but the latest in cloud and self-hosted sessions.
* Fixed deleting a session on an SSH host whose helper had not yet updated also deleting a branch holding unpushed commits.
* Fixed SSH sessions silently losing part of Claude's output, getting stuck reconnecting after another session on the same host failed to start, and ending the terminal on Windows computers when the host closed the connection.
* Fixed untracked files in a session's worktrees being deleted when the session was archived after Claude moved it to the cloud.

**Cowork**

* Changed computer use on macOS to no longer save files into hidden or protected folders, such as Homebrew's folders and shell start-up locations, or give a document a hidden or otherwise protected name.
* Changed Settings › Import to no longer offer the third-party app’s local MCP servers for organizations under the HIPAA restriction.
* Fixed computer use typing text twice into a busy web page in a background app.
* Fixed Enter selecting a slash menu item instead of sending the message when a "/" word, such as "/s", came after other words.
* Fixed the conversation sometimes jumping back to the bottom when you scroll up with Page Up, Shift+Space or the Up arrow key while Claude is responding.
* Fixed the workspace sometimes failing to start on Windows with a connection timeout error.

**3P**

* Added support in the macOS and Linux apps for SSH sessions carrying on across an app restart, and automatic recovery on every platform when Claude Code on the host is lost mid-task while the app is running: the app restarts it and continues the task, even with nobody at the computer.
* (breaking) Changed what a failed `PreToolUse` hook does on Windows computers without Git for Windows: if it sets none of `shell`, `args`, or `onFailure`, it now blocks the tool call. Such a hook runs in PowerShell there, where a command written for Bash can fail, so a hook that matches every tool can block every tool call. This includes hooks in plugins and in Claude Code's managed settings (`managed-settings.json` or the Windows policy registry value), such as one that other software adds. Either install Git for Windows in its default location and then quit and reopen Claude, or put the hook's program in `command` and its arguments in `args`. Add `"onFailure": "block"` if a failed hook should still block the call.
* Changed `claudeAiImport.automatic3pImport` to reinstall, without asking, the optional plugins that a user had switched on from any optional `allowedPluginMarketplaces` entry (GitHub, git, or a URL on any host) with the same source in the old and new organization, not only from the gateway or bootstrap origin. This includes computers that moved organizations before this version, at their first launch with it.
* Changed `mcpPersistentAlwaysAllowEnabled` to also apply to Code sessions on the device, in WSL and over SSH: when it is `false`, MCP tool prompts offer "Allow for this session" instead of "Always allow", and scheduled tasks offer no lasting approval unless `mcpScheduledTaskApprovalLifetimeDays` is one day or more.
* Changed Chat's file-analysis sandbox (`chatAdvancedFileAnalysisEnabled`) to reach the hosts in `coworkEgressAllowedHosts`, for example to install packages. As in Cowork, its commands run without an approval prompt. Before, it had no network access by default. With no list, or an empty one, it still has none.
* Changed session export in Settings > Import & export to cover everything by default instead of the last 30 days and to list what the file includes and leaves out; the import of a Claude Desktop export file also starts on everything.
* Fixed a message typed at the token limit being discarded in Cowork and Chat. The message shown at the limit now also says when the limit resets and, in Cowork and Chat, has a View usage button.
* Fixed Code tab SSH sessions on Windows hosts without Git for Windows refusing every shell command with "Enterprise policy requires sandboxing". The refusal stays for organizations that deny or ask on Bash commands by pattern, or whose `disabledBuiltinTools` holds `Bash` (with or without a pattern), `PowerShell` with a pattern, or a name the app does not recognize.
* Fixed connectors losing their saved sign-in when Claude starts while the macOS keychain is locked; the connector now says what to do.

**v2.37337.1**

2026-10-13

Bundled Claude Code version: 2.1.295.

**General**

* Added "Open in new window" for chats, so a conversation can stay open in its own window beside the main window.
* (breaking) Removed the former managed-configuration key names `isDxtEnabled`, `isDxtSignatureRequired`, and `isDxtDirectoryEnabled`. In a profile that still uses one, the name is now an unrecognized key: its setting no longer applies and the deprecation notice no longer appears, so unsigned extensions load and, on standard deployments, extensions are allowed and the extension directory shows. Set `isDesktopExtensionEnabled`, `isDesktopExtensionSignatureRequired`, and `isDesktopExtensionDirectoryEnabled` to the same values. This differs from earlier notes for third-party deployments, which said extensions would be disabled and only signed extensions would load. A macOS profile or Windows user policy that holds only former names is no longer read as managed configuration, so the device becomes unmanaged. A Windows machine policy or Linux managed settings file that holds only former names is reported as a configuration error, and local settings stay disabled.
* Changed the certificate that signs the Windows app and its installer to a renewed one from the same publisher. Rules that allow Claude by publisher are unaffected; rules that pin the certificate itself need the new certificate added beside the old one.
* Fixed a message that failed to send being lost when the page reloaded; it now stays in the chat with its Retry.
* Fixed chats losing access to this computer's files and apps when registering the computer took more than a few seconds.
* Fixed computer use in the background taking your keyboard: a dropdown menu that a click or key opens in a background app is now closed again at once instead of swallowing what you type.
* Fixed MCP servers and preview dev servers launched through npx or npm failing to start on Windows when Node is installed under Program Files or an argument contains a space.
* Fixed new Cowork tasks and Code sessions still connecting through the previous proxy after a proxy auto-config (PAC) file's answer changed, which failed with connection errors until the app was restarted.
* Fixed plugins loading without their skills and tools, scheduled tasks failing to load, folder reads, and "Open with Claude" failing when the Windows profile lives in an FSLogix or similar profile container.

**Code**

* Added Auto save to the Files pane editor, with an option in the pane menu to turn it off.
* Changed SSH on Windows to use only an `ssh.exe` found on `PATH`. A `.bat`, `.cmd` or `.ps1` wrapper named `ssh` is no longer run.
* Fixed Code sessions with hundreds of added folders failing to start on Windows.
* Fixed file edits being skipped in SSH sessions on Mac hosts that use a worktree while the app is closed or the computer is asleep.
* Fixed messages Claude wrote before a tool call disappearing into a collapsed group of tool calls.
* Fixed sessions failing to start when many sessions that each use a worktree of a large repository start at the same time.
* Fixed sessions that hold a very large prompt sometimes showing an error in place of the conversation.
* Fixed sessions with background agents not continuing on their own after the 5-hour usage limit resets.
* Fixed some Claude Code crashes on Windows that cut off a response showing "Session was interrupted" instead of the crash message with Try again.

**Cowork**

* Improved the "workspace disk full" prompt so cleaning up frees enough space to keep working.
* Fixed charts, tables, and diagrams in artifacts staying blank when offline or when the network blocked the site their libraries came from. The libraries now come with the app.
* Fixed Cowork tasks on a computer whose administrator turned off the local VM trying to start on that computer instead of in the cloud.
* Fixed messages that could not be sent sometimes appearing as sent, with no error shown.
* Fixed scheduled tasks on your computer that could not be edited after their first run ("Failed to update scheduled task").
* Fixed the first message of a new task being lost when the app reloaded while the task was starting.

**3P**

* Added `developerModeEnabled`, which lets admins turn off Developer Mode and block installing extensions from a folder. It also applies on standard deployments.
* Added a "Not set" or "Allow none" choice to the empty `coworkEgressAllowedHosts` and `sshHostAllowlist` (beta) lists in the Setup window. "Allow none" saves and exports an empty list.
* Added a configuration warning for a `disabledBuiltinTools` entry spelled with underscores or hyphens, such as `web_fetch`; the warning gives the correct name, `WebFetch`.
* (breaking) Removed the deprecation notices for the spellings that stopped being accepted on October 7, 2026: header maps written as a string or list, `inferenceGatewayAuthScheme: "auto"`, the `ask-session` permission value, older `managedMcpServers` entry forms, and the `orgPluginSettings` record form. Such a value is now reported like any other invalid value; the replacements are listed under v1.40609.0.
* (breaking) Removed the former key names `enduserAttribution`, `trustBootstrapLocalExec`, and `inferenceGatewayHeaders`. In a configuration that still uses one, the name is now an unrecognized key: its setting no longer applies and the deprecation notice no longer appears. End-user attribution is then on, except in the Windows registry, where names ignore case and `enduserAttribution` still reads as `endUserAttribution`. A `bootstrapUrl` set by device management (on Windows, machine policy only) is trusted without asking each user. No custom inference headers are sent. Use `endUserAttribution`, `trustBootstrapDelivery`, and `inferenceCustomHeaders` instead. The former extension key names are under General.
* Changed `disabledBuiltinTools`: a `WebFetch` or bare `Bash` entry added by device management now also applies to Cowork and Chat conversations already open.
* Changed `disableNonessentialServices` so that it no longer turns off Chart.js, Grid.js, and Mermaid in artifacts, which now come with the app.
* Changed `managedMcpServers`: an entry whose `toolPolicy` is malformed is no longer dropped. It is kept with that tool, or every tool, blocked, and a configuration error is reported.
* Changed `sshTransport` (beta) on every platform: a value that cannot be read, such as a misspelling, now counts as `builtin` instead of the default engine.
* Changed OAuth-protected MCP connectors to ask you to sign in again once after this update, and again whenever a connector's URL changes.
* Changed the Setup window's `.reg` export to write machine policy (`HKEY_LOCAL_MACHINE`) instead of user policy (`HKEY_CURRENT_USER`); importing the file now needs administrator rights, and deploying it as user policy means replacing `HKEY_LOCAL_MACHINE` with `HKEY_CURRENT_USER` first.
* Changed which hosts the agent's tools reach automatically: your inference provider's, gateway's, and OTLP collector's hosts and `api.anthropic.com` are no longer added to `coworkEgressAllowedHosts` for you. List them if your agents' shell commands, web fetches, or http hooks call them.
* Fixed "Save image" and "Copy image" failing in the Code tab.
* Fixed a connection delay when Claude started before the configuration server was reachable; Claude now retries when you wake or unlock the computer, or return to the app.
* Fixed Auto permission mode being greyed out as "Not available for the selected model" in the Code tab for the Claude Haiku model that supports it, which caused new Code sessions to start in Accept edits.
* Fixed conversations disappearing from the sidebar and not opening when `coworkTabEnabled` is `false`. This affected Cowork tasks, including conversations started from the home screen while Unified Claude (beta) was on. They now stay listed and open read-only until Cowork is re-enabled.
* Fixed Cowork not starting a task when the organization's model list had not loaded. Cowork now waits a short time for the list, then starts the task or shows why it cannot.
* Fixed file edits in an SSH worktree session on a Linux host sometimes landing in the main checkout or another session's worktree.
* Fixed MCP connector sign-in failing through explicit OAuth endpoints for identity providers whose issuer has a path.
* Fixed model pickers showing no Effort control for newer models when `modelCatalogEnabled` is `false`; picker names, descriptions, and recommended effort levels now follow the catalog bundled with the app.
* Fixed scheduled Cowork tasks that never started on a computer where Claude's workspace fails to start; due tasks now start without the workspace after about ten minutes, with commands that need the workspace failing in those runs.
* Fixed the "Strict sandbox mode" switch under Settings › Claude Code, and the /status card's Sandbox row, showing strict mode as off when your organization's configuration already enforces it.

**v2.31226.1**

2026-10-09

Bundled Claude Code version: 2.1.295.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* Changed MSIX installs on Windows so that programs started through Git Bash in a session end when the app updates instead of staying open.
* Fixed every request failing on a 1M-context model when the inference gateway or cloud provider refuses the 1M-context capability; the request is now resent without it.

**v2.31226.0**

2026-10-08

Bundled Claude Code version: 2.1.293.

**General**

* Added skills and local MCP servers to Settings > Import where importing this computer’s third-party history is on: skills saved in Claude (third-party) upload to your own skills automatically, and local MCP servers can be added and started after you confirm the command and settings each one runs with.
* Fixed chats showing "Page not found" when they could not be loaded because of a server or connection problem; the page now says the chat could not be loaded and offers a retry.
* Fixed dictation continuing to record after you let go of the microphone button, when holding it was the first microphone use since the app started.
* Fixed messages being sent under a different organization after the page switched organizations: a message held up by a sign-in prompt is no longer sent, one reported as not sent returns to the message box instead of sending later, and a stopped button or reply send now says why.
* Fixed programs that a session started, such as MCP servers, and the helper processes of local MCP servers staying running on Linux after the app crashed or was force-quit.

**Code**

* Changed environment variables to live on your saved environments: "This computer" starts clean, existing machine-wide variables are copied into the environments created for you, and the session’s Environment card shows the saved environment you started from.
* Changed SSH sessions to stop continuing an interrupted task on their own: select the session in the sidebar to resume it, a stopped task shows a message with Try again instead of nothing to press, and a task dropped when the host’s sign-in expired while the app was closed now says so.
* Fixed closing the window with the menu-bar icon turned off (Windows and Linux) stopping running sessions without the "Claude is still working" prompt.
* Fixed group delete of Code sessions: when uncommitted changes turn up partway through in a worktree folder the confirmation had not listed, that session is now kept with a notice.
* Fixed SSH sessions dropping their connection while idle or loading a large file, failing on hosts that print a notice before file transfer, staying at "Setting up plugins...", asking you to sign in when retrying was enough, and losing earlier messages on Windows hosts using cmd.exe or PowerShell.
* Fixed the Files pane losing unsaved edits: leaving the session with Auto save off now prompts first, and a file deleted, moved or changed on disk no longer discards your edits or mishandles the next key press.

**Cowork**

* Improved computer use on macOS: it no longer saves into hidden folders or types into an app that is not responding, menu commands are no longer reported as disabled after an app was briefly busy, screenshots show under the right step, and text is no longer reported as typed when nothing was.
* Fixed a scheduled task created while the task list was still loading overwriting the prompt of an existing task of the same name.
* Fixed Claude asking for access to a folder the session already had, which left scheduled runs waiting on an approval nobody was there to give.
* Fixed plugin installs, updates and marketplace refreshes sometimes failing or leaving a plugin missing from the list when started right after another, and a removed marketplace leaving an entry behind that could block adding another marketplace with the same name.
* Fixed scheduled tasks skipping a tool that an organization’s approval policy marks "ask": the run now shows the approval prompt and waits, and a newer run of the same task retires an earlier run’s unanswered prompt.
* Fixed the "Scheduled task failed" notification not appearing when a scheduled task’s sandbox could not start.

**3P**

* Added `desktopHome` for Unified Claude (beta), which combines Chat and Cowork into one experience, with Cowork’s agentic capabilities: set it to `standard` to turn Unified Claude on, to `off` to turn Chat and Cowork off entirely (Code is not affected), or leave it out of your configuration to stay on the current Chat and Cowork split until November 10, when Unified Claude goes on for all orgs. While the key is set, `chatTabEnabled`, `chatAdvancedFileAnalysisEnabled` and `coworkTabEnabled` have no effect. A value the app does not recognize, such as `Standard`, reads as `off`.
* Added `otlpAttrMaxChars`, which sets the length at which Cowork tasks and Code sessions cut captured content, such as a raw API body, in the OpenTelemetry export (256 to 15,000,000 characters; 61,440 when unset).
* Added more to what `claudeAiImport.automatic3pImport` brings to a computer’s new organization: Cowork artifacts, projects, memory and global instructions, scheduled tasks from Cowork and Code, uploaded plugins, saved skills, and the optional plugins a user had on from the organization’s plugins directory or a marketplace served from its gateway’s or bootstrap server’s own address.
* Added two switches for `desktopHome` to the Setup window’s Allowed surfaces section: "Opt into the new Chat and Cowork unified view" and "Chat and Cowork unified view". While the key is set, Allow Chat, Allow Cowork and Advanced file analysis are hidden (their values are kept), and one "Chat and Cowork unified retention period" sets both retention periods.
* Changed `allowedWorkspaceFolders`: in SSH sessions Claude’s file tools can no longer modify a folder marked `ro`, as in a local Code session. Not enforced on Windows hosts, or on a host with Claude Code managed settings of its own; the key’s help text lists the other limits.
* Changed `inferenceModels[].prefer1m` and `modelPrefer1mContext`: each model that offers 1M and has the preference now shows as one model picker entry, with no standard entry beside it. New sessions on it use the 1M context window, also for people who had picked the standard entry; sessions already started keep theirs. Before, the preference only moved the starting selection, and only for the first model.
* Changed what `claudeAiImport.automatic3pImport` does without asking: the Cowork memory and global instructions it now brings over are used at once, and the scheduled tasks, plugins and skills arrive on or off as they were; only a brought-over project’s instructions wait for the user to accept them before new tasks use them. This can also reach computers that moved under an earlier release, at their first launch on this version.
* Removed the "Send to cloud" option from the Code tab’s suggested-task cards, which third-party deployments cannot use.
* Fixed a skill switched off in Customize still being offered to Claude and still running when asked for by name, and a skill deleted there still being offered in a Code session that was already running.
* Fixed Claude’s file edits in a worktree session sometimes landing in the main checkout or in another session’s worktree, except in SSH sessions on a Linux host over OpenSSH.
* Fixed Cowork tasks failing to start on Linux when the memory index is very long.
* Fixed the "Can’t reach" connection warning appearing when the inference provider is reachable but slow to respond.
* Fixed the command palette’s first row ("New chat" or "New session") not starting a conversation.
* Fixed the model picker showing identical rows when the model catalog or an administrator’s model list gives several model ids one name: each such row now shows the part of its id that differs, and its full id on hover.
* Fixed the OpenTelemetry export counting sessions nobody opened: background reads of the Code tab’s slash command and agent lists no longer send records or add to `claude_code.session.count`.
* Fixed tool calls to an OAuth-authenticated server in `managedMcpServers` failing until the next scheduled token refresh when the server rejected the token early, sometimes with a blank error, and failing for up to 30 minutes after the device came back online from a long offline period.

**v2.26454.2**

2026-10-07

Bundled Claude Code version: 2.1.293.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v2.26454.0**

2026-10-06

Bundled Claude Code version: 2.1.289.

**General**

* Fixed a reply or tool step that fails to draw taking the whole chat down with it; the reply now shows as plain text, the step reads “Couldn’t load this.”, and the rest of the chat stays.
* Fixed editing a message spoken in voice mode, which could cut the conversation back to its first message; the edit now shows a notice and keeps your words instead.
* Fixed image and document attachments failing to load on Ubuntu 22.04, Debian 12 and other older Linux distributions.
* Fixed installed plugins disappearing after a plugin was uploaded at a moment when the app could not read its list of installed plugins.
* Fixed the app crashing shortly after launch for people with a very large number of Cowork tasks.
* Fixed the whole app closing when a built-in browser tab whose page had crashed was resized, reloaded, or switched to a device size.

**Code**

* Fixed a new session quietly switching to Local, and running the prompt on this computer, when the picked Remote Control computer or cloud environment went away while you were typing.
* Fixed Cmd+Q, the Quit menu item and the tray Quit skipping the “Claude is still working” prompt and stopping running sessions without asking.
* Fixed file edits being skipped in SSH sessions on Linux hosts that use a worktree while the app is closed or the computer is asleep.
* Fixed new sessions where Claude couldn’t take actions in the app, such as changing settings, opening files in your editor, or keeping your computer awake.
* Fixed SSH sessions stopping with no message, or sitting idle instead of picking up where they left off, after Claude Code restarted on the remote host; the session now shows an error with Try again and resumes when reopened.
* Fixed typed messages, pasted images and attached files being lost when a message failed to send, or when a new session failed to start or was stopped while starting.

**Cowork**

* Changed computer use on macOS to no longer edit or save hidden files and folders in your home folder, such as `~/.vimrc` or `~/.aws`.
* Fixed a scheduled task that was moved to the cloud showing up as a separate paused task on this computer when cloud tasks failed to load, where turning it on could run the task twice.
* Fixed Claude being unable to use document menu commands, such as New Slide or Undo in Keynote, or to click and drag on some canvases while the app stays in the background.
* Fixed Cowork tasks failing to start in a second copy of the app running on the same Windows account.
* Fixed the app freezing when a second message was sent to a new task before the task had finished starting.

**3P**

* Added `claudeAiImport.allowedOrganizationUuids`: the Claude.ai organizations users may import chat history from. When set, users can import only by signing in to Claude.ai, and only from an organization on the list; importing from a file is turned off.
* Added `microsoftAuthDefaultAccount`: when set to `enabled`, Connect on the Microsoft 365 connector on Windows signs in with the work account already signed in to Windows, with no account picker. Defaults to `disabled`.
* Added a “Use a different account” button and a line showing the signed-in account to the Microsoft 365 connector.
* Added an event sent to your OTLP collector when an SSH host isn’t running the sandbox your configuration asks for.
* Added the `desktop_claude_ai_import` event to the desktop OpenTelemetry export at log level `info`: it is logged for each Claude.ai history import made by sign-in or from a file, and for an import by the built-in Claude.ai sign-in it names the organization the history came from.
* Changed `inferenceGatewayAuthScheme: "sso"` to have no end date in this release and later: if `inferenceCredentialKind` is not set, they keep reading `sso` as `inferenceCredentialKind: "interactive"` after October 7, 2026. Earlier releases still stop accepting it on that date.
* Changed connectors on a computer login that several people share: each person now keeps their own built-in and OAuth connector sign-ins. A different person who signs in starts with their connectors disconnected, and the earlier person’s sign-ins are kept for when they sign in again.
* Changed Teams chat search in the Microsoft 365 connector to need the `ChannelMessage.Read.All` permission; without it, searches return a message with a consent link. Grant Entra admin consent, then set Access (`scope`) to the permissions the connector already uses plus this one, and have users reconnect.
* Fixed organization plugins a user installed disappearing after the admin’s plugin folder was redeployed.
* Fixed saving a skill with a very long description causing every skill kept on this computer to be removed. A description over 1,024 characters is now refused with the reason.
* Fixed the Microsoft 365 connector’s Access setting replacing the default permissions (mail, calendar, files) with a single permission when an administrator added one. Access now shows the defaults as selected, so adding one keeps the rest, and a custom list can be reset to the default.

**v2.19675.1**

2026-10-05

Bundled Claude Code version: 2.1.288.

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* Added read-only access in Chat to folders you add to a project after this update; to use a folder added earlier, add it to the project again and start a new chat.
* Fixed skills uploaded as a `.zip` or `.skill` file keeping only their `SKILL.md`; the archive's other files are now saved, and renaming a skill keeps them.
* Fixed skills with names in other scripts or with punctuation not being found by Cowork and Code sessions, and skill uploads being refused when the zip holds very compressible files or keeps `SKILL.md` deep inside a repository download.

**v2.19675.0**

2026-10-01

Bundled Claude Code version: 2.1.286.

**General**

* Fixed a crash when opening a tool step whose details list a word such as "constructor".
* Fixed a message that failed to send sometimes looking sent, with Claude still working, or disappearing if you had already started typing the next one; a message that cannot be sent now offers Retry.
* Fixed conversations failing with a request error on every later message after a connector, tool or hook returned an unusually shaped result.
* Fixed Quick Entry on macOS discarding your message when an attached file had been moved, deleted, or could not be read before you sent it; the message is now sent without that file and a notice says so.
* Fixed the Windows app failing to start when the Google or Chrome folder under `LocalAppData` is a junction.
* Removed computer use on macOS 13 and earlier, where its screenshots could never be taken; it requires macOS 14 or later. The Computer use section in Settings now stays visible and explains why when computer use is unavailable.

**Code**

* Added comments on lines of an open file in the Files pane: click the + beside a line, or select text and choose Add comment, and the comment is sent with your next message.
* Fixed a finished session showing as working again after a model switch, a built-in slash command such as `/plan`, or a `!` command Claude did not answer, which could hide the usage-limit notice, make Try again send an extra message, or count a resumed turn's time from the wrong point.
* Fixed a session preset's permission mode not being applied when the preset also changed the model.
* Fixed Claude not being able to run commands in the Terminal panel on Windows.
* Fixed new sessions in organizations with Claude Code zero data retention keeping their first few words as their name; they now get a generated title a few seconds after they start.
* Fixed Claude Code failing to start on some Macs right after a desktop update.

**Cowork**

* Fixed a reply still showing as waiting on you after its sign-in request had expired.
* Fixed a tool request that was restored without its details being approvable before the details arrived; its card now waits for them and offers only Deny.
* Fixed Claude clicking the wrong item, missing an open menu, or bringing the app to the front in apps such as Slack while working in the background.
* Fixed network requests failing on corporate networks where the proxy is set by a one-word host name, and the sandbox being left without a proxy until the app restarted when the proxy auto-config (PAC) file failed to download, such as right after a VPN switch.
* Changed scheduled tasks that Claude creates for you to use "Automatically approve" by default where your organization allows it, so their runs use tools without asking first and pause only when something looks unsafe. Not in third-party deployments where tasks run on your computer.

**3P**

* Added Excel, Word and PowerPoint previews in the Code tab when Claude's workspace isn't running yet: Excel opens in the document viewer, and opening a Word or PowerPoint file starts the workspace.
* Added the Linux spellcheck dictionary download to the Egress Requirements list; on Linux, `disableNonessentialServices` now also skips that download and turns spellcheck off.
* Changed the default context window for Opus 4.7 and later, Sonnet 5 and later, and Fable 5 and later to 1M tokens behind a gateway or custom base URL; previously 200K unless the "1M context" option was picked.

**v2.16120.0**

2026-09-29

Bundled Claude Code version: 2.1.284.

**General**

* Added creating a Google Doc, Sheet or Slides deck from the new chat's Output picker with a connected Google Drive, and fixed the Google pane showing "Owner unknown".
* Fixed a failed message reappearing over newer typing, dictated text dropped when a queued message sent, the first message after a voice conversation replying to an earlier response, and a new chat from the command palette sending into an open incognito chat or being lost.
* Fixed editing a sent message starting from text missing parts of what you sent, attached files disappearing when you typed a reply to Claude's question card, a removed text file still being kept among the chat's files, and large documents from a connected app blocking sending.
* Fixed problems while a chat was open in its own window: the conversation could jump during streaming when the main window was minimized, usage and credits buttons in the main window could stop working, and the browser, artifact, and file preview panes could go blank.
* Fixed Quick Entry: prompts sent while the app was still loading could be lost, files sent to an existing chat lost their names (leaving text, code, and Office documents unreadable to Claude), and using it right after an app update could crash the app.
* Fixed the whole chat being replaced by an error screen when one of Claude's cards (such as a weather or map card) failed to draw; the card's place now says "Couldn't load this." and the rest of the conversation stays open.
* Fixed `/docx`, `/pdf`, `/pptx` and `/xlsx` being rejected as unknown skills and missing from the Cowork slash menu, and removed Cowork-only skills from the Code tab slash menu, where they could not run.

**Code**

* Changed Max effort to apply to the current session only, as in the Claude Code CLI, so new sessions no longer start at Max, and fixed changing the effort level in an open session also changing which model new sessions start on.
* Changed worktree cleanup: a session's worktree is kept until the session is archived, however long it sits idle, and worktrees you or the CLI create under `.claude/worktrees` are never removed by the app.
* Fixed archiving a session deleting uncommitted work in a worktree created before the worktree location was changed, on macOS and Linux.
* Fixed Code sessions in a worktree being refused with "This workspace isn't trusted" and never showing the trust dialog, and forked sessions being stopped by a workspace-trust check on their own worktree after an app restart.
* Fixed SSH sessions reopening idle instead of continuing the interrupted task when Claude Code on the remote host had stopped while the app was closed, and SSH connections on Linux not using the ssh-agent from your shell startup files.
* Fixed the main window being replaced by an error screen when a popped-out session's chat hit an error; the chat now shows Try again instead.
* Changed worktree sessions on Claude Code 2.1.275 or later to read project settings, hooks and MCP servers from the project folder you opened instead of the worktree's checked-out branch, with that folder's `.claude` config and `.mcp.json` read-only where the session runs outside it; now also on Windows SSH hosts.
* Fixed a conversation staying on an out-of-date Claude Code after an app update; when the API refuses it, sending again now resumes the same conversation on the current version.
* Fixed SSH sessions being restarted, and their running turns killed, when the remote server was slow to answer the first contact after a reconnect.
* Fixed worktree sessions on Windows sometimes being refused in repositories with a folder named `claude` in their path.

**Cowork**

* Changed organization tool policies in tasks on your computer: a connector tool set to "Restrict to Ask" now asks for your approval, including in "Skip all approvals" mode (newly started tasks only), and an ask policy on a file tool shows an approval prompt instead of refusing the call.
* Fixed "Failed to start Claude's workspace" on Windows when Claude is installed on a drive other than the system drive.
* Fixed a message sent from another window or device being stopped or lost when you restarted from or edited an earlier message at the same time.
* Fixed Office file previews that kept failing until the app was restarted when Claude's workspace got stuck; the preview now says what failed (workspace not responding, no permission to the folder, file gone) and, on third-party deployments, can restart the workspace in place.
* Fixed skills that Claude proposes or writes in a conversation being saveable from the chat cards with no instructions, which saved an empty skill or emptied the one it updated; the cards now say why.
* Fixed the Cowork data export keeping hidden characters in file names.
* Added inline playback for video outputs in the file pane, with thumbnails in the chat.

**3P**

* Added `deniedPluginMcpServers`: URL patterns for remote servers that plugins may not connect in Cowork, Chat and Code sessions (in Code sessions, matching servers from Claude Code's configuration files too). A match stays blocked even when `allowedPluginMcpServers` admits it; unset or empty blocks none.
* Changed `userPluginMarketplacesEnabled`: when set to `false`, plugin marketplaces the organization did not provision are hidden, installs and updates from them are refused, and Code and Cowork sessions are told not to load their plugins; previously only adding marketplaces was blocked.
* Removed `a-cdn.anthropic.com` and `a-api.anthropic.com` from the network requirements list under nonessential telemetry; the app has not contacted them since 2.110.0, so firewall allowlists may drop them, and leaving them in place is harmless.
* Updated the Code tab's composer to the redesigned card, with the + menu first in the row under the box, ahead of permission mode and model.
* Fixed the diagnostic report's network reachability check and the Setup window's connectivity test reporting a server on a non-default port as unreachable, and the firewall allowlist omitting that port.
* Fixed two model picker descriptions showing in English when the app is set to another language.

**v2.9939.4**

2026-09-27

Bundled Claude Code version: 2.1.284.

**General**

* Added support for Claude Sonnet 5.5.
* Fixed sessions failing on every message with an API error caused by certain web search results or earlier extended thinking in the conversation's history.

**Code**

* Fixed the warning about a changed organization not appearing in sessions.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v2.9939.2**

2026-09-24

Bundled Claude Code version: 2.1.281.

**General**

* Removed the Cmd+. (Ctrl+. on Windows and Linux) shortcut for showing and hiding the sidebar; Cmd+B (Ctrl+B) still does it.
* Fixed 1Password autofill filling the wrong browser tab when Claude works across several tabs.
* Fixed a message typed into a new chat or task being lost when you are asked to sign in again before sending.
* Fixed Arabic and Hebrew messages drawing quote bars and list bullets on the wrong side, and mirroring code and math.
* Fixed Code tab and Cowork sessions failing to start on some Macs that had updated to version 2.9939.1.
* Fixed copying part of a reply that contains math pasting scrambled text instead of the formula.
* Fixed plugins that contain a `.zip` file never installing in the app after being enabled on claude.ai.
* Fixed the app failing to start on some Windows machines after updating, with the error "Cannot create a stable subkey under a volatile parent key".

**Code**

* Changed session deletion to also remove the session's Claude Code transcript and related files from your computer, so `claude --resume` can no longer reopen it.
* Fixed a new session's first message failing with "does not support this model" right after an app update, while the Claude Code version its model needs was still downloading; the message now waits for the download.
* Fixed Auto mode sometimes denying a request you had just typed as if you had not asked for it.
* Fixed earlier messages sometimes not loading when you scroll up in a long session.
* Fixed SSH connections failing with "no route to host" to machines on your local network from a Mac where a Homebrew or other non-Apple `ssh` is first on `PATH`, and with "SSH master exited before the connection was established" from a Windows computer using the new connection engine to a Windows host whose login shell is `cmd.exe`.
* Fixed the app using a full CPU core on Windows after archived sessions' worktrees were cleaned up.

**Cowork**

* Fixed Download in the chat's file pane failing for a document Claude saved to your project.
* Fixed scheduled tasks with an empty description showing no prompt, with Run now disabled, edits failing, and Move to cloud blocked.
* Fixed sessions failing to start on Windows for accounts with many connected folders, on standard deployments; third-party deployments are covered only where Auto mode is offered in Cowork and no model's effort is capped.
* Fixed sessions failing to start with a "Claude Code crashed" error on some Windows MSIX (enterprise-packaged) installs.
* Fixed the new-task screen still offering a model an organization admin had turned off, which made the new task fail.
* Fixed the workspace on Windows failing to start with "VM service not running" until the computer was restarted, after its background service had stopped; the app now starts the service again itself.

**3P**

* Added the extended-thinking switch beside the effort control in the Cowork message box.
* Changed `allowedPluginMarketplaces`: a `url` marketplace's `credentialHelper` can print a JSON object of HTTP headers (the form a managed MCP server's `headersHelper` prints), which are sent on every request to that marketplace, in addition to the existing token and credential-line forms.
* Changed `autoModeEnabled`: unless it is `false`, new Code tab sessions now start in Auto mode where the selected model supports it, and when the key is not set the Code tab now offers Auto mode (previously only when it was `true`). Cowork and Chat are unchanged: only `true` offers it in Cowork, where sessions still start by asking before each action unless the user last picked "Automatically approve". Set the key to `false`, or `disableAutoMode` to `"disable"` in Claude Code's `managed-settings.json`, to keep Auto mode off.
* Changed `deploymentDisplayName` to also stand in for your organization's name in dialogs and messages that otherwise show the inference provider's name.
* Changed `inferenceIdpOidc.resource` (and `inferenceGatewayOidc.resource` in existing gateway configurations) to also accept an identifier with a scheme of its own that is not a web address, such as an AD FS relying-party identifier (`urn:…`), which is sent exactly as written; URLs and values without a scheme behave as before.
* Changed Code and Cowork sessions on a gateway configured with `inferenceGatewayAuthScheme: "x-api-key"` to send no nonessential Claude Code traffic (usage telemetry, error reports, release-note and registry fetches) to `api.anthropic.com`, as when `disableNonessentialTelemetry` is `true`.
* Changed Code and Cowork sessions to start Claude Code with fast mode turned off; `/fast` now reports that fast mode is not available.
* Changed Code tab sessions to ignore every Claude Code provider-selection environment variable set in the user's own environment or in the app's Settings (most were already ignored); the managed configuration alone selects the inference provider.
* Changed connectors on a computer login that several people share: when a different person signs in to the app, the built-in and OAuth connectors now start disconnected and have to be connected again; signing out and back in as the same person keeps them connected.
* Changed managed MCP server connections (`managedMcpServers` and MCP servers from organization plugins) to no longer follow HTTP redirects: a server whose URL redirects now reports a configuration error, so give the server's final address.
* Changed the built-in browser under the default `builtinBrowserDefaultDomainPolicy: "allow"`: Claude now asks before each of its actions on a site that Anthropic's site-safety list flags for confirmation. Only a site listed in `builtinBrowserAllowedDomains`, which applies under `"block"`, skips that confirmation; sites the site-safety list blocks stay blocked under either policy.
* Fixed Code tab sessions on Windows computers without Git for Windows refusing every shell command with "Enterprise policy requires sandboxing".
* Fixed Cowork cost and token usage metrics sent to `otlpEndpoint` being dropped by some OpenTelemetry backends as too frequent; Cowork sessions now export once a minute, Claude Code's default, as the Code tab does.
* Fixed gateway and Bedrock `external-idp` sign-ins through your organization's identity provider running out with no warning when the provider issues no refresh token; the "Your session expires in …" notice now appears ahead of time.
* Fixed read-only tools from managed and built-in MCP servers showing the approval warning meant for tools that can modify data; they now offer "Always allow" unless `mcpPersistentAlwaysAllowEnabled` is `false`.
* Fixed republished plugins from a pinned organization marketplace reaching users only after a restart: a configuration change that only moves `manifestSha256` or a commit `ref` on existing `allowedPluginMarketplaces` entries now applies to the running app.
* Fixed the app's own OpenTelemetry events being rejected with a "401 missing\_token" error by a gateway that users sign in to directly and that is also the `otlpEndpoint`.

**v2.7032.0**

2026-09-22

Bundled Claude Code version: 2.1.280.

**General**

* Fixed a chat message sent with no network connection appearing to send for about a minute before failing; it now fails within a few seconds and says you went offline, and a connection that has gone quiet after your computer wakes or your network changes reconnects right away.
* Fixed a message sent while Claude is still working sometimes being ignored, and sometimes landing out of order in the transcript with the step before it looking unfinished.
* Fixed Claude becoming the default app for files such as .md and .docx, and Windows asking which app to use for files that already have a default app. Claude also no longer appears in the macOS "Open with" menu for Excel and PowerPoint files; "Other…" in that menu still opens them in Claude.
* Fixed editing a message while another reply is still running losing your edited text when the server refuses the edit; the editor now reopens with your words.
* Fixed the app freezing for a few seconds after launch or reload on some machines, most often on Windows.
* Fixed the whole window being replaced by a "Couldn't finish loading" screen when a chat's side panel failed to download; the chat now stays open and the panel's button shows the problem with a Retry button.

**Code**

* Changed SSH sessions on the new connection engine (the computer's own OpenSSH, the default on macOS and Linux) to run the MCP servers from your desktop settings under Claude Code on the remote machine, so their tools keep working while the app is closed; the session's MCP list says when one isn't installed there or the host already has its own.
* Fixed Claude asking for approval before every terminal command while Remote Control was on, even when you were typing at your computer; it now asks only when the work was started or steered from another device, and that card can turn Remote Control off for the session.
* Fixed long delays in large repositories when starting a new worktree session and when archiving or deleting a session, including the app freezing for up to half a minute on macOS when the repository has a very large `node_modules` folder.
* Fixed resuming a session failing with "this session's branch is checked out somewhere else" when only the session's own worktree, in the app's worktrees folder, had the branch checked out.
* Fixed sessions starting slowly, and already-open sessions briefly stalling, when many sessions are open.
* Fixed sessions that were waiting on your reply being auto-archived shortly after the app restarted, and the sidebar losing their needs-input marker on restart.
* Fixed SSH connections on some Windows computers failing with "spawn EPERM" or never asking for a password, and connections failing over a private key file that other accounts could read; the app now falls back to its built-in SSH engine, or makes the key file private, and connects.
* Fixed two causes of repeated requests to sign in again: a brief network interruption no longer signs the Code tab out while Chat stays signed in, and a sign-in renewal is no longer thrown away when the server's answer arrives just after a 30-second limit.

**Cowork**

* Added the health-data consent dialog and the Microsoft 365 work-account notice before a connector is added from a chat suggestion or the suggested-connectors card.
* Fixed "Couldn't delete this task" on Windows when deleting a task that was running or had just finished.
* Fixed built-in and account skills loading without the Skill tool; they load through it again, as plugin skills do, so references to a skill's own folder resolve.
* Fixed connector suggestions in chat offering Connect for a connector your organization has not enabled, which then failed with a permissions message; the suggestion now offers Request where your organization accepts connector requests, and otherwise says to ask an organization owner.
* Fixed messages that start with a file path or file name, such as `/tmp/notes.txt`, being refused with an "Unknown skill" error instead of being sent.
* Fixed workspace setup failing on every launch after a corrupted download, including with the offline installer.

**3P**

* Added `inferenceCredentialKind: "external-idp"` on the gateway and Bedrock providers: users sign in through your organization's OpenID Connect identity provider, configured with the shared `inferenceIdpOidc` and `inferenceIdpAuthFlow` keys (system browser by default, or the OS Microsoft Entra broker), and the user's token is sent as the Bearer credential on every inference request; on Bedrock it goes to a proxy that validates the token, so `inferenceBedrockBaseUrl` is required and the models must be listed in `inferenceModels` (no model discovery). The gateway-only spellings (`inferenceCredentialKind: "interactive"` with `inferenceGatewayOidc` and `inferenceGatewayOidcAuthFlow`) are deprecated with no end date and keep working.
* Added `keepAwakeEnabled`: set it to `false` so Claude never keeps the computer awake; the keep-awake switches in Settings, the Scheduled page and the Code tab are hidden. Scheduled tasks themselves stay on.
* Added `mcpScheduledTaskApprovalLifetimeDays`: limits how many days a scheduled task in Cowork or the Code tab may reuse a lasting MCP-tool approval before it asks again. The lasting option is offered even while persistent tool approvals are turned off, and `0` removes it.
* Changed performance timing telemetry (part of essential telemetry) to go to `claude.ai` first instead of straight to Datadog, so essential telemetry now also needs `claude.ai`: most configurations already have that host on their network requirements list under auto-updates or nonessential telemetry, and one that sets `updateViaUpdatesHost` or `disableAutoUpdates` together with `disableNonessentialTelemetry` now lists it under essential telemetry. Datadog's intake hosts stay on the list as the fallback route.
* Removed a temporary vendor-specific exception from custom connector validation: OAuth authorization server metadata that declares an issuer not matching the metadata URL now fails validation again.
* Fixed a crash on Windows that could close the app while the Microsoft 365 connector or another Microsoft Entra sign-in was talking to the Windows account broker.
* Fixed managed connectors configured with their own OAuth client connecting without credentials, instead of prompting for sign-in, when the server accepts unauthenticated connections.
* Fixed Microsoft 365 connector sign-in through Company Portal or the Windows account broker requesting only `offline_access` instead of the permissions in the connector's `scope` setting. Affected members may be asked to reconnect, and in tenants whose Entra admin consent doesn't cover every permission in `scope` they may see Microsoft's consent or admin-approval page until the missing permissions are consented.
* Fixed organization sign-in with Microsoft Entra ID asking users to sign in again after a restart when `bootstrapOidc.scopes` uses `/.default`.
* Fixed pop-out windows doing nothing: "Open in new window" and ⌘-click (or Ctrl+click on Windows and Linux) for Code tab sessions, side panes, the side chat, and Pop out on Cowork live artifacts.

**v2.2553.13**

2026-09-21

Bundled Claude Code version: 2.1.280.

**General**

* Added support for Claude Opus 5.5.
* Fixed sessions that could hang with no response after an internal error; the error is now shown.
* Fixed some conversations failing on every message with a "text content blocks must be non-empty" error, including after resuming.

**Code**

* Added `AGENTS.md` support: in a folder with no `CLAUDE.md`, Claude reads `AGENTS.md` for project instructions (not yet in third-party deployments).
* Fixed Claude being unable to read the output of its own background commands in sessions restricted by an administrator's allowed workspace folders.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v2.2553.1**

2026-09-18

Bundled Claude Code version: 2.1.275.

**General**

* Fixed sessions failing to start or resume when their saved transcript contained a malformed entry.

**Code**

* Fixed rewinding in forked and background sessions sometimes restoring a corrupted or truncated file.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v2.2553.0**

2026-09-17

Bundled Claude Code version: 2.1.274.

**General**

* Changed the sidebar's Pinned list to show its first 20 items, with a Show more link for the rest.
* Fixed connector and extension tools in Cowork and Code sessions failing with "expected nonoptional" when Claude left out an optional parameter that has a default.
* Fixed plugins past the first 100 in a marketplace not opening from Customize.
* Fixed Read Aloud continuing to play the old response after you regenerate, edit, or retry a reply, and cutting off early when a server error ended the read.
* Fixed some extensions that use the built-in Node.js runtime stopping with a "Server disconnected" error right after they start.
* Fixed the app closing and then failing to reopen on some Windows-on-ARM (Snapdragon) PCs installed from the Microsoft Store package.
* Fixed update restarts ending Code tab sessions and MCP servers abruptly instead of shutting them down the way quitting does.
* Fixed re-enabled plugins sometimes turning themselves back off, and new sessions sometimes starting without a plugin that was shown as enabled.

**Code**

* Added file viewing to cloud sessions, so file links in the transcript open in the app, the Files pane can search the session's files, and the Background tasks panel shows background command output.
* Fixed `!` commands and a code block's Run being dropped when the terminal was not ready; they now run within seconds, use the selected terminal tab when it is idle, show as terminal rows when sent while Claude is still working, and no longer leave the session marked as running after their output is sent.
* Fixed a case where a session could stop accepting messages after the app relaunched or the computer slept, until the app was restarted.
* Fixed a routine created with every connector removed still using all of your connectors.
* Fixed new sessions sometimes taking minutes to start while another session's worktree was being cleaned up or recycled.
* Fixed Plan mode skipping permission prompts when the Bypass permissions option is on and the session fell back to an older bundled Claude Code CLI while an update downloaded.
* Fixed turns failing with "OAuth token has expired" hours into a session; the token is now renewed in the background, and when a fresh sign-in is genuinely required the app asks before sending and keeps your message.
* Fixed sessions in large repositories starting slowly, including repositories that use a `.worktreeinclude` file, and worktrees occasionally starting without their local settings files.

**Cowork**

* Fixed plugin skills that reference `${CLAUDE_PLUGIN_ROOT}` or `${CLAUDE_SKILL_DIR}` sometimes running their commands with those paths blank.
* Fixed preinstalled Node.js packages such as `pptxgenjs`, `docx`, `pdf-lib` and `sharp` not being found by `require()`.
* Fixed search and session loading crashing on very long conversations.
* Fixed stacked permission prompts sliding up under the mouse pointer right after one is answered, which could send the next click to the wrong prompt.
* Fixed workspace updates failing with "Not enough disk space" on computers that had enough room once the update replaced the previous version.

**3P**

* Added `allowedPluginMcpServers`: when set, Cowork, Chat and Code sessions connect only the plugin MCP servers whose URL matches an entry (an empty list allows none), in addition to `managedMcpServers` and organization plugins, even when `managedMcpServers` is empty; the app also stops starting plugin MCP servers on the device, except for organization plugins. The Setup window can now author an empty list for this key and for `allowedWorkspaceFolders`.
* Added `builtinBrowserEnabled` to offer a built-in browser in Cowork and Code sessions, with `builtinBrowserDefaultDomainPolicy`, `builtinBrowserAllowedDomains`, and `builtinBrowserBlockedDomains` to control which sites Claude may open in it.
* Added `inferenceCredentialHelperWindows`: the absolute path of the credential helper executable on Windows devices, used there instead of `inferenceCredentialHelper`, so one configuration can serve Windows and macOS or Linux devices.
* Added a Salesforce preset to the plugin marketplace picker in the Setup window.
* Changed `inferenceFoundryResource`: a value delivered by a bootstrap URL the user configured themselves (in Settings or a local configuration file) now asks that user to approve it before it takes effect, as the Foundry base URL and the other providers' endpoints already do, and declining quits the app. Because the resource name is required, each such Foundry install prompts once after updating. Values delivered through device management, or by a bootstrap URL that device management set or that `trustBootstrapDelivery: true` covers, are unchanged and never prompt.
* Updated Customize to a full page with redesigned Skills, Plugins and Connectors lists (search, an Add menu, a page per item) in place of the old tables in Settings; Memory moved under Settings.
* Fixed a `Bash` entry in `disabledBuiltinTools` or `builtinToolPolicy` not applying to PowerShell commands on Windows PCs without Git for Windows; a `Bash(**)` entry is now treated as `Bash`.
* Fixed Settings > Desktop app > General on macOS offering a Voice shortcut that could not work; a Caps Lock or custom shortcut chosen earlier no longer opens the dictation bar.
* Fixed the app continuously re-fetching its configuration from the configuration server and re-testing the inference connection while the inference provider rejects the configured API key.
* Fixed the Code tab's `/status` card showing a placeholder account; it now shows your signed-in identity and the deployment name.
* Fixed the model list, organization configuration, or an MCP server occasionally failing to load right after launch when `egressProxyUrl` is set and the network is reachable only through that proxy.
* Fixed the model picker listing a model twice when a gateway's `/v1/models` endpoint returns both `<id>` and `<id>[1m]`; the pair now shows as the model and its 1M-context row.

**v2.110.0**

2026-09-15

**General**

* Added a `chromiumFlags` setting in `claude_desktop_config.json` for GPU-related switches such as `--disable-gpu`, applied before graphics start up, so users can work around GPU driver crashes and rendering issues on launch, including on Microsoft Store installs where command-line flags cannot be passed.
* Changed the error screen shown after repeated crashes or failed starts to say what happened and offer a Restart Claude button, and crash recovery now waits progressively longer between retries instead of retrying immediately.
* Fixed a new chat's first message sometimes being sent twice after a reload, failing repeatedly with "Missing files" over an attachment uploaded for an earlier chat attempt, or dropping you back to an empty new-chat page when the first reply was interrupted; also fixed an edited message being sent again each time Enter was pressed in the edit box that stays open after Save.
* Fixed the app freezing and then reloading on Windows (Microsoft Store and other MSIX installs) while an update downloaded in the background.
* Fixed the app sometimes failing to launch on Windows when its settings file briefly couldn't be opened.
* Fixed the Code tab's agent detection, output styles, and other desktop features sometimes needing you to sign in to your Claude account again after a single network or server error while that sign-in was being renewed.

**Code**

* Changed SSH and WSL sessions to keep running when left idle in the background instead of being stopped, and fixed them stalling for up to 10 minutes after each reply while the desktop app was closed or the computer was asleep.
* Removed the calendar view from the Routines page; routines now always show as cards.
* Fixed messages sent to an SSH session around a disconnect being dropped, discarded with an error, or answered with a prompt to send them again; the app now checks whether the message arrived and delivers it once the session is restored.
* Fixed permission requests and questions not appearing in popped-out windows and split panes after the main window switched away from the Code tab.
* Fixed text typed in the prompt box sometimes disappearing, along with its undo history, while a session was open.
* Fixed the app freezing on launch or session switch when a very large unsent prompt had been saved; it now comes back as an editable "Saved draft" attachment.

**Cowork**

* Fixed browser, computer use, and website access permission prompts in Dispatch sometimes being denied on their own before you could answer.
* Fixed connected-folder issues: deleting a file failed with "Could not find mount for path" when two connected folders shared a name, and Claude could see the wrong files in a newly connected folder named `.claude`.
* Fixed Cowork tasks being unable to read or update existing artifacts.
* Fixed Cowork startup problems on Windows: some tasks failed to start, a task could appear to start when your drive couldn't be reached (it now stops with a clear error), mapped network drives no longer hold up startup, and projects now load and save on virtual desktops that use profile containers such as FSLogix.
* Fixed Reconnect on an enterprise-managed connector doing nothing when your SSO session had expired; it now signs you in with SSO again, and offers signing in with your own account after a failed attempt.

**3P**

* Added `inferenceCredentialHelperArgs`: a list of arguments passed in order to the `inferenceCredentialHelper` script, so one installed script can serve several environments; when unset the script runs with no arguments, as before.
* Added `inferenceFoundryBaseUrl`: routes Azure AI Foundry requests from Chat, Cowork, and Code through a gateway or proxy you run instead of the resource's own endpoint; it takes the same value as Claude Code's `ANTHROPIC_FOUNDRY_BASE_URL`.
* Added `redirectHost` to `bootstrapOidc`, to `inferenceGatewayOidc` (interactive gateway sign-in), and to `inferenceVertexWorkforceOidc` (Vertex workforce sign-in), so organizations whose identity provider only accepts `localhost` in a registered redirect URI can complete browser sign-in; the default remains `127.0.0.1`.
* Added `scheduledTasksEnabled`: set it to `false` to turn off scheduled tasks in Cowork and Code; the Scheduled page is hidden, existing tasks stop running, and Claude can no longer schedule new work.
* Added effort and default-model controls: `defaultModelEffort` sets the effort level the default model starts at, `maxEffort` on an `inferenceModels` entry hides that model's higher effort levels and holds Code sessions to the cap, and `alwaysStartWithDefaultModel` starts every new conversation or task on the default model and stops saving a person's model and effort changes as their default. The Code tab also now uses the standard model picker, with effort as its own control beside the model name.
* Added model catalog support: model names, descriptions, and thinking or effort options in the model picker now follow Anthropic's published Claude Code model catalog, matching what first-party users see, with your configured model list and order unchanged. By default the app fetches the signed catalog from `downloads.claude.ai` (the host it already uses for workspace and Claude Code downloads) every 5 to 15 minutes and keeps the last catalog it fetched, or the copy bundled with the app, when that host cannot be reached; set `modelCatalogEnabled` to `false` to keep the app's built-in labels and make no catalog request, or `modelCatalogUrl` to fetch the catalog and its signature file from a mirror inside your network instead (the document is still verified against the key built into the app).
* Changed Chat to stop asking for approval when Claude hands back a file it produced and, with advanced file analysis on (`chatAdvancedFileAnalysisEnabled`), at each step of analyzing an attached file, matching Cowork; connector actions still ask. To keep the per-step prompt in Chat and Cowork, add `"Bash": "ask"` to `builtinToolPolicy`.
* Changed the Cowork workspace's and other native log files on macOS to be written to `~/Library/Logs/Claude-3p` with the rest of the deployment's logs instead of `~/Library/Logs/Claude`.
* Changed MCP tool permissions: entries in `managedMcpServers` and `orgPluginSettings` now apply to MCP servers from any installed plugin, including ones that run locally, a `managedMcpServers` entry can use `transport: "policy-only"` to set tool permissions for a server a plugin provides without declaring how to launch it, and permission rules now also apply to tools whose names contain characters such as dots or spaces.
* Changed SSH connections in Code sessions on macOS and Linux to run through the OpenSSH `ssh` program on the device by default, so the organization's own SSH setup (for example Kerberos sign-in and `ssh_config` options) applies; set `sshTransport` (beta) to `builtin` to keep the app's built-in SSH library.
* Fixed "Instructions for Claude" in Settings appearing blank right after saving, and profile settings switching to a different saved copy after a launch that asked the user to sign in.
* Fixed Duplicate saving an empty copy of a configuration, and Claude API key sign-in overwriting a saved configuration, when the configuration's file could not be read, for example while another program briefly had it locked.
* Fixed sign-in guidance when the deployment's credential has no sign-in to repeat: authentication error cards now show that credential's own guidance instead of asking to sign in again, the sign-in card says what failed when sign-in succeeded but the organization's configuration could not be loaded, and a gateway 403 is reported as a provider error instead of a request to re-enter credentials.
* Fixed the model picker listing the same model name many times when a gateway returns several models under one display name; the extras now appear under More models, labelled by the part of the model ID that differs.
* Fixed scheduled tasks silently not running after the provider sign-in (such as AWS IAM Identity Center) had expired; they now wait and run once you sign in again, and the "Scheduled task failed" notification now appears when a task could not start.

**Resolved: Cowork on Windows**

2026-09-14

Microsoft has released a Windows update that fixes the issue where Cowork could not reach your files on Windows PCs. Install the latest Windows update and restart your PC. On Windows 11 24H2 and 25H2 the fix is [KB5129195](https://support.microsoft.com/en-us/servicing/os/windows-11/2026/09/kb5129195-windows-11-24h2-25h2-security-update). On Windows 11 23H2 the fix is [KB5129242](https://support.microsoft.com/en-us/servicing/os/windows-11/2026/09/kb5129242-windows-11-23h2-update). On Windows 10 21H2 and 22H2 the fix is [KB5129236](https://support.microsoft.com/en-us/servicing/os/windows-10/2026/09/kb5129236-windows-10-21h2-22h2-update). No Claude Desktop update is needed.

**v1.52386.6**

2026-09-13

**General**

* Updated the bundled Claude Code CLI to version 2.1.270.
* Fixed organization plugins enabled through Claude Code's managed settings not loading; they load from the next session.
* Fixed sessions with a very large prompt getting permanently stuck on a "Prompt is too long" error.

**Code**

* Fixed users sometimes being told a model they have access to is restricted, and a running session silently switching to the organization's default model.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.52386.3**

2026-09-11

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* Changed the automatic move of scheduled tasks to the cloud, for accounts where it has started: the app now waits about a minute after the computer wakes, and while offline checks again each minute, instead of trying at once and then waiting hours after a failed try.
* Fixed two problems with local projects that are moving to claude.ai, for accounts where that move has started: a project could refuse new tasks for hours while part of its memory copy waited on the server (it now accepts new tasks and the copy finishes in the background), and memory files shown in a moved project's earlier tasks would not open.

**3P**

* No user-facing changes.

**v1.52386.0**

2026-09-10

**General**

* Changed messages sent while Claude is still replying: they now wait in the conversation looking like sent messages, the first waiting message offers Send now, which stops the current reply and sends it next, and Cmd/Ctrl+Enter sends your message right away, interrupting the current turn.
* Fixed Claude's clicks, scrolls, screenshots, and page scripts in the built-in browser stalling, timing out, or failing while the browser pane was hidden or the window was minimized or in the background, and fixed elements picked with "Select element" reaching Claude without their styles or with a screenshot of the wrong part of the page.
* Fixed links that open a new tab to claude.ai or claude.com pages, like Upgrade buttons and some download links, doing nothing when clicked; they now open in your default browser.
* Fixed sites on a private network (VPN, Tailscale, or intranet hosts) loading without their styles, scripts, or data in the built-in browser, and URLs typed into the built-in browser in cloud sessions not reaching private-network sites.
* Fixed the app window resetting to its default size and position after an update or a display change.

**Code**

* Added a default transcript view setting: choose whether new sessions open in the Normal, Thinking, or Verbose view from Settings > Claude Code, or make the current view the default from a session's Transcript view menu. The choice syncs between the desktop app and claude.ai.
* Fixed Code sessions failing to start on some Microsoft Store and MSIX installs on Windows.
* Fixed model changes being refused with a message saying organization-managed hooks could not be checked, for some organizations that manage Claude Code plugins; the session now restarts on the chosen model.
* Fixed sessions failing to start on Windows for accounts with many plugins installed.
* Fixed several SSH session issues: hosts slowly accumulating leftover background processes from older Claude versions until sessions there failed, sessions from one computer being ended when a second computer's Claude app cleaned up the same host, sessions permanently losing their connection after a saved connection's host or port was edited, and history missing its newest messages soon after launch or a reconnect.
* Fixed WSL sessions failing to start or reconnect, including background reconnects right after an app update, when WSL reported a momentary error.

**Cowork**

* Changed what happens on Windows PCs where a Windows update released September 8, 2026 prevents Claude's workspace from reaching your files: the app now names that cause instead of deleting and reinstalling the workspace. This does not fix the underlying problem, and the workspace still can't reach your files on those PCs.
* Fixed a session appearing stuck running when an organization hook blocked a message; the reason the message was blocked is now shown.
* Fixed an Office file preview sometimes showing "Failed to load PDF document" instead of the spreadsheet or document view.
* Fixed long-running tasks failing with an authentication error after the app renewed your sign-in in the background; the running task now picks up the renewed sign-in and continues.

**3P**

* Added `coworkVmIpv6Enabled`, which gives the Cowork workspace VM an IPv6 address and route so the agent's tools can reach IPv6-only hosts through the device's own IPv6 connectivity. macOS and Windows; off by default. `coworkEgressAllowedHosts` still decides which hostnames the tools may reach.
* Added `sshTransport` (beta), which chooses the SSH engine that carries Code sessions: `system-openssh` runs the OpenSSH `ssh` program on the device, so connections can use the organization's own SSH setup (for example Kerberos sign-in, including on Windows), and `builtin` uses the app's built-in SSH library. Unset or `auto` keeps the build's default.
* Added a deprecation notice in the Setup window under any managed-configuration setting that is scheduled to stop being accepted, naming the date and what to use instead.
* Added organization-set session retention. `chatSessionRetentionDays`, `coworkSessionRetentionDays`, and `codeSessionRetentionDays` each delete that surface's idle sessions from the device, along with their files, after the set number of days (1 to 3650) without activity; unset deletes nothing. `sessionRetentionHold` suspends all automatic deletion for the users it is set for, as a legal hold. Projects, Spaces, and memory stay, and a Code session's uncommitted work stays on disk.
* Changed app launch to open the home composer on the last-used Chat or Cowork mode instead of always opening Cowork first.
* Changed hooks from organization plugins to also run in Chat, as in Cowork.
* Deprecated an undocumented client-certificate fallback setting that releases from 1.49585.0 on no longer read, since the app now presents TLS client certificates natively. Deployments that still set it keep working unchanged, but their users see an in-app deprecation warning from November 3, 2026, and the setting stops being accepted on November 17, 2026; remove it once every device is on 1.49585.0 or later.
* Improved the connection test against gateways that require a TLS client certificate the device does not have: the result now says the device did not present a certificate the gateway accepts, so the connection could not be tested, instead of reporting the model as rejected.
* Fixed Claude Code's own settings on the device (a user's or project's settings file, or a `managed-settings.json`) being able to turn OpenTelemetry trace export back on after an administrator configured a collector with traces off; with `otlpEndpoint` set, Cowork and Code sessions now export traces only when `otlpTracesEnabled` is `true`.
* Fixed Amazon Bedrock and Google Vertex AI sessions retrying a failed request for several minutes when the AWS or Google Cloud credential on the machine had expired; the request now stops after one retry so the credential can be refreshed.

**Known issue: Cowork on Windows**

2026-09-10

**Resolved September 14, 2026.** Microsoft has released a Windows update that fixes this issue. Install the latest Windows update and restart your PC.

A Windows update released September 8, 2026 (including KB5124008) stops Cowork from reaching your files when it runs on your Windows PC, so tasks fail or the workspace does not start. This affects Cowork on third-party inference deployments and Cowork sessions that run on your computer rather than in the cloud. Cloud sessions and Claude Code, including the Code tab, are not affected. Chat cloud sessions are not affected, but Chat sessions on third-party inference deployments are affected if using advanced file analysis. The cause is a change in Windows, so restarting or reinstalling Claude does not help.

**v1.49585.0**

2026-09-08

**General**

* Changed an invalid "Required organization" device-policy value to block sign-in with a configuration error, shown in the diagnostic report, instead of being ignored.
* Updated the app runtime to Electron 44 (Chromium 152); macOS 13 Ventura or later is now required.
* Fixed chats started from the menu bar or Quick Entry panel opening as an empty page for up to a minute before the reply appeared, and ignoring your instructions from Settings > Instructions for Claude.
* Fixed macOS sometimes showing repeated "bash would like to access data from other apps" prompts after quitting the app with sessions open.
* Fixed scheduled tasks around Mac sleep: a task that ran while the Mac was asleep was sometimes stopped as unresponsive when it woke, tasks missed during sleep sometimes started during a brief background wake and failed (they now start once the Mac is fully awake), and a one-time task occasionally started many sessions at once after wake.

**Code**

* Improved terminal tabs: they now show when a command is still running and ask before closing one that is, and a tab whose shell crashed or was killed stays open with a Restart option instead of closing silently with its output.
* Removed the Git requirement for local sessions that don't use a worktree; on Windows, Git for Windows (Git Bash) is no longer needed to start a session.
* Fixed the Files pane discarding unsaved edits without asking when you closed the pane, expanded another pane, or opened it in a new window; fixed the editor joining lines in files that mix Windows and Unix line endings; and a failed save now says the file couldn't be saved and offers Try again instead of claiming the file changed on disk.
* Fixed the selected model reverting or being refused when you switched models while a session was starting, restarting, or still answering; the session now uses the model you chose, and model changes in SSH and WSL sessions no longer fail with "plugin hooks could not be loaded".
* Added automatic sending for messages held after you hit your 5-hour limit: they now send when the limit resets, and you can still edit, cancel, or send them early.

**Cowork**

* Fixed a conversation started from an artifact, or from an artifact comment's Send to Claude, not using your selected model.
* Fixed a task disappearing from the app while its files stayed on disk when one of them was in use during delete; the task is now kept so the delete can be retried.
* Fixed an issue where the app could quit at launch with a very large number of Cowork tasks.
* Fixed the "Can't reach the Claude API" warning staying on screen until the app was restarted even after the connection had recovered; it now clears on its own.

**3P**

* Added `continuousAccessEvaluation` to the Microsoft 365 entry in `managedMcpServers`: the bundled connector's sign-ins, through the OS sign-in broker as well as the browser, request Continuous Access Evaluation tokens from Microsoft, which can live up to about 28 hours but are revoked within minutes when an administrator revokes sessions or a tenant network policy no longer allows them; set it to `disabled` to keep standard one-hour tokens on every sign-in path. Defaults to `enabled`.
* Added each model's description from the gateway to the model picker for deployments that discover models from the gateway.
* Changed `microsoftAuthBroker`: a new `required` option makes Microsoft 365 sign-in fail when the OS sign-in broker is unavailable instead of falling back to the browser, so the refresh token always stays held by the broker, and removes the token cache an earlier browser sign-in left on disk. Earlier versions treat `required` as `disabled` (browser sign-in only), so set it once every device is on this version or later.
* Changed Claude API, Google Vertex AI, Amazon Bedrock, and Bedrock Mantle deployments that set no custom base URL to no longer suppress Claude Code's experimental features, so tool search is on by default there (on Vertex AI with Claude 4.5 and newer models) and `toolSearchEnabled` is no longer needed to turn it on; gateway and Foundry deployments, and those providers behind a custom base URL, are unchanged.
* Fixed Amazon Bedrock sessions that use IAM Identity Center sign-in showing an internal error or a bare "operation was aborted" message when AWS sign-in could not be reached at session start; the app now says whether IAM Identity Center was unreachable, temporarily unavailable, refused the account or role, or returned an unreadable response, and what to do next.
* Fixed find in page (⌘F) missing matches in messages scrolled out of view.
* Fixed Google Cloud (Vertex AI) sessions sometimes running under the computer's own Google login instead of the credential your organization configured, and the app not asking you to sign in again after your Google session expired.
* Fixed the app refreshing the sign-in token about once a second when an inference gateway answers 403 to the model list request.
* Fixed the built-in Microsoft 365 connector showing Connected before anyone had signed in; its first request in a conversation now offers the sign-in, and a cancelled sign-in no longer hides its tools; the bundled connector also gains a tool that reads Teams channel messages.

**v1.46388.4**

2026-09-05

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.46388.3**

2026-09-04

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* Added support for attaching your home folder, Windows Documents, AppData, the macOS Library folder, and whole drives; Claude's own configuration and session data inside them stay off-limits, as do certain credential and shell-startup locations (for example SSH keys, AWS and Google Cloud credentials, and bash, zsh and PowerShell profile files).

**3P**

* No user-facing changes.

**v1.46388.2**

2026-09-04

**General**

* No user-facing changes.

**Code**

* Fixed Code sessions started in a git worktree failing to initialize on Windows.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.46388.1**

2026-09-04

**General**

* Removed the "Mark as unread" action for chats.
* Fixed links between artifacts and shared-artifact links clicked inside the app opening in the browser or losing their share key; they now open in place, and a teammate without access sees the request-access screen instead of "not available".
* Fixed memory use on macOS growing steadily while working with files, which could end with the system reporting it had run out of application memory.
* Fixed new messages being queued instead of sent after reopening a chat whose last message had no reply yet.
* Fixed removing a file from the message box after stopping or losing a reply sometimes deleting that file from the message you had already sent, which made "Try again" on it fail.
* Fixed side chat, the slash-command picker, usage insights, and other quick actions failing silently on machines where an organization deploys a Claude Code `managed-mcp.json`.
* Fixed the dictation microphone button disappearing from the chat composer once a message had text, an attached file, or a quoted reply.

**Code**

* Added a queue for messages sent while your 5-hour usage limit is reached: they wait above the composer instead of failing, and you can edit, cancel, or send them when you're ready.
* Added keep-awake while Claude works: the computer no longer idle-sleeps while Claude is working in the Code tab, with a "Keep computer awake while Claude works" setting (and a "Keep awake on battery power" option) under Settings > Claude Code, a "Keep computer awake for this session" item in the session menu, and a one-time notice after a long task.
* Removed the Summary transcript view from the session's Transcript view menu; sessions that had it selected open in the Normal view.
* Fixed Extra high and Max effort on Claude Opus 5 quietly running at High when thinking was turned off in your Claude Code settings; those efforts now run with thinking on for the session.
* Fixed organization-managed settings not loading, and Remote Control not connecting automatically, for some users until they signed out and back in.
* Fixed sessions failing to open: a "Couldn't load this" message now recovers on its own instead of needing a manual reload, sessions no longer show "No messages yet" on Windows hosts that use FSLogix or similar profile containers, and a transcript that can't be read shows the reason with a Retry button.
* Fixed SSH sessions being restarted after some reconnects, which could leave duplicate Claude Code processes on the remote machine, and fixed messages held for an unreachable host: they are retried after an app restart, and when the host comes back needing your password or an unlocked SSH agent the app asks you instead of marking the message "needs you".
* Fixed switching models in a session: a switch refused with a "plugin hooks could not be loaded" error now restarts that session's Claude Code on the model you picked, the model picker no longer shows a model Claude Code refused, and Remote Control sessions no longer offer models the connected Claude Code version can't run.
* Fixed switching models staying blocked for the rest of the session when an organization-managed plugin's marketplace or a plugin hook failed to load.
* Fixed the remembered folder sometimes getting mixed up with a remote machine's path, which made every local session launch fail with "working directory no longer exists".

**Cowork**

* Added automatic re-runs (after 5, 15, and 30 minutes) for a scheduled task that could not reach the model at all, for example right after the computer wakes behind a VPN.
* Fixed Record a skill opening an unresponsive chooser window on Windows.
* Fixed saving a skill Claude proposes in a conversation: a name that matches one of your skills now offers to update that skill instead of failing with "Try again", and when saving is blocked until you sign in again the Save skill button opens the sign-in prompt instead of a generic error.
* Fixed scheduled tasks and other automatic ways of starting a session choosing a model the installed app version can't run, which made every turn fail.
* Fixed the row under the composer (Add folder, permission mode, model) disappearing after switching a session to automatic approvals.

**3P**

* Added `blockReadsOutsideWorkingDirectories`: restricts Code sessions to reading files inside the session folder and `allowedWorkspaceFolders`; file tools refuse reads elsewhere, and sandboxed shell commands lose access to the home directory.
* Added `configRecheckIntervalMinutes`: how often a running app re-checks its managed configuration for changes, from 2 to 30 minutes; unset means 10 minutes, where the app previously checked every 30. A served value applies without a restart, and the key can also be set from device management.
* Added `disableBypassPermissionsMode`: removes bypass permissions mode from Code sessions and Cowork tasks, so Claude always follows the configured permission policy.
* Added `sshClientPath` (beta): the absolute path of the OpenSSH program the app runs for SSH sessions; when unset, the app uses the first `ssh` on the user's PATH.
* Added an Edit button to your most recent message in Cowork and Chat sessions, so you can revise and resend it, and fixed "Restart conversation from here" doing nothing in Chat sessions.
* Added the restart prompt, escalating to a required restart after `relaunchEnforcementHours`, when device-managed configuration (the managed plist, Windows policy registry, or Linux managed-settings file) changes while the app is running; previously only configuration changes served from a customer bootstrap endpoint prompted one.
* (breaking) Changed `relaunchEnforcementHours`: in served configuration the key moved from `bootstrap.relaunchEnforcementHours` to `lifecycle.relaunchEnforcementHours`; this release no longer reads the old path and earlier versions do not read the new one, so move the value under `lifecycle` (the flat-format and device-management key name is unchanged); the key can now also be set from device management; and the default window before a required restart is now 24 hours instead of 1. A device-management profile that sets any app-behavior key takes precedence over a served value for this key, so such a profile should set it too.
* (breaking) Changed how unreadable Claude Code managed settings are handled: if a device's `managed-settings.json` file, a drop-in, the device-management plist, or the Windows policy registry value cannot be parsed, Claude Code now refuses to start and names the source, so sessions on that device will not start until that file or value is fixed or removed; previously they ran without those settings. Check that these sources parse on managed devices before rolling out this version.
* Changed `allowedPluginMarketplaces` entries set to `auto_install` or `required` without a pinned commit SHA (or without `manifestSha256` for a `url` source) to show as available with a configuration warning, instead of being removed from the marketplace list.
* Changed Claude Code's `allowedMcpServers` setting (in its `managed-settings.json`, not the managed-configuration schema) to govern only servers users add themselves: a server from a `managed-mcp.json` file that the allowlist used to filter out now loads, and `deniedMcpServers` is the way to keep it off.
* Fixed chat search returning no results; searching finds chats by title and message content again.
* Fixed deployments without cloud features, or with the Cowork tab turned off, showing controls that could not work there, including Remote Control, automatic pull requests, the Cloud and Slack session filters, Add marketplace, and Cowork slash commands.
* Fixed organization plugins staying installed for users after an administrator removed the plugin's folder from the system `org-plugins` directory.
* Fixed remote MCP connectors whose `headersHelper` mints the credential continuing to fail for up to several minutes after the server rejected an expired credential; the helper now re-runs immediately and the rejected request is retried once.

**v1.44121.4**

2026-09-02

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* Added support in Chat for skills from organization-provided plugins, and Chat-only users can now see and manage those plugins under Customize, as in Cowork.
* Fixed advanced file analysis in Chat failing with "Workspace unavailable" for users whose organization enables `chatAdvancedFileAnalysisEnabled` but turns Cowork off with `coworkTabEnabled: false`.
* Fixed managed OAuth connectors showing a connection error instead of prompting to sign in when the app starts without a usable sign-in (expired with no refresh token, or never signed in on this machine), including servers added by URL alone, where Connect could fail instead of opening the sign-in page.
* Fixed organization-configured URL plugin marketplaces failing to install or load plugins with "marketplace entry path does not stay inside the marketplace directory".

**v1.44121.2**

2026-09-02

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* Fixed sessions on Windows being unable to run commands or fetch web pages. This reverts the 1.44121.1 fix for sessions failing to start on Windows for accounts with many saved artifacts, scheduled tasks, or connected folders.

**3P**

* No user-facing changes.

**v1.44121.1**

2026-09-02

**General**

* Added Claude to the "Open with" menu for common work files, including spreadsheets, PDFs, Word and PowerPoint documents, text files, and images, on macOS and on Windows (Microsoft Store and MSIX installs).
* Fixed a crash at launch when the app's settings file couldn't be read.
* Fixed a new chat's first message being dropped when you had to sign in again or verify this device; the chat now asks for that step in a dialog over your message.
* Fixed an issue where an invalid settings file could cause all app settings to be reset.
* Fixed Claude not finding files attached in Cowork and Chat, including pasted files and a re-attached file with the same name; attachments that can't be read now say so instead of being dropped silently.
* Fixed scheduled tasks failing with an error after a permission approval.
* Fixed the app reloading endlessly when it keeps crashing right after loading; it now stops and shows what to do next.

**Code**

* Added a Split View submenu to the View menu for opening a new session beside or below the current one, and side panes (diff, terminal, plan, preview, and others) can now open in a window of their own.
* Added Claude Code output styles: an "Output style" submenu in the session menu and a `/output-style` command for viewing and switching styles, a "New style…" option that drafts a custom style from a plain-language description, and a default style setting in Settings › Claude Code.
* Changed the Files pane to open files as tabs beside a collapsible file tree, with single-click preview tabs, multi-select, richer right-click menus, and inline previews for PDF, Word, Excel, and PowerPoint files.
* Fixed `/rewind` appearing undone when returning to a session after navigating away, which could also cause the next message to silently drop recent conversation history.
* Fixed Code sessions repeatedly failing to start after a corrupt Claude Code download on macOS, failing to start on Linux arm64, and SSH and WSL session setup failing on slow connections; the one-time install now shows progress and can fall back to uploading Claude Code from your computer.
* Fixed sessions failing to start on macOS 12 (Monterey).
* Fixed sessions getting stuck on "responding" when a message was queued near the end of a turn.

**Cowork**

* Changed live artifact sharing to follow your organization's Artifacts setting and sharing policies: members no longer see sharing options their organization has turned off, and already-shared artifacts keep Copy link and Unshare.
* Changed updating a skill from a file card or skill proposal to apply in one step with an Undo toast instead of a confirmation dialog; where a confirmation still appears, its Update button is the pre-selected action.
* Changed what happens when web fetch isn't available for your organization: Claude now says so instead of retrying and reporting failed fetches.
* Fixed a crash when previewing an image file that is empty or actually contains text.
* Fixed a message with an attachment that couldn't be read or was too large failing to send over and over with no explanation; Claude now marks the attachment with the problem, says what to do, and offers Retry where it can help.
* Fixed sessions failing to start on Windows for accounts with many saved artifacts, scheduled tasks, or connected folders.
* Fixed sessions that run Claude Code directly on the device failing to start for organizations that set `disableSideloadFlags` in Claude Code's managed settings (`managed-settings.json`, an MDM profile, or the registry); in those sessions Claude Code loads none of the desktop's plugins, so their commands, agents, and hooks are unavailable.
* Fixed the session page reloading after you connect a connector that signs in through the browser.

**3P**

* Added `claudeAiImport.automatic3pImport` (beta): when `true` and `deploymentOrganizationUuid` is set, the app copies this computer's earlier third-party sessions stored before an organization ID was configured into that organization's session store, once per device and in the background, independently of `claudeAiImport.enabled`; a copy interrupted when the app quits resumes on the next launch.
* Added `egressProxyUrl` and `egressProxyPacUrl`: route the app's and the agent's traffic through a corporate HTTP proxy, or let a PAC file choose the proxy per request, instead of following the operating system's proxy settings; on macOS and Windows, Cowork's workspace follows the pinned proxy too. Both keys are read from device management or the local configuration file only, and the PAC file wins when both are set.
* Added `inferenceStreamIdleTimeoutSec`: how many extra seconds (300 to 1800, default 300) Chat, Cowork, and Code sessions wait for model output on a streaming response that is sending only keep-alive pings, for gateways that send keep-alives while the upstream model is silent. Gateway provider only.
* Added a Duplicates step to the import wizard when an imported Project has the same name as one you already have, with the option to merge the imported sessions into your Project and remove the duplicate; the Projects page offers the same merge.
* Added conversation titles to the OpenTelemetry export: a `desktop_session_title_set` event carries each Cowork and Code session's title plus the Claude Code session ID to join on, sent when `otlpDesktopLogLevel` is `info` or lower; the title text is included only when `otlpContentCapture` includes `userPrompts`.
* Added installing and updating plugins from admin-configured marketplaces on devices where Cowork isn't available, from the Code tab or the Cowork tab.
* Added local scheduled tasks to the Code tab, including the `/schedule` command and the Scheduled page, matching what Cowork already offered.
* Added the ability to attach files in SSH Code sessions.
* (breaking) Changed the Usage page cost estimate to require `inferenceModelPricingEnabled`; `inferenceModelPricingMultiplier` and `inferenceModelPricing` now refine the estimate only while it is on and no longer turn it on by themselves.
* Changed `HTTPS_PROXY`, `HTTP_PROXY`, and `NO_PROXY` set in the `env` block of Claude Code's managed settings (`managed-settings.json` or your organization's server-managed Claude Code settings) to apply to Chat, Cowork, and Code sessions even when the computer has a system proxy configured.
* Changed `isClaudeCodeForDesktopEnabled`: when it is `false`, the app no longer starts Code sessions even if asked directly, Preview no longer scans projects for a dev server, and the computer is no longer offered for Remote Control; a Code session requested anyway shows "Code sessions are turned off by your organization" instead of a retry prompt.
* Fixed Bedrock and Bedrock Mantle sessions being cut off by network idle timeouts during long thinking phases on Opus 4.7 and later models.
* Fixed Code tab sessions not prompting to re-authenticate when the deployment's credentials had expired; they now show the same sign-in prompt as Cowork. Also fixed Live Artifact `askClaude()` calls and the Code tab's "Detect dev server" failing on deployments that use SSO, credential helpers, Vertex, or Bedrock SSO.
* Fixed managed MCP connector sign-in staying permanently stuck when the identity provider no longer recognizes the OAuth client the app registered; the app now registers a new client automatically.
* Fixed MCP servers provided by plugins not connecting in Code and Cowork sessions when `managedMcpServers` is configured; in that case, with `isLocalDevMcpEnabled` set to `false`, plugins' remote MCP servers connect and their local (stdio) ones stay blocked.
* Fixed plugins distributed as a zip whose top level is a single component folder (for example `skills/` or `commands/`) installing with no skills, commands, or agents.
* Fixed the `allowedWorkspaceFolders` policy not always being applied to Code sessions over SSH.
* Fixed the Code tab home's usage stats reporting a favorite model, per-model breakdown, and activity from other Claude Code history on the same machine instead of this deployment's own sessions.

**v1.40609.1**

2026-08-30

**General**

* Updated the bundled Claude Code CLI to version 2.1.255.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.40609.0**

2026-08-27

**General**

* Fixed Claude sometimes being unable to read or search a page in the built-in browser just after opening it or while it was still loading, and browser screenshots and interactions timing out or stalling on Windows and Linux while the browser pane was closed or another page was selected.
* Fixed the app failing to launch when one of its settings files had become corrupted, and settings files sometimes being left corrupt after an unexpected shutdown or power loss on Windows.
* Fixed the Share dialog: "Keep private" now takes effect immediately, and sharing a chat while offline shows an error instead of waiting indefinitely.
* Fixed typing with an IME (Japanese, Chinese, or Korean): confirming or cancelling a conversion with Enter, Escape, or a digit key no longer sends half-composed text, discards typed drafts, denies tool approvals, rejects plans, or stops Claude's response in Code sessions, and no longer commits or discards text in the browser pane's address field.
* Fixed scheduled tasks that run on this computer occasionally being marked as skipped without running; a run the app fails to pick up is now retried a few minutes later.

**Code**

* Added side-task suggestions in cloud sessions: Claude can suggest follow-up tasks that you start on your machine, in the cloud, or in the same session with one click.
* Added `/resume`: search the Claude Code sessions started from your terminal on this computer and continue one in the app on the same transcript.
* Added a view of the session's MCP servers: type `/mcp` in a local session to see the servers from `.mcp.json`, `~/.claude.json`, plugins, and your claude.ai connectors, with live status and Connect, Reconnect, and Re-authenticate actions.
* Fixed "Import Claude Code CLI sessions" (Help > Troubleshooting): it again finds Code sessions whose sidebar entries were lost after a reinstall or repair, no longer rewrites a session file that a running Claude Code process is still using, and saves a backup of the original transcript when importing removes its thinking blocks.
* Fixed inline plan comments being silently lost when left after a plan was approved; the Plan pane now accepts comments in Plan mode or while Claude is asking you to approve the plan, and says when commenting opens otherwise.
* Fixed SSH sessions losing messages that were waiting to be sent when the remote host became unreachable or the app was quit, updated, or restarted; they are now kept and delivered automatically at the next connection, and Claude Code is restarted on the host when needed.
* Improved SSH session reconnects: high-latency links no longer drop their own connection, a network change mid-stream is noticed within seconds, an unreachable host is no longer re-dialed every few seconds in the background, and the session shows the specific connection error with a Try again button instead of a generic message or an indefinite "Reconnecting…".

**Cowork**

* Fixed files dropped onto the composer together with a folder being discarded; they now attach alongside the folder.
* Fixed shell commands that use plugin or skill file paths failing with "No such file or directory".
* Fixed the app running out of memory after many scheduled task runs.
* Fixed the Cowork readiness check appearing to hang for minutes when a network-redirected profile folder is unreachable, and reporting a computer as unsupported because of an encrypted leftover folder from an uninstalled Claude version.
* Fixed organization plugins failing to install or update on some Windows Store installs.
* Fixed a message that starts with a typed, pasted, or app-filled slash command for one of your enabled skills failing with "Unknown skill" in an existing task; it now sends.

**3P**

* Added `relaunchEnforcementHours` (served configuration only): when a served configuration change needs a restart, it sets how many hours (0 to 336) users may keep running on the previous configuration; at the deadline Claude shows a restart dialog and restarts on its own after 2 minutes of inactivity. Unset means 1 hour.
* Added `sshHostAllowlist` (beta): admins can turn on SSH remote sessions in the Code tab by listing the hosts users may connect to (`["*"]` allows any host). Unset keeps SSH sessions off unless a Claude Code managed-settings file on the device already allows hosts; an explicit `[]` keeps them off even then when the configuration is admin-delivered (device management or trusted remote delivery), while on a self-configured install the device allowlist still applies. Works with a gateway, Claude API key, or Foundry, and with Bedrock and Vertex when they use token-based credentials; file-based credential kinds are refused at session start with a message naming the kind.
* Added an estimated-cost view to the Usage page chart: when the organization has turned on cost estimates, the chart can switch between tokens and estimated cost per day (per week at 90 days), and days with turns that have no estimate show as gaps rather than \$0.
* Added an in-app warning when the organization's configuration uses a deprecated field: each user sees a dismissible notice from September 10, 2026 and once more in the 24 hours before the field stops being accepted, with a Details dialog naming each field, its replacement, the cut-off date and what changes then, plus a Copy report button that puts a plain-text summary for administrators on the clipboard. The new `disableConfigDeprecationWarnings` key hides the first showing; the final 24-hour reminder still appears. The warning also appears on standard deployments whose device-management profile uses one of these fields.
* Added Anthropic's Cowork and Claude Code plugin marketplaces as prefilled entries in the Setup window's `allowedPluginMarketplaces` Add menu.
* (breaking) Deprecated a set of older managed-configuration spellings, each accepted until October 7, 2026, 12:00 PM Pacific Time, with an in-app warning from September 10, 2026: `inferenceGatewayHeaders` (use `inferenceCustomHeaders`), `trustBootstrapLocalExec` (use `trustBootstrapDelivery`), `enduserAttribution` (use `endUserAttribution`), `inferenceGatewayAuthScheme` values `sso` (use `inferenceCredentialKind: "interactive"`) and `auto` (remove the key; `bearer` is the default), `isDxtEnabled` (use `isDesktopExtensionEnabled`) and `isDxtSignatureRequired` (use `isDesktopExtensionSignatureRequired`), header maps written as strings or lists in `inferenceCustomHeaders`, `otlpHeaders`, `otlpResourceAttributes` and `bootstrapHeaders` (use a JSON object), the `orgPluginSettings` record form (use the array form), the `ask-session` tool-permission value in `builtinToolPolicy`, `managedMcpServers[].toolPolicy` and `orgPluginSettings[].tools[].permission` (use `ask`), and in `managedMcpServers` entries the `scopes` list (use `scope`), `transport: "builtin"` (remove it), `authorityHost` (use `azureCloud: "us-gov-high"` for a GCC High tenant), `source` (remove it), `oauth` written as a number or string (use `true` or an `oauth` object), `oauth.scopes` or a list-valued `oauth.scope` (use `oauth.scope` as one space-separated string), and entries other than a built-in server with no `transport` (add `transport: "http"`, `"sse"` or `"stdio"`; a built-in Microsoft 365 or GitHub entry takes no `transport`). After the cut-off a renamed key's old name falls back to its fail-closed value or default, and an invalid `managedMcpServers` or `orgPluginSettings` entry makes that connector or tool policy unavailable until it is rewritten.
* Changed `inferenceVertexProjectId` and `inferenceVertexWorkforceUserProject`: a value delivered by a bootstrap URL the user configured themselves (in Settings or a local configuration file) now asks that user to approve it before it takes effect, and declining quits the app. Because the project ID is required, each such Vertex install prompts once after updating. Values delivered through device management, or by a bootstrap URL that device management set or that `trustBootstrapDelivery: true` covers, are unchanged and never prompt. Both keys must now match the Google Cloud project format.
* Changed `toolSearchEnabled` on gateway deployments to enable tool search alone; other experimental Claude Code betas stay suppressed.
* Changed how a managed-configuration value the app cannot read is handled: it now engages the restriction it belongs to instead of being ignored. Restriction keys such as `disabledBuiltinTools`, `builtinToolPolicy`, `coworkTabEnabled` and `disableBundledSkills` fall back to their restrictive value, an unreadable `managedMcpServers` keeps Code sessions restricted to managed MCP servers, an unreadable `isDesktopExtensionEnabled` or `isDesktopExtensionSignatureRequired` disables extensions or requires signed extensions, and a tool-permission value the app does not recognize is applied as the most restrictive setting (`ask` for a built-in tool, `blocked` for a plugin-delivered tool) and reported as a configuration error. `allowedPluginMarketplaces`, the built-in GitHub MCP preset and `otlpTracesEnabled` are no longer marked Beta.
* Changed the Setup window's configuration exports and the published bootstrap JSON schema to write `orgPluginSettings` in its array form; the app still accepts the older record form until October 7, 2026. Desktop versions before 1.15200.0 read only the record form and do not enforce plugin tool locks given the array, so update the fleet past 1.15200.0 before deploying an exported configuration that uses it.
* Changed the Vertex AI credential kind for Google sign-in to `inferenceCredentialKind: "interactive"`, matching other providers; `oauth` keeps working until October 7, 2026 (12:00 PM Pacific Time). If you deliver configuration as nested JSON (a self-hosted bootstrap server or a Setup JSON export), keep `oauth` until the whole fleet is on this release or later, because an older desktop drops the Google client ID from a nested `interactive` credential and Vertex sign-in stops working; flat MDM keys, .mobileconfig and .reg files are unaffected. Until October 7, 2026 a Vertex configuration that sets `interactive` together with `inferenceVertexWorkforceAudience` and no `inferenceVertexOAuthClientId` is still read as Workforce Identity; after that it means Google sign-in, so set `workforce` explicitly if that is the intent.
* Improved Cowork reliability when the workspace is slow to start or has been idle, and made switching back to a recently opened Code tab session faster.
* Fixed importing sessions from a previous Claude Desktop install: imported Cowork sessions keep their Project and its `~/Claude/Projects/<Name>` folder instead of getting a new empty one, an interrupted import now appears in Import history and its sessions are no longer imported twice on the next run, and the import wizard no longer re-creates a Project you had deleted (an imported Project that duplicates an existing name gets a "(1)" suffix).
* Fixed the Code tab's plugin directory and Customize > Plugins not listing plugins from marketplaces configured with `allowedPluginMarketplaces`; an admin-configured marketplace is now managed as the organization's in both tabs.

**v1.37937.3**

2026-08-26

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.37937.2**

2026-08-26

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.37937.1**

2026-08-25

**General**

* Updated the bundled Claude Code CLI to version 2.1.246.

**Code**

* Fixed remote MCP servers never recovering after a dropped connection; they now reconnect automatically or report as failed.
* Fixed signing in to some MCP servers, such as Linear, failing with an "Invalid redirect URI" error.

**Cowork**

* No user-facing changes.

**3P**

* Added support for the `inferenceModelPricing` rates and the `inferenceModelPricingMultiplier` discount in the Usage page's cost estimate; in 1.37937.0 the estimate always used Anthropic list price.

**v1.37937.0**

2026-08-25

**General**

* Added support for legacy Word .doc files, which now open like .docx, and Excel .xlsx and .xls spreadsheets, which now attach as text where they used to be refused.
* Removed sharing of chat artifacts for members of organizations whose admin has turned Artifacts off; links already shared keep working.
* Fixed chat refusing new messages after the weekly Cowork limit was used up.
* Fixed scheduled tasks set to run on both a day of the month and a weekday (for example "the 1st and every Monday") only running when the two coincided; they now run on either day, as their schedule description says.
* Fixed several chat reliability issues: queued messages could disappear or send on their own, a send retried during a service overload could add repeated copies of a message, reopening a chat before the reply arrived could show a false "message wasn't sent" error, and a single failed response could show two error messages.
* Fixed the app sometimes signing you out right after an automatic update.

**Code**

* Improved SSH session reliability: fixed connections failing when the configured identity file is a public key (common with 1Password setups), messages sent while the host reconnects are delivered once it is back, a Claude Code upload to the host now rides out a brief network pause, idle sessions no longer show a false "Lost connection" card, reconnecting can ask for a password or one-time code when needed, and a reconnect no longer reports lost output unless it truly could not be recovered.
* Fixed all saved SSH connections disappearing when one stored connection entry was invalid.
* Fixed background cleanup of old session worktrees on Windows sometimes also deleting the contents of folders that NTFS junctions inside the worktree pointed to, such as the main checkout's `node_modules`.
* Fixed removing a claude.ai import run resetting uncommitted work in a session you had started from that import; the session's files are now kept on disk.
* Fixed sessions failing to start for organizations using the `disableSideloadFlags` setting in Claude Code's `managed-settings.json`; sessions now start without the desktop's bundled skills and plugins instead.
* Fixed very high memory use, and a blank or unresponsive window, when opening or reconnecting sessions with very large transcripts or many subagents.

**Cowork**

* Added dictation in the Claude in Chrome side panel; allow the microphone once in the extension's settings.
* Fixed "upload failed" errors when staging Google Drive and other cloud-synced files that are not downloaded on your Mac yet; they now download automatically, and clearer messages explain when the sync app needs to be started.
* Fixed a Rename, Delete, or Move dialog left open in a task's header staying open when you switched to another task and acting on the task you switched to; it now closes on switch.
* Fixed only the last file staying attached when several files opened with Claude each needed confirmation.
* Fixed restored Cowork tabs showing a "Try again" error when the app restarted before sessions finished loading, such as right after an update.
* Fixed the tasks and files panel staying open as an empty pane after a restart.

**3P**

* Added `mcpToolTimeoutSec`, which sets how long an MCP tool call may run before it times out. Defaults to 180 seconds.
* Added `organizationInstructions`: organization-wide instructions appended to Claude's system prompt in Chat, Cowork, and Code sessions (up to 3,000 characters); settable via device management, a local configuration file, or the bootstrap response. They are guidance the model follows, not an enforced control.
* Added `skipWebFetchPreflight`. When enabled, Code sessions no longer contact api.anthropic.com before fetching a web page, which fixes page fetches failing on networks that block that host. Off by default.
* Added `userPluginMarketplacesEnabled` and `userPluginUploadsEnabled`, which control whether members can add their own plugin marketplaces and upload their own plugins; when off, the add options are hidden and adds are refused. Unset keys change nothing.
* Added Code tab features already available in the standard app: the Files panel with Show in Files, emoji autocomplete and inline prompt suggestions in the composer, interactive MCP app widgets in the conversation, and letting Claude read output from the integrated terminal panel.
* Added cost estimates to the Usage page: `inferenceModelPricingEnabled` shows an estimated cost alongside token counts, priced at Anthropic list price; `inferenceModelPricing` supplies per-model rates and `inferenceModelPricingMultiplier` scales every estimate (a number between 0 and 1). The two rate keys take effect from 1.37937.1; in 1.37937.0 estimates use list price. Off by default.
* Added suggestions for plugins and skills from your organization's own library in chat.
* Added support for plugin marketplace credential helpers that return a username or `authtype=Bearer`, so marketplaces hosted on Bitbucket Data Center or behind GitLab deploy tokens can authenticate.
* Added the `disableDesktopLocalSessions` setting to Claude Code's `managed-settings.json`, which turns off Code sessions that run on the device itself so the Code tab offers only remote environments such as SSH; the environment menu shows Local greyed out with a "Disabled by your organization" explanation.
* Changed `allowedPluginMarketplaces` (beta): a `url` marketplace hosted on the bootstrap server's own origin can now use `credentialKind: "inferenceCredential"` and is fetched with the same sign-in the app already uses for its bootstrap configuration.
* Changed `builtinToolPolicy` to accept argument-scoped Claude Code permission rules such as `Bash(curl *)` in addition to bare tool names; `WebSearch` and `WebFetch` entries stay bare tool names, and entries that are not usable rules are rejected with a configuration error.
* Changed gateway device-code sign-in to show the signed-in account's email, when the gateway returns one, instead of the computer's login name.
* Changed the Code tab's file pane and git panel to follow the administrator's `allowedWorkspaceFolders` setting.
* Fixed Bedrock sessions behind a proxy that strips the response content type silently re-running every request without streaming, which billed each request twice.
* Fixed Cowork scheduled tasks running on the 200K-context model when the 1M-context row or "Default model" was selected in the task form; the form now labels the 1M row.
* Fixed the built-in Microsoft 365 connector publishing an invalid schema for updating a calendar event's end time.
* Fixed the Microsoft 365 local connector on Windows failing for users with more than one Microsoft work account on the PC. The Reconnect card now opens the Windows account picker and the chosen account is remembered; users of this connector will be asked to reconnect once after this update.
* Fixed the model picker showing a duplicate, mislabeled 1M-context row when `inferenceModels` lists a model both with and without the `[1m]` suffix.

**v1.34493.1**

2026-08-21

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* Fixed prompt caching not being applied in sessions that use an inference gateway or custom endpoint.

**v1.34493.0**

2026-08-20

**General**

* Fixed a startup freeze on Macs that keep applications in iCloud Drive with Optimize Mac Storage turned on.
* Fixed scheduled task problems: "every N days/months" schedules ran on the wrong days (existing tasks move to the correct days on their next run), re-enabling a task or editing its schedule immediately started a catch-up run for a time slot that passed while it was off, and manually run tasks sometimes did not record when they last ran.
* Fixed the app crashing when signing in with Touch ID on macOS; Touch ID passkey sign-in is temporarily unavailable.
* Fixed the app quitting on macOS when the disk was full or when stopping dictation.

**Code**

* Fixed archiving an SSH session discarding uncommitted or unmerged work in its remote worktree; the worktree is now kept, and unarchiving recreates it if it is missing so the session can pick up where it left off.
* Fixed session history no longer updating or appearing lost on macOS for sessions in folders whose names contain accented, Korean, or Japanese characters.
* Fixed sessions you hadn't opened for 30 days or more losing their conversation history even though the app was in regular use.
* Fixed SSH connections on slow or unstable networks failing on the first attempt and needing a manual retry.
* Fixed SSH sessions losing a task that was still running when the app reconnected after an app update.
* Fixed the side chat answering once and then failing with an authentication error for the rest of a long session.

**Cowork**

* Fixed conversations failing to open when a message contained a very long run of bracketed text, a very long line starting with an unclosed `[`, or a very long run of `>` characters.
* Fixed message ratings and "Send feedback" links sometimes appearing when your organization has product feedback turned off.
* Fixed sessions failing to start on managed Macs where the app's temporary directory is not writable.

**3P**

* Changed gateway device-code sign-in to refresh silently when the gateway also issues a refresh token, instead of prompting you to sign in again each time the access token expires.
* Fixed an ended gateway device-code sign-in going unnoticed while the app was idle; the app now notices at its next periodic configuration check or shortly after the computer wakes from sleep and asks you to sign in again, and the Setup window says "Session expired" instead of "Denied".
* Fixed Cowork file previews showing "Preview unavailable" until the app was restarted once a preview pane had been closed for a few minutes.

**v1.32885.1**

2026-08-18

**General**

* Added message queueing during Research: a message sent while a Research run is in progress is queued and sent when the report is ready.
* Fixed 1Password credential requests failing when Claude in Chrome is signed in from more than one browser profile.
* Fixed a crash on Windows when installing an update while a background update check was still running, and fixed update installs repeatedly failing after a newer update replaced one already staged.
* Fixed a message sent immediately after stopping a reply sometimes being put back into the input box instead of sending.
* Fixed reloading or reopening a temporary chat rebuilding the page a moment after it loads, which could discard text typed early.
* Fixed the computer-use permission prompts in Cowork and Claude Code sessions accepting a keyboard shortcut aimed at the message box or another surface, and added a brief delay so a send keystroke that lands just as the prompt appears cannot approve it.

**Code**

* Fixed automatic continuation after a rate limit firing into the imported-session confirmation prompt or a stale sign-in state, and it now waits out the server's limit reset and sends a clearer continuation message.
* Fixed inline bash commands being silently captured as input by a previous command still waiting for a response, such as an interactive login; a stuck command is now noted in the transcript and cleared before the next command runs.
* Fixed messages sent from one session to another sometimes being silently dropped, which left the sending session showing a thinking state for many minutes.
* Fixed slow session starts for people with MCP servers configured in `~/.claude.json`.
* Fixed the Code tab wrongly asking you to install Git on Macs that have Apple's Command Line Tools but not Xcode.
* Fixed worktree sessions failing with a "path contains control characters" error when a `WorktreeCreate` hook prints status output before the path.

**Cowork**

* Fixed an occasional "Something went wrong" error when a session's question card from Claude changed to a new set of questions.
* Fixed Claude sometimes reporting a file as saved when it had been written to a temporary location you could not open.
* Fixed Cowork failing to start on Intel Macs.

**3P**

* Added `bootstrapHeaders` and `bootstrapHeadersHelper` for authenticating the bootstrap configuration fetch with a service-account credential, the supported replacement for embedding `user:password@` in `bootstrapUrl` (rejected since 1.32352.0): `bootstrapHeaders` is a set of static headers sent on every fetch, and `bootstrapHeadersHelper` is the absolute path of an executable that prints headers as JSON, for a rotating token; helper output is merged over the static headers. When either is set and no `bootstrapOidc` provider is configured, the headers count as sufficient authentication for the fetch and no per-user sign-in is required for it; a per-user sign-in bearer, when also present, still wins on `Authorization`. Header values are masked in diagnostics, and both keys are accepted only from device management or a local configuration file.
* Added the option to sign in to claude.ai directly from the import wizard to fetch your data export, with no manual zip download needed.
* Changed new Cowork sessions to store Claude Code transcripts under a short fixed folder name, now that the bundled Claude Code (2.1.234) supports it, further shortening file paths on Windows; existing sessions are unchanged.
* Changed organization plugin delivery: when the organization plugins endpoint is removed from your configuration, the plugins it had installed are removed from members' devices, as already happens for a removed plugin marketplace.
* Fixed admin-configured plugin marketplaces and organization plugins not re-syncing until the next periodic refresh after signing in or after a delayed configuration fetch applied.

**v1.32352.1**

2026-08-18

**General**

* Fixed a rare Windows startup failure where the first window could fail to initialize on a fresh install.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.32352.0**

2026-08-17

**General**

* Fixed Windows updates sometimes leaving the app half installed, with later updates failing too.
* Fixed the app staying on "Couldn't connect to Claude" when a network proxy blocked its first connection; it now keeps retrying for a few minutes and again when you return to the window.
* Fixed the composer staying disabled after a usage-limit notice when your organization has extra usage turned off or not set up; sending works again once your admin turns it on.
* Fixed settings and connector links in chat doing nothing, or opening your web browser, when clicked in the app; they now open the app's own settings.
* Fixed text typed on the new chat page sometimes disappearing when turning on incognito.
* Fixed the chat showing an error screen instead of the conversation when Claude created or linked a file whose name contains a percent sign.

**Code**

* Changed auto-continue after the 5-hour usage limit to be on by default: sessions left open resume when the limit resets. Uncheck "Auto-continue when limits reset" in the limit banner to turn it off for your account.
* Fixed sessions sometimes hanging after resume, either showing "The session stopped responding" after the first message or never starting when a file system or MCP server stalled.
* Fixed undo (Cmd+Z, or Ctrl+Z on Windows and Linux) in the message composer sometimes failing with an error and then no longer working.
* Fixed a brand-new cloud session losing its first message when you navigated away within a few seconds of sending it.
* Fixed sessions started right after the app opened sometimes running in a more permissive mode than your saved permission mode.
* Fixed Remote Control sessions staying stuck at "connecting" after you completed the sign-in or device-check prompt, and file links not opening when the session was viewed from another computer.

**Cowork**

* Removed the "Allow all browser actions" option from Claude in Chrome permission cards; allow each website instead. The switch in Settings is unchanged.
* Fixed the workspace startup error suggesting a restart or reinstall when the computer was low on disk space; it now asks you to free up space and retry.
* Fixed a tool call hanging for a full minute when its local MCP server crashed mid-call; it now fails right away.
* Fixed computer use on macOS refusing every click after you had taken a screenshot or while a screen recording was running.
* Fixed the approval mode still showing "Skip all approvals" when your organization's policy had blocked it; switching back to "Manually approve" now asks again before Claude fetches web pages it visited while approvals were off.
* Fixed the activity panel button doing nothing while a file was open beside the chat; it now closes the file and shows the panel.

**3P**

* **Breaking:** Managed-config URL settings now reject values that embed credentials (`https://user:password@host…`). Configurations that relied on this fail to load until the credentials are removed; use `bootstrapHeaders` / `bootstrapHeadersHelper` (available from 1.32885.1) to send authentication instead.
* Added `claudeAiImport.exportEnabled`. With it and `claudeAiImport.enabled` both `true`, users can export this computer's chats, Cowork tasks, and Code sessions from Settings > Import & export as a zip that another install can import. Off by default.
* Added a `url` source for `allowedPluginMarketplaces` (beta): a hosted `marketplace.json` that delivers plugins as zip archives over HTTPS, with no git on the device. Set `manifestSha256` to pin the exact manifest; it is required for automatically installed plugins.
* Added `inferenceCredential` as a `credentialKind` for `allowedPluginMarketplaces` (beta): a `url` marketplace hosted on your inference gateway is fetched with the same credential the app already uses for inference.
* Changed `coworkEgressAllowedHosts`: a `:port` suffix now also applies to shell commands and package installs in Cowork sessions, which previously could not reach a port-scoped host at all.
* Changed settings from a locally configured (not device-managed) bootstrap URL that need user approval to apply all or nothing: nothing takes effect until the user chooses Allow; Quit closes the app and asks again next launch.
* Changed a served configuration with an invalid connection value to report that field by name and keep the organization's other settings in force; a non-Anthropic model entry is now skipped with a warning instead of invalidating the whole configuration.
* Changed admin-configured plugin marketplaces (`allowedPluginMarketplaces`, beta), including automatically installed and required plugins, to apply to Code sessions as well as Cowork.
* Changed new Cowork sessions to use much shorter folder names on disk so file paths are less likely to exceed Windows path-length limits; existing sessions keep their folders, and tooling that matches the `local_` prefix should also match the new names.
* Fixed Settings > Import & export saying import isn't enabled on deployments that provision the sign-in import without setting `claudeAiImport.enabled`; that key now governs only file and earlier-session import, the import prompt, and session export.
* Fixed the Setup window accepting a mis-typed inference region, Azure AI Foundry resource name, blank Vertex AI project ID, or non-Anthropic model ID that was only rejected later on the device; these are now flagged before saving.
* Fixed imported project instructions arriving as a loose file instead of the project's editable Instructions; they are now shown for review on the project page and apply once you accept them.

**v1.30096.5**

2026-08-14

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.30096.1**

2026-08-13

**General**

* Fixed Find (Cmd+F) doing nothing the first time it was pressed after launch.
* Fixed right-to-left text in the composer scrambling around embedded left-to-right words; code blocks stay left-to-right.
* Fixed the Artifacts entry missing from the sidebar on Windows machines that can't run local Cowork; it now opens the Artifacts gallery.
* Fixed macOS asking for notification permission as soon as the app launched, instead of when the first notification is about to appear.
* Fixed the app crashing at launch, or on a system theme change, on some Linux installs (most often repackaged builds); it now falls back to a default tray icon.

**Code**

* Added Rewind to cloud sessions (message menu, Esc Esc, or `/rewind`), and fixed rewound-away messages reappearing when a rewound cloud or Remote Control session was reopened.
* Fixed an interrupted Claude Code download (for example, after a crash or power loss mid-install) leaving Code sessions on that computer unable to start, most often on Windows.
* Fixed an unanswered permission or plan-approval prompt in a cloud session sometimes being treated as approved after the session's environment disconnected.
* Fixed cloud sessions marked as needing input sometimes opening without the question or approval prompt.
* Fixed Remote Control sessions sometimes never connecting when opened while idle, staying off your other devices after a stop or interruption until turned back on by hand, and looking idle instead of reporting that the host computer is offline.
* Fixed copy and paste problems: transcript text pasted into rich-text apps lost the spaces around inline code, bold, and italics and mangled code blocks, and Cmd+C after selecting text in the Plan view copied nothing.

**Cowork**

* Fixed the earlier conversation being discarded when you chose Go back after a failed task resume, or edited a message right after the app restarted.
* Fixed memory saves failing when the Claude Code `managed-settings.json` policy sets `allowManagedPermissionRulesOnly`.
* Fixed Cowork on Windows failing on every launch with "VM service not running" after its background service had stopped; the service is now restarted automatically, and otherwise the error explains that restarting the computer restores it.
* Fixed Cowork sometimes pulling you back to the bottom of a task after you had scrolled up, for example when a sub-agent step finished.

**3P**

* Added `otlpAuthMode` and `otlpHeadersHelper`, two ways to authenticate telemetry exports without static `otlpHeaders`: set `otlpAuthMode` to `inference-credential` to reuse the signed-in user's inference token, or point `otlpHeadersHelper` at an executable that prints the collector headers as JSON.
* Added an optional `inferenceGatewayOidc.resource` subfield that sends an RFC 8707 resource indicator on gateway sign-in and token refresh, for identity providers that audience-restrict access tokens.
* Changed `inferenceBedrockBaseUrl` and `inferenceVertexBaseUrl`: only affects users who entered the bootstrap server URL themselves (in Settings or a local config file). Those users are now asked once to allow a Bedrock or Vertex endpoint that server delivers before it takes effect, the same prompt `inferenceGatewayBaseUrl` already shows. Managed deployments (bootstrap URL set by device management, or `trustBootstrapDelivery: true`) see no change.
* Changed `claudeAiImport`: an imported session now asks the user to confirm once (Trust and resume) before Claude continues it for the first time; this also applies to sessions imported before this update.
* Fixed a single malformed `allowedPluginMarketplaces` (beta) entry disabling every configured marketplace; the entry is now skipped and reported.
* Fixed sending messages failing when a bootstrap server turned Cowork off (`coworkTabEnabled` set to `false`); the home screen now opens directly into Chat.
* Fixed OpenTelemetry exports being rejected when the configured gateway also serves as the telemetry collector endpoint.

**v1.28929.0**

2026-08-11

**General**

* Added the standard macOS full-screen keyboard shortcut, with an Enter Full Screen and Exit Full Screen item in the View menu.
* Fixed a startup error on some Linux systems, most often repackaged or containerized installs, that left the app without a tray icon and recurred on every system theme change.
* Fixed commands in the built-in terminal failing with error -1743 when controlling other apps on macOS, instead of showing the Automation permission prompt.
* Fixed sign-in on macOS repeatedly failing with "Failed to login, it may have been cancelled"; Claude now opens the sign-in page in your default browser when the system sign-in sheet is unavailable.
* Fixed some Windows installs (MSIX packages and enterprise-managed roaming profiles) failing to save chat history, settings, and scheduled tasks, and Cowork failing to start with "Download failed" after an app update.
* Fixed the app's memory use growing without bound during long-running sessions.

**Code**

* Removed the ability for scheduled-task runs and other unattended sessions to start dev servers in the Browser preview; other sessions now approve each distinct dev server command once rather than on every start.
* Fixed app settings, and the app's record of session worktrees, being discarded when those files had been re-saved with a UTF-8 byte-order mark by an external editor.
* Fixed forked sessions starting from the original base branch instead of the parent session's current branch.
* Fixed importing Claude Code CLI sessions changing the order of existing sessions in `claude --resume`.
* Fixed sessions failing to resume, reporting their conversation history as missing, after Claude had moved the session into a worktree.
* Fixed file uploads through Claude in Chrome from a Code session failing with "Invalid arguments for tool file\_upload".

**Cowork**

* Fixed a follow-up message sent while Claude was still writing a reply sometimes being dropped, with the reply cut off.

**3P**

* Added history import. When `claudeAiImport.enabled` is `true`, users can bring a Claude.ai data export, Cowork, Code, and Chat sessions from other Claude installs on the same computer or from an app data folder they choose, and terminal Claude Code sessions into the app from Settings > Import. `claudeAiImport.bannerBehavior` controls an optional banner on new tasks that offers it: `off` (default), `detect` (only when earlier sessions are found on the computer), or `show` (everyone, until dismissed or imported).
* Added `modelPrefer1mContext`. When `true`, a user who has not yet chosen a model starts on the 1M-context variant of the default model whenever the deployment marks or reports that model as 1M-capable, including auto-discovered models. Saved selections are never changed. Defaults to `false`.
* Added the gateway address, `inferenceGatewayBaseUrl`, to the one-time bootstrap consent prompt. When a bootstrap server delivers it and the bootstrap URL was not set through device management, each user is asked once at launch to allow the address, and again if it later changes; the app does not connect to the gateway until they choose Allow. Existing installs prompt the first time they start this version. Set `trustBootstrapDelivery` to `true` in your device-management profile or local configuration file to accept it for everyone in advance.
* Changed the Code tab to be hidden entirely, rather than shown greyed out, when an administrator has disabled Code.
* Fixed a session opened in a new window on Windows having no title bar, window controls, or drag area.
* Fixed stored sign-ins being lost when the system keychain was temporarily locked.
* Fixed the Chat tab ignoring `toolSearchEnabled`, which sent every connector's tool definitions with each request and could exceed the context window when many connectors were configured; Chat now loads them on demand when the key is `true`, as Cowork and Code do.
* Fixed the credential-expired notice and the session error banners in Cowork and Code offering no way to sign in again when the credential comes from a helper script (`inferenceCredentialHelper`); they now show "Sign in again", which re-runs the helper.
* Fixed the model picker reverting to the standard-context variant in new sessions, after relaunch, and when switching between Chat and Cowork once the 1M-context variant had been chosen.

**v1.26832.0**

2026-08-06

**General**

* Added a "Start a new project" option to the "Add to project" menu, which opens the create-project dialog.
* Added Esc as a way to end voice mode in the chat composer.
* Added the ability to add suggested skills in local sessions, and plugins from your personal marketplaces, directly from their suggestion cards.
* Fixed Claude Desktop on Linux entering a crash-and-relaunch loop that consumed heavy processor time when automatic session restore ran into persistent graphics failures.
* Fixed starting a chat inside a project showing a blank screen until the response finished, and leaving the chat without its project name or title.
* Fixed the scheduled-task prompt editor not being announced to screen readers as a labeled multiline text box.

**Code**

* Added session-window restore: Claude Code session windows that were open when you quit now reopen the next time you launch the app.
* Changed permission-mode picks so they apply to the folder where you made them instead of becoming a machine-wide default.
* Removed the "Always allow" option when approving dev server starts in the Browser preview; each new server start now asks, and a server that has crashed asks again instead of restarting silently.
* Fixed "Try again" on session-error cards sometimes doing nothing, and a failed send's retry card and prompt text now survive an app relaunch.
* Fixed leftover session workspaces building up on disk until new sessions could fail with a disk-space error.
* Fixed repository pickers in project settings and scheduled tasks timing out or omitting repositories in large organizations; they now load quickly, can search every repository, and can load more results.

**Cowork**

* Added a ⋮ menu to scheduled tasks in the sidebar, including Mark as unread for the latest run.
* Added a confirmation before a link in a live artifact opens in your browser, with a per-site "Don't ask again" option.

**3P**

* Added `updateViaUpdatesHost`. Set it to `true` to read the update feed from `releases.claude.com`, a host that serves only the desktop update check and carries no model API, so networks that block `api.anthropic.com` can still receive updates. Installer downloads continue to come from `downloads.claude.ai`. Defaults to `false`.
* Added an access mode to each `allowedWorkspaceFolders` entry. Set `mode` to `ro` to let Claude read and search a folder without changing it: in Cowork, writes are blocked and Claude is directed to put modified copies in the session outputs folder. In the Code tab this covers Claude's file tools only; Bash in the Code tab and SSH sessions do not yet enforce it. Entries without `mode` stay read-write, so existing configurations are unchanged.
* Added optional `:port` suffixes to `coworkEgressAllowedHosts` entries, for example `internal.corp.com:8443` or `*.corp.com:8443`, restricting that entry to the named port. This applies to the sandbox's web fetch now, and to shell egress once the updated virtual machine image ships; on the Code tab, a port-scoped entry is treated as its bare host (any port). Entries without a port keep allowing any port, and an invalid entry is dropped on its own with a warning in the logs.
* Added settings that decide where users sign in for inference to the one-time bootstrap consent prompt: the Azure AI Foundry Entra tenant and client, Bedrock IAM Identity Center, the Vertex OAuth client and workforce identity, and gateway OIDC. Set `trustBootstrapDelivery` to `true` in your device-management profile to accept these for everyone in advance.
* Added the merged Chat and Cowork home as the default. The "New" button starts a chat or a task from one composer, and the sidebar shows Home, which lists chats and tasks together, alongside Code.
* Changed the `trustBootstrapLocalExec` key name to `trustBootstrapDelivery`, reflecting that it now covers sign-in targets as well as helper scripts and connectors. The previous name continues to work in existing profiles.
* Fixed chats started inside a Project not picking up the Project's Instructions and Context links, including reading the files linked there.
* Fixed Code sessions on a custom gateway endpoint ending with an idle-timeout error while the gateway was still sending keep-alive responses.
* Fixed Code tab sessions on gateway and direct API key deployments still sending nonessential traffic to `api.anthropic.com` after an administrator turned off nonessential telemetry.
* Fixed model selections provided by your deployment being overridden by an out-of-date Claude Code `managed-settings.json` left on the device.
* Fixed the published `bootstrap-config-v2.schema.json` describing flat keys instead of the nested shape the app's own configuration export uses.

**v1.25927.0**

2026-08-04

**General**

* Added a chevron next to the composer's microphone button that switches between dictation and voice mode and keeps your choice; clicking the microphone now starts dictation right away.
* Fixed `⌘K` (or `Ctrl+K` on Windows and Linux) search missing results from tool output and archived sessions.
* Fixed a crash on macOS during passkey and Touch ID prompts when the system language is German, Spanish, French, Hindi, Indonesian, Italian, Japanese, or Korean.
* Fixed automatic and menu-triggered update restarts interrupting an in-progress Claude Code or Cowork task.
* Fixed the app being left with no usable window: a failure during startup now shows an error dialog and records the details to a file, and a window the system shut down under low memory reloads instead of staying blank.

**Code**

* Added automatic resume for sessions interrupted when your computer goes to sleep. A banner with a manual Continue button appears only when resuming isn't safe, and you can continue the session in the cloud instead.
* Added capture and annotation for the page the Browser pane is showing, including external sites, so you can mark up what you see and attach the image to chat.
* Fixed a crash while using the in-app browser on pages with heavy console or network activity.
* Fixed messages sent while Claude was working disappearing from a session after it was reloaded from disk.
* Fixed sessions sometimes becoming permanently unopenable, showing "No messages yet" while their conversation history was still on disk.
* Fixed starting a session and swapping repositories stalling in organizations with very large repository lists: the pickers now load repositories page by page, find the rest as you type, say when more are available by searching, and report a failed search instead of showing empty results.

**Cowork**

* Added pasted and attached images to the session's uploads folder, so Claude can open and edit the actual file.
* Fixed "Allow for this task" not appearing for connector tools when your organization has turned off persistent "Always allow".
* Fixed documents showing an internal file id instead of their title, including in export filenames and approval prompts.
* Fixed long-running workspace shell commands, such as large database queries, being cut off too early.
* Fixed scheduled task problems: a cron expression using `7` for Sunday never ran, stalled runs kept running in the background until the app was restarted, and "Allow for all scheduled runs" appeared on prompts where the choice could not be saved, so the task asked again on every run.

**3P**

* Added Projects for organizing Chat conversations: create a project, start a chat inside it, or move existing chats in. Projects stays available even when your administrator has turned the Cowork tab off.
* Added `inferenceGatewayOidcAuthFlow` and `inferenceVertexWorkforceAuthFlow`, which choose whether identity-provider sign-in for gateway and Vertex workforce-identity credentials runs in the system browser (the default) or through the operating system's Microsoft account broker on Windows and macOS, so sign-in can satisfy Conditional Access policies that require a managed device.
* Added `managedMcpServers[].oauth.authFlow`, which lets a managed connector sign in through the operating system's Microsoft Entra account broker on Windows and macOS, so Conditional Access policies that require a managed device no longer block it. Devices without a broker keep using browser sign-in.
* Added `skillCreationEnabled`, which controls whether users can create and upload their own skills. It defaults to on; setting it to `false` hides the creation and upload surfaces and turns off Claude's skill-creation tools. It appears in the Setup window under workspace restrictions.
* Added `trustBootstrapLocalExec`. Each user is now asked once for consent when the bootstrap configuration includes settings that run local commands, such as credential helpers and local connectors. Set this key to `true` to accept them for everyone in advance. It defaults to `false` and is accepted only from MDM or a local configuration file.
* Added a built-in GitHub connector to `managedMcpServers`: set `server` to `github` and supply your own GitHub OAuth app client ID with the device flow enabled. The new `host`, `toolsets`, and `readOnly` subfields point the connector at a GitHub Enterprise Server instance, choose which toolsets load, and offer read tools only. The connector is also configurable from the Setup window.
* Added support for mounting Windows mapped network drives into the Cowork sandbox, so shell commands and document processing can work with files on network drives, and fixed adding a mapped network-drive folder mid-session being rejected with a message to use the folder picker.
* (breaking) Changed the nested v2 bootstrap response: `deploymentDisplayName` and `deploymentDisplaySubtitle` now sit under `appearance`, and `endUserAttribution` and `userContentRendererUrl` under `workspace`. The flat MDM key names are unchanged.
* Changed `managedMcpServers` and `microsoftAuthBroker` to be supported on standard deployments as well, so an administrator can enable the built-in Microsoft 365 connector by adding it to `managedMcpServers` through MDM. It stays off unless configured.
* Changed where several keys can be delivered from: `claudeAiImport`, `deploymentDisplayName`, and `deploymentDisplaySubtitle` now accept values from MDM and a local configuration file as well as a bootstrap server, and `disableDeepLinkRegistration`, `microsoftAuthBroker`, `userContentRendererUrl`, `inferenceFoundryTenantId`, `inferenceFoundryClientId`, `inferenceCredentialHelper` (with its TTL, timeout, and silent-refresh keys), `inferenceBedrockProfile`, `inferenceBedrockAwsDir`, `inferenceBedrockAwsCliPath`, and `inferenceVertexCredentialsFile` can now be delivered by a bootstrap server. The keys that name a local executable go through the consent prompt above.
* Deprecated `organizationPluginsUrl` and removed it from the configuration reference. The key is still honored, but organization plugins are better configured with `allowedPluginMarketplaces`.
* Updated `enduserAttribution` to the corrected spelling `endUserAttribution`. The previous spelling is still accepted and now records a configuration warning.
* Fixed connector sign-in recovery: connectors no longer ask you to sign in again after a slow startup when the credentials are still valid, and the GitHub connector shows its Reconnect card on the next tool call after its token is revoked on github.com instead of staying stuck.
* Fixed tasks failing with "Couldn't start this task" for the rest of the session when the app launched while the network or the sign-in credential was unavailable.
* Fixed the app losing administrator-enabled features, such as the Chat tab, for the rest of the session when the organization's configuration server was unreachable at launch. It now retries in the background and recovers.
* Fixed the home composer and sidebar still offering Cowork when an administrator has turned the Cowork tab off; Cowork is now hidden instead of greyed out, while Chat and Projects remain available.

**v1.24012.11**

2026-08-03

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* Fixed sessions started while configured MCP servers were still connecting having no connector tools until a new conversation was started.
* Fixed the Microsoft 365 connector not appearing after first-time sign-in until the app was restarted.

**v1.24012.9**

2026-07-24

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* Fixed plugin hooks silently doing nothing on Windows.

**3P**

* Added the `mcpPersistentAlwaysAllowEnabled` managed configuration key, letting admins disable the persistent "Always allow" approvals for MCP tools while keeping session-scoped approvals available.
* Added the five-level effort selector for Claude Opus 5 in the model picker. Extended thinking is always on for Opus 5.

**v1.24012.0**

2026-07-21

**General**

* Added an option to keep custom plugin marketplaces up to date automatically, and fixed a marketplace refresh reporting success before the sync ran and re-adding an existing marketplace not refreshing its contents.
* Improved keyboard and screen reader support across the app: settings tabs and share-visibility choices respond to arrow keys, dialogs announce meaningful titles, decorative graphics no longer clutter screen reader output, and the find bar, search fields, and pane resize handles show a visible focus outline and announce their size.
* Fixed failed uploads being reported as corrupted or unsupported files, and retries showing a "Server is busy" message for unrelated errors.
* Fixed safety-block notices suggesting you switch models when no alternative model was available for that topic.
* Fixed the app failing to launch when its settings file or logs folder was corrupted, and saved sessions disappearing after a relaunch when one session's stored data was invalid.
* Fixed the app window resizing abruptly and losing its saved size and position when signing in or out; it now animates smoothly in place.

**Code**

* Added iOS Simulator support: Claude Code can build your iOS app, launch the simulator, and verify the result without leaving the session.
* Added an iOS Simulator button to the session titlebar when the agent launches an app in the simulator, so the pane is one click to reopen.
* Added Pause Project, which pauses a project's coordinator and new session spawning from settings and shows a Resume banner above the composer.
* Added screenshot annotation in the composer: click a staged image, open the pencil, and draw with pen, shapes, text, and colors before sending.
* Improved how large sessions open: the newest messages paint first while older history loads in the background.
* Fixed Code sessions affecting the wrong files: background worktree cleanup could switch or reset the main repository checkout when a worktree folder was only partially removed, and new sessions could copy uncommitted files from the original folder.
* Fixed session list problems: finished sessions still showing as running, deleted sessions reappearing as empty "Session not found on disk" entries after an update, archived sessions still appearing active on claude.ai and other devices, and sessions started from claude.ai missing Rename, Archive, and Delete in the sidebar menu.
* Fixed the app freezing when Claude Code updated its configuration file during concurrent use, and web pages in the Browser pane freezing the app with alert and confirm dialogs.

**Cowork**

* Added /usage and /cost to Cowork tasks: an inline card shows your plan limits and the session's usage without sending anything to the model.
* Improved background computer use so it types faster and no longer leaves menus stuck open on screen.
* Updated folder access prompts for cloud Cowork tasks to note that files Claude uses leave your device and are processed on Anthropic's servers.
* Fixed changes to Instructions for Claude sometimes not applying to new sessions, and edits reverting to an earlier version while a session was running, including after an app restart.
* Fixed Cowork workspace problems: the Windows workspace failing to start when its virtual disk files were compressed, a backgrounded shell command leaving a session stuck reporting "already running", and bash commands failing when several subtasks ran them at once.
* Fixed the message input staying stuck in a sending state when a folder access dialog went unanswered.

**3P**

* Added `deploymentDisplayName` and `deploymentDisplaySubtitle` to customize the deployment name and an optional subtitle shown in the account menu and sidebar.
* Added `enduserAttribution`, which shows the signed-in user's identity in the sidebar, account menu, and Code tab, and includes it as the OpenTelemetry `enduser.id` attribute on telemetry sent to your configured collector. Administrators can turn it off, and an existing static `enduser.id` is kept.
* Added `oauth.authorizationUrl` and `oauth.tokenUrl` to managed MCP servers for identity providers that do not serve a discovery document, and `oauth.additionalRedirectReferrerHosts` to allow sign-in callbacks from hosts other than the authorization URL's.
* Added `userContentRendererUrl`, which sets the HTTPS origin that renders artifact and file previews; leave it unset to use the default Anthropic-hosted renderer.
* Added a `broker` option to `inferenceFoundryAuthFlow` that signs in to Azure AI Foundry through the operating system's native account broker on Windows or Company Portal on macOS, so sign-in can satisfy Conditional Access policies that require a compliant device. Windows and macOS only.
* Added a Usage page in Settings for custom deployments, showing token usage across Chat, Cowork, and Code.
* Added Microsoft 365 Teams tools (send to a chat, channel, or thread; create a chat; @mention people) and formatted-body support for Outlook reply drafts.
* Added the 1M context option in the model picker for gateway-discovered models that report the capability in `/v1/models`, without requiring an `inferenceModels` entry.
* Changed telemetry on bootstrap-server deployments to default to disabled until the server explicitly enables it (previously only FedRAMP hosts), and added the ability to disable error and usage reporting through bootstrap configuration.
* Fixed managed MCP connectors: a server that requires authentication now opens a sign-in window even when its configuration does not explicitly enable OAuth, and an `oauth` entry with sign-in fields but a missing or empty `clientId` is now rejected at load with a clear error instead of silently attempting automatic registration.
* Fixed managed MCP tool policies that block all tools by default with per-tool exceptions denying the excepted tools in Claude Code sessions.
* Fixed sessions, skills, and plugins intermittently disappearing after sign-in or configuration changes.
* Fixed the Claude.ai sign-in option being hidden on deployments configured with a bootstrap URL; it is now hidden only when the administrator explicitly disables the deployment mode chooser.
* Fixed the bundled Microsoft 365 connector showing only an opaque tool error when its sign-in expired; it now shows an inline Reconnect card.
* Fixed the token-cap setup fields so the maximum tokens per window and the token cap window hours are required together; setting only one previously produced a cap that enforced nothing.

**v1.22209.3**

2026-07-19

**General**

* Fixed sessions on Windows failing on every turn with a "Socket is closed" error when traffic passed through a corporate proxy that inspects encrypted connections, by updating the bundled Claude Code CLI to 2.1.215. Interrupted responses now retry on a fresh connection instead of ending the turn.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.22209.0**

2026-07-16

**General**

* Improved responsiveness while artifacts generate, so typing and scrolling stay smooth during generation.
* Improved the "Add to project" menu to show only projects you can move into, with your own projects listed first.
* Fixed rare freezes when a transcript contained very large whitespace-padded messages or tool output.
* Fixed tool errors blaming an organization policy when a site was actually blocked by your own site permissions or settings.

**Code**

* Added controls for project owners to remove members from a shared project and copy an invite link from the members dialog.
* Added per-row actions to queued messages (Edit in composer, Send now, and Remove), with right-click support.
* Fixed a new session sometimes taking over the directory another session was still working in.
* Fixed Code sessions hanging at startup when skill syncing was slow, and tools on your shell `PATH` staying undetected when shell environment detection timed out at startup.
* Fixed freezes, a stuck "loading earlier messages" spinner, and blank rendering when scrolling back through very large session transcripts or when a running task's output grew very large.
* Fixed the New session button, `⌘N` (or `Ctrl+N` on Windows and Linux), and the project header "+" discarding an unsent composer draft.

**Cowork**

* Improved writing drafts to consistently appear as preview cards before being staged in a connected app such as Slack.
* Fixed documents Claude creates not reliably opening in the editor.
* Fixed files edited by Claude sometimes reading back stale or truncated content on Windows.
* Fixed the chat window freezing and not updating while Claude uses your computer.
* Fixed the document editor sometimes attributing your own typing to Claude while autosaving.
* Fixed working documents disappearing from the Documents panel after a temporary disk error.

**3P**

* Added `disableBrowserExternalNavigation`, which admins can set to `true` in Claude Code's `managed-settings.json` to keep the Code tab's Browser pane limited to localhost for both users and Claude. Local dev servers and file previews are unaffected.
* Added `otlpTracesEnabled` (beta), which also exports OpenTelemetry traces from Cowork tasks and Code sessions to your configured collector.
* Updated the allowed workspace folders policy to also apply to Code sessions on SSH hosts, evaluated against the folders on the remote host.
* Fixed enforcement of the managed Auto mode opt-out.
* Fixed plugins being treated as required by your organization when their marketplace name merely resolved under a required marketplace entry; only the exact entry a name resolves to now applies, so affected plugins can be uninstalled again.
* Fixed saving a skill created in chat failing; skills now save to the app's local skill storage.
* Fixed tools without a configured `toolPolicy` offering only Allow once and Deny; they now show the full set of approval options (Allow for this task, Allow for all tasks) and the prompt-injection warning. Explicit `ask` policies still prompt on every call.

**v1.21459.3**

2026-07-16

**General**

* Fixed installed extensions failing to load and showing an endless loading state.

**Code**

* No user-facing changes.

**Cowork**

* Fixed a status indicator that stayed on after a conversation finished.

**3P**

* No user-facing changes.

**v1.21459.0**

2026-07-14

**General**

* Changed the web-fetch permission prompt to default to "Allow all for this website" when that grant is available; "Allow once" stays the default otherwise, and pressing Enter always answers "Allow once".
* Updated the embedded Claude Code engine to the latest version.
* Fixed a crash on launch when Claude's worktree bookkeeping file couldn't be read or written.
* Fixed brief app freezes when opening terminals or switching sessions on Windows, and when the @ mention menu refreshed the list of open windows.
* Fixed scheduled tasks and routines: editing a routine no longer deletes its one-time schedule, "Run now" no longer silently does nothing until the app restarts, and you can now rename routines and scheduled tasks from the edit dialog.
* Fixed session exports that could produce an archive without the transcript; the transcript is now always included as `transcript.jsonl`, and the export shows a clear error when it can't be included.
* Fixed the "Sign in again" prompt not appearing when a background session was blocked for session freshness, including while the desktop was idle.

**Code**

* Added a browser-style address bar to the preview pane, and a clear message, with the option to open the site in your browser, when a page can't be displayed instead of showing a blank page.
* Added the ability to pin artifacts from the gallery or the artifact viewer, and to filter the gallery to your pinned artifacts.
* Improved SSH session connection handling: messages no longer hang after the computer wakes from sleep, sessions recover from repeated disconnects, and a reconnecting indicator appears while the connection is restored.
* Fixed `permissions.defaultMode` in Claude Code settings being ignored for new sessions after a per-folder permission mode had been chosen.
* Fixed branch switches on large repositories failing after an uncommitted-changes stash timed out, and restored your stashed changes when a switch fails.
* Fixed several session reliability problems: a session could get stuck showing "running" and queue new messages forever, a just-started session could disappear from the sidebar or show "session could not be found" during startup, and streamed responses could break or show a literal "undefined".

**Cowork**

* Added a live word count and a copy button to each document bar above the composer.
* Changed Markdown files Claude delivers to open in the document editor instead of a plain-text preview, without flashing the old viewer first.
* Changed the composer to keep the standard Send button while a response is running: it appears when you type, and sending mid-response queues your message instead of showing a separate Queue button.
* Fixed Claude's mid-task replies not appearing in the conversation; they now show under a collapsed "Working notes" row.
* Fixed screenshots from connected browsers and computer use not being saved to the task folder.
* Fixed text typed in one conversation appearing in other conversations' composers when switching between sessions.

**3P**

* Added `envHelper` and `envHelperTtlSec` subfields to `managedMcpServers`, letting a managed stdio server load environment variables from an admin-provided helper executable.
* Added an All tab to organization plugins that browses and searches every configured marketplace at once, and labeled plugins with their source marketplace so they can be filtered when more than one is configured.
* Added support for the `eu` and `us` multi-region Vertex AI endpoints, required for the newest models with EU and US data residency.
* Added the `disableFeatureDiscovery` key, which hides unprompted feature announcements such as the post-update "What's new" nudge and new-feature tips. Release notes remain available from the menu.
* Fixed remote MCP connectors whose `headersHelper` mints short-lived credentials failing one token-lifetime after connecting: the helper now re-runs before expiry and the refreshed headers are applied to the live connection. The new `headersHelperRefreshBufferSec` subfield of `managedMcpServers` tunes how far ahead of expiry the refresh runs.
* Added the `prefer1m` subfield to `inferenceModels`, which makes a model's 1M-context variant the default picker selection when paired with `supports1m`.
* Added the `toolSearchEnabled` key. When enabled, Code and Cowork sessions load MCP tool schemas on demand instead of placing every schema in context up front, which helps when many configured tools would otherwise crowd the context window. Requires an inference endpoint that forwards `anthropic-beta` request headers.
* Bootstrap-delivered model configuration is now forwarded to Claude Code sessions in third-party deployments.
* Changed the projects environment picker to respect an organization policy that hides Anthropic-managed environments.
* Removed the Beta designation from the `chatTabEnabled` and `chatAdvancedFileAnalysisEnabled` keys; the Chat tab and advanced file analysis are now generally available. Availability is unchanged, and both remain opt-in.
* Fixed a bug affecting third-party plugins installed from external sources (GitHub, URL, or npm).

**v1.20186.9**

2026-07-14

**General**

* Fixed an issue where permission prompts and in-session questions could silently stop appearing after an input-handling error — if Claude asked a question or requested permission and the prompt never showed up, this release fixes that. (Updates the bundled Claude Code CLI to 2.1.209.)

**v1.20186.0**

2026-07-09

**General**

* Fixed `claude://` deep links being ignored when opening one launched the app from a closed state, including on Windows and Linux.
* Fixed device attestation failing on Windows when sending several messages at once.
* Fixed garbled tool summaries in the transcript: descriptions that don't start with a recognized verb (for example "Final verification") now appear as written instead of being mis-conjugated.
* Fixed skill proposal and skill-file cards failing to save with "Couldn't save this skill" when a skill of that name already exists; they now offer "Update skill" and a replace confirmation.
* Fixed the app forgetting your last-used tab (for example Code) after an update or re-login.
* Fixed the menu bar usage menu showing an empty progress bar for extra usage when the spend cap is unlimited.

**Code**

* Added a Troubleshooting option to import Claude Code CLI sessions found on this computer into the session list.
* Fixed a typed `<channel-message>` turn rendering as a spoofable "Message from `{server}`" card instead of as your own text.
* Fixed cross-session messages going missing in the transcript: messages from another session no longer disappear when they arrive in the same turn as other content or when their envelope can't be fully parsed.
* Fixed file links to files outside the working directory, including reports Claude writes to its scratchpad, showing "This file is outside the working directory" instead of opening.
* Fixed the context window indicator and token count staying at the pre-compaction value after compacting a conversation.

**Cowork**

* Fixed admin-configured plugin marketplace sync failing behind corporate proxies on macOS.
* Fixed plugin connectors sometimes missing from the Connectors list and tool permission prompts when they were slow to start.
* Fixed skills saved in a remote session sometimes still returning "Unknown command" right after saving.
* Fixed the "Run this task while your Mac sleeps" setting turning itself off after an app update.

**3P**

* Added `*` wildcard matching for managed MCP `toolPolicy` keys; partial wildcard keys such as `"outlook_*"` in existing configurations now take effect, including any `allow` wildcards, which pre-approve the tools they match. Exact keys and the standalone `"*"` key behave as before.
* Added support for exporting Cowork task telemetry over `otlpProtocol: grpc` on macOS and Linux when no network proxy is configured.
* Fixed Azure AI Foundry sessions failing with an authentication error on every message after interactive Microsoft Entra ID sign-in.
* Fixed gateway-SSO bootstrap dropping cross-origin `managedMcpServers` entries, so admin-provisioned third-party connectors reach the app under device-code sign-in.
* Fixed MCP connectors failing to connect through gateways that optionally request a TLS client certificate, even though the connection test passed.
* Fixed sign-in timing out with identity providers (such as PingFederate) that redirect via a rendered page after authentication.
* Fixed third-party settings ignoring managed configuration: the Claude Code pane now follows `isClaudeCodeForDesktopEnabled`, the Developer tab hides when `isLocalDevMcpEnabled` is off, and the Capabilities and Voice settings no longer appear.

**v1.19367.0**

2026-07-07

**General**

* Added automatic updates on Linux through the Anthropic apt repository, so new versions arrive with `apt upgrade` (and unattended upgrades where enabled).
* Added the ability to archive or delete the current chat, project, task, or coding session directly from the command palette (`⌘K`, or `Ctrl+K` on Windows and Linux).
* Fixed bank payment-verification (3DS) pages not loading during checkout.
* Fixed MCP connectors in artifacts being silently dropped; approving a connector now reliably grants its tools to the artifact, and a previously stuck approval heals itself the next time you approve.
* Fixed repeated crashes on Linux caused by unstable graphics acceleration; the app now turns acceleration off automatically and tells you.
* Fixed the app becoming unresponsive when a session folder is on a slow or disconnected network drive.

**Code**

* Added descriptive branch names for local Code sessions, derived from your first message, in place of the random adjective-noun names.
* Changed the default transcript and composer width to a narrower, more readable column; a width you already chose in Settings → Appearance is preserved.
* Fixed "Open in Finder", "Open in editor", and "Attach to chat" doing nothing, or using the wrong path, for files in the diff panel when the session folder differs from the repo folder.
* Fixed freezes and stalls: while restoring a large number of sessions at startup, while builds or file syncs churned files inside a watched folder, and while the diff panel refreshed during a response.
* Fixed newly trusted folders sometimes failing to start a session with a "workspace is not trusted" error.
* Fixed security-key and phone sign-ins not completing in preview tabs.

**Cowork**

* Added a copyright-access notice in the session timeline when Claude in Chrome first operates on certain news publisher sites.
* Added keyboard access to the preview pane: Tab reaches a "Preview page" control, Enter moves focus into the loaded page, and `F6` (or `Ctrl+F6`) moves it back out.
* Fixed Cowork offering terminal access, and showing an impossible fix suggestion, on devices whose operating system cannot provide the virtualization its isolated environment needs (such as ChromeOS), where every command immediately failed.

**3P**

* Added `inferenceFoundryAuthFlow` to choose how interactive Microsoft Entra ID sign-in for Azure AI Foundry runs: `device-code` (the default, which shows a code to enter at `microsoft.com/devicelogin`) or `browser`, which opens the system browser for an authorization-code (PKCE) sign-in.
* Added `microsoftAuthBroker`; set it to `disabled` to force browser-based Microsoft 365 sign-in instead of the native Company Portal or Windows account broker.
* Added a "session expires soon" warning for Bedrock SSO and AWS-profile sign-in so you can re-authenticate before hitting an error.
* Added a `startupTimeoutSec` option for managed local (stdio) MCP servers and raised the default startup timeout from 10 to 120 seconds, fixing connection failures when a server command downloads packages on first run (for example `uvx` or `npx`).
* Added support for background agents: long-running tasks now stay signed in after your identity provider's access token expires.
* Added the ability for administrators to grant Microsoft 365 write scopes (send mail; edit calendars and files; send Teams chat; mailbox settings) through managed configuration.
* (breaking) Changed the default for Desktop Extensions (`.dxt` and `.mcpb`): they no longer load unless you set `isDesktopExtensionEnabled` to `true` in managed configuration. Previously they loaded by default and only the install UI was blocked.
* Updated `allowedPluginMarketplaces` (beta) so it can be delivered per-user through the bootstrap server; a response that omits the key leaves MDM-provisioned marketplaces in place.
* Fixed a one-time loss of sign-ins on some managed Windows machines after app data moved to a new location.
* Fixed AWS credentials not reaching the Code tab's terminal for Amazon Bedrock configurations that use IAM Identity Center.
* Fixed bundled Microsoft 365 and other MCP connectors failing to connect on networks with corporate TLS inspection (custom root CA).
* Fixed connection tests reporting false failures: the test now runs MCP helper scripts and checks managed configurations exactly as saved, and uses the same Azure AI Foundry endpoint that sessions use.
* Fixed managed MCP connectors failing with a credential-storage error when the server allows anonymous access.
* Fixed the Microsoft 365 connector failing to sign in on Macs enrolled with Microsoft Company Portal.
* Fixed the setup form incorrectly showing "Blocked address" for internal MCP or OAuth servers on IPv6 enterprise networks.

**v1.18286.2**

2026-07-07

**General**

* Updated the embedded Claude Code engine to the latest version.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.18286.0**

2026-07-02

**General**

* Fixed `apt update` failing on Linux after uninstalling a Claude that was installed from the apt repository.
* Fixed being asked to sign in repeatedly after a session expired while you were using the app; your in-progress message draft now returns when you sign back in within 10 minutes, and signing out still clears it.
* Fixed being unable to disable, delete, or uninstall plugins from GitHub-connected marketplaces, or to remove those marketplaces.
* Fixed pressing Enter not sending your message when an @mention had no matching results.
* Fixed remote SSH sessions getting stuck in a reconnect loop on very large messages, being lost when the computer woke from sleep mid-reconnect, and occasionally sending the same input twice after reconnecting.
* Fixed setup on Windows getting stuck retrying a download when the download folder was locked or inaccessible.
* Fixed the file-open spinner on Linux staying up after the download completed.

**Code**

* Added a "Choose folder" option to recover a session whose working folder is missing: the conversation forks into the folder you pick and the stuck session is archived.
* Added a "Switch organization" option on the "session not found" page so you can reopen a session link under the right organization.
* Added drag-to-reorder for queued messages, and Steer now works for messages that include images.
* Improved the Code tab's live preview: it now reports honest connection and loading status (including when a page arrives but never finishes loading, or a server overloads itself with requests), adds browser-style Back, Forward, and Reload/Stop controls, and lets you close other preview tabs.
* Fixed background tasks and workflows continuing to show as running after they finished, the session restarted, or the session was stopped.
* Fixed Remote Control sessions spinning forever with no error after you sent a message when the hosting computer was no longer connected.
* Fixed the sidebar project + button opening an empty prompt (or pointing at github.com) for GitHub Enterprise repositories.

**Cowork**

* Added click-to-zoom and drag-to-pan to the fullscreen image viewer.
* Fixed Computer Use teach mode where the Next and Exit buttons sometimes stopped responding until you switched apps and back, and cleared up teach-mode visuals so the screen-edge glow no longer flickers and the status indicator no longer sticks after you exit a guide.
* Fixed dictation dropping back to the text box when started from the mic button in existing sessions.
* Fixed document tools in cloud sessions acting on your local files instead of the session's files.

**3P**

* Added a usage breakdown by model family, source attribution, and usage tips to the `/usage` card.
* Removed automatic addition of Anthropic's default plugin marketplace on third-party deployments, and removed the `disableDefaultPlugins` managed configuration key (which had no effect there). Provision marketplaces via `allowedPluginMarketplaces` (beta).

**v1.17377.2**

2026-07-01

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* Added Claude Fable 5 to the model picker for organizations with access.

**v1.17377.1**

2026-06-30

**General**

* Added Linux support: Claude Desktop is now available for Debian and Ubuntu on x64 and arm64, installable as a .deb package.
* Updated the plugin Directory to show admin-configured marketplaces under the Organization tab and refresh them automatically when the source repository updates.
* Fixed plugin and skill downloads stalling for several minutes on a dead connection before retrying; stalled downloads now retry sooner.
* Fixed prompt and tool-detail content missing from OpenTelemetry exports for standard deployments that have not set an explicit content-capture policy; third-party deployments are unchanged.
* Changed zoom in and out to use smaller steps for finer control.

**Code**

* Added an integrated terminal pane and inline image previews in the transcript for SSH sessions.
* Added step-by-step progress and a Stop button while a session's worktree is being set up, so a long checkout on a large repository can be cancelled.
* Added a right-click menu in the Terminal pane with Copy, Paste, and Attach selection as context.
* Updated the transcript to mask API keys and tokens by default; click the eye icon to reveal them.
* Fixed folder access and cross-session requests being rejected after you approved them when permission mode was Auto or Bypass permissions.
* Fixed failed mid-turn message sends (for example, while offline) dropping your text instead of returning it to the input.
* Fixed new session worktrees branching from the currently checked-out branch instead of the repository's default branch, and archived sessions leaving their worktree folders on disk.

**Cowork**

* Fixed a crash when resuming sessions with malformed remote connector data on disk.
* Fixed the workspace download restarting from zero after a network interruption; it now resumes from where it left off and retries automatically.
* Fixed folder and file names containing a dollar sign being misread, which broke file references.
* Fixed dictation immediately dropping back to the text input in existing sessions.
* Fixed an error caused by Claude trying to read a document creation skill that was not available.
* Fixed clicking a built-in workflow (such as `deep-research`) in the activity panel's Skills section showing an empty drawer instead of its name and source.

**3P**

* Added the `allowedPluginMarketplaces` managed configuration key. Configured git repositories appear under the Directory's Organization tab.
* Added an optional `omitOfflineAccess` subfield to the `inferenceVertexWorkforceOidc` configuration. Enable it when an identity provider rejects the `offline_access` scope; the app then prompts for sign-in each time the identity provider token expires instead of refreshing silently.
* Added managed configuration support on Linux: administrators can provision settings in a root-owned `/etc/claude-desktop/managed-settings.json`, validated against the same schema as the macOS and Windows sources.
* Fixed claude.ai sign-in never completing on Windows when an enterprise inference provider is configured.
* Fixed subagents failing with an invalid model error on third-party inference providers.
* Fixed `inferenceModels[].supports1m` being ignored, restoring the 1M-context option in the model picker for Bedrock, Vertex, Foundry, and gateway providers.
* Fixed the Microsoft 365 connector showing an unexpected admin-consent prompt after updating on tenants with restrictive consent policies when the connector's Access setting was blank. Also updated the bundled connector with tools to read the signed-in user's profile and draft reply-all emails.
* Improved expired sign-in handling for third-party inference providers and connectors: a sign-in prompt now appears whichever credential type expired, connector authentication errors are shown in Settings and inline in chat with a Reconnect action, and background Code sessions stay signed in across a credential refresh.
* Fixed several connector reliability issues: connectors silently stopping mid-session after an OAuth refresh failed instead of prompting to reconnect, connectors configured with both OAuth sign-in and custom headers failing to connect, and admin-configured connectors not appearing in a session until they were signed in.

**v1.15962.2**

2026-06-30

**General**

* Updated the embedded Claude Code engine to the latest version.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* No user-facing changes.

**v1.15962.1**

2026-06-26

**General**

* No user-facing changes.

**Code**

* No user-facing changes.

**Cowork**

* No user-facing changes.

**3P**

* Fixed locally-configured stdio MCP servers being refused in third-party deployments that don't use MDM.
* Fixed third-party MCP connectors disconnecting on every app restart when the OAuth provider returns a non-standard refresh response.
* Fixed Microsoft 365 brokered sign-in failing with "No reply address provided" on managed Macs.

**v1.15962.0**

2026-06-25

**General**

* Fixed a crash on launch caused by an unusually large saved session.
* Fixed the conversation jumping and the Progress panel flashing when opening a completed task.
* Improved keyboard navigation: a message's action buttons are now a single Tab stop, with arrow keys to move between them.

**Code**

* Fixed high background CPU usage when several Code sessions were open in the same large repository.
* Fixed people without a Claude Code seat being sent to the marketing site from `/code`; they now see an in-app organization switcher.
* Added support for custom cron expressions when scheduling local routines.
* Added "Open in VS Code", "Open in Cursor", and similar actions to the file panel, file tree, plan panel, titlebar, and sidebar in SSH sessions.
* Fixed attachment cards for files that exist only inside a session doing nothing when clicked; they now open in the File pane, lightbox, Preview pane, or Files browser.
* Added a "Load more" button to the All sessions list for people with many sessions.

**Cowork**

* Fixed workspace setup repeatedly failing with the same checksum error after a corrupted download, until the cache was cleared.
* Fixed Cowork sessions losing their project after restarting the app.
* Added a one-time prompt before Claude runs a dynamic workflow, explaining what workflows do.
* Improved the time it takes to start a session.

**3P**

* Added a managed `websearch` built-in tool so self-hosted deployments can search the web. Admins configure Brave, Tavily, Exa, or a custom endpoint in managed config, and it is available in both the Cowork and Code tabs.
* Added an `otlpContentCapture` managed setting that lets admins opt in to sending specific categories of unredacted content — user prompts, assistant responses, tool inputs, tool outputs, and raw API request/response bodies — to their OTLP collector.
* Updated the Microsoft 365 built-in connector's `scope` field to accept `MailboxSettings.Read`.
* Fixed managed connectors that lost their connection staying broken with failing tool calls; they now reconnect automatically on the next tool call, including from newly started conversations, and show a message if reconnecting fails.
* Fixed Microsoft 365 connector sign-in failing on Windows because of a broker error.
* Fixed a sign-in loop when your organization's gateway denies access; the app now shows "Access denied" and points you to your administrator.
* Fixed the selected model reverting after restarting the app and resuming a session.
* Added a `disableBundledSkills` managed config key that turns off Claude Code's bundled skills and workflows (such as `deep-research`) on that device.

**v1.15200.0**

2026-06-23

**General**

* No user-facing changes.

**Code**

* Added an inline card for multiple-choice questions from Claude, so you can pick an option and step through each question before your choices are sent as a single reply.
* Fixed the app crashing shortly after opening the Code tab when local session history files are very large.
* Fixed the integrated terminal eventually failing to open new shells after the app had been running for several days on macOS.
* Fixed forked sessions not carrying over pull requests from the original conversation, and pull request rows staying marked as closed after being reopened on GitHub.
* Fixed the @-mention dropdown, side-chat panel, and plan-comment popover rendering, resizing, and dismissing in the wrong window when a session is opened in its own window.
* Fixed an extra tab opening in the system browser when navigating with the Artifacts pane open.

**Cowork**

* Added the ability to delete Cowork sessions from the sidebar, recents, and Spaces views.

**3P**

* Published the v2 bootstrap-response JSON schema (nested format). The v1 flat schema remains supported.
* Removed support for installing connector extensions from local `.mcpb` and `.dxt` files.
* Fixed the Setup panel being locked when only the auto-update policy was deployed via MDM.
* Fixed connectors configured by your organization not appearing until restart after first sign-in.
* Fixed the model picker dropping to "Default model" mid-session when a gateway's model-list response was temporarily degraded.

**v1.14271.0**

2026-06-18

**General**

* Fixed the app prompting you to sign in again every day when your claude.ai session was more than a day old.
* Fixed Claude Design links in chat navigating the app in place instead of opening Claude Design.
* Fixed the app showing a blank window when a network proxy redirects the connection to Claude.

**Code**

* Changed routines to count against your regular usage limits instead of a separate daily included-run limit, and removed the included-runs indicator.
* Updated the model picker to show restricted models as non-selectable with an explanatory badge, and to reflect your organization's allowed default model.
* Fixed HTML and SVG file previews showing black text on a dark background in dark mode.
* Fixed menus and popovers opening behind the preview panel.

**Cowork**

* Fixed Claude in Chrome file uploads failing for files in the session's shared folders and outputs.
* Fixed scheduled tasks leaving earlier processes running after each scheduled run.
* Fixed Windows file paths showing garbled characters in the folder access approval card, and reduced unnecessary folder access denials when allowed workspace folders are configured.

**3P**

* (breaking) Changed the `chatCodeExecutionEnabled` managed configuration key to `chatAdvancedFileAnalysisEnabled`. It still lets Claude analyze attached files such as spreadsheets and presentations by running code in a sandbox scoped to the session's attachments, and remains off by default. Update any managed configuration that sets the old key.
* Deprecated the `betaFeaturesEnabled` managed configuration key; use the per-feature keys `chatTabEnabled` and `chatAdvancedFileAnalysisEnabled` instead. The Beta label in the Setup window is now informational only, and the Beta label has been removed from the built-in Microsoft 365 connector presets.
* Added the `inferenceSessionLifetimeSec` managed configuration key. Set it to your identity provider's session lifetime to show users a re-authenticate reminder before their sign-in expires.
* Added `~` and environment variable expansion (such as `%APPDATA%` and `%OneDriveCommercial%`) to the `allowedWorkspaceFolders` setting, so folder paths can vary per user.
* Added a per-folder pre-select option to `allowedWorkspaceFolders` so an administrator-configured folder can appear as a ready chip when users start a new task, and removed the "Create workspace folder?" prompt for administrator-configured folders.

**v1.13576.0**

2026-06-16

**General**

* Improved find-in-page to search the entire session transcript instead of only the text scrolled into view, and the find bar now reliably takes keyboard focus when opened.
* Added a unified Artifacts view that lists your chat, Code, and Cowork artifacts in one searchable place, with a "New artifact" menu and a "Filter by" control to narrow the list by source.
* Fixed keyboard shortcut conflicts failing silently. Assigning a shortcut already held by another app now tells you and keeps your previous shortcut working, and Quick Entry registration errors now appear in Settings.
* Fixed the first-run notification explaining that Claude keeps running in the notification area never appearing on Windows.

**Code**

* Added running dev servers to the Background tasks panel, with stop and open-preview actions.
* Improved the Code file viewer: images, video, and audio now play inline instead of showing as text, and Markdown, CSV, and image files refresh automatically when Claude edits them.
* Updated the model picker. The three headline models appear at the top level with older models and context-size variants under "More models", each model shows a capability description, and currently-unavailable models appear disabled instead of failing when selected.
* Updated the in-session artifact panel: switch between a session's published artifacts from the title dropdown, see when an artifact was last updated, copy a share link, and open, share, or delete the artifact from the overflow menu.
* Changed the Code sessions tab from "Projects" to "All sessions". It now lists your non-project sessions alongside project sessions and adds a multi-select Environment filter.
* Fixed pull request status checks. Failures now show a small warning indicator on the branch row instead of repeated error popups, the "status couldn't be checked" warning appears less often and can always be dismissed, and only GitHub CLI sign-in problems still raise a notification.

**Cowork**

* Fixed corrupt plugin downloads crashing or hanging the app.
* Fixed skills sometimes staying on an older version after being edited until toggled off and on.

**3P**

* Added the Chat tab as a beta feature controlled by the `chatTabEnabled` managed configuration key. The separate `chatCodeExecutionEnabled` key lets Claude analyze attachments and create files such as spreadsheets and presentations by running code in an isolated sandbox scoped to the session's attachments, and is off by default.
* Added the `betaFeaturesEnabled` managed configuration key. Setting it to false disables every beta feature in the deployment, including the Chat tab.
* Added Bedrock Mantle as an inference provider option. It reuses the existing `inferenceBedrockRegion` and `inferenceBedrockBaseUrl` managed configuration keys and authenticates with a bearer token or a credential helper.
* Added `anthropicFamilyTier` and `isFamilyDefault` to managed `inferenceModels` entries. Tag each configured model with the Claude tier it stands in for so tier shortcuts like opus and sonnet resolve to your configured model IDs instead of the canonical names your provider may not route.
* Added the `inferenceBedrockAwsCliPath` managed configuration key to set the AWS CLI's absolute path. This fixes aws sso login failing when the app is launched from Finder on macOS and the CLI is not on the default search path.
* Fixed Google Workspace connectors never starting their OAuth sign-in. The MCP client identifier the app sends to connected servers is now `claude-desktop-3p`, changed from `custom3p-desktop`, so update any MCP server allowlists or log filters that match the old value.
* Fixed the managed Tool policy `*` entry being ignored. It now applies as the default for any tool not listed by name.
* Fixed organization plugins sometimes not opening from the Directory right after launch or update.
* Fixed several connection and sign-in issues: Bedrock sessions now prompt to sign in again after AWS IAM Identity Center expires instead of failing with repeated credential errors, remote MCP connectors no longer stay Connected after a non-refreshable access token expires, the connection test now passes against gateways that optionally request a TLS client certificate, signing in after signing out no longer needs a double click, and sign-in recovery no longer uses stale configuration after a server-side update or leaves the model picker empty until restart.

**v1.12603.1**

2026-06-11

**General**

* Added Find Next and Find Previous keyboard shortcuts to in-app search.
* Fixed preview panes stealing keyboard focus from the chat input when they reloaded or navigated.
* Fixed sessions failing to start after your sign-in expired — the app now prompts you to sign in again.

**Code**

* Added the Files panel to remote and SSH sessions — search the session's files and open them in the viewer — plus a Show in Files button in the file viewer.
* Added a running-tasks button to the activity indicator that opens the Tasks panel, and Bash rows in the Background tasks panel now open to show their output, including a live tail while the command runs.
* Fixed SSH sessions: forking no longer opens an empty conversation, and connections no longer fail with "Failed to upload file" errors on remotes first set up by early-2026 versions of the app.
* Fixed renaming a session while its title was still generating — the generated title no longer overwrites the name you set.
* Fixed the Pull Requests view showing "No open pull requests" when GitHub isn't connected — it now prompts you to connect.
* Added model-picker memory — the picker now remembers your last model choice.

**Cowork**

* Fixed scheduled tasks firing many duplicate runs at once when the computer wakes from sleep.
* Fixed remote sessions re-prompting for access to folders you had already trusted.
* Fixed plugins becoming corrupted when they synced while you switched accounts.

**3P**

* Added the built-in Microsoft 365 connector — admins can configure it from the Setup window's server presets. Users sign in through their browser, and Claude can search and read Microsoft 365 mail, calendar, OneDrive, and SharePoint. It requests read-only access by default; admins can grant additional read scopes, such as Teams channel messages and meeting transcripts, with the managed server entry's scope setting.
* Deprecated the "sso" value for the inferenceGatewayAuthScheme managed configuration key in favor of inferenceCredentialKind "interactive" — existing configurations keep working and log a deprecation warning.
* Added the inferenceVertexOAuthLoginHint managed configuration key to pre-fill the Google account chooser when signing in to Vertex AI, so users in organizations federated to a third-party identity provider land on the right account automatically.

**v1.11847.5**

2026-06-09

**General**

* Fixed Clear Cache and Restart signing you out instead of just clearing caches.
* Fixed mouse back and forward buttons not navigating on macOS for mice managed by driver software like Logitech Options+, and added trackpad swipe navigation.
* Fixed organization plugins sometimes failing to open right after app launch, and the plugin directory now offers Install again after an uninstall.
* Fixed connector, Chrome extension, and plugin toggles in the composer's "+" menu not responding when you click directly on the switch.
* Fixed an issue where signing in could leave the app unable to start sessions until it was restarted.
* Fixed shell-exported custom request headers not reaching Claude Code sessions.

**Code**

* Fixed Claude losing its coding instructions, file-link formatting, and worktree context after a session resumed from idle.
* Fixed the preview pane sometimes connecting to an unrelated dev server that was already using the configured port, and it now reopens the dev server you last picked for each project.
* Improved responsiveness in Code sessions: smoother streaming of long code blocks, quicker side-panel shortcuts, and less delay opening cloud sessions with many screenshots.
* Fixed popovers, dialogs, and the rewind picker not appearing — and typed characters jumping to the end of the composer — when a Code session is opened in its own window.
* Fixed the slash-command menu opening behind the side chat panel.
* Fixed the source-branch picker showing nothing for SSH sessions with worktree enabled.

**Cowork**

* Added a "Free Up Cowork Disk Space" option under Help > Troubleshooting, and Cowork now cleans up caches and old temporary files automatically when its workspace disk runs low.
* Improved the read/unread toggle on sidebar sessions: it now works on the currently open session, has a larger click target, and shows a tooltip describing what a click will do.

**3P**

* Added support for the Fable model family, and for Mythos where your organization has access.
* Fixed sign-in failing with external identity providers that reject the offline\_access scope — admins can now disable the automatic append.

**v1.11187.4**

2026-06-05

**General**

* Fixed reinstalling Claude on Windows failing after an uninstall when IT had installed it for all users.
* Fixed the app not starting automatically at login on Windows.
* Added a banner when an update fails to install, instead of failing silently.
* Fixed built-in connectors staying disconnected after a crash — existing sessions now reconnect them automatically, and disconnecting a built-in connector now signs it out and keeps it disconnected across restarts.

**Code**

* Added math rendering for inline and block expressions in Claude Code transcripts.
* Added Ultracode to the effort slider, which selects the highest effort level and turns on dynamic workflows for the session.
* Added drag-to-reorder and A→Z sorting for projects in the Claude Code sidebar.
* Added triple-click to select a whole code block, plus right-click menu actions to copy a code block or inline code, in Claude Code transcripts.
* Fixed resuming Code sessions when the working folder had moved or been deleted — sessions saved with a \~ path no longer show as missing or re-prompt for trust, and a deleted remote folder now reports clearly and offers a Fork session button instead of retrying in a loop.

**Cowork**

* Added a low-disk-space warning before Cowork downloads the files it needs to run.
* Added in-session effort and thinking controls for local Cowork projects.
* Updated the New project folder picker to default to your Claude data folder (\~/Claude/Projects) instead of \~/Documents.
* Fixed Claude reporting that a skill was updated when the change was never saved to your account.
* Fixed the /schedule command in Cowork showing as unavailable.

**3P**

* Fixed managed connectors and SSO sign-in requesting broader OAuth scopes than the administrator configured.
* Fixed three Bedrock sign-in and session issues: SSO sign-in failing behind corporate proxies that intercept secure traffic, expired SSO tokens prompting a new sign-in every hour instead of refreshing automatically, and resumed sessions failing on their first message.
