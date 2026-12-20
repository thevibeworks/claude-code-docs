# Save logins so Claude can sign in for you

You can save a website login so Claude can sign in for you when it uses its browser. This article explains how saving works, what you can save, and how to remove a login.

Saved logins are in beta and are rolling out gradually on Pro, Max, and Ultra plans in the US.

Saved logins are for the sites you want Claude to use. They don't replace your password manager, and you can't view or export a saved password.

## Where you can use saved logins

Saved logins work in:

- Claude on the web

- Claude for Mac (macOS 15 or later)

- Claude for iOS

- Claude Duet, except in the Android and Windows apps

Claude can use your saved logins in the cloud browser, and in the built-in browser in Claude for Mac. They don't work in Claude for Android, Claude for Windows, or Claude in Chrome yet.

## Save a login

You can save a login by doing the following:

1. Ask Claude to do something that needs a sign-in.

2. When the sign-in card appears, open the form and type your details.

3. Check "Save for next time" and select "Continue."

4. Choose "Ask every time" or "Always allow."

5. Select "Save and sign in" or "Always allow and sign in."

To skip saving, leave the box unchecked or select "Sign in without saving." You can save one login per site. If the site rejects the password, Claude may remove the login you just saved.

## Choose how Claude uses a saved login

You choose for each login, and you can change it later.

|                              | **Ask every time (default)**                | **Always allow**                       |
| ---------------------------- | ------------------------------------------- | -------------------------------------- |
| **Signing in**               | You approve each sign-in with your passkey  | Claude can sign in without asking      |
| **How it's stored**          | Encrypted and locked with your passkey      | Encrypted with a key Anthropic holds   |
| **If you lose your passkey** | You must enter the password again           | Claude can keep using the stored login |
| **Scheduled tasks**          | Requires your approval to sign in each time | You approve each task the first time   |

When you save a login with either permission mode, Anthropic can see the site and your username. After Claude signs in to a site, it can stay signed in without asking again. See **[How long Claude stays signed in](#h_e62a5af128)** below.

### Ask every time

This mode requires using a passkey, which you confirm with your face, fingerprint, screen lock, or phone. Claude helps you set one up the first time you save. Use Apple Passwords, 1Password, or Google Password Manager. A Google passkey works only in Chrome. Choose one that works on all your devices. We recommend 1Password, or Apple Passwords if you only use Apple devices.

When Claude needs to use a stored login saved with this permission mode, check the site and username on the card, then select "Allow once" and confirm it's you with your passkey. You can also select "Enter manually" or "Deny."

### Always allow

To save a login in this mode, confirm it’s you by signing in to Claude again. “Always allow” applies to that site only.

Claude may still ask you to approve a sign-in. For example, it may ask if your message doesn’t name the site, on a new device, if you haven't signed in to Claude recently, or when a site splits sign-in across multiple pages.

**Important:** With "Always allow," Claude can sign in and act on your behalf on that site without confirming with you first. Only use it for sites where you're comfortable with this level of autonomy. Learn more in **[Use Claude Cowork safely](https://support.claude.com/en/articles/13364135-use-claude-cowork-safely)**.

## Scheduled tasks

A scheduled task that uses the cloud browser can use a login set to "Always allow." The first time a task needs the login, Claude asks you to approve it for that task. You can approve it on the web, in Claude for Mac, or in Claude for iOS. Later runs usually don't need to ask. Claude asks again if you edit the task or the login, log out of all devices, or haven't used Claude in about 45 days.

**Important:** Once you approve using a saved login for a task, Claude can sign in and act as you on that site while you're away. To stop this, switch the login to "Ask every time," remove the login, or delete the task.

## Claude Duet

Claude Duet uses the same saved logins as Claude. With "Always allow," Claude Duet can sign in without asking after you send it a message, including in tasks it starts for you. It may still ask you to approve a sign-in.

## What you can save

You can save a website username and password. Saved logins may not be available on all sites. If Claude can't save a login for a site, you won't see the option to save it.

## What Claude can see

Your password goes to the site's sign-in page, not into your chat. We hide password fields from Claude, but Claude may see your password if the site shows it on the page. A saved login is only filled in on the exact site you saved it for.

When Claude uses the cloud browser, your password is entered in a browser that runs on Anthropic's servers. This is true for both choices. After sign-in, Claude can see and use what's on the site.

We don't use saved passwords to train our models. Learn more in **[Is my data used for model training?](https://privacy.claude.com/en/articles/10023580-is-my-data-used-for-model-training)**

## How your login information is encrypted

- **All saved passwords** are encrypted at rest and in transit. At rest, we use AES-256-GCM. Each login has its own key, which Anthropic holds. Usernames are also encrypted with a key Anthropic holds.

- **Ask every time** adds a second lock. The password is also encrypted with AES-256-GCM, using a key that your passkey unlocks and Anthropic doesn't hold.

## When logins expire

- **Saved** **passwords** expire **90** days after you last saved them, regardless of permission mode. Passwords can't be used once they expire, and we delete them from our database.

- **Sites and associated usernames** don't automatically expire. They stay in your list until you remove the login.

After a password expires, you can enter it again the next time Claude tries to sign in. You may need to turn "Always allow" on again.

## How long Claude stays signed in

Saving a login and signing in to a site are separate actions. After Claude signs in to a site, the browser it used can stay signed in until the site ends the session or someone signs out. The behavior depends in part on the browser Claude uses:

- **Cloud browser (Claude and Claude Duet):** for up to seven days after it’s last used. In Claude Duet, this applies across your chats and tasks.

- **Built-in browser in** **Claude for Mac:** in future sessions on that computer.

To end a session, ask Claude to sign out, or take control of the browser and sign out yourself. Deleting a Claude chat clears only that chat’s cloud browser. It doesn’t clear Claude Duet’s browser or the built-in browser, and it doesn’t remove the saved login.

## Manage or remove a login

1. Go to **[Settings > Capabilities](https://claude.ai/settings/capabilities) > Saved logins**.

2. Select the login.

3. Switch between "Ask every time" and "Always allow," select "Update password," or select "Remove."

Switching needs your passkey, and you may need to enter the password again. If you switch back to "Ask every time," finish the step that locks the login with your passkey. Until then, Anthropic still holds the key to decrypt the password.

**Note:** Removing a login deletes the password, site, and username from your saved logins. This can't be undone. It doesn't sign Claude out of sites where it's already signed in. Claude and Claude Duet share the same saved logins. Selecting "Delete data" in Claude Duet doesn’t remove them, but it turns off "Always allow" for all of them, so Claude asks before using them again.

## Backups

We back up the database that holds saved logins so we can recover this data in the event of an outage. Removed, replaced, or expired passwords can remain in these encrypted backups for up to about three weeks.

To learn more about how we handle your data, see our **[Privacy Policy](https://www.anthropic.com/legal/privacy)**.

## Emails about your logins

We email you when a passkey is set up for your logins, a login is set to "Always allow," a login is removed, or you select "Start over" after losing your passkey, which deletes the logins it locked. We also email you about once a month for each device that uses a login, and up to once a day when a scheduled task signs in.

If you don't recognize the activity:

1. Go to **[Settings > Account](https://claude.ai/settings/account)** and select "Log out of all devices." Claude then asks before using any login set to "Always allow."

2. Remove the login.

3. Change your password on that site.

---

## Troubleshooting

### I don't see the option to save

The site may be one that can't be saved, or saved logins may not have reached your account yet. Some browsers and older apps can't use passkeys for this, so try updating or using Claude on the web.

Saved logins are only available while you're in the US. If you travel, you won't see or be able to manage them until you’re back. Scheduled tasks you already approved keep signing in while you’re away. To stop one, delete the task or log out of all devices.

### I lost my passkey

Check your other devices first, or select "Use your phone" and scan the code. If it's gone, select "Start over" on the sign-in card or in your saved logins. This deletes the logins locked with that passkey and can't be undone. Claude may stay signed in to sites where it’s already signed in. Your accounts on those sites aren't affected. If you also lost the device, go to **[Settings > Account](https://claude.ai/settings/account)** and log it out, because it may still be able to use your saved logins.

### I changed my password on a site where I saved the login

Select "Update password" in your saved logins. This changes the saved copy only, not the password on the site. It also restarts the 90 days before your saved password expires.