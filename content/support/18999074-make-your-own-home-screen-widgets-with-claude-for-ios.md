# Make your own Home Screen widgets with Claude for iOS

You can ask Claude to make a widget in a chat, then add it to the Home Screen on your iPhone or iPad. This article explains how to make, change, and delete a widget, what it can access, and where its data is saved.

Widgets are in beta on the Pro, Max, and Ultra plans.

These widgets are separate from the Claude widget that starts a new chat, dictation, or a photo. Learn more about **[using the Claude widget on iOS](https://support.claude.com/en/articles/10263469-use-claude-app-intents-shortcuts-and-widgets-on-ios)**.

## Before you begin

- You need the latest version of the Claude app on an iPhone or iPad with iOS 26.4 or iPadOS 26.4 or later. On older versions, Widgets isn't in the Add Widget list.

- The extra large size needs an iPad, or an iPhone with iOS 27. For an older widget, ask Claude to add the iPad size.

- Claude makes the best widgets with the newest Opus or Sonnet model.

## Make a widget

Ask Claude for a widget in a chat. For example, "Make me a water tracker widget." You can also start from a template in **Settings > Widgets** in the Claude app.

You can't make a widget in an incognito chat.

## Add a widget to your Home Screen

On iPhone or iPad:

1. Open the Claude app once so your device gets the widget.

2. Touch and hold the Home Screen, then tap "Edit."

3. Tap "Add Widget."

4. Choose Claude, then swipe to **Widgets** in the size you want.

5. Tap "Add Widget." A sheet opens.

6. Tap "Choose," then tap your widget.

7. Tap outside the sheet to close it.

A small widget can also show in StandBy, CarPlay, and on an iPad Lock Screen.

### Show another widget

Touch and hold the widget, tap "Edit Widget," and choose another.

### Change the size

Touch and hold the widget, then tap a size.

If your device's text size is above the default, widget text gets larger where it has room. At accessibility text sizes, a large widget shows less content in larger text.

### If you can't find or use Widgets

- **Claude isn't in the Add Widget list:** iOS hides the widgets of apps that require Face ID or Touch ID. Touch and hold the Claude icon, then tap "Don't Require Face ID."

- **Claude is in the Add Widget list, but Widgets isn't:** Update to iOS 26.4 or iPadOS 26.4 or later, and update the Claude app.

- **You see "This widget isn't available for this account":** Your plan doesn't include widgets.

## Add a widget to your Lock Screen

To add a widget to your Lock Screen:

1. Touch and hold the Lock Screen.

2. Tap "Customize."

3. Tap the area above or below the clock.

4. Choose "Claude."

5. Add "Widgets."

Tap the widget you just added to choose which one it shows.

## Use a widget from Control Center

A control runs your widget's main action, such as logging a glass of water. To add one:

1. Open Control Center.

2. Tap "+."

3. Tap "Add a Control."

4. Under Claude, choose "Widget action."

5. Choose your widget.

You can also use this control as a Lock Screen button or with the Action button.

Not every widget has a Lock Screen version or a control. If yours doesn't, ask Claude to add one.

## Change or fix a widget

To change or fix a widget, ask Claude in the chat where you made the widget. For example, "Set the goal to 10." You can also open the widget in Artifacts and type the change in the box at the bottom. This starts a new chat. If the widget fails to load, you may see "Fix with Claude." If colors are hard to tell apart, ask Claude to add words or symbols.

A new version usually installs by itself. If it needs more access, or changes a widget that gets its content from a scheduled task or a chat, the widget shows "Update." Tap it, then tap "Allow" or "Update" in the Claude app.

## Sharing

You can't share a widget, in the app or on the web. If you copy its link, the link opens only for you. Another person can ask Claude for their own widget.

## What a widget can access

### Allow access

A widget that uses a connected app (a connector), your location, Claude, or an outside website waits until you tap "Allow" in the Claude app. After that, it can use them even while the app is closed. Each widget can use one connected app, and a scheduled task can combine content from more. You're responsible for following the terms of the services your widget uses, including any limits on automated access.

A widget that gets an app's content from a scheduled task or a chat doesn't ask. A scheduled task can use most apps you've connected to Claude, including ones you connect later.

To stop new content, delete the task. Deleting a widget removes its content from the widget, but copies may still be in other places, for example, the chat where you made the widget.

If the sheet where you tap "Allow" says "Can read and make changes," tapping a button in the widget can change things in the connected app, such as archiving an email. For some sites that ask for a credit, the widget's page names the source of the data.

Claude can check a widget's actions for safety. These checks count toward your usage limits.

### Take back access

- **For a connected app or Claude:** Open the widget in Artifacts, tap "···," then "Permissions," and turn off the switch. For a connected app, tap "Pause widget and delete data." On the web, open the menu on its title, then "Details," then "Permissions." The widget stops at once on the device you use, and on others the next time it tries to use the app or Claude, or when you open the Claude app. It then says "Update in Claude." If you take back access to a connected app, the widget also loses its saved data.

- **For websites or your location:** Delete the widget. Turning off location for Claude in your iOS Settings stops new location readings.

### If you disconnect an app

If you disconnect an app or turn off its connector, a widget that uses the app or connector loses its saved data. A widget that gets the app's content from a scheduled task loses its data if Claude also listed that app in the widget. The task keeps running, and its last content comes back when you connect again and open the Claude app.

### Apps and sites a widget can't use

A widget can't use:

- Claude Docs, including documents and sheets (Google Sheets works)

- Claude Data

- Most apps for finance, health, or fitness, such as QuickBooks, TurboTax, Credit Karma, Stripe, and Strava. This kind of information can still reach a widget through a connector you add yourself, a website, or an email.

- Some other connectors that the directory lists under finance or health

- Connectors that start Claude Code sessions

A widget that needs one of these apps says so, for example, "Can't use Stripe."

Some widgets can't use sites that need a key.

If the card says it "Can't reach" a connector you added yourself, give it a short, plain name and try again.

### Use your location

Add the widget like any other, then tap "Allow." iOS asks for location access once for Claude widgets. The request may appear on a widget that doesn't use your location. If the Claude app has no location access yet, iOS asks for that too.

If the widget shows "Tap to use location," "Turn on location," or "Allow location for widgets," tap it. A widget that uses your location can send it to Claude and to the sites you allowed, even while the app is closed. By default, the location is rounded to about one kilometer.

To give a widget your exact location, turn on **Exact location** on its page. To update a widget as you move, turn on **Update when you move**. iOS then asks to always allow location. Turning it on applies only to that widget (or to all your location widgets in app versions before 1.261218), and will allow the widget to access your location in the background. You can change this permission at any time in iOS Settings.

## How often a widget updates

iOS decides when a widget loads new data. For a widget you look at often, expect new data every 15 to 60 minutes. This may take longer at certain times of day, for example at night.

Open the Claude app at least once a week if the widget uses a connected app, Claude, or your location, or gets its content from a scheduled task or a chat. After about seven days without the app, the widget can stop getting new content and say "Update in Claude." It stops reading your location after seven days. A scheduled task may keep running until you delete it.

## Usage and limits

Making or changing a widget counts toward your plan's usage limits. So does each answer a widget gets from Claude. Each widget can ask Claude 30 times a day on each device. After that, it can say "Daily limit reached."

Past your plan's limit, new widgets, changes, answers, and safety checks use your usage credits if they're on, even while the app is closed. If you turned on auto-reload, it can buy more credits. To stop this, delete the widget and check **Scheduled** for its task, or turn off usage credits in **Settings > Usage**. Without credits, a widget that asks Claude says "Usage limit reached." Learn more about **[managing usage credits](https://support.claude.com/en/articles/12429409-manage-usage-credits-for-paid-claude-plans)**.

## Widgets with a scheduled task

For content such as a morning digest, Claude sets up a scheduled task. Each run counts toward your usage limits, and past them it uses usage credits if you have them on.

The task may keep running if you remove the widget from the Home Screen, sign out, or delete the app. To stop it, ask Claude, delete the task under **Scheduled**, or delete the widget. Deleting the widget doesn't stop a task in a project or a task you made yourself. Learn more about **[scheduled tasks](https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-claude-cowork)**.

## Report a widget

Open the widget in Artifacts, or tap it on the Home Screen outside its buttons. Then tap "···" and "Report content."

## If you change to a plan without widgets

The next time you open the Claude app, the widget says "This widget isn't available for this account." If your new plan has no scheduled tasks, the widget's task is saved but won't run. If it has them, delete the task under **Scheduled**.

## Your widget's data

Counts, streaks, lists, and other things you enter are saved on the device where you entered them. They don't sync to another device, and they aren't in your device's backups. A widget can send them to a site you allowed, a connected app, or Claude.

You lose them when you:

- Sign out of Claude, or your session ends (for example, it expires or you use **Log out of all devices**)

- Switch to another account or organization, if the widget uses a connected app or your location, or gets its content from a scheduled task or a chat (other widgets keep them until you switch back)

- Delete the Claude app

- Move to a new device

- Delete the widget or its artifact

- Disconnect or turn off an app the widget uses

- Disconnect or turn off an app the widget's scheduled task uses, if Claude listed that app in the widget

- Take back the widget's access to an app

- Ask Claude for a change that adds a site or more access, or that removes a connected app, your location, Claude, or content from a scheduled task or a chat

After you sign in again, reinstall the app, or move to a new device, your widgets come back when you open the Claude app. What you entered is gone. You may need to add the widgets to the Home Screen and tap "Allow" again.

### Hide private values on a locked device

Claude tries to mark values such as money, health, and messages as private, and it can miss some. iOS hides them only if you turn off **Lock Screen Widgets** in **Settings > Face ID & Passcode**.

Claude is told not to show passwords or bank, card, or government ID numbers in a widget. Text from a connected app can still show one.

## Remove or delete a widget

To remove a widget from your Home Screen, touch and hold it, tap "Remove Widget," then tap "Remove." This doesn't delete the widget and may not stop its scheduled task.

To delete a widget:

1. Open the widget in Artifacts.

2. Tap the three-dot menu "···."

3. Tap "Delete."

If the alert names a scheduled task, that task and its past runs are deleted too. Chats from those runs can be deleted too. If you delete the artifact somewhere else, delete its task under Scheduled too.

Requests that the widget already sent to Claude, including safety checks, are kept according to our data retention practices, even after you delete it. Learn more in **[How long do you store my data?](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)**