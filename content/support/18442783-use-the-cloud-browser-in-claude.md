# Use the cloud browser in Claude

The cloud browser is a browser that runs on Anthropic’s servers. This article explains how to take control of it, what Claude can see, and what to do before you hand it back.

The cloud browser is in beta and is rolling out gradually on Pro, Max, and Ultra plans, on web, desktop, and mobile. It isn't available on Free, Team, or Enterprise plans.

## What Claude can see

If you take control, Claude can see what you enter, and any pages that are still open when you hand the browser back.

We try to hide passwords, card numbers, card security codes, and one-time codes. This depends on how the website is built, so don’t rely on it. For example, a one-time code can be hidden only if the website marks the field as a one-time code field.

## Sign in without taking control

When Claude reaches a sign-in page, a sign-in card may appear in your chat or task. Select the button on the card, such as "Enter password" or "Enter code," to type your details into a secure sign-in form, so you don't have to take control of the browser. Check that the form names the site you expect, then enter your password or one-time code. The browser fills it in for you. Support for PINs and API keys is rolling out gradually.

The form is designed to keep what you enter out of your chat, but Claude may see it if the site displays it.

If saved logins are available to you, you can also save the login so Claude can use it the next time it signs in to that site. Learn more about **[using saved logins in Claude](https://support.claude.com/en/articles/19073289)**.

On Pro, Max, and Ultra plans, Claude can also look for a one-time code in your connected apps, such as email, and ask you to approve it. Claude sees the codes it finds, and they stay in your chat.

The form isn't available on every site. If it doesn't appear, sign in on the site yourself, and don't type your password into the chat.

If a page asks for a shared passcode, such as one for an event, Claude can ask you for it or offer one it found. A passcode that Claude finds stays in the chat.

## If you sign in to a site

If you sign in, or Claude signs in with a saved login, Claude stays signed in to that site in that chat or task, and can act as you. Removing a saved login doesn't sign Claude out.

If you don’t want that, sign out before you hand the browser back. Closing the browser’s panel also hands control back to Claude, and so does the time limit, so sign out first. Sign out of the site, and of any account you used to sign in to it (such as Google or Apple). If it has already gone back to Claude, take control again and sign out.

## When a site has a CAPTCHA

When a site has a CAPTCHA or another check that you're human, Claude can ask you what to do.

Choose one of these options:

- "Let Claude try" gives Claude permission to try the check. Your permission covers one site for up to three minutes.

- "Go to the page" lets you take control of the browser and complete the check yourself. When you're done, hand the browser back to Claude.

- "Dismiss" tells Claude to leave the check alone and wait for your next message.

"Let Claude try" isn't available in every task or on some sites, and there's a daily limit. Claude can't complete every check. You're responsible for following each site's terms, including any limits on automated access.

## Upload files to a site

Claude can upload files from your chat or task to a website, including files you attach and files Claude makes. Uploads are rolling out gradually and aren't available in every chat or task.

In Auto mode, an automated check usually decides without asking you. It can miss risky uploads. In Manual mode, or if your chat or task is linked to your computer, Claude asks before each upload.

An uploaded file goes to the website, and that site's terms apply. To prevent an upload, decline the request or stop Claude.

## Take control of the cloud browser

You can take control of the cloud browser to complete a step yourself, and then hand it back to Claude. If Claude only needs you to sign in and a sign-in card appears, use the card instead. To take control, follow these steps:

1. Open the cloud browser from its card in your chat or task:

  1. On web and desktop, select the side panel icon (its tooltip reads "Open browser in side panel").

  2. On iPhone and Android, tap the card, or "Open."

2. Select "Take control."

3. Complete your step, such as signing in. Claude can’t use the browser while you’re in control, but it can see what you enter.

4. Select "Hand back to Claude" (or "Hand back" on iPhone and Android).

**Note:** Control also goes back to Claude by itself after a time limit, or when you close the browser's panel. "Take control" shows only while a page is open in the cloud browser. If the browser has stopped, ask Claude to open the page again.