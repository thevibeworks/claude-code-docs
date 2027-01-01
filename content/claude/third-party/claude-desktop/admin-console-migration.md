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

# Migrate to the admin console or use it with MDM

> Move a Claude Desktop fleet and its users' work to the Enterprise Admin Console, see which settings a managed profile still controls, or return to MDM.

You can move a fleet from [MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md), a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), or [in-app configuration](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) to the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) and keep your inference provider, unless that provider is the [Claude API](https://claude.com/docs/third-party/claude-desktop/admin-console.md#limitations). Users' earlier work stays on each device. The app copies that work on the same device so it appears under your organization.

## Migrate an existing fleet to the admin console

First [request an organization and connect your identity provider](https://claude.com/docs/third-party/claude-desktop/admin-console.md#set-up-the-admin-console). Then try these steps on a test device.

> [!WARNING]
>
> The app migrates users' work once on each device, the next time it starts after the user signs in to your organization. Finish the configuration before users sign in.
>
> A device that already migrated into another admin console organization, such as a test organization, doesn't migrate again. You can [let its user import earlier sessions](#what-is-not-migrated) instead.

**1. Import your configuration**

[Import your current configuration file](#start-from-an-existing-configuration-file), and put settings that differ between groups in [permission policies](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies). Set every setting you rely on, because the console's configuration replaces the profile's.

**2. Check the settings that affect migration**

Check these under **Organization settings > Desktop 3P**:

* **Users' work**: on the **Capabilities** page, under **Claude.ai data import**, check that the **Automatically import earlier third-party sessions** switch is on (the default). To skip the migration, turn it off. Devices that already migrated keep their items.
* **Plugins, skills, and scheduled tasks**: the app skips uploaded plugins, saved skills, or scheduled tasks if you turned off that feature. It also skips optional plugins that you don't offer yet, so add your marketplaces on the **Plugins** page. Changing those settings later doesn't migrate the skipped items.
* **Designs and slide decks**: if users have any, [turn on Design and Slides](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#turn-on-design-and-slides)
* **Telemetry**: essential and non-essential telemetry are off by default with a bootstrap server, and on with the console. To keep them off, turn on the **Block essential telemetry** and **Block nonessential telemetry** switches on the **Telemetry & updates** page.

> [!WARNING]
>
> A migrated scheduled task that was turned on and [arrives on **Auto**](#scheduled-tasks-after-migration) starts in that mode at its next scheduled time, and the user isn't asked first. To prevent this, turn off **Allow Auto mode** ([`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled)) on the **Capabilities** page, and in any [permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) that turns it on, before users sign in. This turns Auto mode off for every session and task.

**3. Update Claude Desktop**

Update devices to Claude Desktop 5.11492.0 or later. [Earlier releases migrate fewer items](#devices-that-migrated-on-an-earlier-release), and a later update brings back few or none of them.

**4. Remove the managed profile**

Remove the Claude Desktop configuration profile or registry policy, including one that carries only bootstrap keys. Delete the keys (in the Windows registry, the values) and don't leave them empty. For example, if only an empty `bootstrapUrl` is left, the app ignores the admin console and opens standard Claude Desktop. On Windows, check both `HKLM\SOFTWARE\Policies\Claude` and `HKCU\SOFTWARE\Policies\Claude`.

You can keep a profile that sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) and [`forceLoginOrgUUID`](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in#allow-only-your-organization-with-mdm).

* **Devices that need a network proxy**: [keep the network proxy keys](#devices-that-need-a-network-proxy)
* **Devices that keep a profile with any other key**: see [Devices with a managed profile](#devices-with-a-managed-profile)
* **Devices configured in the app**: the user signs out and chooses the Anthropic sign-in option, as described under [Single-machine setup](https://claude.com/docs/third-party/claude-desktop/installation.md#single-machine-setup)

**5. Have users sign in**

Have users [sign in to Claude with their work email address and restart the app](https://claude.com/docs/third-party/claude-desktop/admin-console.md#user-sign-in-steps). To tell them what to expect, send them [Automatic import of earlier third-party sessions](https://claude.com/docs/third-party/claude-desktop/import.md#automatic-import-of-earlier-third-party-sessions).

### Start from an existing configuration file

The console reads JSON, `.reg` files, `.mobileconfig` profiles, and XML `.plist` files. Get the file from the place where your configuration is today:

> [tab] macOS
>
> Use the `.mobileconfig` profile or XML `.plist` file that your MDM deploys. For a signed profile or a binary `.plist` file, the console shows the command that converts it.

> [tab] Windows
>
> Use the `.reg` file that you deploy. With Group Policy or Intune, use a device that has the policy. Open Command Prompt in a folder that doesn't sync to a cloud drive, then run this command:
>
> ```bat Command Prompt theme={null}
> reg export HKLM\SOFTWARE\Policies\Claude claude-policy.reg /y
> ```
>
> The command writes `claude-policy.reg` to that folder. If the command doesn't write a file, or the console reads no settings from the file, replace `HKLM` with `HKCU`. `claude-policy.reg` holds every value in plain text, including any credential that the policy sets, so delete it after the upload.

> [tab] Linux
>
> Use `/etc/claude-desktop/managed-settings.json`.

> [tab] Bootstrap or JSON
>
> Use the JSON that your bootstrap server returns. If you write the JSON yourself, put the keys at the top level, named exactly as in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md).

> [tab] Claude Desktop
>
> Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window):
>
> * **On the workstation where you built the configuration**: go to **Export > JSON config**
> * **On a device that an MDM profile or registry policy configures**: go to **Export > JSON config (redacted)**, which requires Claude Desktop 4.23118.0 or later. The file masks the values of API key, token, and header settings. Before you upload or share the file, check its URLs, arguments, and text fields for other secrets.

Then import the file:

1. Go to **Organization settings > Desktop 3P > Connection** and click **Import configuration…**.
2. Choose the file or paste its text.
3. Review the changes and the list of values that the console can't store, such as API keys and bootstrap keys. If the file's connection can't be stored, the console keeps your saved connection.
4. Make sure that the file's [request headers hold no secret](https://claude.com/docs/third-party/claude-desktop/admin-console.md#keep-secrets-out-of-the-console), then click **Replace configuration**.

A configuration built in Claude Desktop can turn off the **Automatically import earlier third-party sessions** switch on the **Capabilities** page, so check that switch after the import.

### What is migrated

Claude Desktop 5.11492.0 or later migrates these items in the background. The originals stay in place, so migrated sessions use disk space a second time.

* Sessions in the Claude and Code tabs, in their custom groups in the sidebar. Tasks keep their connected folders. Sessions in the Claude tab keep their attached files, apart from those under [What is not migrated](#what-is-not-migrated).
* Projects, with their descriptions, folders, and sidebar pins
* Live artifacts (interactive pages), with their earlier versions
* [Designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), with Claude Desktop 7.37095.0 or later
* Memory, unless the user paused it
* Users' global instructions and **Instructions for Claude**, unless they already set them in your organization
* [Scheduled tasks](#scheduled-tasks-after-migration) and their history, except one-time tasks whose time has passed
* Plugins that users uploaded, unless [`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled) is `false`
* Skills that users saved, unless [`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled) is `false`
* Optional organization plugins that users turned on, if you offer them from your plugins directory, from a marketplace that your inference gateway serves, or from a marketplace at the same repository or URL as before
* Users' choices to turn off or remove plugins that your organization installs automatically, with Claude Desktop 20.10192.0 or later. On earlier versions, these plugins are installed and turned on again.
* Users' choices to turn off tools and connectors, or to have Claude ask before it uses a tool, with Claude Desktop 20.12914.0 or later. These choices don't carry over to a connector that has a different name in your organization. On some earlier versions, these tools are on again after the move.
* Sessions that users imported from a [Claude Desktop export](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#move-data-with-an-export) or a folder, and the projects and scheduled tasks of an export that they imported with **Import as my own**

### What is not migrated

Users set up these items again:

* Links on each [project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project), and [access to a project's folder in Chat](https://claude.com/docs/third-party/claude-desktop/import.md#make-an-imported-project-folder-readable-in-chat)
* [Design systems that they added on the computer](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#add-a-design-system-on-one-computer)
* Sidebar pins of sessions and scheduled tasks
* Marketplaces that they added, the plugins from those marketplaces, and optional organization plugins that the migration skipped
* App preferences for the model and notifications, and per-tool permissions other than those under [What is migrated](#what-is-migrated)
* "Always allow" choices in tasks in the Claude tab and in scheduled tasks
* Files attached to Code sessions, and some files attached in the Claude tab. These include configuration files such as `CLAUDE.md`, `.mcp.json`, and `.env`, and files that a nearly full disk had no room for.
* The sign-in to any connector that asks them to click **Connect**. If users sign in with your identity provider (OIDC), every connector they had signed in to asks again. A server that accepts a token in a header can use a [**Headers helper script**](https://claude.com/docs/third-party/claude-desktop/admin-console.md#keep-secrets-out-of-the-console) instead.

To let users import their claude.ai conversations, and any local sessions that the migration left out, with the [import wizard](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-import-wizard), turn on the **Enable import** switch (off by default) under **Claude.ai data import** on the **Capabilities** page.

### Scheduled tasks after migration

Each scheduled task stays on or off as it was, and arrives with **Default model**. Its permission mode can change:

* **A task that ran on Auto or in bypass permissions mode**: it arrives on **Auto** if its tab offers that mode when the device migrates. The Claude tab offers it only if [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `true`. The Code tab offers it unless `autoModeEnabled` is `false` or a managed Claude Code setting turns Auto mode off.
* **Any other task, or one whose tab doesn't offer Auto**: it arrives without its permission mode. Until the user sets the mode again, a run that needs an approval waits for them.

### Devices that migrated on an earlier release

If a device migrated before Claude Desktop 5.11492.0, send its user [the list of items to check](https://claude.com/docs/third-party/claude-desktop/import.md#if-the-automatic-copy-ran-on-an-earlier-version). Leave the **Automatically import earlier third-party sessions** switch on, because an update can bring some of the missing items only while it's on.

> [accordion] What an update brings over
>
> A device that migrated before one of these releases gets the items the first time it starts that release or a later one, if the **Automatically import earlier third-party sessions** switch is still on:
>
> * **7.37095.0**: designs and slide decks. Until then, they stay on the device but aren't listed.
> * **5.1231.0**: the work of a user who had projects, scheduled tasks, or instructions but no sessions. Projects and scheduled tasks that the user made again appear twice, and a migrated task that was turned on runs as well as the new task. The migrated task can arrive on **Auto** unless `autoModeEnabled` is `false` when the device updates.
> * **2.42304.0**: optional organization plugins from a marketplace at the same repository or URL as before

## Devices with a managed profile

A managed profile is a macOS configuration profile, a Windows registry policy, or the Linux `/etc/claude-desktop/managed-settings.json` file. If the profile sets any key other than [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), the device uses the profile's configuration until its user moves the device to the admin console. You can [prevent the move or allow it only for your organization](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in.md#keep-a-device-on-its-managed-profile).

To move a device, which requires Claude Desktop 2.37337.0 or later:

1. If the profile sets an inference provider or bootstrap keys, choose **Log out** from the account menu, then **Or sign in with Claude.ai**. If that option is missing, remove [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentmode) from the profile, and [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser) from the profile and your bootstrap server's response.
2. Sign in to your organization.
3. If the app asks **Which organization do you want to work in?**, choose your organization. Otherwise, restart the app when it asks.

The device then stays on the console's configuration at later launches. Deploying the profile again doesn't move the device back, except as described under [Return a fleet to MDM](#return-a-fleet-to-mdm).

After the move, remove the profile's inference provider and bootstrap keys. The device keeps opening the console's configuration until its user signs out or switches away. While those keys stay, users can go back to the profile's configuration from the account menu or the sign-in screen. [**Require this organization in Claude Desktop**](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in.md#require-users-to-switch-to-your-organization) doesn't remove the profile from the **Which organization do you want to work in?** question.

### Which settings apply on a device with a managed profile

On a device whose profile sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), the console's settings apply, except for the keys that Claude Desktop takes from the profile alone.

If the profile sets any other key, including `forceLoginOrgUUID`, a device on the console's configuration still takes these from the profile:

* The [network proxy keys](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#pin-a-proxy-from-managed-configuration).
* [`disableWslSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disablewslsessions).
* The keys described under [Keep a device on its managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in.md#keep-a-device-on-its-managed-profile).
* [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) set to `false`, for local (stdio) servers in the console's managed MCP servers only. The app starts such a server only if the profile's own [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) lists a local (stdio) server of the same name, and it uses the profile's command, arguments, and environment. The profile's value doesn't block local MCP servers that users add. To keep blocking them, turn off **Allow local MCP servers** on the console's **Connectors** page.

Other settings come from the console, including the inference provider, restrictions, telemetry, and the update, relaunch window, and re-check keys. The profile's values, and its bootstrap server's, don't apply even where the console leaves a setting unset. The app doesn't fall back to the profile's provider or server when it can't reach `api.anthropic.com`.

> [accordion] Before the app downloads the configuration at launch
>
> The app applies [what it kept of the last download](https://claude.com/docs/third-party/claude-desktop/admin-console-data.md#configuration-kept-on-devices), not the profile's values.
>
> From Claude Desktop 7.37095.0, what the device keeps of the last download includes the console's **Block auto-updates** switch if it was turned on. Updates then stay blocked at each launch until the app, at a launch, downloads a configuration with the switch turned off. The block ends at that launch or at the next one. Signing out also ends it. If the switch was off, nothing from the console blocks updates before the app downloads the configuration.

### Devices that need a network proxy

Keep the [network proxy keys](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#pin-a-proxy-from-managed-configuration) in a managed profile, because the console can't set them. With only these keys in its profile, the device [ignores the console's `relaunchEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/mdm#update-keys-and-managed-precedence) and uses the default of 24 hours.

To use another value, set both `relaunchEnforcementHours` and `configRecheckIntervalMinutes` in the profile. To keep both keys in the console instead, add [`forceLoginOrgUUID`](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in#allow-only-your-organization-with-mdm) to the profile, which also limits sign-in on the device to your organization.

## Return a fleet to MDM

To move devices off the admin console, deploy one of these profiles:

* **MDM or bootstrap delivery**: your earlier profile, with [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/mdm#restrict-a-device-to-one-deployment-mode) set to `3p` and [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser) set to `true`. Devices return to the profile's configuration at the app's next launch.
* **Standard Claude Desktop**: a profile of standard Claude Desktop keys that sets [`forceLoginOrgUUID`](https://claude.com/docs/cowork/hipaa-setup#what-each-claude-desktop-key-does) to the ID of the organization that your users move to

> [!WARNING]
>
> Keep a key that [restricts the deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode) (or, for standard Claude Desktop, `forceLoginOrgUUID`) in the profile. On Claude Desktop 2.37337.0 or later, without the key the device goes back to the admin console's configuration at its next launch, without asking the user. If the user's sign-in to your organization has expired or you removed the user, the app shows your organization's sign-in screen or a **Restart required** prompt instead.
>
> A device that left the admin console's configuration on an earlier release goes back too, so add `disableDeploymentModeChooser` to the profile before devices update. A key that you add later takes effect at the device's next launch.

Conversations created under the console's configuration stay on the device but don't appear in the app's history under the profile. To let users [import them](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-import-wizard), set [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport) with `enabled` set to `true` in the profile.
