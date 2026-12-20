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

# Restrict Claude Desktop sign-in to your organization

> Keep devices on your Enterprise Admin Console settings, keep personal accounts out of Claude Desktop, and manage users in several organizations.

The [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) alone doesn't keep a device on your organization's settings. The app applies the settings on the device and stores the sign-in in the user's own [application data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). A user can stop using your settings, for example by signing out, deleting the app data, or setting up their own inference provider in the app.

## Limit Claude Desktop to your organization

These controls still apply when a user stops using your settings:

* **Device management**: [deploy `forceLoginOrgUUID`](#allow-only-your-organization-with-mdm) in a machine-level managed profile. The app then ignores an inference provider that a user sets up in the app and limits standard Claude Desktop sign-in to your organization. You continue to manage settings in the console.
* **Network**: at your firewall or secure web gateway, block inference endpoints other than your provider's. The app needs `api.anthropic.com` and `claude.ai`, so limit those hosts to your Claude organizations, including your admin console organization, with [tenant restrictions](https://support.claude.com/en/articles/13198485-enforce-network-level-access-control-with-tenant-restrictions).
* **Inference provider**: in your provider's access policies, set who can send model requests to your provider, whichever app or configuration the requests come from.

### Allow only your organization with MDM

Set [`forceLoginOrgUUID`](https://claude.com/docs/cowork/hipaa-setup#what-each-claude-desktop-key-does) to your Claude organization's ID. If the device's profile sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), adding this key changes [which settings apply](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#which-settings-apply-on-a-device-with-a-managed-profile).

**1. Update devices**

Update to Claude Desktop 2.37337.0 or later. Earlier versions ignore the admin console when this key is set.

**2. Copy the key and value**

Go to **Organization settings > Desktop 3P > Connection**. Under **Desktop sign-in**, copy the **Key** and the **Value** from the **Allow only this organization with device management (MDM)** row. The value isn't [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid), which is a UUID you generate.

**3. Add the key to the managed profile**

Put the key in one of the [locations the app reads](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration). Enter a single ID without braces or quotation marks. For several organizations, enter a JSON array as one string, such as `["ID-1","ID-2"]`.

* **Windows**: use a String value (`REG_SZ`) in the same hive as the profile's other keys. The app ignores user policy (`HKCU`) when machine policy (`HKLM`) holds any value.
* **macOS**: if the Mac has a machine profile for the app, add the key to that profile
* **[Configuration template](https://claude.com/docs/third-party/claude-desktop/mdm.md#export-a-configuration-template)**: use the **Required organization** setting

**4. Restart Claude Desktop**

Restart the app after the profile reaches the device. A user who signs in to standard Claude Desktop with an account that isn't in your organization sees "This account is not approved by your enterprise admin" and can only log out.

If the value lists only other IDs, or the app can't read it, the app uses only the profile and the console's settings stop applying. Correct the value and restart Claude Desktop. If the console's settings don't return, have the user [sign in to your organization again](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-with-a-managed-profile).

If the profile selects the Claude API, `forceLoginOrgUUID` alone doesn't limit **Sign in with Claude Console**. See [Limit Claude Console sign-in to your organizations](https://claude.com/docs/third-party/claude-desktop/claude-api.md#limit-claude-console-sign-in-to-your-organizations).

### Keep a device on its managed profile

On Claude Desktop 2.37337.0 or later, a user who belongs to any organization that uses the admin console can move a device to that organization's configuration by signing in. The organization doesn't have to be yours. To prevent the move, or to allow it only for your organization, set one of these keys in the device's [managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-with-a-managed-profile):

* **Prevent the move:** set `deploymentMode` to `3p` in a profile that says what the app connects to, or to `1p` in a profile that leaves the device on standard Claude Desktop. The app ignores the admin console, and a device that already moved leaves the console's configuration at its next launch. Devices on versions before 4.16336.0 also need `disableDeploymentModeChooser`, as described under [Restrict a device to one deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode).
* **Allow only your organization:** [set `forceLoginOrgUUID`](#allow-only-your-organization-with-mdm). The app ignores the admin console configuration of any other organization, and devices already on your organization's configuration stay on it. If the profile also sets an inference provider, the device runs on that provider unless a user signs in with a claude.ai account.

> [!WARNING]
>
> On a device that uses the admin console, adding one of these keys to a profile that sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) changes [which settings apply](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#which-settings-apply-on-a-device-with-a-managed-profile). With `deploymentMode` set to `3p` or `1p`, or `disableDeploymentModeChooser` set to `true`, the profile becomes the device's whole configuration, and the device stops using the admin console. To keep users from dismissing the **Switch and restart** prompt, leave such a profile as it is and [require users to switch](#require-users-to-switch-to-your-organization).

## Users in more than one Claude organization

If a user also belongs to an organization that doesn't use the admin console, Claude Desktop opens in that organization and offers **Switch and restart** or **Not now**. A user who chooses **Not now** isn't asked again on that device, and can switch later from the account menu.

Each move into or out of your organization restarts the app. To leave, the user chooses **Log out** or another organization from the account menu, and signs in to Claude again. Leaving also ends their in-app sign-in to your inference provider.

### Require users to switch to your organization

To remove **Not now**, go to **Organization settings > Desktop 3P > Connection** and turn on the **Require this organization in Claude Desktop** switch under **Desktop sign-in**:

* **The prompt**: it appears the next time Claude Desktop starts or the user signs in, and the user can't dismiss it. Browsers aren't affected.
* **The account menu**: while the user is in your organization, the menu lists another organization only if that organization has the same switch on
* **[Devices with a managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-with-a-managed-profile)**: if the profile sets an inference provider or bootstrap keys, no prompt appears while the app is open on the profile's configuration

### When another organization blocks the switch

Another Claude Enterprise organization can [block other accounts](#block-other-accounts-in-claude-desktop). If it has the block on and your organization doesn't, a user who uses Claude Desktop signed in to that organization can't then switch to your organization on the same computer login. Devices already on your configuration stay on it until their user signs out or switches away.

To keep your organization available, ask that organization's administrators to add your organization's ID to their **Allowed organizations** list. Copy the ID from **Value** under **Desktop sign-in** on the **Connection** page. If that organization doesn't use the admin console, the list is under **Security** in **Organization settings > Organization and access**.

## Block other accounts in Claude Desktop

> [!NOTE]
>
> Under **Desktop sign-in** on the **Connection** page, the admin console shows the **Block other accounts after a member signs in** switch and the **Allowed organizations** row only if your organization has ever turned on the switch or already has a saved list. If the console doesn't show the switch, use device management (`forceLoginOrgUUID`) or tenant restrictions, as described under [Limit Claude Desktop to your organization](#limit-claude-desktop-to-your-organization).

The switch keeps personal accounts and other organizations' accounts out of Claude Desktop without device management. After a user uses Claude Desktop signed in to your organization, the app blocks other accounts for that computer login from its next start. The block also applies on personal devices.

> [!WARNING]
>
> The person at the device can [remove the block](#unblock-other-accounts-in-claude-desktop), so the switch doesn't enforce sign-in. To enforce sign-in to your organization, deploy [`forceLoginOrgUUID`](#allow-only-your-organization-with-mdm) through device management. On a device that has the key, the key's value applies instead of the switch and the **Allowed organizations** list. On a device whose managed profile [restricts the deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode), the switch and the list don't apply, so set `forceLoginOrgUUID` in that profile.

Check what the block covers:

* **Accounts that stay allowed**: accounts in your organization and in the organizations on your **Allowed organizations** list. An account in your organization can also be in another organization that has this switch on. Where that account uses Claude Desktop, the other organization and the organizations on the other organization's list stay allowed too.
* **In-app inference providers**: people can still set up an inference provider [in the app](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) or use the [Claude API account sign-in](https://claude.com/docs/third-party/claude-desktop/claude-api.md#which-devices-offer-the-claude-api-account-sign-in). To stop both on devices that use standard Claude Desktop, [set `deploymentMode` to `1p`](https://claude.com/docs/third-party/claude-desktop/mdm#restrict-a-device-to-one-deployment-mode) in a managed profile. Set [`forceLoginOrgUUID`](#allow-only-your-organization-with-mdm) there too, because the block doesn't apply on those devices.
* **Outside the block**: sign-ins outside Claude Desktop, such as claude.ai in a browser and the mobile apps, and other computer logins on the same device

### What people see when other accounts are blocked

People can see these messages in standard Claude Desktop:

* **"This account is not approved by your enterprise admin"**: the account isn't in an allowed organization. The person can only log out.
* **"Restricted by your admin"**: the organization in the menu isn't allowed
* **"Couldn't switch to the required organization" or "Waiting to switch to the required organization"**: the app couldn't move the account to one of its allowed organizations, and tries again on its own. The person can also reopen the app, or log out and sign in again.
* **"Organization not allowed on this computer"**: a Code session or a task tried to start in an organization that isn't allowed. Versions from 4.23118.0 and before 6.6395.0 show "Couldn't verify your sign-in".

While the app runs on your configuration with your block on, the account menu lists another organization only if it is allowed and has [**Require this organization in Claude Desktop**](#require-users-to-switch-to-your-organization) on.

### Unblock other accounts in Claude Desktop

You can allow one organization, or remove the block. The controls are under **Desktop sign-in** in **Organization settings > Desktop 3P > Connection**.

* **One organization**: click **Edit list** in the **Allowed organizations** row, add the organization's ID on its own line below your organization's ID, and click **Save**. If the block is off, save the list before you turn the block on.
* **Every device**: turn off the **Block other accounts after a member signs in** switch. Remove users from your organization only after their devices [get the change](#when-devices-get-a-change-to-the-block), because a removed user's device can't get it.
* **One device**: ask the person at the device to sign out of your organization, quit Claude Desktop, and delete the `saved-org-lock.json` file from the [application data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). The block returns if a user signs in to your organization there while the switch is on.

The block also ends by itself at the first app start about 30 days after a user last used Claude Desktop on the device while signed in to your organization.

### When devices get a change to the block

A device gets a change to the **Block other accounts after a member signs in** switch or to the **Allowed organizations** list when a user next uses Claude Desktop there while signed in to your organization. When the change allows more accounts, the app applies it without a restart. Before Claude Desktop 6.28899.2, standard Claude Desktop applies the change at its next start, and a user might need to quit and open it twice.

To get the change to a device sooner:

* **A user is signed in to your organization there**: ask the user to quit Claude Desktop and open it again. Closing its window isn't enough.
* **A blocked account is signed in there**: the device doesn't get the change. Ask the person to log out and sign in to your organization. If the person has no account in your organization, follow the **One device** steps under [Unblock other accounts in Claude Desktop](#unblock-other-accounts-in-claude-desktop).
