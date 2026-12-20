# Install and use Claude Duet for Mac

**[Claude Duet](https://claude.com/product/claude-duet)** for Mac gives Claude Duet its own window with the same account, chats, and tasks as on your phone and the web. This article explains how to install, sign in to, and update the app, and what it can use on your Mac.

[Download Claude Duet for Mac](https://downloads.claude.ai/claude-duet/mac/latest/Claude-Duet.dmg)

Claude Duet for Mac is available on Pro, Max, Ultra, and Team plans, and on Enterprise plans in the private beta.

## What you need

- A Mac with Apple silicon and macOS 26.5 or later

- A supported plan. On Team and Enterprise plans, Claude Duet must be on for your organization.

- A country where Claude Duet is available. Learn more about **[getting started with Claude Duet](https://support.claude.com/en/articles/17631495-get-started-with-claude-duet)**.

On other Macs, use Claude Duet at **[claude.ai/duet](https://claude.ai/duet)**.

## Install the app

To install Claude Duet for Mac:

1. Download **[Claude Duet for Mac](https://downloads.claude.ai/claude-duet/mac/latest/Claude-Duet.dmg)**.

2. Open the file you downloaded.

3. Drag Claude Duet to **Applications**.

4. Open Claude Duet from **Applications** and sign in.

If the app asks you to move it to **Applications**, it's running from the download and can't update itself there. To move it:

1. Click "Quit and show in Finder."

2. Drag the app to **Applications**. If your Mac asks for an administrator's password, drag it to your home folder instead.

3. Open the app again.

## Sign in

Sign in with Google, your email address, or your organization's single sign-on. macOS may ask to share your age range first. You must be 18 or older.

To sign in by email, click "Sign in" in the email we send. The page that opens shows a six-digit code. Type it into Claude Duet.

If you have trouble signing in:

- If Google blocks sign-in with your work account, sign in with your email instead.

- Sign in with Apple isn't available in the Mac app. If you made your account with Apple, use the email address shown in your Claude account settings.

- If your Mac uses Reduced Security on macOS 27 and you can't sign in, use **[claude.ai/duet](https://claude.ai/duet)**.

- If your organization requires a specific browser for single sign-on, sign-in may not finish in the app. Use **[claude.ai/duet](https://claude.ai/duet)** for now.

You buy plans and usage credits on the web, not in the app. The app opens claude.ai for you.

## Get updates

The app downloads updates by itself and usually installs them when you quit. To check now, choose **Claude Duet > Check for Updates**.

If your Mac account isn't an administrator and the app is in **Applications**:

1. Click "Install Update" when asked.

2. Enter an administrator's password.

3. Click "Install and Relaunch" if asked.

If you see **Can't update on this Mac**, follow the message in the alert. If your organization manages updates, ask your admin.

## Choose what the app can use

macOS asks you before the app sends notifications or uses your microphone, camera, photos, location, calendars, or reminders. Change these in **System Settings > Privacy & Security** and **System Settings > Notifications**.

To share a file, attach it, drop it in, or open it with the app.

To attach a picture of another app's window, click "+" and choose "Take Window Screenshot." The picture uploads when you pick the window, and Claude sees it when you send it.

**Show your status in the menu bar**, in **Settings > General**, is off by default. To use it, first turn on **Show Claude Duet in the menu bar**. When it's on, a short status like "In a call" appears only in your menu bar. To do this, the app checks:

- When you last typed, clicked, or scrolled

- The app in front

- Other apps' microphone use and calls

- Screen mirroring, screen lock, sleep, the screen saver, and user switching

- Connected displays, power, and time zone

## Use calls, Calendar, Reminders, apps, and folders

### Calls

Choose "Talk with Claude" or press Control-Command-T to start a voice call.

The call keeps listening while you use other apps, for up to an hour, and after you minimize or close the window or hide the app. The call ends sooner if nobody speaks. Claude may act on requests it hears without waiting for you to click "Send." On Enterprise plans and in some organizations, requests it hears while you're in other apps wait for "Send." Locking your Mac or putting it to sleep ends the call.

**Note:** What's said on a call, including by people nearby, can be saved in the chat, so let them know before you start.

### Calendar and Reminders

Calendar and Reminders are available on Pro, Max, and Ultra plans in the United States. Claude can read, add, change, and delete events and reminders on your Mac after you allow it.

Choose whether it asks first in **Settings > This Mac**. With **Always**, Claude still asks before deleting, changing more than five items at once, changing an event with invitees, or changing a whole repeating series. It can also ask when the chat isn't on screen, such as for a message from your phone.

### Apps and folders

Claude can see, click, and type in apps you allow. You approve each app, not each step, and Claude can see your whole screen when it has full control. This is in beta and off by default. On Team and Enterprise plans, an Owner must turn on computer use for your organization first. Then, to use it on your Mac, turn it on in **Settings > This Mac** and allow **Accessibility** and **Screen Recording** in **System Settings**.

Claude takes screenshots as it works, even if your Mac is locked, and saves them with your conversation. It can do anything the apps you allow can do, including changing or deleting files anywhere on your computer. What Claude sees on screen can contain instructions meant to mislead it. This is called prompt injection. Claude can make mistakes, no safeguards are perfect, and some actions can't be undone.

Claude can also search and read files in folders you add in **Settings > This Mac**, even while your Mac is locked. It's designed to ask first unless "Always allow" is on. Adding a folder doesn't let Claude change the files in it. You can add your home folder, except its Library and hidden files. You can't add system or source code folders. Files Claude uses are processed on Anthropic's servers, and what it finds stays with your conversation even if you remove the folder. On Team and Enterprise plans, your organization's computer use setting covers folders too.

To use apps and folders from your phone, turn on "Use this Mac from your other devices" in **Settings > This Mac** and allow computer use there. You can use one Mac at a time. It must be awake with Claude Duet open, and unlocked to use apps. To keep your Mac available, confirm it's you on the Mac every 18 hours. On Team and Enterprise plans, your organization must also have **Remote Control** (a Claude Code setting that's off by default) and **Computer access** turned on.

The first time you use your Mac from your phone, Claude asks to limit the chat to your trusted devices. This can't be undone. Sign in again if prompted. To keep using that chat, verify each device every 18 hours with your face, fingerprint, or passkey, or by signing in again. Some features, such as routines, work differently in that chat.

## What's not in the Mac app yet

You can't look up people in your Mac's contacts yet.

## Remove the app

To remove Claude Duet from your Mac:

1. Log out of each account.

2. Quit the app.

3. Move the app from **Applications** to the Trash.

Your chats stay in your Claude account.

## Manage the app for your organization

The Mac app follows your organization's Claude Duet setting. The **[Mobile app restriction](https://support.claude.com/en/articles/18704443-restrict-access-to-claude-mobile-apps)** setting doesn't apply to it.

Apps and folders follow your organization's **Computer use** setting for Claude Desktop, which is off by default. An Owner or Primary Owner can turn it on in **Organization settings > Capabilities > Claude Desktop > Computer use**. Members with a custom role also need the **Computer use** permission. If it's already on for Claude Desktop, it's on for Claude Duet too. Each member still chooses whether to use it.

Your **App access list** also applies to Claude Duet, except when a member shares their screen on a call. Computer use and folders aren't available to organizations with the HIPAA-ready configuration, zero data retention (ZDR) for Claude Code, customer-managed encryption keys (CMEK), a custom data retention period, or FERPA or K-12 settings. If you limit Claude Desktop's folders in Organization settings, folders aren't available in Claude Duet. If your organization blocks unattended use, computer use and folders aren't available.

On Enterprise plans, Claude Duet chats are available in the Compliance API, in beta. For computer use and folders, the API shows which tools Claude used, but not the screenshots or file text those tools returned. If Claude repeats any of it in a written reply, the API includes that reply. Some other content, such as Claude's side of voice calls, isn't included. Learn more about **[Claude Duet sessions in the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#claude-duet-sessions)**.

Don't rely on Cowork monitoring for a record of Claude Duet chats. Turning off Cowork or auto mode for your organization doesn't affect Claude Duet. Using hooks to restrict computer use or folders isn't supported. Rules for other tools, such as Read, don't apply to either feature.

Computer use and folders follow the computer use, folder, and organization limits in Claude Desktop's configuration profile, but not its tool policies. To apply other settings, deploy a second profile for the preference domain com.anthropic.aibo.macOS, with the same key names.

Learn more about **[enterprise configuration for Claude Desktop](https://support.claude.com/en/articles/12622667-enterprise-configuration-for-claude-desktop)**.

You can use the following keys:

- `forceLoginOrgUUID`: Only users in the listed organizations can sign in.

- `disableMultiAccount`: true allows one account at a time and removes the others from the Mac.

- `disableAutoUpdates`: true turns automatic updates off. It also turns off **Check for Updates**, so deploy new versions yourself.

- `computerUseEnabled`: false turns computer use off. It doesn't turn off folders.

To block all Claude accounts, set `inferenceProvider` or `bootstrapUrl`, together with `deploymentMode` set to `3p` or `disableDeploymentModeChooser` set to `true`.

`bootstrapUrl` doesn't count when `bootstrapEnabled` is `false`, and `deploymentMode` set to `1p` lifts the block.

Values count only when the profile enforces them. Sign-in limits apply the next time the app opens. Claude Duet doesn't read Claude Desktop's other keys, such as its proxy settings.