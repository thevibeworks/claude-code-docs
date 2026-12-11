# Move from standalone Claude Design to Claude

Claude Design now lives in Claude. The standalone Claude Design site (claude.ai/design) will close on December 14, 2026, and you can still access it until that date. This article explains what's changing and when, how to move your work, and what happens to it.

Claude Design is available on Free, Pro, Max, Ultra, Team, and Enterprise plans.

## What's changing and when

You can keep using the standalone version until it closes on December 14, 2026. Move or download your projects before then.

When you start a new design, design system, or slide deck in Claude, it's created as an artifact.

## What happens to your work

When you move a design system, the original stays in the standalone version. Your chats and comments can't move to Claude, so they stay in the standalone version and are deleted some time after it closes.

**Important:** Design systems that have already moved are read-only for everyone in the standalone version. If you've kept editing one there, those changes didn't move, so make them again in Claude.

## What you need to do

- Move your design systems now.

- On Team and Enterprise plans, ask your organization's owner to set a default design system to get the most out of artifacts.

- Move the projects you want to keep. See **[What happens to your projects](#h_1d425b60a1)**.

- If you're a Team or Enterprise owner, check that artifacts and design systems are turned on. On Enterprise plans, design systems are off by default.

---

## Move your design systems

**Note:** Design systems move the same way as projects. Each design system's owner can move it, or an owner of your organization can move everything at once. With the HIPAA-ready configuration, design systems move only when an Owner or Primary Owner uses "Move everything." See **[What happens to your projects](#h_1d425b60a1)**.

- Each design system keeps its owner and the people it's shared with. If the owner has left your organization, the Primary Owner becomes its owner.

- Empty design systems aren't moved, and neither are ones made from a built-in starter theme, even if you've edited them.

**Important:** If **Organization-wide sharing** is on, most published design systems that aren't private are shared with everyone in your organization. They also appear in each person's design system menu. On individual plans, nothing is shared.

If the setting is off during the move, what moves arrives shared only with its owner and the people added by name. Turning the setting on later doesn't share it.

To keep one design system from being shared with everyone, turn off "Published" in the standalone version before the design system moves. Once it moves, the design system is shared only with its owner and the people added to it by name. Turning off "Published" after the move doesn't change anything in Claude. Keep your organization's default design system published.

If a design system moved while the setting was on, it stays shared after you turn the setting off. It stays shared until someone who manages it stops sharing it.

If a design system isn't shared with everyone after the move, an Owner or Primary Owner can share it. If that Owner didn't create the design system, its creator must first invite them in the Share dialog at the highest access level.

## After the move

Your moved design systems appear in the design system menu when you make designs and slide decks in Claude. To see them all, choose "View design systems" from the Claude Design menu on the **Artifacts** page (called **Library** for some accounts).

Owners can set your organization's default design system here. Open a design system's menu and choose "Set as default." Click a design system's name to open it.

A moved design system keeps its files as they were, and Claude can use it right away. Its page shows only the overview and files. Pages in the design system show as code instead of running.

People who can edit it see "Finish setting up," which asks Claude to reorganize the files so you can preview and edit sections.

**Important:** You can't undo "Finish setting up," and your own navigation or interactive pages may not come back as they were. Download a copy from the standalone version first.

Learn more about **[getting started with Claude Design](https://support.claude.com/en/articles/14604416-get-started-with-claude-design)**.

### If a design system can't move

The results of the move list the design system with a short reason.

Anyone who can edit the design system can fix problems with its files or size. If you can't edit it, ask its owner.

If you can't open a design system, it shows as "Private," with no name or owner. This applies to Owners too. Ask the people in your organization to check their own design systems.

"View last move" in the Claude Design menu shows the most recent organization-wide move, however long ago it ran. A reason listed there may be out of date.

**To fix a design system:**

1. Open the design system in the standalone version.

2. Click "Check" on the **Check whether this design system can move to Claude** card.

3. Fix the files the check lists, using the table below.

4. Click "Check again" until it says "Nothing found in the way."

5. Move the design system the same way you move a project. See **[What happens to your projects](#h_1d425b60a1)**.

| **What the check says**              | **What to do**                  |
| ------------------------------------ | ------------------------------- |
| Too large for an artifact            | Shrink or remove them           |
| With a name an artifact can't use    | Rename them                     |
| A kind an artifact can't hold        | Convert or remove them          |
| Can't go in a design system artifact | Remove them                     |
| Can't be opened                      | Save them again, or remove them |
| With characters that can't be read   | Fix or remove them              |
| Contents missing                     | Remove them                     |

If the whole design system is too large, the card says "It's too large. Make it smaller." instead of listing files. Remove files you don't need, then check again.

**Note:** The `uploads` folder often contains duplicate files, so it's an easy place to start trimming down a design system.

Some reasons need an Owner of your organization to fix them. For example, **Design systems** is off for your organization, or the design system owner's role doesn't include design systems. Once they're fixed, move the design system again.

Sometimes the card says "Can't move this design system" without saying why. If this happens, click "Download design system" to keep a copy of its files. You can click "Check again" later, and if it still can't move, let us know. See **[Get help](#h_5acf964297)**.

### If a design system has already moved

A later move doesn't update a design system that has already moved. Moving many projects at once, including with "Move everything," skips it, even after its artifact is deleted.

**Important:** Deleting a moved design system's artifact in Claude removes its link, version history, comments, and any changes or sharing made in Claude. Don't delete the artifact in any of these cases. If you do, the design system can't be moved again.

- The design system's owner has left your organization.

- Someone other than the owner would do it. An admin or the Primary Owner can delete the artifact but can't move the design system.

- **Artifacts**, **Design systems**, or **Claude Design** is off for your organization or for the owner's role, or a payment is past due.

- You're on the Free plan.

- Your organization has the HIPAA-ready configuration.

If you're not sure, contact us before you delete anything.

## What happens to your projects

Until they're moved, your projects stay in the standalone version and keep working until it closes. The **Artifacts** page in Claude also lists up to 300 of your most recent ones, and they open in the standalone version.

When you move a project to Claude, it becomes an artifact.

- On Team and Enterprise plans, artifacts also need to be on for your organization. On Enterprise plans with custom roles, your role needs them too.

- Organizations with customer-managed encryption keys (CMEK) can move individual projects, lists of projects, design systems, or everything at once. Standalone Claude Design doesn't support CMEK, and its data might not be encrypted under your key. Once a project moves to Claude, CMEK applies to it the same way it applies to artifacts you create in Claude.

- Organizations with the HIPAA-ready configuration can move projects once an owner turns on **Artifacts** and **Design**. Moved projects and design systems aren't covered under your Business Associate Agreement (BAA), so keep protected health information (PHI) out of them. See **[For Team and Enterprise owners](#h_821522af39)**.

- Organizations with zero data retention (ZDR) for Claude Code can move projects once an owner turns on artifacts. ZDR doesn’t cover artifacts. If artifacts stay off there, download your projects before the standalone version closes.

To move a project:

1. Open the project in the standalone version at claude.ai/design. Only the project's owner can move it.

2. Start the review from the pop-up or from the banner at the top of the project.

3. Read the review. It lists what moves, anything that will work differently, and what stays behind. You can also download a copy as a .zip file. Then confirm the move.

4. Keep the tab open until the move finishes.

5. Open the project in Claude. It's now an artifact on the Artifacts page.

After the move, the copy in the standalone version is read-only for everyone, and this can't be undone. Your chats and comments stay in that copy, where you can read them until the standalone version closes. Most sharing carries over.

To move several projects at once:

1. Open the **Artifacts** page in Claude on the web. If you belong to more than one Claude organization, make sure the right one is selected first.

2. Click "Move" in the **Claude Design lives here now** banner, or "Move your projects" above your list.

3. If you see neither, open the Claude Design menu and choose "Move from standalone…" or "Move." To open the menu, click the "…" button on the **Design** tile. If there's no Design tile, click the "…" button at the top right of the page.

Most people get a list of their own projects, templates, and design systems to choose from.

On Team and Enterprise plans, Owners and the Primary Owner see three choices:

- "Choose projects" and "Move all your projects" cover only what you own.

- "Move everything" covers your whole organization's projects, templates, and design systems. If a move of everything has already run and some items were left behind, the option reads "Move what's left."

If you don't see "Move everything," check that you're an Owner or the Primary Owner, and that **Claude Design** and **Artifacts** are both turned on in **Organization settings**. Only an Owner or the Primary Owner can start it, not an Admin.

Most projects keep their owner, and private projects stay private. If a project's owner has left your organization, it goes to an owner of your organization, usually the Primary Owner, and Claude shows that person a list called "Projects moved to you." Anything that can't move stays in the standalone version, and the results say why. Before December 14, 2026, download anything that can't move. As with any move, the standalone copies of moved projects become read-only for everyone.

**Important:** If your organization has a retention period that covers artifacts, a project or design system that moves, or has already moved, to Claude can be permanently deleted if nobody opens it for that period. The period starts on the day of the move and restarts when someone opens or edits the artifact. Learn more in **[Configure custom data retention controls for Enterprise plans](https://support.claude.com/en/articles/10440198)**.

### Before you delete a moved project

If you delete a moved project's artifact in Claude, links to it stop working. Anything that existed only in the artifact is lost, including changes, comments, and sharing set in Claude.

If someone else owns the artifact, such as your Primary Owner when the project's owner has left, deleting it means the project can't be moved again. Only the read-only copy in the standalone version and its download are left.

Moving several projects at once, including with "Move everything," skips a project that has already moved, even after its artifact is deleted.

## If a project can't move

Most projects move whole. If something is in the way, that project doesn't move, and nothing in it changes. When you move one project, the review says why. When you move several, the results say why. Templates follow the same steps.

**If some files can't move**

The review says how many files can't move. To see each file and the reason, open "Stays here." If you started the move from the Artifacts page in Claude, open "Left out" instead.

Then choose one:

- **Fix the files first.** Click "Cancel," fix the files in the standalone version, then start the review again. Fixing files requires a paid plan.

- **Move without them.** Click the button with the file count, such as "Move without 3 files." Everything else in the project moves.

**Important:** Files you leave behind can't be moved later. They stay in the read-only copy in the standalone version and are deleted some time after it closes. They're included when you download the project as a .zip file. If you need them, download the project from the standalone version before it closes. To see which files were left out, open the moved project in Claude and look under "Left out" in its "Move report." See **[What happens to my originals after the standalone version closes?](#h_4178c05253)**

Before you fix files, download the project so you keep a copy of anything you remove. Then use this table:

| **Reason**                         | **What to do**                                                        |
| ---------------------------------- | --------------------------------------------------------------------- |
| Too large for an artifact          | Shrink or remove them. The list shows each file's size and the limit. |
| With a name an artifact can't use  | Rename them                                                           |
| A kind an artifact can't hold      | Convert or remove them                                                |
| Can't be opened                    | Save them again, or remove them                                       |
| With characters that can't be read | Fix or remove them                                                    |
| Can't go in an artifact            | Remove them                                                           |

A file can be up to 32 MB. If a file and a folder have the same name, rename or delete the file. The project can't move until you do. If a project is too large, the list can show files in your uploads folder marked "Duplicate." Each is an exact copy of another file that moves, so you can move without it.

If the project can't move even without those files, the banner at the top of the project says "This project can't move yet." To fix it:

1. Click "See what's in the way."

2. Fix what's listed.

3. Click "Check again."

**If you're moving several projects**

Projects with files in the way stay in the standalone version, and the rest move. The results list them under **Can move without some files**.

- To keep those files, open each project in the standalone version and fix the files first.

- To move without those files, check which projects are selected, then click "Move without those files."

If you've closed the results, look for the notice about projects that didn't move. You'll find it on the **Artifacts** page in Claude and on the home page of the standalone version, with a button such as "Review 3 projects."

After "Move everything," an Owner or the Primary Owner can move everyone's projects without those files. Use this last.

**Important:** This leaves those files out for good, including in private projects. The projects' owners aren't asked and don't get a message. They may want to fix their files first, so tell them first.

1. After people fix their files, click "Move what's left" in the banner or in the Claude Design menu on the Artifacts page, and let that move finish.

2. In the results, open "Can't move in full yet."

3. Click "Move without those files."

**If the reason isn't a file**

The review or the results say what's wrong and what to do next. For example:

- **Artifacts**, **Design**, or **Design systems** are off for your organization, or your role doesn't include them. Ask an owner of your organization. See **[For Team and Enterprise owners](#h_821522af39)**.

- The whole project is too large: it has more than about 4000 files or 1 GB. Download a copy, remove files you don't need, then start the move again.

- You've reached a limit on artifacts in Claude. Deleting artifacts you don't need may make room, but everything in them is lost. Then start the move again.

- Billing for your account or organization needs attention. On Pro or Max plans, fix your billing, then start the move again. On Team or Enterprise plans, ask an owner of your organization.

- Another move may already be running. Wait for it to finish. Then check whether the project is already in Claude before you start again.

- Nothing has been made in the project yet. Empty projects don't move.

If there's nothing you can fix, click "Download project" to keep a copy of its files. Then let us know. See **[Get help](#h_5acf964297)**.

## What isn't carried over

These stay in the standalone version and are deleted some time after it closes, per our **[data retention practices](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)**:

- Your chats with Claude

- Comments on your projects and design systems

Pages you published with "Publish as artifact" are artifacts in Claude, so closing the standalone version doesn't affect their links. Temporary public links expire on their own in about an hour.

**Important:** Downloads don't include your chats or comments. Save anything you need from them before the standalone version closes.

## What works differently after a move

Your files come with a moved project, but some things work differently in Claude:

- **Toolbar:** A moved project opens one page at a time, with no canvas. It has no drawing or insert tools. The bar at the bottom has only **Comment** and **Ask Claude**. **Pages**, **Export**, and **Properties** are at the top. For the full canvas and its tools, convert the page as described below.

- **Editing by hand:** Pages built in React or plain HTML open and run. You can't edit them by hand in the **Properties** or **Code** panel. If you can edit the project, open the page and click "Convert to Artboards." Some pages show "Convert to Slides" or "Convert to Doc" instead. If there's no button, ask Claude in a chat to rebuild the page as a new design. Either way, Claude makes a new artifact and leaves the page as it is. Behavior such as sorting may not carry over, so try one page first. The button works best on a computer, using Chrome, Edge, or Claude Desktop. This counts toward your usage limits.

- **Presenting:** A moved slide deck has a play icon at the top right that presents it full screen in a computer's browser. There's no presenter view. Other moved pages have no full-screen mode.

- **Links:** Click links right on the page. There's no Play mode. Links pause while **Properties** or comments are open. These links don't open:

  - Links to files that aren't pages, like Excel or PDF

  - Some links that jump to a spot on the same page

- **Pages and files:** Pages in folders and other files are under **All project files** in the **Pages** menu. A project with no page opens on a blank page, and its files are there too. To delete a page, open the **Pages** menu, click "…" next to the page, and choose "Delete." This can't be undone.

- **Your templates:** A moved template arrives like any other project and isn't listed as a template. To start from it, duplicate it.

- **Local folders:** You can't attach a local folder on the web. Use Claude for Mac, Claude for Windows, or Claude Code instead.

- **Videos from other websites:** Videos embedded with the Google Drive, Vimeo, or Loom player can play on the page for people signed in to Claude who can open the video. Other embedded content, such as YouTube videos or Google Slides, doesn't. In most cases, a link shows in its place and opens it in a new tab. With the HIPAA-ready configuration, videos from other websites, including YouTube, don't play on the page. Videos uploaded to the project aren't affected. Pictures linked from other websites don't show, so add them to the project. Video files up to 32 MB move with the project.

- **Exports:** To export every page in one file, choose "All pages (.pdf)" or "All pages (.png)" in the **Export** menu. Keep the tab on screen until it finishes. HTML exports include only the page you have open. To get every file, choose "Entire project (.zip)."

- **Video export:** On an animation page, click the download icon and choose "Video (.mp4)." The export pauses while the tab is in the background. If your browser can't export video, try Chrome on a computer.

- **Project rules:** A project's CLAUDE.md file moves with the project, but Claude doesn't follow it automatically. Tell Claude the rules in the chat, or ask it to read the file.

- **Changes on several pages:** If your project has several pages, name the page you want Claude to change. If pages share a style or script file, a change to that file shows on all of them.

## Claude Code and the MCP server

After the standalone version closes on December 14, 2026, you can't read or change its projects through any of these:

- Its MCP server

- A `/design-login` sign-in

- `/design-sync`

`/design-sync` can publish your design system to Claude instead. It needs Claude Code version 2.1.329 or later, running on your own computer.

The close doesn't affect using `/design` in Claude Code to create new designs as artifacts in Claude.

---

## For Team and Enterprise owners

Claude Design in Claude depends on artifacts. If artifacts are off for your organization, people can't create designs in Claude or move anything, and they won't see the "Claude Design lives here now" banner.

To check your settings, navigate to **[Organization settings](https://claude.ai/admin-settings/artifacts)**[> **Artifacts**](https://claude.ai/admin-settings/artifacts):

| **Setting**                                    | **What it's for**                                     | **Default**                                 |
| ---------------------------------------------- | ----------------------------------------------------- | ------------------------------------------- |
| **Artifacts**                                  | Everything below depends on it                        | On                                          |
| **Design systems**, under **Templates**        | Moving design systems and creating new ones           | On for Team plans, off for Enterprise plans |
| **Design** and **Slides**, under **Templates** | Creating new designs and slide decks in Claude        | On                                          |
| **Organization-wide sharing**                  | Sharing moved work with everyone in your organization | On                                          |

On Enterprise plans with custom roles, each role also needs these permissions, which the role editor lists under **Artifacts**. This lets you turn on artifacts for just the people who use Claude Design. A design system can't move if its owner's role doesn't include design systems.

While **Design systems** is off, design systems don't move. "Move everything" still moves projects and templates.

After an Owner turns on **Design systems**, go to the Artifacts page. Click "Move what's left" in the banner, or choose it from the Claude Design menu.

While the **Design systems** setting is off, no one can pick a design system for new decks, designs, or chats, and no default applies. Nothing is deleted, and existing design systems still open from their links. If your organization uses the HIPAA-ready configuration, existing design systems don't open until the setting is turned back on. Custom roles control who can create and move design systems. Custom roles don't hide design systems that are shared with everyone in your organization.

If your organization's default design system moves and is shared with everyone, it also becomes the default in Claude. This doesn't apply if you've already set a default there.

Organizations with zero data retention (ZDR) for Claude Code can move projects once an owner turns on artifacts, which are off until then. ZDR doesn’t cover artifacts, so moved projects are kept until deleted unless your organization has a retention period that covers artifacts. If you leave artifacts off, people can download their projects before the standalone version closes. See **[Can I download all my projects?](#h_a676b76d76)**

Organizations with the HIPAA-ready configuration can move projects once an owner turns on **Artifacts** and **Design**. Projects arrive private to their owner, and design systems move only when an owner also turns on **Design systems** and moves everything. For these organizations, this replaces what the rest of this article says about sharing and about who can move design systems. An owner can turn on Claude Docs, Slides, Design, Dashboards, and Motion in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)** after accepting the terms. These artifact types, moved projects and design systems, and standalone Claude Design aren't covered under your BAA, so keep PHI out of them.

If the standalone version of Claude Design is off, an Owner turns it on in **Organization settings > Claude Design**. While it's off, no one can move or download projects. If your organization uses custom roles, each person's role also needs **Claude Design [standalone]**.

### Before you click "Move everything"

A move can't be undone. Check these first:

- **Roles:** On Enterprise plans with custom roles, each project owner's role needs **Artifacts**. If they own a design system, their role also needs **Design systems**. With the HIPAA-ready configuration, each project owner's role needs **Design** too. If a role is missing something, that person's projects and design systems stay in the standalone version until the role is fixed.

- **Design systems:** Turn on **Design systems** if you want design systems to move.

- **Sharing:** Review **Organization-wide sharing**. If it's off when the move runs, work arrives shared only with its owner and the people added by name. If it's on, a published design system that isn't private can arrive shared with everyone. To review these first, open the **Design systems** tab in the standalone version in list view and check the **Published** column.

- **Your organization:** Tell people before you start. Their standalone copies become read-only, including private ones. While the move runs, they can't move several projects at once.

After you fix roles or files, click "Move what's left" in the banner or in the Claude Design menu on the **Artifacts** page. It skips anything that's already moved. If someone rebuilt a project by hand in Claude, the original still moves as a separate artifact, and the rebuilt one doesn't change.

If someone's role loses **Artifacts** after the move, nothing is deleted. They can still open their projects from a link, export them, and delete them. They can't edit them, change sharing, or use Claude on them until their role has **Artifacts** again.

---

## Frequently asked questions

### Why is a project read-only in the standalone version?

It has most likely moved to Claude. If so, the banner at the top of the project says it moved. Its owner may have moved it, or someone may have moved it with other projects, for example with "Move everything." After a move, the copy in the standalone version is read-only for everyone, and work continues in Claude.

To keep working, click "Open in Claude" in the banner:

- If Claude says "This artifact is private," click "Request access." If there's no "Request access" button, ask an admin in your organization.

- If the banner names someone to ask, ask that person to share the artifact with you.

If there's no banner, you may only have view access, or your individual plan may have ended. If your plan has ended, you can still move your own projects to Claude, download them, or delete them. To download them, see **[Can I download all my projects?](#h_a676b76d76)**

In the read-only copy, you can still:

- **Read its chats and comments.** Open the project from the home page of the standalone version. A link to the project usually opens the artifact in Claude instead.

- **Download its files.** Click "Export," or click "Share" if you own the project and it's still shared. Then choose "Project HTML." For a slide deck, it's under "More formats." You get a .zip file with every file in the project, including any that didn't move.

If you own the project, you can also:

- **Change sharing (Team and Enterprise plans).** Use "Share" to remove people, lower their access, or turn off its link. This isn't available for design systems. To add someone, share the artifact in Claude.

- **Delete the copy.** This also deletes everyone's chats and comments in it and any files that didn't move. It can't be undone, and you can't move the project to Claude again later. The artifact in Claude isn't affected.

Nobody can edit the copy, chat with Claude in it, upload files, add comments, or duplicate it.

Everything you can still do in the copy keeps working until the standalone version closes. See **[What happens to my originals after the standalone version closes?](#h_4178c05253)**

### What happens to my originals after the standalone version closes?

Your originals stay in the standalone version until it closes on December 14, 2026, and moved ones are read-only. Anything left there is deleted some time after it closes, per our **[data retention practices](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)**, so move or download what you want to keep before December 14.

### What if the owner of a design system or project has left my organization?

When it moves to Claude, your organization's Primary Owner becomes its owner.

### What if a project's owner is away, such as on leave?

Only the owner can move the original project on its own, and it can't be given to someone else. If you can open the project in the standalone version, you can move a copy instead. Open the menu next to the project's name, choose "Duplicate project," and then move your copy. You own the copy, so share it again in Claude. Make the copy before the original moves, because a moved project can't be duplicated in the standalone version.

"Move everything" also moves the original. It stays with its owner as long as they're still a member of your organization and their role includes **Artifacts**. If they were removed by mistake, add them back with the same email before the move. If they've left your organization, the project usually goes to the Primary Owner.

### Can an owner of my organization see everyone's projects and who owns them?

Not in the standalone version or the move results. In the results of a move, work you can't open shows as "Private," and project rows don't name an owner.

"Move everything" still moves private work. But downloads don't include other people's private projects. To reach everyone, ask people in your organization to check their own projects in the standalone version before December 14, 2026.

### Why can't I open the standalone version before December 14?

The standalone version may be off for your organization or missing from your role. This can happen after your organization upgrades from a Team plan to an Enterprise plan. An Owner can turn it on in **Organization settings > Claude Design**. If your organization uses custom roles, the Owner also adds **Claude Design [standalone]** to your role. While it's off, you can't move or download your projects.

### Can I download all my projects?

To download every project you own, click "Download" on the home page of the standalone version, then click "Download everything." The download includes your files but not your chats or comments. With the HIPAA-ready configuration, download projects one at a time instead:

1. Open the project in the standalone version.

2. Click "Share" (or "Export," if the project has already moved), then choose "Project HTML." For a slide deck, it's under "More formats."

3. Keep "Project archive" selected and click "Export."

You get a .zip file with every file in the project. It's free and doesn't count toward your usage limits.

## Get help

If something didn't come over right, your original is still in the standalone version. Please let us know if your design system can't move and there's no way for you to fix it. Learn more about **[how to get support](https://support.claude.com/en/articles/9015913-how-to-get-support)**.