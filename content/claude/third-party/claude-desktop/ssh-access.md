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

# Control SSH connections and file downloads

> Pre-configure SSH connections, allow jump hosts, turn off local Code sessions, and limit which files users download from a host

After you turn on [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), you can give users ready-made connections, control where their Code sessions run, and limit the files that they download.

## Pre-configure SSH connections for users

To put named SSH connections in each user's environment picker, add [`sshConfigs`](https://claude.com/docs/third-party/claude-desktop/configuration#sshconfigs) to the Claude Desktop configuration that you deliver to devices. If users applied the configuration locally, [use Claude Code's managed settings](#connections-in-claude-code-managed-settings) instead.

For example, these keys in [Claude Desktop's Linux configuration file](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#the-linux-configuration-file), alongside your other settings, allow one domain and add one connection:

```json /etc/claude-desktop/managed-settings.json theme={null}
{
  "sshHostAllowlist": ["*.dev.example.com"],
  "sshConfigs": [
    {
      "id": "build01",
      "name": "Build server",
      "sshHost": "build01.dev.example.com"
    }
  ]
}
```

**Build server** appears under **Other machines** in the environment picker after the user quits and reopens Claude Desktop. Before Claude Desktop 19.28495.1, it appears under **SSH**.

* **Other formats**: in a `.mobileconfig` or registry policy, write the array as a [JSON string](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types). In a bootstrap response, the key goes inside the `codeSurface` object and is one of the [keys that require user consent](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent).
* **Allowed hosts**: `sshConfigs` doesn't turn SSH remote sessions on. A connection whose resolved hostname matches no `sshHostAllowlist` entry still appears, but Claude Desktop [refuses to connect to it](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#your-organization-doesn%E2%80%99t-allow-this-ssh-connection).
* **Invalid entries**: Claude Desktop ignores an entry with a missing or invalid field, such as `sshPort` in quotes, and keeps the other entries.
* **What users can change**: in the app, users can add their own connections but can't edit or delete a managed one. A connection with the same `id` in the user's own Claude Code settings replaces the managed one.

### Connections in Claude Code managed settings

On devices where users applied the configuration locally, [add `sshConfigs` to Claude Code's managed settings](#add-a-key-to-claude-code-managed-settings). If you put the key in Claude Desktop's own profile, registry policy, or Linux file, the app [stops reading the configuration that users applied](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

* **Connections from both sources**: the environment picker shows Claude Code's connections and those in your Claude Desktop configuration. Where two have the same `id`, it shows the Claude Desktop one.
* **Invalid entries**: one invalid entry makes Claude Code drop the whole [`sshConfigs`](https://code.claude.com/docs/en/settings-reference#sshconfigs) key from that file or policy, and the app shows no message. The other keys, including `disableDesktopLocalSessions`, still apply.

## Turn off local Code sessions

To turn off Code sessions that run on the device:

1. Make sure that the [`sshHostAllowlist` that applies on the device](#interaction-with-claude-code-managed-settings-on-the-device) allows the hosts that users need. If SSH remote sessions are off too, users can start neither a local session nor an SSH one.
2. If you pre-configure connections, make the first `sshConfigs` entry an allowed host that all of these users can use. Claude Desktop selects it for a user who hasn't selected a connection or added one in the app. Claude Code's entries come before those in your Claude Desktop configuration.
3. Set [`disableDesktopLocalSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledesktoplocalsessions) to `true`. Choose the place by how devices get their configuration:
   * **Device management**: set the key alongside your other Claude Desktop settings.
   * **A bootstrap server or the Enterprise Admin Console**: set the key in the server's response or in the console. That configuration replaces the value from device management, even where it leaves the key out.
   * **Applied locally by users**: add [Claude Code's key of the same name](https://code.claude.com/docs/en/settings-reference#disabledesktoplocalsessions) to [Claude Code's managed settings](#add-a-key-to-claude-code-managed-settings).

If you set the key in both Claude Desktop's configuration and Claude Code's managed settings, `true` in either one turns local Code sessions off.

### Add a key to Claude Code managed settings

Put the key in a Claude Code [managed-settings file or OS policy](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy) on the device:

* **If the device already has Claude Code managed settings**: add the key to those and leave `parentSettingsBehavior` as it is (set or unset).
* **If the device has none yet**: also set `parentSettingsBehavior` to `"merge"` in the settings that you create. Otherwise, they [replace the policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) to Claude Code on the device.

If you create a managed-settings file on Windows, users lose Windows Subsystem for Linux (WSL) sessions until you [allow them](https://code.claude.com/docs/en/admin-setup#wsl-sessions-in-claude-code-desktop) with the [`disableWslSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disablewslsessions) registry value, which is an [app-behavior key](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

## Turn off scripts in HTML previews

In Claude Desktop 19.56994.0 or later, most HTML files open as a preview by default, so a page's scripts run as soon as the user opens the file. To keep HTML previews in SSH remote sessions from running the scripts in the previewed file, set [`disableRemotePreviewScripts`](https://code.claude.com/docs/en/desktop#turn-off-scripts-in-ssh-and-wsl-previews-for-your-organization) to `true` on the device. Follow [Add a key to Claude Code managed settings](#add-a-key-to-claude-code-managed-settings).

## Change the allowlist

Plan for users' sessions before you change [`sshHostAllowlist`](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions#allowlist-values):

* **Remove a host**: once a device applies an allowlist that no longer allows the host, Claude Desktop refuses new sessions on that host and new connections to it. Within minutes, it also ends the sessions and terminals that are running there and discards messages that aren't sent yet. Allowing the host again doesn't bring them back. An empty list (`[]`) ends them on every host.

  Claude Desktop ends nothing where it can't be sure of your list: for example, if you delete the whole key, if the list comes from a per-user Windows policy or from a configuration that the user applied locally, or if a Linux configuration file has a key that the release doesn't know. Removing only a jump host ends nothing either.

  If a device isn't connected to the host when it applies the list, Claude Code on the host goes on as it does [through any dropped connection](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#what-happens-when-claude-desktop-disconnects). To be sure that work has ended, stop its processes on the host. Before Claude Desktop 19.28495.1, Claude Desktop doesn't stop a session that is already running on the host.

* **Replace an entry**: if a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#availability) or the [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-updates) delivers the allowlist, add the new entry first. Remove the old entry after Claude Desktop has restarted on users' devices.

### Jump hosts and the allowlist

Claude Desktop 3.1623.0 or later checks jump hosts (bastions) against `sshHostAllowlist`, so add the jump hosts before [devices update](https://claude.com/docs/third-party/claude-desktop/telemetry.md#auto-updates). Claude Desktop checks those in the `ProxyJump` that the device's `~/.ssh/config` sets for the session's host, or in a `ProxyCommand` written as `ssh -W %h:%p <host>`. Connecting or reconnecting fails if one of those isn't listed (see [Your organization doesn't allow this SSH connection](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#your-organization-doesn%E2%80%99t-allow-this-ssh-connection)).

> [!WARNING]
>
> List only jump hosts that you'd also let users run sessions on. Users can start a session on any host that you list, and that session receives your [inference credential](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host), where Claude Desktop passes one.

To find and add the jump hosts, open a terminal on a user's device:

1. Run `ssh -G` with a host that users connect to, for example `ssh -G build01`. Look for a `proxyjump` line, or a `proxycommand` line written as `ssh -W %h:%p <host>`.
2. Run `ssh -G` with each jump host on that line, without any `:port`, and note the `hostname` that it prints.
3. If the output for the first jump host has either kind of line, repeat step 2 for the new line. Ignore such lines for later jump hosts.
4. Add each hostname, or a wildcard that covers it, to the [`sshHostAllowlist` that applies on the device](#interaction-with-claude-code-managed-settings-on-the-device).
5. Have users quit and reopen Claude Desktop.

> [accordion] Other proxy commands and the built-in SSH client
>
> * **Extra options**: a `proxycommand` line still counts with any of `-l`, `-p`, `-J`, `-q`, `-v`, `-N`, `-T`, `-x`, or `-a`. The hosts after `-J` are jump hosts too.
> * **Other programs**: if a `proxycommand` line runs a program other than `ssh`, add nothing for it.
> * **The built-in client**: skip `proxyjump` lines only on devices where the built-in client makes every connection, for example with `sshTransport` set to `builtin`. That client [refuses every `ProxyJump`](https://claude.com/docs/third-party/claude-desktop/ssh-clients#ssh-configuration-on-the-device), even a listed one.

### Interaction with Claude Code managed settings on the device

Claude Code has its own `sshHostAllowlist` setting. On devices where users applied the configuration locally, deploy the allowlist in a [Claude Code managed-settings file](https://code.claude.com/docs/en/settings#settings-files) or OS policy.

Claude Desktop looks for `sshHostAllowlist` in this order, and SSH remote sessions are off if it finds none:

1. A Claude Desktop configuration that an administrator delivers through one of these:
   * Machine-scoped device management (`HKLM` policy on Windows, a configuration profile on macOS, `/etc/claude-desktop` on Linux)
   * The [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)
   * A [bootstrap server that the app trusts](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent) (a `bootstrapUrl` set through device management or covered by `trustBootstrapDelivery`)
2. Claude Code's managed settings on the device.
3. A Claude Desktop configuration that the user applied locally in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#apply-locally-or-export-for-a-fleet). User-scope registry policy (`HKCU`) counts as applied locally.

Until a Claude Desktop managed profile governs the device's configuration, the user chooses which configuration the app uses. A list from another organization's admin console, or from a bootstrap server that your organization doesn't run, can then take priority over the list in Claude Code's managed settings.

To control which configuration the app uses, first read [Keep a device on its managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in.md#keep-a-device-on-its-managed-profile). Then deploy a machine-scoped Claude Desktop profile:

1. In the profile, set [`forceLoginOrgUUID`](https://claude.com/docs/cowork/hipaa-setup#what-each-claude-desktop-key-does) to your Claude organization's ID, so that users can't move the device to another organization's admin console configuration by signing in.
2. Put your inference provider keys or bootstrap keys in the same profile, or configure your inference provider in the admin console.

With this profile, the app stops reading the configuration that users applied, including its inference provider and its other settings.

### Devices that move to an admin console organization

A device with a managed profile or registry policy [moves to the Enterprise Admin Console's configuration](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-with-a-managed-profile) when its user signs in to an organization that uses the console and chooses that organization.

After the move, these keys from the profile or its bootstrap server don't apply, even where the console leaves them unset:

| Key | What applies after the move | At a launch, until the app downloads the console's configuration |
| - | - | - |
| `sshHostAllowlist` | The console's list or, if that is unset (**Not set**), the list in Claude Code's managed settings on the device | The list in Claude Code's managed settings on the device applies |
| `sshConfigs` | The console's connections, together with those in Claude Code's managed settings on the device | The console's connections are missing |
| `disableDesktopLocalSessions` | The console's value, together with the value in Claude Code's managed settings on the device | Local Code sessions stay off if the last download turned them off |
| `sshTransport`, `sshClientPath` | The console's values, or the [default](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client) for a key that it leaves unset | No client is pinned. Windows devices use the built-in client, and macOS and Linux devices use their OpenSSH client, whatever the console sets |

`sshHostSandboxUnavailable` from the profile or its bootstrap server also stops applying, even where the console leaves it unset.

To prevent the move, or to allow it only to your organization, follow [Keep a device on its managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in.md#keep-a-device-on-its-managed-profile). If you allow the move, set the SSH settings that you rely on in the console too.

> [accordion] Devices that used the admin console before their profile arrived
>
> If its user hasn't signed out of the app since, such a device moves back to the console at its first launch on Claude Desktop 2.37337.0 or later. It moves with no new sign-in and without asking the user, even if the stored sign-in has expired.
>
> To prevent that, add `disableDeploymentModeChooser` to the profile before devices update. `forceLoginOrgUUID` prevents it only for organizations that the key leaves out.

> [accordion] Windows devices that get sshClientPath from the console
>
> On a Windows device, a client that the console's `sshClientPath` names makes the connection only if it is Microsoft's OpenSSH. With `sshTransport` set to `system-openssh`, SSH connections fail under any other client.

## File downloads from the remote host

Users can download files from a remote session's folders to their device. Set [`remoteFileDownloads`](https://claude.com/docs/third-party/claude-desktop/configuration#remotefiledownloads) to choose which files they can download from an SSH host and from a Code session in WSL. The key requires Claude Desktop 5.1231.0 or later. Earlier versions don't read the value and offer at most what `limited` allows.

| Value | Files that users can download |
| - | - |
| `limited` | `.pdf`, `.docx`, `.xlsx`, and `.pptx` files up to 25 MiB, images up to 10 MiB, and text files up to 1 MiB |
| `all` | Files of any size, of any type that Claude Desktop doesn't refuse |
| `none` | No files |
| Unset or empty | The same as `limited` or `all`, [depending on the device](#downloads-when-remotefiledownloads-is-unset) |

Under `limited` and `all`, Claude Desktop refuses a fixed list of file types that an operating system can run or act on when opened, such as `.exe` and `.jar`. Claude Desktop decides by the file's extension. Scripts such as `.py` and `.sh` aren't on the list. Users can download scripts such as `.js`, `.ps1`, and `.bat` only under `all`, and only in Claude Desktop 19.28495.1 or later.

> [!WARNING]
>
> Where Claude Desktop is the only program on a device that can reach the host, `all` gives users a way to take files off the host in bulk. On such devices, set the key to `limited` [where users can't change it](#deploy-remotefiledownloads-through-device-management).
>
> Claude Desktop's logs and telemetry keep no list of the files that were downloaded. `ssh.log` in the device's [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) names the hosts that Claude Desktop connects to and, under `all`, records each copy's size and duration.

`none` isn't a security boundary. In Claude Desktop, users can still open the files that they can't download, and Claude can still read them. To limit which files a user can reach, review the [SSH user's rights on the host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#account-that-a-remote-session-runs-under).

### Downloads when remoteFileDownloads is unset

With the key unset, Claude Desktop applies `limited` on a device where it finds one of these signs of an administrator, or can't check for them:

* A Claude Desktop profile or policy in a [managed location](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device), even a per-user one, whichever keys it holds.
* Configuration from a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).
* A file, profile, or policy in one of [Claude Code's policy locations](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy) on the device. [Server-managed settings](https://code.claude.com/docs/en/server-managed-settings) don't count, and neither do managed settings on the SSH host or in the WSL distribution.
* A `SOFTWARE\Policies\Claude` or `SOFTWARE\Policies\ClaudeCode` registry key in `HKLM` or `HKCU`, or the directory for Claude Code's `managed-settings.json`, even if the key or directory is empty.

> [!WARNING]
>
> On a device with none of these signs, an unset key means `all` (`limited` before Claude Desktop 6.6395.0), even if your organization manages the device. Examples are a device where users applied the configuration locally, and one to which a script copied the local configuration file. Enrolling a device in MDM isn't a sign by itself.
>
> To limit downloads on such a device, [set the key](#set-remotefiledownloads) to `limited`.

With the key unset, an open app goes from `all` to `limited` at the next download after a profile, a policy, or Claude Code's managed settings appear on the device. After you remove every sign of an administrator from the device, the app keeps `limited` until its next launch.

### Set remoteFileDownloads

You can set the key in these places:

* **Device management**: users can't edit a machine-scoped profile or policy. Read [Deploy remoteFileDownloads through device management](#deploy-remotefiledownloads-through-device-management) first.
* **Enterprise Admin Console**: the console's value applies unless the device has a profile or policy of only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) that holds this key. On a Windows device with no [machine policy](#deploy-remotefiledownloads-through-device-management) (`HKLM`), a per-user policy (`HKCU`) counts as such a policy. Whoever can write to `HKCU` can then set `all` over the console's `none`.
* **Bootstrap response**: put the key inside the `codeSurface` object.
* **[In-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md)**: in Claude Desktop 5.11492.0 or later, the key appears under **Code surface** while Code is enabled. The user can change the value there.

A new value from device management, the console, or a bootstrap server applies without a relaunch.

Claude Desktop ignores letter case and treats a mistyped value as `none`. On Windows, a mistyped value in a machine policy also makes Claude Desktop refuse WSL sessions, even where machine policy sets [`disableWslSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disablewslsessions) to `false`.

### Deploy remoteFileDownloads through device management

A profile or policy, even one that holds only `remoteFileDownloads`, also [changes how WSL sessions and shell commands in Code sessions work](https://claude.com/docs/third-party/claude-desktop/mdm.md#what-a-profile-or-policy-changes-on-a-device) on the device.

1. Update all devices to Claude Desktop 5.1231.0 or later. On earlier versions for Windows and Linux, a profile or policy with this key [can turn off other settings](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize), including your inference provider or bootstrap keys.
2. If you deploy the key as Windows machine policy (`HKLM`), move everything in the per-user policy (`HKCU`) into the machine policy. While machine policy holds this key, Claude Desktop applies nothing from a per-user policy.
3. Set the key. If a profile or policy holds your inference provider or bootstrap keys, use that same one.

The profile's other keys decide which value applies:

* **Only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence)**: the profile's value takes precedence over the value from the Enterprise Admin Console, a bootstrap server, or the in-app configuration window. The user's or the console's configuration stays in place.
* **Any other key, such as an inference provider or bootstrap key**: set the same value in the bootstrap response or the console too. A bootstrap server or console that leaves `remoteFileDownloads` out overrides the profile's value, and the key then counts as unset.
