# Artifacts admin guide for Team and Enterprise plans

This guide is for Owners and Primary Owners of Team and Enterprise plans, and explains how to turn on artifacts for your organization, choose which templates users can start from, control who has access, and manage whether or not artifacts can be shared outside your organization.

## Turn on artifacts for your organization

To change organization settings, you need to be an Owner or Primary Owner, or in a custom role (Enterprise plans) with the appropriate admin permissions.

1. Navigate to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

2. Turn on **Artifacts**.

**Note:** Claude needs cloud code execution and file creation only to create or edit artifacts in chat. Without it, you can still turn on artifacts, move projects from the standalone version of Claude Design, and open those projects. To turn it on, go to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

This lets users create and publish artifacts to a shareable Anthropic-hosted page, and share artifacts within your organization.

**Important:** Turning **Artifacts** off stops everyone from opening, editing, downloading, or sharing your organization's artifacts in Claude, including the users who made them. Links they already shared stop working until you turn **Artifacts** back on, including public links and links for people invited by email. Turning **Artifacts** off doesn't delete anything, but nobody can open an artifact to restart it. Legacy artifacts and live artifacts keep working, and so do links already shared to them or to chat or Cowork files. Links shared by republishing one of these as an artifact stop working too.

## Choose which templates users can start from

Templates are the starting points users pick when they create an artifact.

| **Template**   | **What users can do with it**                                                                                                                                                |
| -------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Slides         | Start decks they can present, restyle with a design system, and export to PowerPoint                                                                                         |
| Design         | Lay out screens, flows, and graphics as artboards they can edit by hand                                                                                                      |
| Design systems | Capture colors, fonts, and components once so Claude applies them to new decks and designs                                                                                   |
| Docs           | Start docs their team reads, comments on, and edits in place while Claude keeps them current                                                                                 |
| Data           | Build dashboards, data stories, narrated short videos, and letters from a data warehouse or connected apps, with each chart showing its query and when it was last refreshed |
| Motion         | Make animated explainers, charts, and walkthroughs from their content, and export them as MP4 video or GIF. Team and Enterprise plans only                                   |
| Sheets         | Build spreadsheets with Claude, with formulas across tabs, and edit the same cells together                                                                                  |
| Whiteboards    | Think through ideas with Claude on a shared board                                                                                                                            |

**To enable a template:**

1. Navigate to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

2. Under **Templates**, turn on the templates you want to make available.

**Note:** Turning a template off doesn't usually impact artifacts users already made using that template. However, turning off **Data** also turns off certified queries and live sharing, and saved results from live sharing are deleted in most cases. If your organization uses the HIPAA-ready configuration, existing artifacts made with a template don't open until you turn it back on.

While the **Design systems** setting is off, no one can pick a design system for new decks, designs, or chats, and no default applies. Nothing is deleted, and existing design systems still open from their links. If your organization uses the HIPAA-ready configuration, existing design systems don't open until the setting is turned back on. Custom roles control who can create and move design systems. Custom roles don't hide design systems that are shared with everyone in your organization.

**Defaults:**

- **Docs, Slides, and Design:** On by default on Team and Enterprise plans.

- **Motion:** On by default on Team plans. On Enterprise plans, it turns on by default on January 6, 2027, including for users in custom roles with the **Artifacts** capability. If an owner turned it on or off before then, or selected "Keep disabled" in the notice about this change, that setting stays. It isn't on by default for organizations with a HIPAA-ready configuration, organization-wide zero data retention (ZDR), or customer-managed encryption keys (CMEK).

- **Record in Motion:** Has its own setting under **Motion**, and is off wherever Motion is off. On by default on Team plans, and for most Enterprise organizations from January 6, 2027. It can't be limited by custom role. Turning it off doesn't remove existing recordings.

- **Data:** On by default on Team and Enterprise plans.

- **Sheets:** On by default on Team plans. On Enterprise plans, it turns on by default on January 6, 2027, unless an owner has already saved a setting. From December 18, owners can select "Keep disabled" to keep it off. On January 6, custom roles with the **Artifacts** capability gain it too, except in organizations that had already turned Sheets on. It stays off by default for organizations with customer-managed encryption keys (CMEK) or organization-wide zero data retention (ZDR), and isn't available to organizations with a HIPAA-ready configuration.

- **Whiteboards:** On by default on Team plans. On Enterprise plans, it turns on by default on January 6, 2027, unless an owner has already saved a setting. From December 18, owners can select "Keep disabled" to keep it off. Custom roles set to all generally available capabilities include Whiteboards from December 17, and users can use it once it's on for your organization. On January 6, custom roles with the **Artifacts** capability gain it too. It stays off by default for organizations with customer-managed encryption keys (CMEK) or organization-wide zero data retention (ZDR), and isn't available to organizations with K-12 terms or a hybrid deployment.

### Legal templates

Legal templates are ready-made artifacts for legal work that users can copy and customize. They're part of artifacts and don't have their own setting.

To limit access to legal templates, you can:

- **Turn off Artifacts for your organization:** Users can't open legal templates, including from a direct link. This also stops everyone from using your organization's other artifacts, as described in **[Turn on artifacts for your organization](#h_a0b92f2aa4)**.

- **Leave the Artifacts capability out of a custom role (Enterprise plans):** Users in that role can't copy legal templates. They also can't create, edit, publish, or share any other artifacts.

The settings under **Templates** and the Legal plugin setting don't control access to legal templates.

## Manage certified queries and live sharing

Certified queries and live sharing are in **Organization settings > Artifacts > Data**. Both are on by default on Team plans. On Enterprise plans, live sharing is off by default, and certified queries turn on by default for most organizations on January 6, 2027, unless an owner has already saved a setting. For organizations with customer-managed encryption keys (CMEK) or organization-wide zero data retention (ZDR), certified queries stay off until an owner turns them on. Certified queries and live sharing aren't available to organizations with a hybrid deployment.

| **Setting**           | **What it controls**                                                                                                                              |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Certified queries** | Whether users can certify queries so Claude reuses them across your organization                                                                  |
| **Live sharing**      | Whether a dashboard can show results from the connection of the editor who shared it to people in your organization who don’t have that connector |

When you turn on **Certified queries**, pick the marketplace and plugin that store your certified queries. Switching plugins or turning **Certified queries** off hides certifications and doesn't delete anything. Claude still reads the plugin wherever it's installed. Only users who have the plugin see its certified queries.

Queries that a connector marks as verified show as certified in that tool, without anyone in your organization certifying them. Turning off **Certified queries** hides these marks too.

People who can manage libraries can review, search, and decertify your organization's certified queries on the **Data** page. Queries in a plugin synced from a repository are removed in the repository.

Turning off live sharing stops every share from loading new data, and viewers are asked to connect the source themselves. Saved results are deleted in most cases. If you turn live sharing back on, editors usually need to share again.

### Why live sharing gives you more visibility

People already share data with colleagues by pasting numbers into a spreadsheet, exporting a file, or republishing results with a scheduled task. You can't see those copies or end them. Live sharing puts that sharing where you can see it, so we recommend it over republishing with a scheduled task:

- **See it:** Each share is listed with its connector, who shared it, and when. You see the artifact's name if you can open it.

- **End it:** End one share, or turn off live sharing for everyone. New data stops loading, and saved results are deleted in most cases.

- **Limit it:** A share runs the queries the sharer approved. Viewers get results, not a login to the source.

- **Log it:** On Enterprise plans, the Compliance API logs who shared which connector.

Keep these limits in mind:

- Editors can share the connectors they have, including tools that change data. Blocked tools don't run. For tools that need approval, the sharer approves the queries up front instead of each time they run.

- Your data source's logs show the sharer, not the viewer. The Compliance API doesn't record which viewer ran a shared query.

- If the sharer chose "Always allow" in chat, Claude can update their share without asking.

- We recommend read-only roles for connectors that people share.

Learn more in **[Get started with Claude Data](https://support.claude.com/en/articles/17454700)**.

## Projects from standalone Claude Design

The standalone version of Claude Design closed on December 14, 2026. From the **Artifacts** tab, users can move or download projects that haven't moved. Keep **Claude Design [standalone]** on in **[Organization settings > Claude Design](https://claude.ai/admin-settings/claude-design)**. While it's off, users can't move or download their projects.

A project or design system that moves to Claude becomes an artifact. To let users move their projects and move their design systems, keep **Artifacts** and **Design systems** on for your organization. On Enterprise plans with custom roles, each user's role needs them too. Learn more in **[Move from standalone Claude Design to Claude](https://support.claude.com/en/articles/17440474)**.

---

## Manage sharing outside your organization

Three separate settings control what users can share outside your organization. Turning on one doesn't turn on the others. The third, **Email invitations within your parent organization**, is for Enterprise plans, and reaches only people in the other organizations under your parent organization. For what users see and which artifacts can't leave your organization, see **[Share artifacts](https://support.claude.com/en/articles/9547008-publish-and-share-artifacts)**.

### External sharing

**External sharing** lets users share artifacts with anyone who has the link.

1. Navigate to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

2. Turn on **External sharing**.

**Important:** Turning **External sharing** off also stops existing public links from working until you turn it back on, except for artifacts you allow individually. It doesn't close legacy artifacts (made in a chat) that someone published before your organization upgraded to the Team plan. Only the person who published one can unpublish it, from the chat where it was made. A copy made with "Make a copy to publish?" follows **External sharing**.

If **External sharing** shows "Restricted," your organization's configuration doesn't allow it, and it can't be turned on. "Allow external sharing" isn't available for single artifacts either.

### Allow external sharing for a single artifact

While **External sharing** is off, you can still let a specific artifact be shared with anyone who has the link.

1. Navigate to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

2. Under **Published artifacts**, find the artifact. It must already be shared with your organization or invited people to appear here.

3. Open the artifact's menu and select "Allow external sharing."

4. Confirm by selecting "Allow external sharing."

The artifact's owner can then share it with anyone who has the link. **External sharing** stays off for every other artifact in your organization.

### Email invitations outside your organization

**Email invitations outside your organization** lets users invite specific people outside your organization to an artifact by email. It's a separate setting from **External sharing**, so turning on one doesn't turn on the other.

1. Navigate to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

2. Turn on **Email invitations outside your organization**.

**Important:** Turning **Email invitations outside your organization** off blocks access for people users already invited, until you turn it back on. Accepted invitations aren't deleted, and pending ones still expire 30 days after they were sent. If **Email invitations within your parent organization** is on, people who meet its conditions keep their access. People who don't meet its conditions can't open the artifact again after a few minutes. If they're signed in to another organization under your parent organization, an artifact they already have open can keep loading its files for up to an hour.

People invited to a doc made with Claude Docs or a sheet made with Claude Sheets can also ask their own Claude to work on it, within the access they were given. What their Claude reads becomes part of a chat in their account, and Claude may save short facts from it to their memory. There’s no separate setting for this: turning **Email invitations outside your organization** off blocks both the people and their Claude from opening the doc or sheet, except for people who keep access through **Email invitations within your parent organization**.

### Email invitations within your parent organization

Available in beta on Enterprise plans.

A parent organization contains your company's organizations. **Email invitations within your parent organization** lets users invite specific people in other organizations under your parent organization to an artifact by email, even when **Email invitations outside your organization** is off. It's off by default.

To turn on **Email invitations within your parent organization**:

1. Navigate to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

2. Turn on **Email invitations within your parent organization**.

The setting appears only if your organization belongs to a parent organization, and you can turn it on only while **Artifacts** is on. If yours is the only organization under your parent organization, this setting has no effect.

Each organization decides for its own artifacts. The setting covers the artifacts your organization owns. To share in both directions, an Owner or Primary Owner of each organization turns it on in their own organization. The invited person's organization isn't asked.

**Who can be invited**

The address is checked when the invitation is sent. The address and the organization are both checked when it's accepted and every time the person opens the artifact.

Both of these must be true:

- **Verified domain:** The person's email address is at a domain your parent organization has verified. The match is exact, so verifying example.com doesn't cover team.example.com. If your parent organization has no verified domain, nobody can be invited this way. Learn more about **[verifying a domain](https://support.claude.com/en/articles/13132885-set-up-single-sign-on-sso#h_dba6dc0ec9)**.

- **Same parent organization:** The person is signed in, with an email address at a domain your parent organization has verified, to another organization under your parent organization.

Someone who is already in your organization is added to the artifact directly and doesn't get an invitation.

**Who can invite, and at what access level**

The artifact's owner and anyone who can edit it can invite people, including invited people who can edit it. The owner is notified when someone else invites a person or changes an invited person's access. On Enterprise plans with custom roles, the person inviting needs the **Artifacts** capability.

Invited people can be given Viewer, Commenter, or Editor access.

**How invited people are treated**

Apart from who can be invited, people invited this way are treated like anyone invited from outside your organization. Learn more about **[what people you invite can do](https://support.claude.com/en/articles/9547008-share-artifacts#h_13ad8c9c2c)**.

- **Finding people:** Names in other organizations aren't suggested. Users type or paste the full email address.

- **Groups:** A group can't be used to share with people in another organization.

- **Limit:** They count toward the limit of 50 invited people per artifact.

- **Connectors:** Parts of an artifact that use connectors don't work for them.

- **Where they're listed:** In the **Share** menu they appear in the list of invited people, below the people in your organization. In **Organization settings > Artifacts**, the artifact is marked **Shared outside**, and you can remove them as described in **[See and remove outside access](#h_929aa51571)**.

- **Copies:** Anyone who accepts an invitation, at any access level, can duplicate most artifacts into their own organization. Your organization doesn't control that copy, and removing the person's access doesn't remove it. They can't duplicate docs, sheets, dashboards, whiteboards, or Motion artifacts.

**What the invited person's organization needs**

People can accept an invitation and open the artifact in a web browser even if **Artifacts** is off in their own organization. To do more than view, they need **Artifacts** turned on in their own organization. Their custom role, if they have one, can also stop them editing or duplicating. While it's off in their organization:

- They can't read or add comments, edit, or duplicate the artifact

- Docs and sheets don't load

Invitations under this setting aren't available to people signed in to an organization with a HIPAA-ready configuration.

**Organizations that can't turn this on**

The organizations that can't invite people outside the organization can't use this setting either. They include those with HIPAA-ready configurations, customer-managed encryption keys (CMEK), education or K-12 terms, organization-wide zero data retention (ZDR), or a hybrid deployment. For most of them, the setting appears but is locked. Organizations with zero data retention (ZDR) for Claude Code can turn it on. ZDR doesn't cover artifacts.

**Turn it off**

**Important:** While **Email invitations outside your organization** is off, turning **Email invitations within your parent organization** off blocks access for people already invited this way. They see "Page not found." New page loads are blocked within a few minutes, usually about one. Live editing in a tab that's already open can continue for up to 15 minutes. Invitations aren't deleted, so access comes back if you turn the setting on again. Pending invitations still expire 30 days after they were sent.

While **Email invitations outside your organization** is on, turning this setting off changes nothing.

### See and remove outside access

1. Navigate to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

2. Under **Published artifacts**, find an artifact marked **Shared outside**.

3. Open the artifact's menu and select "Manage outside access."

4. Select the remove button next to the person, then confirm with "Remove access" or "Remove invitation."

Owners can remove people here but can't change their access level.

### What stays inside your organization

Some artifacts can't leave your organization even with these settings on:

- Artifacts that connect to other websites

- Artifacts with an uploaded file that's still being checked or didn't pass the check

Other artifacts, including docs and artifacts that use connected apps or ask Claude questions, can leave your organization when these settings allow it:

- **By link:** When **External sharing** is on, or you've allowed it for that artifact, anyone with the link can open it. Most artifacts shared this way open without a Claude account or sign-in. Most docs created after 4 PM PT on December 14, 2026 do too. Older docs and all sheets open only for people signed in to Claude. Anyone with the link can only view a doc or sheet, and people who aren't signed in won't see comments, charts, diagrams, or some other parts. Some other artifacts show part or all of their content only after the visitor signs in. A link made with "Share & copy link" on a legacy artifact opens only for people signed in to your organization, even when **External sharing** is on. Connected apps and Claude features don't work for people who open the link from outside your organization or without signing in. Some organizations can't share by link outside the organization, including those with HIPAA-ready configurations.

- **By email invitation:** When **Email invitations outside your organization** is on, people you invite can accept with their own Claude account, even one with a different email address. Anyone with the link in the invitation email can accept it. This setting is on by default on Team plans and off by default on Enterprise plans. Some organizations can't invite people outside the organization, including those with HIPAA-ready configurations, CMEK, education or K-12 terms, organization-wide zero data retention (ZDR), or a hybrid deployment. On Enterprise plans, **Email invitations within your parent organization** allows invitations to people in the other organizations under your parent organization while this setting is off. Organizations that can't invite people outside the organization can't use it either.

To keep artifacts inside your organization, leave **External sharing**, **Email invitations outside your organization**, and **Email invitations within your parent organization** off. An artifact you've allowed individually can still be shared by link. Legacy artifacts that someone published before your organization upgraded to the Team plan also stay public.

Learn more about **[sharing artifacts](https://support.claude.com/en/articles/9547008)**.

---

## Manage Explore (beta)

Explore is where users find artifacts shared in your organization. It's on by default on Team plans and off by default on Enterprise plans. Learn more in **[Manage Explore on Team and Enterprise plans](https://support.claude.com/en/articles/18944548)**.

---

## Let users see who else has an artifact open

**Artifact presence** lets users see who else in your organization has an artifact open, along with live activity in it. Turn it on or off in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

It's on by default on Team and Enterprise plans, and it only applies while **Artifacts** is on for your organization.

**Note:** Turning **Artifact presence** off applies to new page loads right away, and to tabs that are already open within an hour.

---

## Let artifacts use connected apps

**Enable artifact connectors** lets users work with artifacts that read from and write to their connected apps. Each user connects their own apps, even in a shared artifact. The exception is a dashboard shared with live sharing, which shows results from the connection of the editor who shared it. You can turn this on or off for your whole organization, but you can't limit which apps artifacts can reach.

1. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

2. Under **Visuals**, turn on **Enable artifact connectors**.

---

## Control installing artifacts as apps (beta)

You can control apps in two places: organization settings and device policy (MDM). Where they differ, the stricter one applies. When you turn a setting off, apps that are open will close and the programs they started will stop, except in the cases under **Limits** below. Installed apps and the permissions people gave stay, and work again if you turn the setting back on.

### Organization settings (Team and Enterprise plans)

Go to **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**. If these settings aren't there yet, the beta hasn't reached your organization.

| **Setting**                     | **What it allows**                                                                                                                                | **Team default** | **Enterprise default** |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- | ---------------------- |
| **Install as app**              | Users can install artifacts as apps. Requires **Artifacts**.                                                                                      | On               | Off                    |
| **App permissions**             | Apps can ask for notifications, keyboard shortcuts, a menu bar or system tray item, and floating over other windows. Requires **Install as app**. | On               | Off                    |
| **Full access to the computer** | Apps can ask to run programs and to read, change, or delete files without asking each time. Requires **Install as app**.                          | Off              | Off                    |

- A change takes up to about an hour.

- These settings apply only while your organization is selected in Claude. To cover personal accounts on company computers too, use device policy.

- Organizations with customer-managed encryption keys (CMEK) or organization-wide zero data retention (ZDR) start with all three settings off. Zero data retention, organization-wide or for Claude Code, doesn't cover these apps.

- Organizations with HIPAA-ready configurations or a hybrid deployment can't turn them on.

- K-12 organizations can't turn on **Full access to the computer**, and some start with all three settings off.

### Device policy (MDM)

Set a key to `false` (macOS) or DWORD `0` (Windows). The keys apply to every account on the computer, and can only turn features off.

| **Key**                           | **Turns off**                   |
| --------------------------------- | ------------------------------- |
| `isArtifactAppsEnabled`           | Installed apps                  |
| `isArtifactAppPermissionsEnabled` | App permissions and full access |
| `isArtifactAppFullAccessEnabled`  | Full access                     |

- **macOS:** Use the domain `com.anthropic.claudefordesktop` in a computer-level profile. If a computer-level and a user-level profile both set a key, the computer-level value applies.

- **Windows:** Use `HKLM\SOFTWARE\Policies\Claude`. Once `HKLM` holds a Claude value, Claude ignores values under `HKCU`, so keep all your Claude keys in `HKLM`.

- The keys need Claude Desktop 6.6395.1 or later on macOS, and 6.6395.0 or later on Windows. Update before you add them: on Windows, an older version that doesn't know them can turn off computer use.

- Turning a key off takes up to about five minutes. Turning it back on needs a restart of Claude Desktop.

- Setting any key marks the computer as managed. Among other changes, this hides the **Release channel** setting, and turns off some features, such as WSL sessions, unless you allow them.

Learn more about **[Enterprise configuration for Claude Desktop](https://support.claude.com/en/articles/12622667-enterprise-configuration-for-claude-desktop)**.

### Limits

- A computer that's offline can keep its last organization setting.

- A program that an app started can keep running if it separated itself from the app, or when the user selects another organization.

- On Enterprise plans, there's no separate capability for apps. Users in custom roles without the Artifacts capability can't use them.

- Opening an app and access checks are logged as artifact views in the **[Compliance API](https://support.claude.com/en/articles/13015708-access-the-compliance-api)**. Installs, permission answers, what an app does on the computer, and changes to these three settings aren't logged.

- An app owned by another of a user's organizations can't get app permissions or full access until the user selects that organization and installs the app again. App permissions allowed earlier can stay until the app's next version.

- If you limit sign-in to listed organizations (`forceLoginOrgUUID`), an app that was installed before still opens.

---

## Limit access to specific groups on Enterprise plans

On Enterprise plans, custom roles let you turn a feature on for specific groups instead of your whole organization. The organization setting is the main switch, and custom roles are the per-user switches underneath it. If a feature is off at the organization level, no custom role can grant access to it.

The capabilities that cover artifacts are:

| **Capability**             | **What it grants**                                                                                                                                                                          |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Artifacts                  | Creating artifacts from chat on the web and in Claude Desktop, creating and publishing artifacts from Claude Code and Cowork, and sharing chat and Cowork artifacts within the organization |
| Design                     | Starting artifacts from the Design template                                                                                                                                                 |
| Design systems             | Creating and editing design systems                                                                                                                                                         |
| Docs                       | Starting artifacts from the Docs template                                                                                                                                                   |
| Slides                     | Starting artifacts from the Slides template                                                                                                                                                 |
| Claude Design [standalone] | Moving or downloading projects from the standalone version of Claude Design                                                                                                                 |
| Data                       | Starting artifacts from the Data template                                                                                                                                                   |
| Motion                     | Starting artifacts from the Motion template                                                                                                                                                 |
| Sheets                     | Starting spreadsheets with formulas and formatting that they and Claude edit together                                                                                                       |
| Whiteboards                | Starting boards where their team and Claude sketch and arrange ideas together                                                                                                               |

Users without the **Artifacts** capability can still open artifacts shared with them, comment on them, and change their data, at the sharing level they were given, up to Contributor. Contributor lets someone use an artifact, save what they enter in it, and comment, without editing the artifact itself. A user without the capability who was shared as an Editor gets Contributor access at most. They can't create, edit, publish, or share artifacts. They may find "New artifact" grayed out on the web and in Claude Desktop, with the tooltip "Contact your admin to request access to this feature."

Learn more about **[managing custom roles on Enterprise plans](https://support.claude.com/en/articles/13930452)** and **[setting up role-based permissions on Enterprise plans](https://support.claude.com/en/articles/13930458)**.

---

## Manage your organization's design systems

Design systems shared with everyone in your organization are listed in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**, under **Design systems**, with their owner and when they were last updated. Users see these when they start a new artifact, and the default is preselected.

The list can also show a row marked "Unavailable." That design system is usually no longer shared with everyone. Removing its row doesn't change the design system.

To remove the row from the list:

1. Open the row's menu.

2. Choose "Remove from list."

**Important:** Don't use "Delete" to clear a row. It deletes the design system itself.

### Restrict who can manage design systems

In **Artifacts**, any user with access to design systems can create one, share it with specific people, and delete their own, and the owner of a design system can delete it. Only an Owner or Primary Owner can share a design system with everyone in your organization, set the organization default, or delete a design system that’s shared with everyone.

To share someone else’s design system with everyone, an Owner or Primary Owner first needs its creator to invite them in the Share dialog at the highest access level. A design system must be shared with everyone before it can be set as the organization default.

On Enterprise plans, custom roles control who can create design systems. Turn **Design systems** on or off under **Artifacts** in a role’s **Capabilities** tab.

Design systems moved from standalone Claude Design can arrive already shared with everyone. If **Organization-wide sharing** is on, most published design systems that weren't private in the standalone version are shared with everyone in your organization. If your organization's default design system is one of them, it also becomes the default in **Artifacts**, unless you've already set one. A design system that moved while the setting was on stays shared after you turn the setting off. It stays shared until someone who manages it stops sharing it.

Learn more about **[setting up your design system](https://support.claude.com/en/articles/14604397)**.

---

## Usage and billing

Artifacts, including designs, decks, and docs, count toward each user's existing usage limits, shared with the rest of Claude, including Claude Code. There's no separate allowance to provision.

- **Team and seat-based Enterprise plans:** Usage draws from each user's seat usage limits, including session and weekly limits. Admins can purchase **[usage credits](https://support.claude.com/en/articles/12005970)** for users who need more.

- **Usage-based Enterprise plans:** Usage bills from your organization's consumption at standard API rates. Organization, group, and per-user spend limits apply.

### Monitor usage

- **Compliance API:** Artifacts made in conversations and the **Artifacts** tab are recorded at the artifact level. For docs, events for the doc itself are recorded, but activity inside a doc, like edits and comments, isn't recorded yet. Turning **Email invitations within your parent organization** on or off is recorded as an activity, with the setting's value before and after the change.

- **Claude Data:** You can see every shared Claude Data artifact with its owner and visibility. In **Organization settings > Artifacts**, under **Published artifacts**, filter **Type** to **Data**. The Compliance API records when Claude Data artifacts are created, viewed, edited, or deleted, but doesn't include their content. It also records when a live share starts, and when an editor or admin ends one. Shares that end because you turn off live sharing aren't recorded one by one.

- **Claude Whiteboards:** The Compliance API lists whiteboards as artifacts and records who edited a board and when, but not every change. It doesn't include what's on a board.

- **Analytics:** Claude Design analytics cover only the standalone version, which closed on December 14, 2026. They don't include designs made in conversations or the **Artifacts** tab.

Learn more about **[viewing usage analytics for Team and Enterprise plans](https://support.claude.com/en/articles/12883420)**.

---

## Data handling and privacy

When users create designs and docs, they may upload design assets, brand guidelines, screenshots, and other materials.

- Uploaded assets are stored persistently, and fall under the same **[data retention and deletion policies](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data)** as other Anthropic products for organizations.

- A custom retention period set on an Enterprise plan can cover artifacts, including projects and design systems moved from standalone Claude Design. An artifact can be permanently deleted if nobody opens it for that period. For a moved project or design system, the period starts on the day of the move and restarts when someone opens or edits the artifact. Learn more in **[Configure custom data retention controls for Enterprise plans](https://support.claude.com/en/articles/10440198)**.

- Claude Design doesn't currently support data residency requirements.

- Certified queries and live sharing aren't available to organizations with HIPAA-ready configurations. Live sharing also isn't available to organizations with zero data retention (ZDR) or K-12 terms.

- Shared results are stored in the artifact and follow its retention. A duplicate keeps its own copy.

### When someone leaves your organization

Removing someone from your organization, including through your identity provider, removes their access to artifacts at the same time.

When an artifact is shared with a group, access follows current group membership. Someone removed from the group, including through your identity provider, loses access through that group shortly after the change syncs. They keep access if the artifact also reaches them another way, such as being shared with them directly or through another group.

### Organizations with special configurations

- **HIPAA-ready configurations:** An Owner or Primary Owner can turn on Claude Docs, Slides, Design, Data, and Motion in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)** after accepting the terms. These aren't covered under your Business Associate Agreement (BAA), so keep protected health information (PHI) out of them. Sheets and Whiteboards aren't available. Artifacts can't be shared outside your organization: **External sharing**, "Allow external sharing" for a single artifact, **Email invitations outside your organization**, and **Email invitations within your parent organization** are locked, and Owners and Primary Owners can't turn them on. Contributors can't upload files to artifacts. Right now, new artifacts can't use connectors, even when **Enable artifact connectors** is on.

- **CMEK:** Artifacts are available. Labels and Claude's picks on Explore aren't available.

- **Zero data retention (ZDR) for Claude Code:** Artifacts are available in chat and Cowork, and aren't covered by ZDR. They aren't available in Claude Code. Labels and Claude's picks on Explore aren't available.

- **Education and K-12 organizations:** Email invitations aren't available. Labels and Claude's picks on Explore may not be available.

---

## Third-party platform availability

Artifacts are available in Claude on web and desktop, and in Claude Code. In Claude for iOS and Claude for Android, users can ask for an artifact, view the result, and edit docs, decks, designs, and sheets. Artifacts that you share by link aren't available through third-party cloud platforms. Claude Desktop on third-party platforms has live artifacts, and an admin can turn on Design and Slides, which are in beta.

---

## Frequently asked questions

### Do I need to turn a feature on for the whole organization if only some users need it?

Yes. The organization setting must be on before custom roles can control per-user access. If a feature is off at the organization level, no one can use it regardless of their role.

### Can I restrict templates to specific departments?

Yes, on Enterprise plans, with custom roles. Each template has its own capability.

### What's the difference between external sharing and email invitations?

**External sharing** lets users publish an artifact that anyone outside your organization can open with a link. **Email invitations outside your organization** lets users invite named people outside your organization to a specific artifact. **Email invitations within your parent organization** (Enterprise plans) lets users invite named people in the other organizations under your parent organization. Each has its own setting.

### Who can share a design system with everyone, set the default, or delete one?

In Artifacts, an organization Owner or Primary Owner can share a design system with everyone in your organization and set or remove the organization default. Members with the User, Admin, or custom role can't. A design system's owner, normally the person who created it, can delete it, and an organization Owner or Primary Owner can delete one that’s shared with everyone.

### Can users export what they make?

Yes. For more information, refer to **[View and export](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them#h_71205f2c4b)** in **[What are artifacts and how do I use them?](https://support.claude.com/en/articles/17153992)**