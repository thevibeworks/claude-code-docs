# Use quick write in Claude Desktop

Quick write lets you hold a key, speak, and have your words typed at your cursor in almost any app. Two more keys ask Claude to write, edit, or answer right where you're working.

Quick write is in beta on the Free, Pro, Max, and Ultra plans. You need Claude Desktop 19.28495.0 or later on macOS 14 or later, Windows, or Linux with X11 (Wayland isn't supported).

## Set up quick write

To turn on quick write:

1. In Claude Desktop, go to **Settings > Desktop app** (or **Settings > System**, under **This computer**, in the older **Settings** layout).

2. Under **Quick write**, turn on **Dictate anywhere**.

3. Read the notice about what's sent, then click "Got it."

4. On macOS, allow **Accessibility** and **Microphone** access when asked.

While quick write is on, Claude checks which key you press, but doesn't keep what you type. To stop it, turn off **Dictate anywhere**.

## Use quick write

Click where you want text, hold a key, and let go when you're done.

- **Dictate:** Hold Right Command (macOS) or Right Ctrl (Windows and Linux) and speak. Your words are typed as you said them, or tidied up by Claude first if **Clean up dictation** is on. If there's nowhere to type, they're copied to your clipboard.

- **Write for me:** Tell Claude what you need, and it drafts or edits for you.

- **Speak:** Hold Right Command + Right Option (macOS) or Right Ctrl + Right Shift (Windows and Linux), then say what you want, such as "reply that Thursday works."

- **Type:** Hold Right Option (macOS) or Right Alt (Windows and Linux), then type your request.

To cancel, press Esc. If Claude is cleaning up your dictation, Esc types your words as you said them. Dictation stops by itself after two minutes.

Select text first to have Claude change it or answer a question about it. Replacements are plain text, so links, bold, and other formatting in the selection are lost.

Short new text is usually typed right away. Otherwise, you'll see a preview or an answer card.

Requests and cleaned-up dictations don't appear in chat history, but they count toward your usage limits. Claude can make mistakes, and text on your screen can steer it, so check the result. You're responsible for following the terms of the apps you use.

## Change your settings

Change or turn off keys in **Settings > Desktop app**, under **Quick write**. There you can also turn **Clean up dictation** on or off, add **Words to recognize**, pick a model, and list apps Claude should never type into.

## Your data

### What's sent

When you hold the key to dictate or speak to Claude, up to 30 of your Words to recognize are sent right away. Audio, including people speaking nearby, is sent after 0.7 seconds. With **Clean up dictation** on, your dictated words, your Words to recognize, and the kind of app are also sent to Claude.

A request to Claude includes:

- Your request

- Selected text, or the last text quick write inserted

- Anything you pasted into the typing field

- Window text you allowed

- Your Words to recognize

- Your account instructions

- The kind of app

- Your model choice

### What's kept

Audio isn't stored. Dictated text isn't either, unless Claude cleans it up or you then ask Claude to work on it. You can find and delete saved dictations in **Settings > Privacy**.

Your quick write list keeps each request or cleaned-up dictation, its source text, the response, date, kind of app, and kind of result until you delete it. It doesn't keep clipboard content, images, or window text.

We also keep a record of the full request or cleaned-up dictation, including anything you pasted and window text you allowed, for a limited time, even if you delete it from your list. Canceled requests may still be saved. Requests flagged by our safety systems can be kept longer, even if you delete them. Learn more about **[how long we store your data](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)**.

### Model training

Quick write requests and dictation aren't used to train our models, whatever your **Help improve our AI models** setting is, unless they're flagged for safety review. Content flagged for safety review is handled as described in the **[Privacy Center](https://privacy.claude.com/)**.

### Usage information

Claude Desktop records the outcome, key, kind of app, hold time, and character count, but never the app's name or what was said, selected, or written.

To see or delete requests in your list:

1. Navigate to **Settings > Privacy.**

2. Go to **Your data > Quick write > Manage**.

To get a copy of your quick write requests:

1. Navigate to **Settings > Privacy**.

2. Select "Export data."

Your export includes each request and cleaned-up dictation in your quick write list, with its source text, the response, date, kind of app, and kind of result. It doesn't include which model answered, clipboard content, window text, your Words to recognize, or your account instructions.

Your quick write settings, saved answers about reading windows, and Words to recognize are saved on your computer. They're shared by Claude accounts in the same computer user profile.

## Frequently asked questions

### Where doesn't quick write work?

It won't type into terminals, password managers, secure fields, apps on your never-type list, or anything that isn't a text field. In code editors, it offers a Copy button for text with more than one line.

In Claude Desktop, it doesn't work in previews or embedded pages, and only dictation works in artifacts and incognito chats.

In Google Docs, paste the text you want changed into the typing field.

### Can Claude see my screen?

Quick write doesn't take screenshots. With nothing selected, Claude may ask to read the window's text, and only does so if you say yes. "Always" covers every window of that app, or every page on that site. Window text can include other people's messages.

You can change your answers, or choose "Never," in settings.

Quick write is designed not to read password fields, clipboard entries a password manager marked hidden, or private windows in browsers it recognizes. On macOS and Windows, it never reads claude.ai or claude.com pages in your browser. Text you select there is still sent with your request.

### Why does nothing happen when I hold a key?

Hold a little longer without pressing other keys. Check that **Dictate anywhere** is on, the key isn't set to **Off**, Claude has microphone access, and you're online.

If you don't see Quick write in Settings, check your plan, update Claude Desktop, or ask whether your computer is managed. Learn more about **[controlling quick write on managed computers](https://support.claude.com/en/articles/12622667-enterprise-configuration-for-claude-desktop#h_4097e36d61)**.

### How is quick write different from quick entry?

Quick entry starts a chat with Claude from anywhere on your Mac. Quick write types at your cursor in the app you're using and doesn't start a chat. Learn more about **[using quick entry with Claude Desktop on Mac](https://support.claude.com/en/articles/12626668-use-quick-entry-with-claude-desktop-on-mac)**.