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

# Deploy Claude Desktop on 3P with the Claude API

> Configure Claude Desktop on 3P to send inference directly to Anthropic's Claude API instead of a cloud-provider-hosted Claude deployment

To use Anthropic's Claude API directly as the inference provider, set [`inferenceProvider`](https://claude.com/docs/third-party/claude-desktop/configuration#inferenceprovider) to `anthropic` and choose how users authenticate.

> [!NOTE]
>
> When `inferenceProvider` is `anthropic`, inference traffic goes to Anthropic's API endpoints rather than staying within your cloud provider. The data-residency and compliance statements on these pages do not apply to this option.

## Choose an authentication approach

Use one of these credentials:

* **Claude Console sign-in**: with neither a static key nor a credential helper configured, each user sees **Sign in with Claude Console** on first launch
* **Static API key**: set `inferenceAnthropicApiKey` in the managed configuration
* **[Credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md)**: where static keys aren't permitted, set [`inferenceCredentialHelper`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecredentialhelper) to an executable that fetches a short-lived credential at runtime

> [!WARNING]
>
> A static key is on every device, and any API key of a Console workspace can [access the files uploaded to that workspace](https://platform.claude.com/docs/en/build-with-claude/files). Create the key in a workspace that you use for nothing else.

[Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions also ask Anthropic for the Claude Code [server-managed settings](https://code.claude.com/docs/en/server-managed-settings) of the organization that owns the credential. See [Interaction with Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) for how they combine with your Claude Desktop configuration.

### Claude Console sign-in

The app opens the browser, and the user signs in and selects a Claude Console (API) organization. Usage is billed to that organization.

* **Hosts**: devices need to reach `api.anthropic.com`, `platform.claude.com`, `hcaptcha.com`, `*.hcaptcha.com`, and `challenges.cloudflare.com`. If users sign in to Claude Console with single sign-on, devices also need `api.workos.com` and `sso.claude.com`.
* **Renewal**: the app keeps the sign-in encrypted on the device and renews it as needed, without creating an API key. About a month after a user signs in, the app asks them to sign in again.

Claude Desktop versions before 3.1623.0 created a personal API key in the Console organization when a user signed in with Claude Console, and the app doesn't delete those keys. A device that signed in that way and then updates to 3.1623.0 or later keeps using its key until you revoke the key in Claude Console or the user signs out. The device also stops using the key if you [set `enforceConsoleSignInOrgList` to `true`](#limit-claude-console-sign-in-to-your-organizations). The device's next sign-in creates no key.

## Configure the app

1. On an evaluation device, open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**).
2. In the **Connection** section, set **Inference provider** to **Claude API**.
3. Set **Credential kind** for the authentication approach that you chose:
   * **Claude Console sign-in**: select **Interactive sign-in**
   * **Static API key**: select **Static API key**, and enter the key in the **Claude API key** field
   * **Credential helper**: select **Helper script**, and enter the helper's full path
4. Click **Export** to produce a `.mobileconfig` (macOS) or `.reg` (Windows) file, and [deploy the file with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

### Configuration keys

[Entry labels](https://claude.com/docs/third-party/claude-desktop/configuration.md#entry-labels) says what each label means.

#### `inferenceAnthropicApiKey`

stringSince 1.8089.0

**Claude API key.** Key for the Claude API. To sign in with your browser or use a helper script instead, change Credential kind.

***

## Which devices offer the Claude API account sign-in

On a device with no Claude Desktop configuration, the standard sign-in screen in Claude Desktop 3.1623.1 or later also links to a screen titled **Use your Claude API account**. There a user can click **Sign in with Claude Console** or enter an API key, with no setup from you.

### Devices with a managed profile

Claude Desktop doesn't offer or accept the Claude API account sign-in on a device where an [MDM profile or registry policy](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration), or the [root-owned configuration file on Linux](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#the-linux-configuration-file), manages the configuration. A profile takes effect at the app's next launch, and until then a running app can still offer and accept the sign-in.

To confirm that a profile manages a device's configuration, check that the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**) opens read-only on that device. If the window is still editable, the profile doesn't manage the configuration, for example because it sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

On Claude Desktop 4.16336.0 or later, to stop the Claude API account sign-in on devices that use standard Claude Desktop, set `deploymentMode` to `1p` in a managed profile, as described under [Restrict a device to one deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode).

### Earlier sign-ins under a profile

Under a profile that manages the configuration, the app ignores any configuration that an earlier Claude API account sign-in saved.

A profile can itself select the Claude API with no static key or credential helper. Users then [sign in with Claude Console](#claude-console-sign-in), and each selects the Console organization that their usage is billed to. A user who already signed in with Claude Console keeps that sign-in, and the Console organization they chose, until the app next asks them to sign in.

> [!NOTE]
>
> If the profile also sets `forceLoginOrgUUID`, [add the ID of each Console organization that you allow](#limit-claude-console-sign-in-to-your-organizations) to that key. To have the app refuse other Console organizations, also [set `enforceConsoleSignInOrgList`](#limit-claude-console-sign-in-to-your-organizations).

## Review of shell commands in Manual mode

In Claude Desktop 19.28495.1 or later, a session in the Claude tab in **Manual** mode asks the Claude API to review Claude's shell commands and the sub-agents that Claude starts, even where [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `false`. That includes a scheduled task's runs, and a chat where [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) is on.

Each request of such a session describes the session, with details such as folder paths and a user name. A command that the review flags doesn't run, and nobody is asked. No Claude Desktop setting turns this review off.

## Limit Claude Console sign-in to your organizations

[`forceLoginOrgUUID`](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in#allow-only-your-organization-with-mdm) alone doesn't limit **Sign in with Claude Console**. If a user selects a Claude Console organization that the key leaves out, Claude Desktop 4.16336.0 or later records a warning in `main.log` and still uses the sign-in.

To have Claude Desktop 5.11492.0 or later refuse that sign-in:

1. Update each device. Earlier versions ignore `enforceConsoleSignInOrgList`, and on Linux they treat it as an error in [`managed-settings.json`](https://claude.com/docs/third-party/claude-desktop/configuration-format#the-linux-configuration-file).
2. For each Claude Console organization that you allow, go to [**Settings > Organization**](https://platform.claude.com/settings/organization) in Claude Console and copy the **Organization ID**.
3. Add those IDs to `forceLoginOrgUUID`, in a JSON array with your Claude organization's ID. Your Claude organization's ID doesn't cover a Claude Console organization. If `forceLoginOrgUUID` is unset or blank, `enforceConsoleSignInOrgList` limits nothing.
4. Tell users what changes. If a device still uses an API key that a version before 3.1623.0 created at sign-in, its user has to sign in again.
5. Set `enforceConsoleSignInOrgList` to `true` in the same managed profile. The app reads the key from that profile alone, not from the admin console or a bootstrap server. On Windows, a key with a [registry value type that the app skips](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types-in-a-profile-or-registry-policy) counts as unset, so the app doesn't enforce the list.
6. Deliver the whole profile as machine policy (`HKLM`) on Windows or as a [machine profile](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) on macOS. A user who can write user policy (`HKCU`) can lift a limit that is delivered there.

A user who selects an unlisted organization then sees a message that begins "This computer only allows certain Claude Console organizations." Sessions in the Claude and Code tabs don't start on a saved sign-in from an unlisted organization. The app also renews each saved sign-in with Anthropic at each launch, and no session starts if that renewal fails.

> [accordion] An empty list or an unreadable value
>
> * **`forceLoginOrgUUID` is `[]` or unreadable**: with `enforceConsoleSignInOrgList` on, the app allows no Claude Console organization
> * **`enforceConsoleSignInOrgList` is unreadable**: it counts as `true`

> [accordion] Stop a warning or a refusal
>
> Add the organization's ID to `forceLoginOrgUUID`, have the user sign in to a listed organization, or lift the limit:
>
> * **Check a device:** search `main.log`, and any numbered copies beside it such as `main1.log`, in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) on the user's device for `forceLoginOrgUUID`. If a warning names the ID of a Claude Console organization that you allow, add that ID. For any other warning about Claude Console sign-in, have the user sign out and sign in again with a Claude Console organization that `forceLoginOrgUUID` lists.
> * **Lift the limit:** set `enforceConsoleSignInOrgList` to `false` or remove it. For Claude Console sign-in, the app applies a change to either key shortly after its next [configuration re-check](https://claude.com/docs/third-party/claude-desktop/configuration.md#configrecheckintervalminutes), with no update and no restart. A change to `forceLoginOrgUUID` still starts the [`relaunchEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#relaunchenforcementhours) countdown, and removing the whole profile lifts nothing until the app restarts.
> * **Before a user signs in again:** unless [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid) is set, the app stores sessions and other local data under the organization of the sign-in. After a sign-in to another organization, earlier data can stop appearing in the app. Setting that key now has the same effect. Neither deletes the earlier sessions.
>
> On Claude Desktop 4.23118.0 and later versions before 5.11492.0, a user who selected a Claude Console organization that `forceLoginOrgUUID` leaves out sees a notice that reads "Your Claude Console sign-in will stop working after a future update". An update doesn't stop the sign-in unless `enforceConsoleSignInOrgList` is `true`.

## Keep Auto mode working after the built-in safety check ends

In [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), a safety check reviews Claude's actions and blocks the ones it judges risky. Sessions ask your model provider for the review. Each request that asks for the review describes the session to the provider, with details such as folder paths and a user name.

Claude Code, which runs Claude Desktop's sessions, has a built-in safety check that reviews actions when your provider doesn't. The built-in safety check ends on February 16, 2027, at 10 AM Pacific Time (18:00 UTC), for all organizations. In announcements about this change, "client-side checks" means the built-in safety check, and "server-side checks" means the provider's review.

After the built-in safety check ends, sessions that get the provider's review work as before. An action that needs a review and doesn't get one [waits for a user's approval or doesn't run](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#what-users-see-after-the-built-in-safety-check-ends). To keep Auto mode working, do the following before the check ends:

1. **Confirm that your provider reviews actions.** For each model that your users can select, follow [Test Auto mode checks on one device](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#test-auto-mode-checks-on-one-device), starting at the step **Start a Code session in Auto mode**. Skip any instruction about the **Server-side Auto mode checks** setting, which has no effect with this provider. The test passes when the diagnostic report shows a `verdict` line and doesn't show a `no_verdict` line.

   Where the [results table](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#auto-mode-check-results-in-the-diagnostic-report) tells you to check a gateway, check the proxy that you set with a base URL key, if you use one.

2. **Update Claude Desktop to 19.9903.1 or later on every device.** After the check ends, turns in Auto mode can fail on earlier versions. If you install Claude Code on SSH hosts yourself, [update those hosts first](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#install-new-versions-before-devices-update).

If, by the time the built-in safety check ends, your provider doesn't review actions for a model that your users need, turn off **Allow Auto mode** ([`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled)). This removes Auto mode from the Claude tab and the Code tab once each user [quits and reopens Claude Desktop](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect).

After the built-in safety check ends, sessions ask your provider for the review even if the `CLAUDE_CODE_AUTO_MODE_SERVER` variable is `0`. If you rely on that variable to stop Code sessions from sending session details to your provider, turn off **Allow Auto mode** before the check ends.

The end of the check also [lets browser actions in bypass permissions mode run without a review](https://claude.com/docs/third-party/claude-desktop/browser.md#site-approvals-and-protections-in-the-built-in-browser).
