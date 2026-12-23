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

# Manage Claude Desktop updates

> Control when Claude Desktop on 3P installs updates, switch to a slower release channel, or disable auto-update and distribute each version yourself.

By default, on macOS and Windows, Claude Desktop downloads updates from Anthropic's update server automatically. On Linux, new versions of the standard package arrive [through apt](https://claude.com/docs/third-party/claude-desktop/telemetry.md#auto-updates), whatever the value of `disableAutoUpdates`.

In third-party (3P) deployments you can:

* **[Leave auto-update enabled](#when-automatic-updates-install)** (recommended) so fixes reach users without IT intervention
* **[Switch to a slower release channel](#switch-to-a-slower-release-channel)** so devices get releases later
* **[Disable auto-update](#disable-auto-update)** and distribute new versions through your MDM on your own schedule

See [Auto-update hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#auto-update-hosts) for the network paths the updater uses.

## When automatic updates install

Once Claude Desktop has downloaded an update, it restarts itself to install the update after 10 minutes with no Claude window in use and no task running. It also waits while an export or import that someone started is still running. On macOS it reopens by itself; on Windows, it may stay closed until someone opens it.

If the update still isn't installed 72 hours after the download, the app restarts itself, waiting for 10 minutes of user inactivity before doing so. A notification appears one minute before that restart. This enforcement is always on. The hours count only while the app is open and the computer is awake.

To install updates sooner, set either of these keys:

* [`autoUpdaterEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#autoupdaterenforcementhours): shortens the 72-hour enforcement window (1 to 72 hours; values above 72 are rejected). The key doesn't delay an update, which usually installs sooner. Setting the key also has these effects:
  * The restart happens as soon as the window ends, without waiting for a pause in user activity.
  * An automatic update skips the wait of up to 12 hours that it otherwise makes on a Low Data or metered network.
* [`autoUpdaterIdleRestartHours`](https://claude.com/docs/third-party/claude-desktop/configuration#autoupdateridlerestarthours): lets an update install sooner on an idle device where a Claude window stays in front. Set it to a number of hours below the enforcement window.

With or without `autoUpdaterEnforcementHours`, the enforced restart waits while Claude is working on a task or the update server gives no answer.

## Switch to a slower release channel

To switch, set [`releaseChannel`](https://claude.com/docs/third-party/claude-desktop/configuration#releasechannel) to `staggered`. `releaseChannel` has no effect on Linux or on installs from the Microsoft Store.

* **`stable`** (default): devices take each release as it rolls out.
* **`staggered`**: devices typically trail `stable` by 7-14 days. Usually once a week, Anthropic marks a tested release from `stable` as the new `staggered` release. Urgent fixes may be released sooner. Features and fixes, including security fixes, reach `staggered` devices later.

> [!WARNING]
>
> `stable` is the default. Moving a device from `staggered` to `stable` updates it to a newer release, and setting `staggered` again doesn't move it back to the older one. Removing `releaseChannel`, or setting it only where the device doesn't read it, does the same. A device on `staggered` that's ahead of the `staggered` release gets no updates until `staggered` passes its version.

### See which release is next

You can usually tell a week ahead which release devices on `staggered` get next, so you have time to tell your users. Anthropic aims to move `staggered` every Thursday, to the newest `stable` release that has been out for at least a week. That's usually the release that the [changelog](https://claude.com/docs/cowork/changelog.md) dates to the Thursday before.

If Anthropic has fixed something in that release since, `staggered` gets the fixed version, and only the last part of the version number differs. For example, v19.9903.0 and its fix v19.9903.1 came out on a Thursday, and Anthropic moved `staggered` to v19.9903.1 on the next Thursday.

Use this weekly pattern as a guide. Anthropic may choose another day or another release, for example because of a critical security fix. To hear about each release when it comes out, subscribe to the changelog's [RSS feed](https://claude.com/docs/cowork/changelog/rss.xml).

### Where to set the release channel

App versions from before `releaseChannel` existed may reject a Windows or Linux machine policy that names it, and then turn off local settings.

Set `releaseChannel` in:

* **An MDM profile that sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence)**: put the key in that profile, even if the device also has a bootstrap server or the admin console
* **A [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)**: return the key from the server, because [its response replaces the value in the profile that sets `bootstrapUrl`](https://claude.com/docs/third-party/claude-desktop/configuration-format#which-configuration-source-applies-on-a-device)
* **The [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: open **Organization settings**, go to the **Telemetry & updates** page, and set the **Release channel**
* **Any other configuration, with no bootstrap server and no admin console**, such as an MDM profile that sets the inference provider: put the key with the rest of that configuration

## Disable auto-update

To stop automatic updates, set [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) to `true` where you would set [`releaseChannel`](#where-to-set-the-release-channel). In the admin console, turn on the **Block auto-updates** switch on the **Telemetry & updates** page. On Linux, `disableAutoUpdates` doesn't stop updates of the standard package, so [turn off Anthropic's apt repository](https://claude.com/docs/third-party/claude-desktop/telemetry.md#auto-updates).

Your IT team then distributes each new version. Disabling auto-update is required for [air-gapped environments](https://claude.com/docs/third-party/claude-desktop/offline-installation.md).

## Restart open apps after you install a new version

When you install new versions with your own tools, an install can land while Claude Desktop is open. If you set [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates), the open app finds the newer version on the device and shows **Relaunch to update** in the sidebar. Clicking **Relaunch to update** moves the person to the newer version.

* **macOS**: install while Claude Desktop isn't running. Otherwise have people quit and reopen Claude Desktop, or click **Relaunch to update** where it shows, soon after the install. Until they do, new windows and some features may fail even while the open window still works.
* **Windows**: with `disableAutoUpdates` set, the app shows **Relaunch to update** for installs from the `.msix` package. Clicking it closes Claude Desktop, and Windows may then open the newer version. If Claude Desktop stays closed, open it again to get the newer version. Quitting and reopening Claude Desktop without the click can start the earlier version again, while signing out of Windows and back in moves the person to the newer version.
* **Linux**: the open app shows **Relaunch to update** after `apt` installs the newer version.

### Restart open apps automatically

With `disableAutoUpdates` set, you can also have Claude Desktop restart itself when nobody clicks **Relaunch to update**. Two keys control the restart:

* [`installedUpdateEnforcementEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#installedupdateenforcementenabled): set it to `true` to turn on the restart, which is off by default
* [`installedUpdateEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#installedupdateenforcementhours): how long the app waits after it finds the newer version. With a number from 1 to 72, the app restarts when those hours end, even while someone is using the computer. With the key unset, the app waits 72 hours and then until the computer has been idle for 10 minutes.

The hours count only while the app is open and the computer is awake, and they start again from zero each time the app starts. The restart also waits while Claude is working on a task, except a task on an SSH host that the app expects to pick up again afterward.

On Windows, the restart covers installs from the `.msix` package. Claude Desktop closes and switches to the newest version on the device, and Windows may then open it. If the configuration that turns on the restart also reaches Windows devices, plan for the following:

* **Claude Desktop can stay closed**: if Windows doesn't open Claude Desktop, scheduled tasks and other background work stop until someone opens it.
* **Windows can refuse the switch**: Claude Desktop comes back on the version it had and shows **Relaunch to update** again. Claude Desktop doesn't try the switch again by itself until it next starts, such as after someone quits and reopens it, or until you install a newer version.
* **Other people use the same computer**: the switch can end the tasks of anyone else signed in to it, and the newest version on the device can be one that was installed for someone else.

Set the restart keys in the same place as `disableAutoUpdates`, such as the same MDM profile or configuration file. If an MDM profile that sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) sets `installedUpdateEnforcementHours`, the device ignores `installedUpdateEnforcementEnabled` from every other source, such as a configuration file or a bootstrap server, so set `installedUpdateEnforcementEnabled` in that profile too.

> [!NOTE]
>
> Add the restart keys after your devices have a version that supports them. An earlier version can show people a configuration warning at every launch, or reject the managed configuration that holds the keys and ignore the device's own configuration too.

## Update Claude Desktop on Macs with standard user accounts

On a Mac where you installed the `.pkg` of Claude Desktop 7.37095.0 or later, a user with a standard account gets automatic updates with no administrator prompt.

macOS asks a standard user for an administrator's name and password before an update installs in these cases:

* **Macs where the app came from an earlier `.pkg`, or is in `/Applications` from the `.dmg`**: [deploy the `.pkg` of Claude Desktop 7.37095.0 or later](#deploy-the-pkg-over-an-earlier-install).
* **Macs that several people use**: after an update installs for one standard user, macOS asks the Mac's other standard users before the next update installs. After an update installs for an administrator, or after an administrator enters their name and password at that prompt, macOS asks every standard user. To avoid the prompt on such a Mac, [stop automatic updates](#disable-auto-update) and deploy each version yourself.
* **Macs with a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or the [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: until the app has downloaded the server's or console's configuration once for a user, macOS can ask that user. For example, macOS can ask before the user's first sign-in.

### Deploy the PKG over an earlier install

The `.pkg` must be at least as new as the app on the Mac, because macOS leaves a newer app unchanged and still reports that the install succeeded. The [`.pkg` download link](https://claude.ai/api/desktop/darwin/universal/pkg/latest/redirect) serves the newest version whose rollout has completed.

1. Send a `GET` request to the download link without following the redirect, and read the version number in the `Location` header.
2. Wait until that version is 7.37095.0 or later and at least as new as the app on the Mac.
3. Deploy the `.pkg` with your MDM, without repackaging it, while Claude Desktop isn't running.
