# Share artifacts

This article explains how to share an artifact, who can open it, and what people see when they do. It covers every plan and every place you make artifacts: in a chat, from a template, and in Claude Code.

Artifacts start private to you, and nothing is shared until you share it. You can't share home screen widgets (beta).

| **Sharing option**                                                 | **Free** | **Pro** | **Max** | **Ultra** | **Team** | **Enterprise** |
| ------------------------------------------------------------------ | -------- | ------- | ------- | --------- | -------- | -------------- |
| Share with anyone who has the link                                 | ✅\*      | ✅       | ✅       | ✅         | ✅        | ✅              |
| Share with everyone, or with specific people, in your organization |          |         |         |           | ✅        | ✅              |
| Share with groups                                                  |          |         |         |           |          | ✅              |
| Invite specific people by email (beta)                             |          | ✅       | ✅       | ✅         | ✅        | ✅              |
| Publish a legacy artifact (made in a chat)                         | ✅        | ✅       | ✅       | ✅         |          |                |
| Share a legacy artifact with "Share & copy link"                   |          |         |         |           | ✅        | ✅              |

*For docs, slides, and sheets. Your account must be at least 30 days old.

On Team and Enterprise plans, an owner decides whether users can share artifacts outside your organization. On Team plans, email invitations outside your organization start on. External sharing starts off, unless you created your Team by upgrading a Pro, Max, or Ultra account in place. Learn more in the **[Artifacts admin guide for Team and Enterprise plans](https://support.claude.com/en/articles/16994751-artifacts-admin-guide-for-team-and-enterprise-plans#h_fd0c095985)**.

**Note:** Live artifacts, which are Cowork artifacts made before August 19, 2026, have their own sharing rules. Learn more about **[using live artifacts in Claude Cowork](https://support.claude.com/en/articles/14729249)**.

Legacy artifacts show "Publish" or "Share & copy link" instead of "Share." To share those, see **[Publish or share a legacy artifact](#h_a5750b9176)**.

---

## Share an artifact

1. Open the artifact and click "Share."

2. On Team and Enterprise plans, add people from your organization, and choose each one's access level. Enterprise plans can also add groups.

3. Under the list of people, open the menu that shows who can open the artifact (such as "Only you"), and choose who else can open it.

4. Copy the link and send it.

**Note:** You can't change sharing settings in Claude for iOS or Claude for Android. Use Claude on the web or Claude Desktop.

### Choose who has access

- **Free plan:** "Only people invited" or "Anyone with the link," for docs, slides, and sheets. The menu reads "Only you" until you share the artifact.

- **Pro, Max, and Ultra plans:** "Only people invited" or "Anyone with the link." The menu reads "Only you" until you share the artifact. To give specific people access, invite them by email.

- **Team and Enterprise plans:** "Only people invited," "Anyone at [your organization's name]," or "Anyone with the link." "Only you" shows when you haven't added anyone. "Anyone with the link" is available only when External sharing is on or an Owner has allowed that artifact individually. If it's grayed out, ask an Owner or Primary Owner. If your organization has a HIPAA-ready configuration, Owners and Primary Owners can't turn this on.

### Choose an access level

| **Access**                                       | **What people can do**                                                                                                                                                                                                                                                                                     |
| ------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Viewer**                                       | Open the artifact and read its comments. On most artifacts, people in your organization can also download any files the artifact offers. People can also export most docs you share with them as Word, PDF, Markdown, HTML, or plain text. That includes people you invite from outside your organization. |
| **Commenter**                                    | Everything in **Viewer**, plus add comments and download any files the artifact offers.                                                                                                                                                                                                                    |
| **Contributor** (Team and Enterprise plans only) | Change the artifact's data, but not the artifact itself. Available only for artifacts that store shared data.                                                                                                                                                                                              |
| **Editor**                                       | Everything in **Commenter**, plus make changes.                                                                                                                                                                                                                                                            |

On Team and Enterprise plans, if an artifact allows Contributors to upload files and is shared with "Anyone with the link," almost anyone signed in to your organization who has the link can upload, including people you added as Viewer or Commenter. People outside your organization can't upload as Contributors or open files that Contributors upload.

## Invite people by email

Available in beta on Pro, Max, Ultra, Team, and Enterprise plans.

You can invite specific people by email to access an artifact. They sign in to Claude and open the artifact with the access you give them. Unlike "Anyone with the link," each invitation can be accepted by only one person.

**Important:** Anyone with the link in an invitation email can accept it with their own Claude account, including someone it's forwarded to. If your organization only allows invitations within your parent organization, only people in that parent organization can accept.

### Before you invite someone

- **Who can invite:** The artifact's owner. On Team and Enterprise plans, anyone who can edit the artifact can also invite people, including people invited from outside your organization. The owner is notified when someone else invites a person or changes an invited person's access.

- **Team and Enterprise plans:** **Email invitations outside your organization** needs to be on in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**. It's on by default on Team plans and off on Enterprise plans. If you don't see the option, ask an Owner or Primary Owner. On Enterprise plans, an Owner can turn on **Email invitations within your parent organization** instead, to allow invitations only to colleagues in your company's other organizations. If your organization has a HIPAA-ready configuration, Owners and Primary Owners can't turn on either setting.

- **The invitee needs a Claude account.** They can accept with their existing Claude account, even if it uses a different email address. Claude doesn't tell you whether or not they have an account.

- **Some artifacts can't be shared this way.** The "Share" menu tells you when this applies:

  - Artifacts that connect to other websites

  - Artifacts with an uploaded file that's still being checked or didn't pass the check

### Send an invitation

1. Open the artifact and click "Share."

2. In the field at the top of the **Share** menu (**Add people**, or **Invite people by email** on Pro, Max, and Ultra plans), type the person's email address.

3. Select the **Invite** option that shows their address.

4. Under **Their access**, choose "Viewer," "Commenter," or "Editor."

5. Click "Invite."

On Team and Enterprise plans, if you type the address of someone in your organization, they're added to the artifact directly instead of getting an invitation.

### Invite a colleague in another organization

Available in beta on Enterprise plans.

If your company has more than one organization under the same parent organization, an Owner can let you invite colleagues in the others, even when **Email invitations outside your organization** is off. If the steps here don't work, ask your admin whether **Email invitations within your parent organization** is on.

Follow the steps in **[Send an invitation](#h_1fe690a184)**, with two differences:

- **Type the full address.** Colleagues in other organizations aren't suggested as you type. Use their work email address, at a domain your company has verified.

- **Check the label.** When only this setting allows invitations, the **Invite** option reads "Within your parent organization" for an address at a domain your company has verified. Any other address is refused: "Your organization only allows inviting people with an email address at your company. Check the address, or ask your admin."

**What your colleague does**

They follow **[Open an artifact you were invited to](#h_d1cba1a299)**, signed in with an email address at a domain your company has verified. They also need to be signed in to an organization under the same parent organization. If they belong to more than one organization, or also have a personal account, they switch to the right one first. Otherwise they see "This invitation isn't available" or "Page not found."

Your colleague counts as someone invited from outside your organization in every other way, including the limit of 50 people per artifact. At any access level, they can duplicate most artifacts into their own organization, and removing their access doesn't remove that copy. See **[What people you invite can do](#h_13ad8c9c2c)**. To comment, edit, or open a doc or sheet, they need **Artifacts** turned on in their own organization.

### What people you invite can do

People you invite from outside your organization with "Editor" access can invite others, the same as people in your organization who can edit the artifact. The artifact’s owner is notified when someone else invites a person or changes an invited person's access. Parts of the artifact that use Claude may not work for them, and parts that use your connectors don't. Docs and sheets are different: people you invite to a doc or sheet can ask their own Claude to work on it, within the access you gave them. Learn more about **[how people you invite can use Claude in a doc](https://support.claude.com/en/articles/16923645)**. People with "Editor" access can't delete the artifact, and they can upload only images and videos to it.

People you invite with “Commenter” or "Editor" access can comment, but they can't mention people, and they don’t get email notifications about comments. They can’t ask Claude in a comment, except in a doc, where people with "Editor" access can. They can't comment on a sheet, or on any artifact that's also shared with "Anyone with the link."

### Manage people you've invited

In the artifact's **Share** menu, people you've invited appear under **Guests** on Team and Enterprise plans. On Pro, Max, and Ultra plans, they're usually listed right after you. Invitations that haven't been accepted yet appear under **Pending invites**. To see when one expires, point at it or move to it with the keyboard. In the same menu, you can change someone's access or remove them. Removing someone takes away their access right away.

People don't need a Claude account to get an invitation email. If someone didn't get one, they may have unsubscribed, an earlier email to their address may have bounced, or a daily sending limit may have been reached.

### When access changes

- **Pending invitations expire after 30 days.** Accepted invitations don't expire.

- **If you change who can open the artifact to "Only people invited":** People you invited keep their access until you remove them.

- **If you delete the artifact:** Everyone you invited loses access.

- **If the person who sent an invitation leaves your organization or loses edit access:** Their pending invitations stop working. People who already accepted keep access until someone removes them.

- **If an owner turns off email invitations:** People you invited can't open the artifact until the setting is turned back on. Accepted invitations aren't deleted, and pending ones still expire 30 days after they were sent. Colleagues you invited at a domain your company has verified keep access while they're signed in to another organization under your parent organization and **Email invitations within your parent organization** is on.

### Limits

- You can invite up to 50 people from outside your organization per artifact, counting pending and accepted invitations.

- Invitation emails are in English.

---

## Who can open a shared artifact

- **Who needs a Claude account:** To open an artifact shared with them or with your organization, people sign in to Claude. Most artifacts shared with "Anyone with the link" open without a Claude account or sign-in. Most docs created after 4 PM PT on December 14, 2026 do too. Older docs and all sheets open only for people signed in to Claude. Anyone with the link can only view a doc or sheet, and people who aren't signed in won't see comments, charts, diagrams, or some other parts. Some other artifacts show part or all of their content only after the visitor signs in. Legacy artifacts have their own rules, described in **[Publish or share a legacy artifact](#h_a5750b9176)**.

- **Everyone in your organization:** Only people signed in to your organization can open it.

- **Anyone with the link:** Anyone who has the link can open it, including people outside your organization and, for most artifacts shared this way, people who aren't signed in to Claude. On Team and Enterprise plans, if an owner turns off **External sharing**, these links stop working until it's turned back on, unless an owner has allowed that artifact individually.

### Artifacts that can't be shared outside your organization

- **By link:** Artifacts that connect to other websites, and artifacts with an uploaded file that's still being checked or didn't pass the check, can't use "Anyone with the link."

- **By email invitation:** See the list in **[Before you invite someone](#h_4abce57435)**.

### What people see when they open your artifact

- **Viewers use their own access.** An **[artifact that pulls from connected apps](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them#h_1a161da210)** uses the viewer's connections, not yours. If a viewer can't access a data source, that part of the artifact shows an error instead of your data. The exception is a Claude Data dashboard shared with live sharing, which shows people in your organization results from your connection. Learn more in **[Get started with Claude Data](https://support.claude.com/en/articles/17454700)**[.](https://support.claude.com/en/articles/17454700)

- **Stored information can be shared.** Some artifacts save information that everyone who opens them can see, like items in a shared tracker. Before you enter sensitive information, check whether the **[artifact uses shared storage](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them#h_135477d2e6)**.

- **People who only have the link see less.** Someone who opens an "Anyone with the link" artifact from outside your organization, or without signing in, sees the artifact, but the parts that use connected apps or Claude don't work for them, and they can't see or add comments. If the artifact saves information, people outside your organization can read it once they sign in to Claude, but they can't change it. People who aren't signed in can't see that information, so an artifact that keeps most of its content there shows them little or nothing until they sign in. On Pro, Max, and Ultra plans, "outside your organization" means anyone other than you.

**Important:** Only open shared artifacts from people you trust. Treat someone else's artifact the way you'd treat a file from an unknown sender.

---

## Stop sharing an artifact

To stop sharing an artifact, open it and click "Shared" (once an artifact is shared, its "Share" button reads "Shared"). Next to "Copy link," open the menu that shows who can open the artifact, and choose "Only people invited." If you haven't invited anyone, it then reads "Only you."

People you've added or invited keep their access until you remove them. To remove someone, open their access level and select "Remove." With a keyboard, press Tab to reach "Remove." Deleting the chat where you made the artifact may not stop sharing it. To be sure, delete the artifact.

On Team and Enterprise plans, owners can also remove outside access to individual artifacts. Learn more in the **[Artifacts admin guide for Team and Enterprise plans](https://support.claude.com/en/articles/16994751-artifacts-admin-guide-for-team-and-enterprise-plans#h_929aa51571)**.

### When an artifact's creator leaves your organization

Artifacts shared with your organization stay shared after their creator leaves. On Enterprise plans, they stay on Explore only if someone turned on "Show on Explore," an owner added them, or they're featured. On Team plans, any that were showing stay on Explore. An owner or Admin can remove them.

To stop sharing an artifact, an Owner or Primary Owner can open **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**, find it by name under **Published artifacts**, and choose "Stop sharing with [organization name]" or "Delete" from its menu.

Legacy artifacts aren't listed there. Only the creator can unshare a legacy artifact, and it can't be transferred. You can add that person back with the same email address so that they can unshare it, or, on Enterprise plans, permanently delete the chat it was made in through the Compliance API.

---

## Open an artifact you were invited to

1. Open the email from Claude (<no-reply-claude@mail.anthropic.com>). It shows the email address of the person who invited you and what access you'll have.

2. Click "View invitation" and sign in to your existing Claude account in a web browser, even if it uses a different email address. If you see "This invitation isn't available," sign in with the address the invitation was sent to.

3. Click "Accept and open," or "Accept with this account" if you're signed in with a different address.

To come back to the artifact later, open the link in the invitation email again or bookmark the artifact. If you were invited to a doc made with Claude Docs or a sheet made with Claude Sheets, you can ask Claude to work on it with you. Click "Start chat" at the top of the doc or sheet (the button reads "Chat" once you've started one). Claude can do some of what your access allows. What it reads becomes part of a chat in your account. For a sheet, the button isn't in Claude Mobile, so open the sheet in a browser.

### Report an invitation you didn't expect

Sign in with the address the invitation was sent to. Then click "Report this invitation" in the email, or "Didn't expect this? Report this invitation" on the invitation page. Reporting declines the invitation and blocks further invitations from that person. They aren't notified.

If you're signed in with a different address, report the invitation from the invitation page. This blocks that person's invitations to the account you're using, but it doesn't decline this one, so it can still be accepted.

---

## Publish or share a legacy artifact

Legacy artifacts show "Publish" (Free, Pro, Max, and Ultra plans) or "Share & copy link" (Team and Enterprise plans) instead of "Share." Use the steps in this section for those artifacts.

### Publish a legacy artifact on Free, Pro, Max, and Ultra plans

1. Open the artifact you want to publish.

2. Click "Publish."

3. Copy the public link and send it.

Publishing adds the artifact to Artifacts or your library (**[claude.ai/artifacts](https://claude.ai/artifacts)**), so you can find it again outside the original chat.

**Who can open a published chat artifact:**

- Anyone with the link can view and use it without a Claude account. They're asked to sign up only for features that use Claude.

- People signed in on Free, Pro, Max, or Ultra plans can also copy and save it. Features that use Claude count toward their own usage limits.

- If you published it before upgrading to Team, its public link keeps working after the upgrade.

### Embed a published chat artifact

After you publish, click "Get embed code" to get code you can paste into another website. In the **Allowed domains** field, enter the websites that can embed your artifact, separated by commas.

### Unpublish a chat artifact

Click "Unpublish" to revoke access to a published artifact.

**Important:** You can't publish an artifact again after you unpublish it. To share it later, you'll need to create a new artifact. Unpublishing also permanently deletes any personal and shared storage data the artifact used.

### Share a chat artifact on Team and Enterprise plans

1. Open the artifact you want to share.

2. Click "Share."

3. Click "Share & copy link."

**Who can open it:**

- Users in your organization, signed in with their Team or Enterprise account.

- People outside your organization can't open a link made with "Share & copy link," even when External sharing is on.

- If the artifact was made in a project, viewers also need access to that project.

**Important:** When you share an artifact made in a chat, viewers also get access to the attachments and files in that chat. Check for sensitive documents before you share.

**To unshare a chat artifact:**

1. Click "Share" in the upper right corner of the artifact.

2. In the **Artifact shared** modal, click "Unshare."

If the person who created a chat artifact leaves your organization, see **When an artifact's creator leaves your organization**.

---

## Learn more

Learn more about **[creating and working with artifacts](https://support.claude.com/en/articles/9487310)**. For organization settings that control sharing, see the **[Artifacts admin guide for Team and Enterprise plans](https://support.claude.com/en/articles/16994751)**. For Claude Code, see the **[artifacts documentation on Claude Code Docs](https://code.claude.com/docs/en/artifacts)**.