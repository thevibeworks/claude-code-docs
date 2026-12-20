# Make your own home screen widgets with Claude for Android

You can ask Claude to make a widget in a chat, then add it to the home screen of your Android phone or tablet. This article explains how to make, change, and delete a widget, what it can access, and where its data is saved.

Widgets are in beta on the Pro, Max, and Ultra plans.

These widgets are separate from the Claude widget that starts a new chat. Learn more about **[using the Claude widget on Android](https://support.claude.com/en/articles/10534883-use-the-claude-widget-on-android)**.

## Before you begin

- You need the latest version of the Claude app on Android 12 or later, and Android System WebView 140 or later.

- Claude makes the best widgets with the newest Opus or Sonnet model.

## Make a widget

Ask Claude for a widget in a chat. For example, "Make me a home screen widget that tracks my water." You can also start from a template in **Settings > Widgets** in the Claude app.

You can't make a widget in an incognito chat.

## Add a widget to your home screen

### Add it from the chat

1. On the widget's card in the chat, tap "Allow" if it asks.

2. Pick a size.

3. Tap "Add to home screen."

4. Confirm when your home screen asks.

### Add it from your home screen

1. Touch and hold your home screen, then tap "Widgets."

2. Find **Claude**, then add **Widget** in the size you want.

3. Choose your widget from the list.

Widgets work in your default home app, and aren't made for the lock screen.

### Change the size

Touch and hold the widget, then drag its edges. Widget text grows with your font size where it has room. If the text is too small, ask Claude for larger text, or use a larger size.

### Open the widget's page

To open the widget's page, tap the widget outside its buttons, or tap it in Artifacts.

## Change or fix a widget

To change or fix a widget, ask Claude in the chat where you made it, or use the **Tell Claude what to change** box on the widget's page. If a widget can't load or a new version can't be installed, you may see "Fix with Claude."

Changes to widgets usually install by themselves. If the widget shows "Update," the old version runs until you update it. You'll see the option to update your widget when:

- It has a scheduled task

- You asked for the change on another device, and the widget uses a connected app or Claude, or sends your text to a website

If a new version needs more access, it asks before updating.

## Sharing

You can't share a widget. Another person can ask Claude for their own.

## What a widget can access

### Allow access

A widget that uses a connected app (a connector), Claude, or an outside website waits until you tap "Allow" in the Claude app. After that, it can use them even while the app is closed. Each widget can use one connected app, and a scheduled task can combine content from more.

A widget that gets an app's content from a scheduled task doesn't ask. A scheduled task can use most apps you've connected to Claude, including ones you connect later.

To stop new content, delete the task. Deleting a widget removes its content from the widget, but copies may still be in other places, for example, the chat where you made the widget.

For some sites that ask for a credit, the widget's page names the source of the data. You're responsible for following the terms of the services your widget uses, including any limits on automated access.

- **Changes:** A widget normally changes things in a connected app only after you tap it. To delete or take a similar action, it usually shows "Tap again," and a second tap runs it. In some cases, the app shows the details and asks first, for example before it sends an email or a message, or when the widget also uses Claude.

- **Safety checks:** Claude can check what a widget sends out, including between your taps. These checks count toward your usage limits.

- **Links:** The app usually shows the address and asks before it opens a link. A link to a site you allowed can open right away.

- **Your home screen app:** This app shows the widget, so it can read what the widget shows and press its buttons.

## Take back access

To take back access to Claude or a connected app:

1. Open the widget's page.

2. Tap the menu at the top, then tap "Permissions."

3. Turn off the switch.

The widget pauses until you tap "Allow" again. If it uses a connected app or a scheduled task's data, the Claude app asks first, because the widget's saved data is deleted.

You can also delete the widget, or disconnect its app in **Settings**. A widget that uses the app then loses its saved data. So does a widget whose scheduled task was set up to read that app, but the task keeps running. Data that a task took from your other connected apps can stay until you delete the widget. To take back a website's access, delete the widget.

## Type or share text

Some widgets take text, up to 500 characters at a time. You can type it in a sheet that the Claude app shows, or choose "Send to widget" in another app's share or text menu. What you type or share can go to Claude, a connected app, or a site you allowed, and the sheet says where. Be mindful of the content you enter, and avoid sharing sensitive information like passwords or verification codes.

## Apps and sites a widget can't use

A widget can't use:

- Most apps for finance, health, or fitness. This kind of information can still reach a widget through a connector you add yourself, a website, an email, or text that you type or share

- Some other connectors that the directory lists under finance or health

- Claude Docs (Google Sheets works), Claude Data, and the connector that starts Claude Code sessions

- Sites that need a key

- Your location. Tell Claude the city instead

A timer or reminder on a widget doesn't ring or send a notification.

## How often a widget updates

A widget usually loads new data every 15 to 60 minutes, even while the screen is off. It loads less often when the phone isn't being used. With Battery Saver on, it updates only when you tap a button on it or open Claude.

Open the Claude app while you're online at least once a week. Otherwise, the widget can stop getting new content from connected apps, Claude, or a scheduled task, and say "Update in Claude." A scheduled task may keep running until you delete it.

## Usage and limits

Making or changing a widget counts toward your plan's usage limits. So does each answer a widget gets from Claude. Each widget can ask Claude 30 times a day on each device. After that, it says "Daily limit reached."

Past your plan's limit, new widgets, changes, answers, task runs, and safety checks use your usage credits if they're on, even while the app is closed. If you turned on auto-reload, it can buy more credits. To stop this, open the widget's page in the Claude app and delete the widget, or turn off usage credits. Deleting the widget usually stops its scheduled task too. If it doesn't, delete the task under **Scheduled**. Learn more about **[managing usage credits](https://support.claude.com/en/articles/12429409-manage-usage-credits-for-paid-claude-plans)**.

Without credits, a widget that asks Claude says "Usage limit reached," and that can stay for 30 minutes or more after you add credits.

## Widgets with a scheduled task

For content such as a morning digest, Claude sets up a scheduled task in the chat, and each run counts toward your usage limits. Claude is told not to send email or messages from a widget's task. It can save a Gmail draft, or show the text on the widget.

The task may keep running if you remove the widget from the home screen, sign out, or uninstall the app. To stop it, delete the task under **Scheduled**. Deleting the widget in the app usually does that too. Learn more about **[scheduled tasks](https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-claude-cowork)**.

## Your widget's data

Counts, lists, and other things you enter are saved on the device where you entered them. They don't sync to another device, and they aren't in your backups. A widget can send them to a site you allowed, a connected app, or Claude.

You lose them when you:

- Sign out of Claude, or your session ends (for example, it expires or you use **Log out of all devices**)

- Uninstall Claude, or clear its storage

- Move to a new phone

- Switch to another account or organization, if the widget uses a connected app or a scheduled task

- Delete the widget or its artifact

- Disconnect or turn off an app the widget uses

- Take back the widget's access under **Permissions**, if it uses a connected app or a scheduled task's data

- Ask Claude to change which services or actions the widget uses

If you get signed out and sign back in to the same account within 30 days, your widgets usually come back by themselves, without what you entered. Otherwise, open each widget in Artifacts, tap "Allow" if it asks, and choose it again on your home screen.

### Sensitive information

Claude is told not to show passwords or bank, card, or government ID numbers in a widget. Text from a connected app can still show one.

## If a widget shows a notice

- **"Couldn't update":** Tap it. If it stays, open the widget's page and tap "Fix with Claude" or "Ask Claude" if one shows.

- **"Couldn't load widget":** Tap it, or ask Claude to fix it.

- **"Update the Claude app" or "Update Android System WebView":** Update it in Google Play.

- **"This widget isn't available for this account":** Your plan doesn't include widgets. If the widget has a scheduled task, delete the task under **Scheduled**.

## Report a widget

Open the widget's page, tap the menu at the top, then tap "Report content."

## Remove or delete a widget

To remove a widget, drag it to **Remove** on your home screen. This doesn't delete the widget and may not stop its scheduled task.

To delete a widget, open its page, tap the menu at the top, then tap "Delete widget." This also deletes its artifact, its copies on your other devices, and usually its scheduled task with the past runs and their chats. It can't be undone. If you delete the artifact somewhere else, delete its task under **Scheduled** too.

Requests the widget already sent to Claude, including safety checks, are kept according to our data retention practices, even after you delete it. Learn more in **[How long do you store my data?](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)**