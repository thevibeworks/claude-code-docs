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

# Share a plugin with teammates

> Share a plugin you made with specific people in your Team or Enterprise organization, or publish it to your organization's library.

On a Team or Enterprise plan, you can get a [plugin](https://claude.com/docs/plugins/overview.md) you made to other people in your organization. You share it with specific people yourself, or you publish it to your organization's library, where an Owner decides who can find and install it.

This page is for someone on a Team or Enterprise plan who created or uploaded a plugin, for example with [Create a plugin with Claude](https://claude.com/docs/plugins/create-with-claude.md).

> [!NOTE]
>
> * If you're an Owner reviewing what members publish, see [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md)
> * If you want a wider audience than your organization, see [Plugin structure and testing](https://claude.com/docs/plugins/build.md) and [Publish to the directory](https://claude.com/docs/directory/publish.md)

To give the plugin to people you name, go to [Share a plugin with specific people](#share-a-plugin-with-specific-people). To reach the whole organization, go to [Publish a plugin to your organization](#publish-a-plugin-to-your-organization).

## Share a plugin with specific people

On a Team or Enterprise plan, you can give a plugin you created or uploaded to specific people in your organization yourself. You don't need an Owner, and nothing is published or reviewed.

### Choose how to distribute a plugin

You can get the plugin to specific people, to your organization's library, to someone outside your organization, or to a wider audience:

* **Share**: specific people in your organization get the plugin from you directly
* **Publish to org**: the plugin goes to your organization's library, where an Owner decides who can find and install it. See [Publish a plugin to your organization](#publish-a-plugin-to-your-organization)
* **The plugin file**: someone in another organization or on a personal plan adds the `.plugin` file or a zip of the plugin with [**Add > Upload plugin**](https://claude.com/docs/plugins/overview.md#upload-a-plugin-file). It becomes a separate plugin on their account
* **A marketplace or the directory**: for a wider audience, put the plugin in a Git repository as a folder, as [Plugin structure and testing](https://claude.com/docs/plugins/build.md) describes, then share it through [your own marketplace](https://code.claude.com/docs/en/plugins/create-marketplace) or [the directory](https://claude.com/docs/directory/publish.md)

### Share the plugin

When you share a plugin, each person you name gets it in their list of plugins. To share with specific people:

**1. Open the plugin and select Share**

Open the plugin from [your plugins](https://claude.ai/customize/plugins/yours) in claude.ai or the desktop app, and select **Share** at the top of its page. The plugin's menu in your plugins list has the same **Share** item.

**2. Add people**

Add each person by name or email address, then confirm the share.

### What the people you share with get

**Share** reaches only members of your organization, and the people you share with can use the plugin but not change it:

* **Who you can share with**: members of the organization you're in. If you enter the email address of someone who isn't a member yet, they're invited to join your organization first, where your organization lets members send invitations. On Enterprise, where an Owner has turned on **Share with groups**, you can also add a user group. To reach someone in another organization or on a personal plan, send them the plugin file instead. **Share** has no option for the whole organization. To reach everyone, [publish the plugin to your organization](#publish-a-plugin-to-your-organization)
* **What they see**: a notice in claude.ai that you shared the plugin, and the plugin listed among their plugins
* **What stays off**: these shares stay turned off until the person turns them on:
  * **On a Team plan**: anything you share
  * **On an Enterprise plan**: a plugin with more than one skill, or with commands, agents, hooks, or connectors
  * **Through a user group**: anything that reaches the person only through a user group
* **What can arrive turned on**: on an Enterprise plan, [a skill you share on its own](https://claude.com/docs/skills/how-to.md#share-or-package-your-skill) can arrive turned on for a person you name, even where your list shows the skill as a plugin. This requires [security scanning](https://claude.com/docs/plugins/admin.md#policy) to be on for your organization, and the skill's scan to pass with no warning. Their notice then says that the skill is on, and they can turn it off
* **What they do**: if the plugin is turned off, open it and turn it on. When the plugin includes something that runs on their computer, such as a local MCP server or a hook, Claude asks them to confirm first
* **What they can change**: nothing in the plugin. They can view it, turn it on or off, and use it. It stays in their list for as long as you share it
* **Your later edits**: people who have the plugin turned on get your new version wherever they use Claude, including chat on the web. A new version can turn the plugin off for them, for example when it adds a hook. They can turn it back on
* **Connectors**: your connector sign-ins aren't shared. Each person adds or connects the plugin's connectors with their own account, as [Bundled connectors](https://claude.com/docs/plugins/overview.md#bundled-connectors) describes
* **The link**: **Copy link** in the share dialog copies a link to the plugin's page, which only people you've shared the plugin with can open. When a published copy is available to everyone in your organization, **Copy link** copies a link to that copy instead, which anyone in your organization can open

### Stop sharing a plugin

When you stop sharing a plugin with someone, the plugin stops loading for them. To stop sharing, select **Share** again and remove the person from the list of people with access.

### If you can't share a plugin

You can share only a plugin you created or uploaded yourself, not one you added from a marketplace or that your organization provides. If **Share** appears on any other plugin, it only copies a link to the plugin's page or shows who has access. On your own plugin, these are the cases where you can't share:

* **The share dialog says "Direct sharing is turned off for your organization"**: sharing between members is off for your organization or for your role. Ask an Owner to turn it on, and point them to [Let members share plugins with each other](https://claude.com/docs/plugins/admin.md#let-members-share-plugins-with-each-other). Until an Owner turns it on, you can open **Share** to remove people, but you can't add anyone
* **Share is missing and plugins and skills are turned off for your organization**: ask an Owner to turn them on, and point them to [Turn plugins and skills off for everyone](https://claude.com/docs/plugins/admin.md#turn-plugins-and-skills-off-for-everyone)
* **Share is missing or only copies a link, and the plugin hasn't passed your organization's security scan**: you can't share it while the scan runs, after the scan blocks it, or when the scan can't finish
* **You're on a personal plan**: sharing with specific people needs a Team or Enterprise plan. **Share** either offers an upgrade to a Team plan or doesn't appear

## Publish a plugin to your organization

Publishing puts your plugin in your organization's library, where an Owner decides who can find and install it. It's available on Team and Enterprise plans, and whether you can do it depends on the **Publishing** setting an Owner has chosen for your organization.

Sharing reaches only the people you name and needs no approval. Publishing can reach the whole organization, and under the **Requires review** setting it waits for an Owner to approve it. If you can approve what members publish, your own plugin can skip that review.

To publish, open the plugin from [your plugins](https://claude.ai/customize/plugins/yours) and select **Publish to org** at the top of its page. This is what happens next under each **Publishing** setting:

* **Requires review**: you submit the plugin for review and propose how it installs for members: **Available to install**, **Installed by default**, or **Required**. The version you submit is frozen, so edits you make afterward aren't part of the request. The reviewer sees your proposal and can change it before approving. An Owner approves or denies it, and you can't approve your own submission. You get the decision by email
* **Open**: the plugin is published without review. Where your organization scans what members publish, it goes live after the security scan passes
* **Off**: your organization doesn't accept plugins from members, and **Publish to org** doesn't appear on your plugin

On a Team plan, the **Publishing** setting is **Open** unless an Owner has changed it. [Review plugins that members publish](https://claude.com/docs/plugins/admin.md#review-plugins-that-members-publish) lists the default for each plan.

You see the result on the plugin's own page, which shows whether the submission is waiting for review, denied, or published:

* **While it's waiting**: you can withdraw it from the plugin's page
* **If it's denied**: the page shows the date and the reviewer's reason, and **Publish to org** is available again so that you can revise the plugin and submit a new request
* **After a version is published**: later edits reach your organization only when you publish again

## Next steps

* [Create a plugin with Claude](https://claude.com/docs/plugins/create-with-claude.md): make a plugin in claude.ai or the desktop app with Claude's help
* [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md): if you're an Owner, turn sharing and publishing on or off for members
* [Plugin structure and testing](https://claude.com/docs/plugins/build.md): write the plugin as a folder for a marketplace or the directory
