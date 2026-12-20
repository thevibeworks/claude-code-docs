# Use your Claude account to sign in to other apps

You can use your Claude account to sign up for and sign in to other apps, so you have one less login to manage. This article explains how to sign in, what apps can see, and how to remove their access.

Signing in to other apps with Claude is in beta, and not every app offers it. On Enterprise plans, you can't sign up for an app while you connect it to Claude.

Learn more about **[signing in to other apps on Team and Enterprise plans](https://support.claude.com/en/articles/19079163)**.

## What apps can see

Before anything is shared, an approval page lists what the app is asking for. The list can include:

- **Confirm your identity:** An ID that only this app gets, plus when and how you last logged in to Claude.

- **Share your email address:** Your email address, and whether it's verified.

- **Share your name:** The full name on your Claude account.

- **Let (app) keep this access without you signing in again:** The app can check your current name and email address later, until you unlink it or the access expires.

Approving a sign-in doesn't share your chats, projects, files, or memory. The app can't use Claude for you, use your plan, or bill you through Claude. If you also connect the app to Claude, Claude can send it information from your chats.

**Important:** Anthropic doesn't manage these apps. Check the app's name and web address before you approve. The app's own terms and privacy policy apply to what you share.

## Sign up for an app while you connect it to Claude

Some apps show **No account needed** in the list of apps you can connect, or when Claude suggests them in a chat. You can create an account with the app as you connect it. This works on the web and in Claude Desktop, and it isn't available in Claude Mobile.

1. Click "Connect" or "Connect to Claude."

2. When you're asked how to sign in, select "Continue with Claude."

3. If the app's own page opens, click "Continue with Claude" there.

4. Log in to Claude if you're asked.

5. Review what the app is asking for.

6. Click "Authorize."

7. Finish any sign-up steps the app has.

8. On the app's permission page, allow Claude to access your account with the app.

You approve twice. The first approval tells the app who you are, and the second lets Claude work in your account with the app.

## Sign in on an app's site

To sign in with your Claude account:

1. Click "Sign in with Claude" or "Continue with Claude" on the app's site.

2. Log in to Claude if you're asked.

3. Check the email address at the bottom of the approval page. To use another account, click "Switch account."

4. Review what the app is asking for.

5. Click "Authorize."

You return to the app, which may ask you to finish its own sign-up steps.

## If you already have an account with the app

- **You created it with Claude:** Select "Continue with Claude" to sign back in.

- **It uses the same email as your Claude account:** The app may open that account, or ask you to log in to it once. Each app decides.

- **It uses a different email:** Select "Use a different login." Continuing with Claude may create a second account.

If you end up with two accounts, contact the app's team. Anthropic can't merge them.

## Remove an app's access

To unlink an app that has ongoing access to your details:

1. Navigate to **[Settings > Account](https://claude.ai/settings/account)**. In the Claude Console, navigate to **Settings > Profile**.

2. Find **External apps you signed in to with Claude**.

3. Open the menu next to the app and select "Unlink."

4. Click "Unlink" to confirm.

Unlinking an app is different from disconnecting it or deleting your account with it:

| **Action**                       | **What it does**                                      | **What it doesn't do**                                         |
| -------------------------------- | ----------------------------------------------------- | -------------------------------------------------------------- |
| Unlink the app                   | Stops the app from checking your Claude details again | Delete your account or data with the app, or log you out of it |
| Disconnect the app from Claude   | Stops Claude from using the app                       | Unlink the app, or delete your account with it                 |
| Delete your account with the app | Depends on the app. Contact its team.                 | Affect your Claude account                                     |

## Before you delete your Claude account

**Warning:** If you signed up for an app with Claude, you may have no other way to log in to it. Before you delete your Claude account, add another login in each app, such as a password.

Don't rely on us to tell apps when you delete your Claude account. Your accounts with them stay open. If you create a new Claude account, it gets a new ID, so an app may treat you as a new user.

---

## Troubleshooting

### I don't see "No account needed" or "Continue with Claude"

Only some apps offer it. You won't see it if:

- The app is already in your connectors list, even if you didn't finish connecting it. Remove it and connect again.

- You're using Claude Mobile.

- You're in an Enterprise organization.

- The app asks for a setup detail first, such as a region.

You may still be able to use "Sign in with Claude" on the app's login page, if it has the button.

### I'm asked to log in to Claude again

You may be asked to log in before the approval page, even if you're already logged in to Claude. Check that the address is auth.claude.com, then log in with Google or your email address.

### I'm asked to approve every time

This is expected. You approve each time you sign in.

### I see an error

| **Message**                                               | **What to do**                                                                                                                        |
| --------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| "Can't sign in to (app)"                                  | The app limits who can sign in. Switch accounts or contact the app's team.                                                            |
| "(App) is in testing"                                     | Only the app's test users can sign in. Contact the app's team.                                                                        |
| "This link has expired or was already used"               | Go back to the app and start again.                                                                                                   |
| "Invalid OAuth request"                                   | Start again from the app. If it keeps happening, contact the app's team.                                                              |
| "Sign in again to continue"                               | Log in to Claude again.                                                                                                               |
| "Your organization requires single sign-on (SSO)"         | Log in through your organization's SSO.                                                                                               |
| "Authorization failed", or "Couldn't verify your browser" | Start again from the app once. If it keeps happening, **[contact our support team](https://support.claude.com/en/articles/9015913)**. |

## I approved the sign-in, but the app says it failed

Try again, or use one of the app's other login options. If it keeps happening, contact the app's team.

---

## Frequently asked questions

### Do I need a Claude account?

Yes. You can create one when you're asked to log in.

### Can I use my Claude plan in the app?

No. Signing in with Claude only confirms who you are. The app bills you separately for anything it charges.

### Is this the same as linked billing?

No. Linked billing lets an administrator pay for an app's Claude usage from a Claude Console organization. Learn more about **[using your Claude Platform account in a third-party app](https://support.claude.com/en/articles/18467148)**.

### Does the app get my Google password or login link?

No. The app never sees the credentials you use to log in to Claude.

### Does logging out of Claude log me out of the app?

No. Log out in the app.

### What if I don't recognize or trust an app?

Click "Decline." If you already approved it and it's in your list of external apps, unlink it.

---

## Get help

For help with your account, data, or bill with an app, contact the app's team. For help with the Claude login or approval page, **[contact our support team](https://support.claude.com/en/articles/9015913)**.