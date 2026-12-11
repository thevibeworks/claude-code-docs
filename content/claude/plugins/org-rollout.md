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

# Roll out a plugin to your whole organization

> Get your organization's plugin to members in claude.ai and Cowork and to developers in Claude Code by using organization settings and managed settings together.

You can get your organization's own plugin to every member two ways, and each reaches different people:

* **Organization settings on claude.ai**: members get the plugin on their accounts, where chat and Cowork use it. Plugins you add this way stay private to your organization
* **Claude Code managed settings**: Claude Code installs the plugin on developers' machines

This page is for the person rolling out a plugin their organization built, on a Team or Enterprise plan.

> [!NOTE]
>
> * If you want to list a plugin publicly, see [Publish to the directory](https://claude.com/docs/directory/publish.md)
> * If you haven't built the plugin yet, see [Build your first plugin](https://claude.com/docs/plugins/quickstart.md) and [Plugin structure and testing](https://claude.com/docs/plugins/build.md)

## Choose a rollout route

The table compares organization settings on claude.ai with Claude Code managed settings on who receives the plugin and what each route asks of you.

| | Organization settings on claude.ai | Claude Code managed settings |
| :- | :- | :- |
| Who receives the plugin | Members, on their claude.ai account: in chat, in Cowork, and in Claude Code sessions that sync from that account | Claude Code on every machine that receives the settings |
| Where you set it up | [**Organization settings > Plugins & skills**](https://claude.ai/admin-settings/skills?tab=inventory), or **Plugins** if your organization settings list **Policy** as its own page | Server-managed settings, an MDM policy, or a `managed-settings.json` file |
| What you set | An availability for each plugin, such as **Installed by default** or **Required** | `extraKnownMarketplaces` to register your marketplace and `enabledPlugins` to install plugins from it |
| Access to your repository | Members need none. Organization sync reads the repository through your organization's GitHub or GitLab connection. | Each machine fetches the marketplace itself. For a private Git repository, it uses the Git credentials already on that machine. |
| Which components load | Depends on the surface. See [Plugin feature support across platforms](https://claude.com/docs/plugins/platform-support.md). | Every component |
| Full setup steps | [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md) | [Manage Claude Code plugins for your organization](https://code.claude.com/docs/en/plugins/org) in the Claude Code docs |

A plugin on a member's account reaches Claude Code as a synced plugin in Cowork and in terminal sessions where the member signs in with their claude.ai account on Claude Code v2.1.273 or later. [Plugins synced from claude.ai](https://code.claude.com/docs/en/plugins/loading#synced-plugins) has the sign-in and timing rules. For developers whose terminal sessions don't sync from a claude.ai account, use managed settings.

## Roll out through both routes

Use both routes when the plugin is for people in chat and Cowork and also for developers whose Claude Code sessions don't sync from a claude.ai account.

**1. Lay out the repository as a marketplace**

Put the plugin in a Git repository with a `.claude-plugin/marketplace.json` that lists it. You use the same repository for both routes. [Create a marketplace](https://code.claude.com/docs/en/plugins/create-marketplace) in the Claude Code docs covers the format.

**2. Check the repository against the organization sync rules**

Organization sync is stricter than Claude Code about the repository's visibility and about which plugin source types it accepts, and it rejects a plugin with a top-level `bin/` directory. Check [the plugin sources that organization sync accepts](https://claude.com/docs/plugins/org-sync.md#plugin-sources-that-organization-sync-accepts) before you continue.

**3. Sync the repository from organization settings**

In [**Organization settings > Plugins & skills**](https://claude.ai/admin-settings/skills?tab=inventory), add the repository as [Add your own plugins](https://claude.com/docs/plugins/admin.md#add-your-own-plugins) describes, then [set each plugin's availability](https://claude.com/docs/plugins/admin.md#set-availability). If your organization settings list **Policy** as its own page, do both from **Plugins** instead.

**4. Register the same marketplace in managed settings**

Set `extraKnownMarketplaces` and `enabledPlugins` as [Pre-install and require plugins](https://code.claude.com/docs/en/plugins/org#pre-install-and-require-plugins) describes. To limit developers to your marketplace, see [Restrict what users can install](https://code.claude.com/docs/en/plugins/org#restrict-what-users-can-install).

**5. Confirm on each surface**

* **In claude.ai**: as a member, open [**Customize > Plugins**](https://claude.ai/customize/plugins) and check that the plugin appears there. If the sidebar shows **Plugins** instead, open **Plugins**.
* **On a developer's machine**: start Claude Code and run `/plugin`, which lists the marketplace and the plugin

### If a developer has the plugin from both routes

A developer can end up with the plugin from both routes. Claude Code loads one plugin per name. It loads the copy that managed settings install and reports the synced copy as not loaded, as [Name conflicts](https://code.claude.com/docs/en/plugins/loading#name-conflicts) describes.

## Build one repository for both audiences

One plugin folder can serve both audiences, because each surface skips the components it doesn't load. Check each component you include against [Plugin feature support across platforms](https://claude.com/docs/plugins/platform-support.md) before you promise a behavior to people who only use chat.

## Update a plugin you've rolled out

You release an update by pushing to the repository. How the update reaches people depends on the route.

### Update through organization settings

Organization sync reads the repository's default branch, and members get the new version after the marketplace syncs. It syncs when an Owner selects **Re-sync** or, with **Sync automatically** on, when someone pushes to the default branch. Nothing syncs on a schedule. Tags aren't read, so a tag by itself releases nothing.

**Re-sync** syncs the marketplace now, so members get the version on the default branch without waiting for a push. To re-sync:

**1. Open your marketplaces**

Go to [**Organization settings > Plugins & skills > Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces). If your organization settings list **Policy** as its own page, open **Marketplaces** instead.

**2. Re-sync the marketplace**

Open the menu in the marketplace's row and select **Re-sync**, or **Check for updates** if the menu shows that instead.

**3. Retry if you synced recently**

If you see **You synced recently**, wait the number of seconds the message gives, then select **Re-sync** or **Check for updates** again.

### Update through managed settings

Claude Code refreshes a marketplace and updates the plugins installed from it when auto-update is on for that marketplace. [Set update policy](https://code.claude.com/docs/en/plugins/org#set-update-policy) covers turning it on for your fleet.

If your `plugin.json` sets `version`, raise it with every release, because Claude Code compares it to decide whether an installed plugin has an update.

## Next steps

* [Sync your organization's plugins from a repository](https://claude.com/docs/plugins/org-sync.md): check your repository and plugin sources against the rules organization sync enforces
* [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md): set availability for everyone or for user groups, and control what members can add themselves
* [Manage Claude Code plugins for your organization](https://code.claude.com/docs/en/plugins/org): set the managed-settings keys and deliver them to developers' machines
