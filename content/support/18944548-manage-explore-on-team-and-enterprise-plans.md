# Manage Explore on Team and Enterprise plans

Explore has two sections: **Your org**, for artifacts shared in your organization, and **Everyone**, an optional public collection that Anthropic picked. You choose which sections users see. This article explains how owners and admins can set up and manage Explore (beta) on Team and Enterprise plans.

Explore is available on the web and Claude Desktop. It's on by default for Team plans and off by default for Enterprise plans.

---

## What users can do

Here's how Explore works for your organization:

- **One place to look:** Users can search and browse artifacts their coworkers shared, including ones that weren't sent to them directly, and make their own versions.

- **People share their own:** They turn on "Show on Explore" in Share, and it shows in Browse.

- **You feature the best: Select "Feature on Explore" to put artifacts at the top of Your org.**

- **Claude picks the rest:** Each user can see work that fits them.

---

## You stay in control

Here's what stays in your control when Explore is on:

- **Same access:** Users only see artifacts they could already open.

- **Inside your organization:** Explore doesn't make anything public or change who can open your artifacts.

- **People choose:** They can turn "Show on Explore" on or off for their own artifacts, unless an owner locked it.

- **Turn it off anytime:** Nothing is deleted or unshared, and links still work.

---

## How to set it up

You need to be an Owner or Primary Owner, or in a custom role (Enterprise plans) with the appropriate admin permissions. **Artifacts** and **Organization-wide sharing** must be on.

### 1. Turn on Explore for your organization

1. Navigate to **Organization settings > Artifacts**.

2. Turn on **Organization artifacts in Explore**. This lets users see Your org.

3. Choose the artifacts to include. Everything shared with your whole organization or publicly is already selected.

  1. To limit by date, use the **Shared** menu. It ranges from the last seven days to all time.

  2. To leave out specific artifacts, uncheck them.

  3. To show new artifacts by default, keep "Add new ones automatically" checked.

4. Select "Turn on and add [number]."

5. If you use custom roles on an Enterprise plan, clear any roles that shouldn't have access, then select "Turn on."

6. Keep the page open until it finishes.

**Optional:** To also show Everyone, a small collection that Anthropic picked, turn on **Public artifacts in Explore**. Leave it off to show only your organization's artifacts. It isn't available in some regions.

Most changes take effect within two minutes. Changes to role access can take up to 15 minutes.

Users can find Explore in the sidebar, either on its own or under **More**, or go to **[claude.ai/explore](https://claude.ai/explore)**.

**Important:** People aren't notified when their artifacts start showing. Tell them that coworkers can find and copy what shows, that artifacts can be featured even if they didn't add them, and that they can turn off "Show on Explore" for their own.

### 2. Set your default

Only artifacts shared with your whole organization, with a group, or by public link can appear in **Your org** on Explore. Artifacts shared with a group show only to that group. The more artifacts that appear by default, the more your users will find. Use **What shows on Explore** to choose the default:

| **Option**            | **What shows by default**                                                            |
| --------------------- | ------------------------------------------------------------------------------------ |
| Only what members add | Nothing, until the person who made it turns on "Show on Explore" or an owner adds it |
| New artifacts         | Artifacts made after you choose this option. People can add their older ones.        |
| All artifacts         | New and older artifacts. People can remove their own.                                |

Team plans start on "New artifacts," which shows artifacts made on or after December 11, 2026. Enterprise plans start on "New artifacts" if you keep "Add new ones automatically" checked when you turn on Explore, or on "Only what members add" if you uncheck it. A person's own choice in Share always wins, unless an owner locked the artifact.

Keep these in mind when you choose a default:

- People aren't notified when this setting changes. "All artifacts" asks you to confirm with "Show all."

- If you switch back to "New artifacts," only artifacts made after you switch show by default. Earlier artifacts stop showing unless someone added or featured them.

- On Enterprise plans, artifacts from **Roles left out** (custom roles you pick) show only when someone adds or features them.

- While Your org is on, this setting also limits which coworkers' decks, designs, and other template artifacts Claude can find for users who have Explore. Ones shared with a user directly still come up.

### 3. Turn on recommendations

Turn on **Personalized recommendations** to show each user Claude's picks. Users may also see artifacts from people they work with and what's trending for their role. It's on by default for Team plans and off by default for Enterprise plans. When it's off, users see Featured, Trending, Most viewed, and Browse, with nothing picked for them.

Claude helps choose each user's picks about once a day, and this counts toward that user's usage. Automatic refreshes are skipped when they would use usage credits, except on usage-based Enterprise plans. It can use a user's role, interests, and the artifacts they open and share, plus the titles, descriptions, Claude's short summaries, types, and view counts of artifacts on Explore. The order may also reflect labels, whose artifacts a user opens, who shares with them, and who opens their artifacts. On Enterprise plans, it may use groups and what coworkers open, including people in the same role.

Users see only their own picks and can turn off Claude's picks. If your organization allows ratings, they may be sent to Anthropic.

If a user has memory on, Claude may also use what it remembers about their work, unless memory is set to save sensitive topics or your organization has a custom retention period. Claude's picks don't read chats, projects, or unshared artifacts directly, but memory can include details from users' chats.

---

## Tell your team

Once Explore is on, help your team get started:

1. Ask a few people to add work they'd like to share, like weekly dashboards, calculators that replace a spreadsheet, onboarding guides, and templates.

2. Feature a few favorites.

3. Tell everyone. Change this sample note to fit your settings:
​
​*Explore is a new page in Claude where you can find what coworkers built and make your own version. It's usually under More in the sidebar. It doesn't change who can open anything.*

*To show your work, open Share, choose everyone at our organization, and turn on "Show on Explore." It may already be on. First, check for customer data, personal details, passwords, and anything we don't have the rights to share.*

*Coworkers can use and copy what shows, and it shows your name and photo. You may see who opened it. Admins can also add or feature work you shared with everyone. To take yours off, turn off "Show on Explore."*

*[If recommendations are on] Claude picks artifacts for you using your role, interests, activity, and memory if you have it on. This counts toward your Claude usage, and you can turn it off next to "Claude picked for you."*

---

## After you turn on Explore

Once Explore is on, you can curate what users see and check how it's being used. Some of these tasks are only for owners.

### Feature artifacts

Featured artifacts appear at the top of Your org. Owners, Admins, and people they pick can feature artifacts.

To feature an artifact:

1. Open the artifact's three-dot menu on Explore or on the artifact. Owners can also use **Published artifacts** or **Explore usage**.

2. Select "Feature on Explore." It appears about a minute after you turn on Explore.

3. On Enterprise plans, choose everyone or a group. A group appears once it has members and "Discover this group" and "Share resources with this group" in **Organization settings > Groups** allow it.

Keep these rules in mind when you feature artifacts:

- **Limits:** You can feature up to 15 artifacts. On Enterprise plans, the limit is 15 for everyone, 15 per group, and 45 across groups.

- **Order:** The most recently featured artifacts show first, and picks for everyone show before picks for a group.

- **What can't be featured:** Artifacts that someone turned off "Show on Explore" for, or that were edited or copied from outside your organization.

To change the order or remove a pick, select "Move to top" or "Remove from Featured" under **Featured on Explore**. You can also select "Reorder Featured" in a featured artifact's three-dot menu on Explore, drag the artifacts, then select "Save order."

To let others feature, select "Add people" under **Who can feature**. On Enterprise plans, you can add groups and limit someone to one group.

**Note:** The person who made an artifact isn't asked or notified when it's featured, even if they didn't add it to Explore. They can turn off "Show on Explore" to take it down.

### Add older artifacts later

If some shared artifacts don't show on Explore yet, Owners can add them in bulk. To add them, Owners and Primary Owners can:

1. Navigate to **Organization settings > Artifacts**.

2. Select "Review artifacts."

3. Filter by date shared, owner, or type, and uncheck anything to leave out. Only artifacts in the date range are added. Selected ones hidden by a search, the owner filter, or the type filter are still added, and the count shows how many.

4. Select "Add [number] to Explore," and keep the page open. You can add up to 5,000 at a time.

You can also add from the **Not on Explore** tab under **Published artifacts**, where "Undo" takes them back off.

These artifacts can't be added this way:

- Private artifacts

- Artifacts marked "Link only" or "Locked"

- Artifacts by people who left your organization

- Artifacts from **Roles left out**, if you've set new artifacts to show by default

The people who made them aren't notified and can turn off "Show on Explore." Artifacts that were added show the day you added them, appear on their owner's page in Your org, and stay if you change **What shows on Explore** or their owner leaves.

### Remove an artifact

Open its three-dot menu on Explore and select "Remove from Explore." Its link still works, but it's removed from Featured, its owner's page in Your org, and other people's lists, except their pins. The person who made it isn't notified and can turn it back on unless it's locked. You can't put it back yourself.

Owners can also remove artifacts under **Published artifacts**:

- **Keep it off:** "Don't let the person who made it undo this" is already checked when you remove it. Clear it to let them turn it back on. You can also select "Lock" or "Unlock" in the **All shared** tab, or "Keep off Explore" in Share.

- **Remove several:** Select up to 500 in the **On Explore** tab, then "Remove [number] from Explore."

- **Stop sharing it:** Select "Stop sharing with [organization]" (or "with everyone") in the **All shared** tab.

### See what gets used

Use the following to see how people use artifacts on Explore:

- **Explore usage:** In **Organization settings > Artifacts**, Owners see views, people, and reuses for recently opened artifacts, not who viewed them. Counts leave out the owner and the public. Select "Download CSV" for the full list. On Enterprise plans, **By group** shows how many people in each group published your most viewed Explore artifacts, for groups of 3 to 20,000 people.

- **Compliance API:** Records views, copies, sharing, featuring, and changes to Explore settings.

- **Viewer activity:** This setting, on the same page, lets an artifact's owner and editors in your organization see who opened it.

- **Pages in Your org:** Everyone with work on Explore gets a page with their name, photo, those artifacts, and view and reuse counts, so users know who to ask. If they have a username, coworkers may see it, even if their Claude profile is private. If their profile is public, the page may also show their bio, links, and a switch to that profile.

### Show achievements

In **Organization settings > Artifacts**, turn on **Achievements** to let users see achievements, like "Top 10 most viewed," on coworkers' pages, and a notice when their artifact was #1 last week. It's on by default for Team plans and off by default for Enterprise plans.

---

## Permissions, labels, and special configurations

### Limit Explore to certain roles on Enterprise plans

Select "Edit role access" next to **Organization artifacts in Explore**, or use "Edit role access" on a role's **Capabilities** tab. A role also needs Artifacts. Owners, Admins, Users, and roles set to "All capabilities" always have access.

People without access can still open artifacts by link, and "Show on Explore" is hidden for them unless their artifact is already showing. Learn more about **[managing custom roles](https://support.claude.com/en/articles/13930452)**.

### Labels

Claude writes a short list of labels for your organization (up to 25) from the artifacts on Explore, then gives most artifacts a category, a department, and up to one label. Users filter by label and category, and the department helps rank picks.

To do this, Claude reads each artifact's title and description and, for many artifacts, the start of its content, which can include saved data.

Your own list needs at least six artifacts on Explore and can take a day or more to appear. Until then, Claude uses standard categories, departments, and topics. Everyone with Explore sees the list, and labels may name your teams or projects. Labeling doesn't count toward usage.

To remove a label, Owners, Primary Owners, and Admins can select the filters icon at the top of Your org, open Labels, select only that label, then select "Remove label for everyone." It's removed from every artifact, and Claude won't use it again. This can't be undone. An artifact's owner can also remove the label from their own artifact in "Edit details."

### Turn off labels and Claude's picks

- **All picks:** Turn off **Personalized recommendations**.

- **Labels and Claude's picks:** Turn off **AI-powered artifacts** in **Organization settings > Capabilities**. This also stops artifacts from using Claude. Labels are hidden, not deleted, and users still see picks that don't use Claude.

- **Picks based on groups, what people in the same role open, or who opens a user's artifacts:** Turn off **Viewer activity**. Total views and each user's own activity still count.

### Permissions by role

| **Action**                                                        | **Owner** | **Admin** | **People added under "Who can feature"** | **Person who made it** |
| ----------------------------------------------------------------- | --------- | --------- | ---------------------------------------- | ---------------------- |
| Turn Explore on or off, choose what shows, add in bulk            | ✅         |           |                                          |                        |
| Feature artifacts                                                 | ✅         | ✅         | ✅                                        |                        |
| Choose who can feature                                            | ✅         | ✅         |                                          |                        |
| Remove from Explore                                               | ✅         | ✅         |                                          | ✅ (only their own)     |
| Keep off Explore, stop sharing, or delete someone else's artifact | ✅         |           |                                          |                        |
| See Explore usage                                                 | ✅         |           |                                          |                        |

Custom roles that manage members can do what Admins can.

### When someone leaves your organization

When someone leaves your organization, their artifacts stay shared. On Enterprise plans, they stay on Explore only if someone turned on "Show on Explore," an owner added them, or they're featured. On Team plans, any that were showing stay on Explore.

**Organization settings > Artifacts** shows the owner as "Former member." Owners, Primary Owners, and Admins can remove them from Explore. Owners can also stop sharing or delete artifacts, but can't give them to someone else. If you stop sharing one, no one may be able to open or share it again.

### Organizations with special configurations

Some Explore features are limited or unavailable for organizations with these configurations:

- **HIPAA-ready configurations:** Explore and other people's Claude profiles aren't available, and Owners can't turn them on.

- **Customer-managed encryption keys (CMEK) and zero data retention (ZDR):** Some Explore settings start off or can't be changed. Labels and Claude's picks aren't available.

- **Custom retention periods:** Labels aren't available if the period covers shared artifacts.

- **Education and K-12 organizations:** Labels and Claude's picks may not be available.

- **Other special terms:** Labels and Claude's picks may not be available.

---

## Frequently asked questions

### Does Explore share our artifacts outside our organization?

No. External sharing and email invitations have their own settings. Learn more under **[Manage sharing outside your organization](https://support.claude.com/en/articles/16994751#h_fd0c095985)**.

### Does our retention period still apply?

Yes, if it covers shared artifacts. Artifacts shared inside your organization follow your retention period, on Explore or not. It doesn't delete artifacts shared by public link.

### What if something sensitive shows?

Remove it from Explore, or stop sharing it. If you only remove it, its link keeps working. If you stop sharing it, people in your organization who were invited to it can still open it. Copies people already made stay.

### Does Anthropic choose what shows in Your org?

No. Your users and your settings do.

### What happens if we turn off Explore?

If you turn off **Organization artifacts in Explore**, users stop seeing Your org. They still see Everyone if **Public artifacts in Explore** is on. If both are off, Explore is hidden. Nothing is deleted or unshared, and links still work.

### What's copied when someone makes their own version?

The original's files and, for your organization's artifacts, any saved data they can see. The copy starts private, and it stays with them if the original stops being shared.

### Can users change an artifact's saved data from Explore?

Only if they already could. Users with Contributor access or higher can usually change it, and others who open the artifact see the change. Viewers and Commenters can't, unless the artifact is shared with anyone with the link, where everyone in your organization can usually change it. Access is set in Share. In public artifacts from outside your organization, users can see saved data but can't change it unless they were invited as an Editor.

### Do these settings control Claude profiles?

No. A Claude profile belongs to a person's own account, so organization settings don't make it public or private. Your organization's artifacts can't be added to one. If "Email invitations outside your organization" is on, anyone invited as an Editor, including a user's own personal account, can make a copy and add it to their profile. The copy includes uploaded files but no saved data, and it stays if you remove their access. Anyone signed in can do the same with an artifact shared by public link. Learn more in **[Create a Claude profile and choose a username](https://support.claude.com/en/articles/18519800)**.

Learn more about the steps users follow in **[Use Explore to find and make your own artifacts](https://support.claude.com/en/articles/18944521)**.