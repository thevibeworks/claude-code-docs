# Share a chat with specific people

You can share a chat with specific people by inviting them by email. This is the default way to share a chat and keeps it private to the people you choose. Invited people can view a snapshot of the chat but can't change it.

Sharing with specific people is available on all plans (Free, Pro, Max, Ultra, Team, and Enterprise) on claude.ai. If you want anyone with the link to be able to view a chat instead, see **[Public links for shared chats](https://support.claude.com/en/articles/16762437)**.

## Invite people to a chat

1. Open the chat and click "Share" in the upper right corner. If you don't see it, click the three-dot menu "···" next to the chat's title and select "Share session" or "Share chat."

2. Under **People with access**, enter one or more email addresses.

3. Click "Send."

Each person gets an email with your name and the chat title and a link to open the chat. The invite only works for the email address you entered. If someone forwards the email, the link won't open for anyone else.

**Note:** There's a limit on how many people you can invite in a day. If you hit it, you'll see a message in the share dialog and can try again later.

## What invited people can see

Sharing creates a snapshot of the chat at the moment you share it. People you invite see:

- All messages in the chat up to that point, including artifacts

- Your name as the person who shared it

They don't see:

- Messages you send after sharing (unless you update the shared chat, see below)

- Files you attached to the chat (unless sharing was done within your organization)

- Raw data from connectors or MCP tool calls

Recipients can't change a shared chat. They also can't continue it, copy it to their account, or download files from it, with one exception: on Team and Enterprise plans, members of your organization may be able to open the chat's files and continue the chat on their own. If they continue it, they keep a copy of its files.

## If the person doesn't have a Claude account

You can invite any email address. If the person doesn't have a Claude account yet, the invite email takes them to sign up with that email already filled in. A free account is enough to view the chat. Once they finish signing up, they land on the chat you shared.

A few things to know:

- The invite shows as **Pending** in your share dialog until they open it. You can remove a pending invite at any time.

- Pending invites expire after 30 days if they aren't opened.

- The person needs to sign up with the exact email you invited. If they sign in with Google or Apple using a different email, they'll see "You need access."

## Change who has access or stop sharing

To remove someone:

1. Click "Share" on the chat. If you don't see it, click the three-dot menu "···" next to the chat's title and select "Share session" or "Share chat."

2. Under **People with access**, find the person and remove them.

To stop sharing the chat entirely, click "Turn off" in the share dialog. The link stops working for everyone right away.

You can also review everything you've shared from **[Settings > Privacy](https://claude.ai/settings/data-privacy-controls)** under **Shared chats**. This lists each shared chat with the date and who has access, and lets you turn off sharing per chat.

## Update a shared chat

People you invite see the chat as it was when you shared it. If you keep chatting and want them to see the new messages, open the share dialog and click "Update shared chat." This replaces the old snapshot with the current one for everyone who has access.

## Sharing on Team and Enterprise plans

On Team and Enterprise plans, sharing stays inside your organization unless an admin turns on external sharing:

- You can invite members of your organization. You can invite people outside it only if an admin has turned on **Share chats externally**.

- Under **General access**, you can choose "Anyone at [your organization]" so any signed-in member with the link can view the chat, unless an admin has turned this option off.

- Public links aren't available.

- A coworker who isn't a member of your organization yet counts as outside it, so you can invite them only if an admin has turned on **Share chats externally**.

- On Enterprise plans, Owners and Primary Owners can export audit logs that include sharing activity.

Owners and Primary Owners control chat sharing in **[Organization settings > Data and privacy](https://claude.ai/admin-settings/data-privacy-controls)**, in the **Sharing** section:

- **Share chats:** Turns chat sharing on or off for your organization. The two settings below apply only while this is on. Turning it off also turns off **Share chats externally**, and people outside your organization don't get access back.

- **Share chats with everyone in your organization:** On by default. When it's off, members can share only with specific people and groups. Chats already shared with everyone open only for the people and groups they were shared with, until you turn this back on.

- **Share chats externally:** Off by default. When it's on, members can invite anyone outside your organization by email. Each person signs in with the invited email address and sees a view-only snapshot of that chat. If you turn it off, people outside your organization lose access to shared chats, and turning it back on doesn't restore their access. This setting isn't available for HIPAA-ready organizations or organizations that use customer-managed encryption keys. If you don't see this setting, it isn't available for your organization.

## Open a chat someone shared with you

Click the link in the invite email and sign in with the email address the invite was sent to. If you see "You need access," check which account you're signed into. The page shows your current account so you can switch if needed.

---

## Frequently asked questions

### Can people I invite forward the chat to someone else?

No. The link only opens for the invited email. They'd need to ask you to add the other person.

### Can I give someone edit access or let them continue the chat?

No one else can edit your chat. On Team and Enterprise plans, members of your organization may be able to continue it on their own.

### Does the person I invite know I checked whether they have an account?

We never tell you whether an email has a Claude account. Every invite looks the same on your end until it's opened.

### What happens if I delete the chat?

The shared snapshot is removed and the link stops working.

### Can I share from the mobile app?

Not yet. Sharing with specific people is available on claude.ai on the web. You can open a chat shared with you on any device.