---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Manage plugins for your organization

> Control which plugins members of your Team or Enterprise organization can use in claude.ai and Cowork: see what you have, add your own, and set availability.

Owners of a [Team or Enterprise](https://claude.com/pricing) organization decide which plugins members can use in claude.ai and Cowork from [**Organization settings > Plugins & skills**](https://claude.ai/admin-settings/skills). You set each plugin's availability: hidden, available for members to install, installed for everyone, or required. You can also add your organization's own plugins from a GitHub or GitLab repository or a zip file.

This page is for Owners, and for Enterprise members whose role includes managing the organization's plugins.

> [!NOTE]
>
> * If you set plugin policy for the Claude Code command line, see [managed settings](https://code.claude.com/docs/en/plugins/org) in the Claude Code docs
> * If you want one plugin to reach members in claude.ai and Cowork and developers in the Claude Code command line, and need to decide between this page and managed settings, or use the two together, see [Roll out a plugin to your whole organization](https://claude.com/docs/plugins/org-rollout.md)
> * If you run Claude Desktop on your own model provider, see [MCP, plugins, skills, and hooks](https://claude.com/docs/third-party/claude-desktop/extensions.md)

To start, go to [**Plugins & skills** or **Plugins**](https://claude.ai/admin-settings/skills?tab=inventory) in **Organization settings**. From there you can [review what your organization has](#review-your-organization%E2%80%99s-inventory), [set each plugin's availability](#set-availability), or [add your organization's own plugins](#add-your-own-plugins).

## Find your organization's plugin settings

On Team and Enterprise plans, Owners and Primary Owners manage your organization's plugins in **Organization settings**. On Enterprise, members whose custom role includes viewing or managing the organization's libraries can open these settings too. That permission is the **Libraries** row in the roles editor at **Organization settings > Roles**.

Tell which layout **Organization settings** has by what it lists:

* **A Plugins & skills page**: tabs such as **Inventory**, **Marketplaces**, **Requests**, and **Policy**
* **A Library group**: separate pages such as **Plugins**, **Marketplaces**, **Requests**, and **Policy**. The **Plugins** page lists what the **Inventory** tab lists on the **Plugins & skills** page
* **A Skills page beside Plugins and Marketplaces pages**: an earlier layout, whose pages and controls can differ from the ones in the other two layouts

On the **Plugins & skills** page or in the **Library** group, the links to these settings open the matching tab or page.

The role labeled **Admin** in your members list doesn't include these settings. With a role that only views libraries, you see them without the **Add** menu or **Add plugins** button and without the availability settings.

### Inventory

The [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab, or the **Plugins** page, lists your organization's plugins and skills and who can use each one. This is where you [review what you have](#review-your-organization%E2%80%99s-inventory), [set availability](#set-availability), and [add your own plugins](#add-your-own-plugins).

### Marketplaces

The [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) tab or page lists the repositories and catalogs your organization's plugins come from, with the sync status of each one. This is where you [re-sync a marketplace, turn on automatic sync, or remove a source](#manage-synced-marketplaces).

### Organization skills

The **Organization skills** tab holds skills your organization uploaded that haven't moved into the **Inventory** tab yet. It appears while your organization has some.

### Requests

The [**Requests**](https://claude.ai/admin-settings/skills?tab=requests) tab or page lists plugins and skills that members have asked to publish to your organization. This is where you [approve or deny them](#review-plugins-that-members-publish).

### Policy

The [**Policy**](https://claude.ai/admin-settings/skills?tab=policy) tab holds the switches for what members can do themselves: [create and add their own](#control-what-members-add-themselves), [share with each other](#let-members-share-plugins-with-each-other), and [publish to the organization](#review-plugins-that-members-publish). It also holds the **Skill and plugin security scanning** switch, which turns on the [security scan](https://claude.com/docs/plugins/scanning.md) whose result the **Inventory** tab shows, and the switch that [turns plugins and skills off for everyone](#turn-plugins-and-skills-off-for-everyone).

## Review your organization's inventory

The [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab, or the **Plugins** page, lists the skills and plugins your organization governs in one table. The table includes what your organization uploaded or syncs from a marketplace, plugins from Anthropic's catalogs, which are Anthropic's default marketplaces, and what members created for themselves or shared.

Each row has these columns. Read across a row to see where an item came from and who has it:

* **Name**: the item's name, and for an item a member created, who created it
* **Source**: the marketplace or repository the item comes from, or **Member** for an item a member created
* **Security scan**: the result of the item's security scan. You see this column when [security scanning](#policy) is on. Otherwise the column is **Version**.
* **Capabilities**: the connectors and tools the item uses
* **Audience**: who can use the item, such as everyone or specific groups
* **Users (30d)**: how many people in your organization used the item in the last 30 days

Use the controls above the table to narrow it to the items you're looking for:

* **Search by name**: find an item by its name
* **Source**: show items from your organization's marketplaces, from Anthropic, or from members
* **Audience**: show items by who can use them
* **Add filter**: filter by **Author** to show one person's items. On the **Inventory** tab, you can also filter by **Type** to show only skills or only plugins
* **Sort**: order the table by **Newest**, **Name A–Z**, or **Most users**

### Open an item's page

Select a row to open the item's page. For an item your organization uploaded or syncs, the page shows:

* The item's availability and any group settings, which [Set availability](#set-availability) and [Limit to user groups on Enterprise](#limit-to-user-groups-on-enterprise) describe
* What the item connects to
* The item's versions, each with its date, who added it, and how it arrived, such as a GitHub push or an upload. To see what changed, open a version's menu and select **Compare with current**. To go straight to the versions from the table, open the menu at the end of the item's row and select **Version history**

The item's page shows this information in one of two forms:

* **Opened from the Inventory tab**: the item's page has sections such as **Connectors & tools** and **Version history**
* **Opened from the Plugins page**: the item's page shows the same information on tabs

When the item's security scan warns, fails, or couldn't run, a notice on the page gives the result and the reason. To run the scan again, open the menu on the item's page and select **Retry scan**.

To add a version of an item your organization uploaded, open the item's menu and select **Upload new version**. To remove an item your organization uploaded, use the delete option in the same menu.

For an item a member created for themselves, the page shows who created it, who they've shared it with, and any request to publish it.

### Roll back to an earlier version

For an item your organization uploads, you can make any earlier version the one members get:

**1. Open the item's version history**

Go to the [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab of **Plugins & skills**, or to the **Plugins** page, in **Organization settings**. Open the menu at the end of the item's row and select **Version history**. The version members get now is marked **Current**.

**2. Compare the earlier version**

To see what an earlier version changes, open that version's menu and select **Compare with current**.

**3. Revert to the version**

Open the menu of the version you want, select **Revert to this version**, and confirm.

Members then get that version, and **Current** moves to it. Reverting deletes nothing, so every version stays in the list. To go forward again, open a newer version's menu and select **Make this the current version**.

Reverting isn't available for an item synced from a repository. Fix the plugin in the repository and push to the default branch. Then open the marketplace from [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) in **Organization settings** and select **Re-sync**, or **Check for updates** if the button shows that instead. [Update through organization settings](https://claude.com/docs/plugins/org-rollout.md#update-through-organization-settings) has the steps.

While the repository is being fixed, you can [set the plugin's availability](#set-availability) to **Not available**. Members stop seeing the plugin and Claude stops loading it for them, including members who had it installed. On Enterprise, a group's own **Group access…** setting replaces the organization-wide one for that group's members, as [Limit to user groups on Enterprise](#limit-to-user-groups-on-enterprise) explains. Set any group that has one for this plugin to **Not available** as well. Set the availability back when the fix has synced. Don't use **Delete source** on the marketplace for this, because it permanently deletes every plugin in that marketplace for every member.

### Remove a file or sensitive information from all versions

Uploading a fix or reverting doesn't remove a file, because every version is kept. To remove the file, delete the plugin and add it again.

> [!WARNING]
>
> If the file contained a password or key, change that first, since people may already have a copy.

To replace a plugin your organization uploaded, follow these steps:

**1. Delete the plugin**

Go to the [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab of **Plugins & skills**, or to the **Plugins** page, in **Organization settings**. Delete the plugin from the menu at the end of its row.

**2. Upload the fixed plugin**

Upload the fixed plugin, as [Add your own plugins](#add-your-own-plugins) describes.

**3. Set its availability again**

[Set the plugin's availability](#set-availability) again, including any [group settings](#limit-to-user-groups-on-enterprise). Until you do, it uses the marketplace's **Default access**.

If a synced plugin is the only one in its marketplace, removing its entry deletes nothing. Instead, open the marketplace's menu in [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) and use the delete option, such as **Delete source**. Then [connect the fixed repository](https://claude.com/docs/plugins/org-sync.md) and set availability again.

To replace any other plugin synced from a repository, follow these steps:

**1. Remove the plugin's entry**

Remove the plugin's entry from `marketplace.json`, then [sync the marketplace](#manage-synced-marketplaces).

**2. Check that the plugin is gone**

Check that the plugin is gone from the [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab or the **Plugins** page.

**3. Add the fixed plugin back**

Add the fixed plugin back to `marketplace.json` and sync again. Then check its [availability](#set-availability) and any [group settings](#limit-to-user-groups-on-enterprise).

If you can't delete the plugin yet, [set it to **Not available**](#set-availability) for everyone, including [groups with their own setting](#limit-to-user-groups-on-enterprise). This hides it from members but doesn't delete anything. A plugin that an admin [added in Claude Tag](https://claude.com/docs/claude-tag/admins/add-connections.md#attach-plugins) can still load when Claude works in a Slack channel.

## Control which plugins members get

You set a plugin's availability, add your own plugins, manage synced marketplaces, decide what members can add, share, and publish, and set availability for user groups, all in **Organization settings**.

### Set availability

A plugin's availability decides whether members can see the plugin, install it if they want it, get it installed automatically, or must keep it on. In the plugin's row menu, this setting is labeled **Default access**. To set it:

**1. Open Inventory or Plugins**

Go to the [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab of **Plugins & skills**, or to the **Plugins** page, in **Organization settings**.

**2. Open the plugin's menu**

Open the menu at the end of the plugin's row.

**3. Select Default access**

Select **Default access**.

**4. Choose a value**

Choose **Not available**, **Available to install**, **Installed by default**, or **Required**. If the menu shows **Available** and **Added by default**, those are **Available to install** and **Installed by default**.

The product shows the availability setting under other labels too: **Audience** in the table and **Group access…** for a user group.

Each availability value decides what members see and whether they can remove the plugin:

| Setting | What members see | Can members remove it |
| :- | :- | :- |
| **Not available** | Nothing; the plugin is hidden and can't be installed, though a plugin that an admin [added in Claude Tag](https://claude.com/docs/claude-tag/admins/add-connections.md#attach-plugins) can still load when Claude works in a Slack channel | Not applicable |
| **Available to install** | The plugin is listed for members to find, and they install it if they want it | Yes |
| **Installed by default** | The plugin is already installed for every member | Members can turn it off |
| **Required** | The plugin is installed and always on | No; members can't turn it off or remove it |

> [!NOTE]
>
> These settings apply to the whole plugin, not to one version. When you change a plugin from **Not available** to another setting, or give more groups access, the members who gain access can also open its earlier versions, including versions added while it was hidden. To take something out of every version, see [Remove a file or sensitive information from all versions](#remove-a-file-or-sensitive-information-from-all-versions).

Availability doesn't add a plugin's bundled connectors. If a plugin you install by default or require includes a connector, an Owner also adds that connector in [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors), and members then connect it with their own account.

You can set availability for plugins your organization owns and for plugins from Anthropic's catalogs. An item a member created for themselves has no availability setting.

In Claude Code sessions that sync the member's account plugins, a required plugin stays on as well. [Choose a rollout route](https://claude.com/docs/plugins/org-rollout.md#choose-a-rollout-route) says which sessions sync, and [Control which synced plugins load](https://code.claude.com/docs/en/plugins/loading#control-which-synced-plugins-load) in the Claude Code docs covers what the member sees there.

### Add your own plugins

Adding a plugin or skill of your own puts it on the **Inventory** tab or the **Plugins** page, private to your organization, where you then [set its availability](#set-availability) for members. To add one:

**1. Open Plugins & skills or Plugins**

Go to [**Plugins & skills** or **Plugins**](https://claude.ai/admin-settings/skills?tab=inventory) in **Organization settings**.

**2. Choose the source**

On the **Plugins & skills** page, select **Add**, then choose where the plugin or skill comes from:

* **Upload a skill** or **Create a skill**: one skill for your organization
* **Upload a plugin**: a plugin zip
* **Create a plugin**: a plugin you write in the browser
* **Sync from GitHub** or **Sync from GitLab**: a [plugin marketplace](https://code.claude.com/docs/en/plugins/create-marketplace) repository that contains your plugins
* **Add marketplace**: another source of plugins, such as one of Anthropic's catalogs

On the **Plugins** page, select **Add plugins**, then choose where the plugin or skill comes from:

* **Upload a file**: a plugin zip or a skill file
* **Create a plugin**: a plugin you write in the browser
* **Sync from GitHub** or **Sync from GitLab**: a [plugin marketplace](https://code.claude.com/docs/en/plugins/create-marketplace) repository that contains your plugins
* **Browse Anthropic sources**: one of Anthropic's catalogs

Where **Organization settings** has the **Plugins** page, add another marketplace with **Add marketplace** on the **Marketplaces** page.

A marketplace you add appears in [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces), and its plugins appear on the **Inventory** tab or the **Plugins** page. Adding plugins here doesn't publish them anywhere.

[Sync your organization's plugins from a repository](https://claude.com/docs/plugins/org-sync.md) covers the repository requirements for syncing, the GitLab setup, and how members receive the plugins without needing access to the repository themselves.

### Manage synced marketplaces

The [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) tab or page in **Organization settings** lists each marketplace your organization's plugins come from, with its sync status and its number of items. Select a marketplace to open its page, where these controls decide when it syncs and what availability its plugins start with:

* **Re-sync**: sync the marketplace now. If the button shows **Check for updates** instead, select that. A marketplace syncs when you select this button or, with **Sync automatically** on, when someone pushes to the repository's default branch. Nothing syncs on a schedule. The same action is also in the marketplace's row menu on the **Marketplaces** tab or page
* **Sync automatically**: start a sync when someone pushes to the repository's default branch. It's in the **Sync** section, and it requires a webhook on the repository
* **Default access**: the availability for every plugin from this marketplace that doesn't have its own setting, including plugins added to it later. For Anthropic's directory, the choices are **Not available** and **Available to install** only

If a sync fails, the marketplace's page shows the date and the reason, with a **View affected items** link when the sync skipped any plugins.

#### Remove one of Anthropic's sources

You can remove a catalog source, such as Anthropic's directory or a partner catalog, so that members no longer see plugins from it:

**1. Open Marketplaces**

Go to [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) in **Organization settings**.

**2. Find the catalog's row**

Find the row that shows **Catalog** under its name. Its **Sync** column reads **Managed by Anthropic**, or **Managed by** the partner's name for a partner catalog.

**3. Remove it from the organization**

Open the menu at the end of the row and select **Remove from organization**.

**4. Confirm**

In **Remove source**, select **Remove**.

To add the source back, go to [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) in **Organization settings**, then:

* **On the Marketplaces tab of Plugins & skills**: select **Add**, then **Add marketplace**, then **Browse Anthropic sources**, and select **Add** next to the source
* **On the Marketplaces page**: select **Add marketplace**, then **Browse Anthropic sources**, and select **Add** next to the source

### Control what members add themselves

Members can add plugins of their own from **Add** on [their plugins](https://claude.ai/customize/plugins/yours): a marketplace by URL, an uploaded file, **Create a plugin**, or **Create with Claude**. The setting that lets members create skills also controls those options.

Go to [**Organization settings > Plugins & skills > Policy**](https://claude.ai/admin-settings/skills?tab=policy) and turn **User-created skills** on or off. When **User-created skills** is off, members can't upload or create skills, and the plugin options don't appear in their **Add** menu. If your organization settings list **Policy** as its own page instead, open **Policy** and turn **Members can create plugins** on or off.

> [!NOTE]
>
> On Enterprise, a member with [custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans) also needs the **Create skills** capability in at least one of those roles. To set it, go to [**Organization settings > Roles**](https://claude.ai/admin-settings/roles) and open a role's **Capabilities** tab. A role can't grant a capability that's off for the organization.

For the Claude Code command line, the counterpart is managed settings. [Restrict what users can install](https://code.claude.com/docs/en/plugins/org#restrict-what-users-can-install) in the Claude Code docs covers those keys.

### Restrict which marketplaces can be added

You can limit which Git repositories your organization's plugin marketplaces come from with an allowlist, a blocklist, or both. No list is set by default. After you set one, Claude checks each Git repository that someone adds as a marketplace in claude.ai, and refuses a repository the lists don't permit, except Anthropic-built marketplaces. A repository on both lists is refused.

> [!NOTE]
>
> In claude.ai, some things aren't checked against the lists, such as these:
>
> * **Anthropic-built marketplaces**: the ones listed under **Browse Anthropic sources**. To take one out of your organization, see [Remove one of Anthropic's sources](#remove-one-of-anthropic%E2%80%99s-sources)
> * **Marketplaces you already have**: a marketplace added before you set or changed the lists stays in place
> * **Uploaded plugins**: to stop members uploading plugins, turn off [**User-created skills** or **Members can create plugins**](#control-what-members-add-themselves), which also removes the other plugin options from their **Add** menu

To set the lists, go to [**Organization settings > Claude Code**](https://claude.ai/admin-settings/claude-code) as an Owner and add `strictKnownMarketplaces` (the allowlist), `blockedMarketplaces` (the blocklist), or both under **Managed settings**. For a GitHub repository, add an entry such as `{ "source": "github", "repo": "your-org/approved-plugins" }`.

If your Enterprise organization uses [group configurations](https://code.claude.com/docs/en/server-managed-settings#give-groups-different-settings), put the lists in every group configuration and in the catch-all.

> [!WARNING]
>
> Claude Code applies the same lists to its own marketplaces, including Anthropic's official one. A plugin that a member installed there from a marketplace the lists don't permit stops loading. To keep the official marketplace, see [Allow the official marketplace and your own](https://code.claude.com/docs/en/plugins/org#allow-the-official-marketplace-and-your-own) in the Claude Code docs.

If you set these keys in a settings file on a computer instead, they apply to Claude Code on that computer and not to claude.ai. To use both keys for the command line, see [Restrict what users can install](https://code.claude.com/docs/en/plugins/org#restrict-what-users-can-install) in the Claude Code docs.

When Claude refuses a marketplace, the person adding it sees one of these messages:

* **A member who adds one from [their plugins](https://claude.ai/customize/plugins/yours)**: **This marketplace isn't on your organization's approved list. Contact your administrator to get it approved.** or **Your organization has blocked this marketplace. Contact your administrator.**
* **You or another manager, when you use Sync from GitHub or Sync from GitLab in Organization settings**: a message that names the repository and the list that refused it

### Turn plugins and skills off for everyone

You can turn plugins and skills off for your whole organization. Turning them off changes what members get:

* **claude.ai**: members can't add or use plugins, and your organization's own skills are off as well. On **Customize > Plugins**, or **Plugins** if the sidebar shows that instead, members see a notice that Skills is turned off, such as **Skills must be enabled in order to use plugins.**
* **Cowork**: tasks on members' computers start without plugins, including plugins members added to Cowork themselves, and without the skills that sync from claude.ai
* **Code tab**: sessions in Claude Desktop start without the plugins and skills that sync from your organization and members' accounts. Plugins a member installed with Claude Code on their own computer still load.
* **Claude Code**: the command line stops loading the plugins it syncs from members' claude.ai accounts
* **Claude Science**: the app stops getting your organization's plugins and the skills from claude.ai, as [Organization skills](https://claude.com/docs/claude-science/admin-controls.md#organization-skills) in the Claude Science docs describes
* **Hooks**: when a plugin stops loading, its [hooks](https://code.claude.com/docs/en/hooks) stop running too, even for a plugin you set to **Required**

To stop only the sync into Claude Code, set `syncClaudeAiPlugins` to `false` in Claude Code managed settings instead. That stops the sync into the Claude Code command line and the **Code** tab of Claude Desktop, and leaves plugins on in claude.ai and Cowork. [Control which synced plugins load](https://code.claude.com/docs/en/plugins/loading#control-which-synced-plugins-load) in the Claude Code docs covers that setting.

> [!WARNING]
>
> When you turn plugins and skills off, Claude Desktop may remove the synced plugins and skills it saved on members' computers, along with any changes members made to them. Removal can include plugins your organization installs by default or requires, and plugins members installed or uploaded to their own accounts. When you turn plugins and skills back on, those plugins and skills download again, but the changes don't come back.

To turn plugins and skills off:

**1. Open Policy**

Go to [**Policy** in **Organization settings**](https://claude.ai/admin-settings/skills?tab=policy). If **Organization settings** lists **Plugins & skills** or **Skills**, **Policy** is a tab on that page. Otherwise, **Policy** is a page under **Library**.

**2. Turn off plugins and skills**

Turn off the switch for plugins and skills.

To turn plugins and skills back on, turn the switch back on in [**Policy** in **Organization settings**](https://claude.ai/admin-settings/skills?tab=policy).

### Let members share plugins with each other

Members can share a plugin they made with specific people without involving you. In [**Organization settings > Plugins & skills > Policy**](https://claude.ai/admin-settings/skills?tab=policy), **Skill sharing** controls whether members can share skills and plugins they made with specific people in your organization. On Enterprise, **Share with groups** lets them share with user groups as well, and it needs **Skill sharing** on too. If your organization settings list **Policy** as its own page instead, open **Policy**, where these switches are named **Members can share plugins with each other** and, on Enterprise, **Members can share plugins with groups**. [Share a plugin with specific people](https://claude.com/docs/plugins/share.md#share-a-plugin-with-specific-people) covers what members and recipients see.

On Enterprise, a member with [custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans) also needs these capabilities, which you set on each role's **Capabilities** tab in [**Organization settings > Roles**](https://claude.ai/admin-settings/roles):

* **To share with people**: **Share skills and plugins with org members**
* **To share with groups**: both **Share skills and plugins with org members** and **Share skills and plugins with groups**

### Stop sharing by a member who left

When someone leaves your organization, the items they shared keep working for the people they shared them with. The **Inventory** tab or the **Plugins** page shows a notice with the number of former members who still share items. To end that sharing:

**1. Open the review**

Go to the [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab of **Plugins & skills**, or to the **Plugins** page, in **Organization settings**. Select **Review** in the notice.

**2. Stop sharing**

Select a person in the list of former members, then select **Stop sharing** for an item, or stop sharing all of that person's items at once.

**3. Confirm**

Confirm. Everyone the item is shared with loses access right away.

You can also open a former member's item from the **Inventory** tab or the **Plugins** page and select **Stop sharing** or **Delete** on its page.

### Review plugins that members publish

Members on Team and Enterprise plans can publish a plugin they made to your organization's library with **Publish to org** on the plugin's page. You decide whether that's allowed and whether each request waits for your approval. [Publish a plugin to your organization](https://claude.com/docs/plugins/share.md#publish-a-plugin-to-your-organization) covers the member's side.

#### Set the publishing policy

The **Publishing** setting decides whether members can publish to your organization and whether each request waits for review. Set it under [**Policy** in **Organization settings**](https://claude.ai/admin-settings/skills?tab=policy). Owners and Primary Owners can change it, and on Enterprise so can members whose custom role includes managing the organization's libraries. The same setting covers skills and plugins, and it has these values:

| Publishing | What members can do |
| :- | :- |
| **Requires review** | Submit a plugin for review. Nothing reaches other members until a reviewer approves the request. |
| **Open** | Publish without review. Where your organization scans what members publish, the plugin goes live after the security scan passes. |
| **Off** | Nothing. **Publish to org** doesn't appear for members, and requests that were already waiting are hidden until you turn publishing back on. |

If nobody in your organization has chosen a **Publishing** value, your plan's default applies:

* **Team**: **Open**
* **Enterprise**: **Requires review**, or **Open** for some organizations

#### Review a request

Under **Requires review**, nothing reaches other members until a reviewer approves the request. To approve or deny a request, you need to be an Owner or Primary Owner. On Enterprise, a member whose custom role includes managing the organization's libraries can review requests too.

Requests to publish wait under [**Requests** in **Organization settings**](https://claude.ai/admin-settings/skills?tab=requests). You can't review a request you submitted yourself. A pending request that looks similar to other items in your organization is tagged **Possible duplicate**, and its review page lists up to three similar items, each with a **Compare** link.

To review a request:

**1. Open the request**

Open the request to see what the member submitted.

**2. Approve or deny**

Select **Approve** or **Deny**. You can't select **Approve** while the request's security scan is pending, or when the scan failed or couldn't run.

**3. Set availability or give a reason**

If you approve, choose the plugin's availability, as [Set availability](#set-availability) describes.

If you deny, enter a reason, which the member sees on their plugin's page. A denial closes that request, and the member can revise the plugin and submit a new one.

A plugin that a member published appears on the **Inventory** tab with your organization's other plugins. You [set its availability](#set-availability) there, and you can delete it from its menu.

### Limit to user groups on Enterprise

On Enterprise plans, you can give a user group its own availability for a plugin. For example, one team gets a plugin installed by default while the rest of the organization doesn't see it.

User groups are the ones listed at **Organization settings > Groups**. They sync from your identity provider through SCIM, or you add one there with **Add group**. If your organization has no groups, the picker shows **No groups in this organization.**

To set availability for a group, you need to be an Owner or Primary Owner, or hold a custom role with **Libraries** set to **Can manage** and **Identity & Access** set to **Can view**. Then:

**1. Open Inventory or Plugins**

Go to the [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab of **Plugins & skills**, or to the **Plugins** page, in **Organization settings**.

**2. Open the plugin's menu**

Open the menu at the end of the plugin's row. **Default access** is the availability for the whole organization.

**3. Select Group access**

Select **Group access…**.

**4. Choose the group and its availability**

Choose a group and the availability for it.

When a member falls under more than one setting for a plugin, these rules decide which one applies:

* **Group over organization**: the setting you choose for a group replaces the organization-wide setting for that group's members, even when the group's setting is stricter. A member who is only in a group set to **Not available** doesn't get a plugin that's **Required** organization-wide. You can also set a group to **Installed by default** or **Required** for a plugin that's **Not available** organization-wide
* **Several groups**: when a member is in several groups with different settings for a plugin, the most permissive setting applies, in this order: **Required**, **Installed by default**, **Available to install**, **Not available**

On a Team plan, which has no group setting, you can pilot a plugin with a few people before everyone gets it: with [**User-created skills** or **Members can create plugins**](#control-what-members-add-themselves) on, upload the plugin to your own account from [your plugins](https://claude.ai/customize/plugins/yours) with **Add > Upload plugin**. Then [share it with specific people](https://claude.com/docs/plugins/share.md#share-a-plugin-with-specific-people). When the pilot is done, add it for the organization and set its availability.

## Track usage in your organization

Members on Team and Enterprise plans see usage figures on a plugin's or skill's own page, as [how a plugin is used in your organization](https://claude.com/docs/plugins/overview.md#track-plugin-usage-in-your-organization) describes. The [**Inventory** tab or the **Plugins** page](https://claude.ai/admin-settings/skills?tab=inventory) in **Organization settings** adds one view across all of them. To find which items people use, read the **Users (30d)** column or sort by **Most users**:

* **Users (30d)**: the number of distinct people in your organization who used the item in the last 30 days. A dash means there's no data for the item, not that nobody used it
* **Most users**: a **Sort** option that puts the most-used items first

From the **Inventory** tab, an item's page also shows **Users (30d)** and **Activity (30d)**, the number of times the item was used in the last 30 days. These are the same figures members see when they open the item themselves.

## Related organization controls

You control connectors, Claude Code policy, monitoring, and directory submissions separately from plugin availability, and directory review is described with the submission pages:

* [Roll out a plugin to your whole organization](https://claude.com/docs/plugins/org-rollout.md): reach members in claude.ai and Cowork and developers in the Claude Code command line with one plugin
* [Manage Claude Code plugins for your organization](https://code.claude.com/docs/en/plugins/org): allowlist marketplaces, force-install plugins, and turn account sync on or off for the command line with managed settings
* [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors): choose which connectors members can add, including a plugin's bundled connectors
* [Monitoring](https://claude.com/docs/cowork/monitoring.md): export members' Cowork activity to your OpenTelemetry collector
* [Prepare for review](https://claude.com/docs/directory/publish.md#prepare-for-review): how Anthropic checks plugins listed in the directory, with automated validation and a security scan on every version and a person reviewing each new listing, for when you're deciding whether to keep the directory as a source
* [Publish to the directory](https://claude.com/docs/directory/publish.md): submit a plugin for a public listing through the developer portal, which the **Directory** item in organization settings opens for members with permission to submit
