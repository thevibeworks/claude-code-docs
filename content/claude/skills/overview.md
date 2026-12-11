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

# Skills overview

> Find, turn on, and use skills: directories of instructions, scripts, and resources that Claude loads to handle specific tasks

Skills are directories containing instructions, scripts, and resources that Claude dynamically loads to handle specific tasks. Each skill has a `SKILL.md` file that defines when it should be activated and what instructions Claude should follow.

This page is for people who want to find, turn on, and use skills in Claude.

> [!NOTE]
>
> * Skills are available on [Free, Pro, Max, Ultra, Team, and Enterprise plans](https://claude.com/pricing). They run in Claude's code sandbox, so **Code execution and file creation** must be on. On Free, Pro, Max, and Ultra plans, turn it on under [**Settings > Capabilities**](https://claude.ai/settings/capabilities), where it can also be named **Create and edit files**
> * On Team and Enterprise plans, **Cloud code execution and file creation** and the switch for plugins and skills must be on for your organization. If you can't find skills, ask an Owner to turn on both under [**Policy** in **Organization settings**](https://claude.ai/admin-settings/skills?tab=policy)
> * On Enterprise, if you have [custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans), at least one of them must also include **Code execution and file creation**
> * If you want to write a skill of your own, see [Create custom skills](https://claude.com/docs/skills/how-to.md)

For the steps, go to [Find, turn on, and use skills](#find-turn-on-and-use-skills).

## Understand how skills work

Claude doesn't read every skill in full at the start of a conversation. It works through three stages:

* **Knows what's available**: Claude sees each skill's name and one-line description
* **Loads the one that fits**: when your request matches a description, Claude reads that skill's `SKILL.md` instructions
* **Opens extra files only when needed**: if the instructions point to scripts or reference files, Claude opens them at that point

A skill's description matters because Claude sees it before using the skill.

## Find, turn on, and use skills

You find, turn on, and use skills in claude.ai or the Claude desktop app.

> [!WARNING]
>
> The most significant risks of using skills are prompt injection, which allows Claude to be manipulated to execute unintended actions, and data exfiltration, caused by malicious package code or prompt-injected data leaks. Only install skills from trusted sources. For more information, see the [security considerations for code execution](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude#h_27fc9da35e).

**1. Open your skills**

In claude.ai, go to [your skills](https://claude.ai/customize/skills/yours). In the desktop app, select [**Customize**](https://claude.ai/customize) in the sidebar, then **Skills**, or select **Plugins** if the sidebar shows that instead. To add a skill that isn't in your list, [browse the directory](https://claude.ai/customize/skills) and select **Add** on the skill.

**2. Turn a skill on**

Skills someone shares with you, and skills you upload yourself, aren't reviewed by Anthropic. A skill's instructions and any scripts it carries run as part of your conversation, so open the skill and read its `SKILL.md` and files before you use it. To turn it on, select **Turn on** or **Enable** on the skill's row or in its three-dot menu, whichever your list shows. You can also open the skill and turn it on with the switch or the **Enable** button at the top of its page, whichever it shows.

On an Enterprise plan, a skill that someone shares with you can arrive turned on, and a notice in claude.ai tells you so. [What the people you share with get](https://claude.com/docs/plugins/share.md#what-the-people-you-share-with-get) covers when. If you don't want Claude to use the skill, turn off the switch at the top of its page, or turn the skill off from its menu if the page has no switch.

**3. Use it in a conversation**

Describe your task, and Claude loads a skill that's turned on when the task matches the skill's description. To pick one yourself, type `/` in the message box and select the skill.

Skills you install from the directory are view-only. You can use them, but you can't edit their contents. If you want to change how a skill works and its menu shows **Download**, download a copy, modify it, and [upload it as your own](https://claude.com/docs/skills/how-to.md#upload-the-skill).

Skills that come inside a plugin turn on and off with the plugin. Manage them from the plugin's page in [your plugins](https://claude.ai/customize/plugins/yours).

On Team and Enterprise plans, a skill's page can also show **Adoption** and **Activity** figures for how much your organization has used it. On those plans, when you open the skill from your own list, the page can also show a **You** figure for your own runs. [How a plugin is used in your organization](https://claude.com/docs/plugins/overview.md#track-plugin-usage-in-your-organization) explains each one.

### Remove a skill

You can remove a skill you no longer want from [your skills](https://claude.ai/customize/skills/yours).

> [!NOTE]
>
> Before you select **Remove** or **Delete**, check what it does to each of these skills:
>
> * **A skill you created or uploaded**: removing the skill deletes it, and anyone you shared the skill with loses it too. To keep a copy you can upload again, first open the menu at the top of the skill's page and select **Download**
> * **A skill someone shared directly with you**: removing the skill turns it off. The skill stays in your list so that you can turn it on again
> * **A skill you added from the directory**: removing the skill takes it off your list. You can add the skill back later

On the **Plugins** page, while a skill you created or uploaded is on, its menu has **Disable**, which turns the skill off, and **Delete**, which deletes it. While a skill someone shared directly with you is on, its menu has **Disable** in place of **Remove**.

To remove a skill, follow these steps:

**1. Open the skill**

In claude.ai, go to [your skills](https://claude.ai/customize/skills/yours). In the desktop app, select [**Customize**](https://claude.ai/customize) in the sidebar, then **Skills**, or select **Plugins** if the sidebar shows that instead. Then open the skill.

**2. Select Remove or Delete**

Open the menu at the top of the skill's page and select **Remove** or **Delete**, whichever it shows. You can't remove a skill that's part of an installed plugin, or one your organization requires or manages.

**3. Confirm**

In the dialog, select **Remove** or **Delete**.

## Types of skills

The skills available to you come from several sources:

* **Anthropic skills**: pre-built skills for creating Excel, Word, PowerPoint, and PDF documents that activate automatically when relevant
* **Partner skills**: skills from Anthropic's partners, built to work with their MCP connectors
* **Organization-provisioned skills**: skills that an Owner on a Team or Enterprise plan deploys organization-wide
* **Custom skills**: skills you create for specialized workflows, such as generating emails, applying brand guidelines, and integrating with your issue tracker

> [!NOTE]
>
> Custom skills don't move when you migrate a personal account to a Team or Enterprise organization, so download any you want to keep before you migrate. For more information, see [What moves when you migrate](https://support.claude.com/en/articles/9267400-move-your-personal-claude-account-to-a-team-or-enterprise-organization#h_4e63ef6e87).

## Compare skills with other features

| Feature | Purpose |
| - | - |
| **Skills** | Task-specific procedures that Claude loads when a request matches |
| **[Plugins](https://claude.com/docs/plugins/overview.md)** | Packages that contain several skills together with connectors, commands, and agents, so that you add them as one unit |
| **[Projects](https://support.claude.com/en/articles/9517075-what-are-projects)** | Background knowledge that's always loaded in that project's chats |
| **[MCP connectors](https://claude.com/docs/connectors/getting-started.md)** | Connections that let Claude reach external services and data |

## Use skills beyond Claude

Skills follow the [Agent Skills specification](https://agentskills.io/specification), an open standard, so a skill you write for Claude also works in other tools that adopt the specification.

## Next steps

* [Create custom skills](https://claude.com/docs/skills/how-to.md): create, structure, and test your own skill
* [Plugins](https://claude.com/docs/plugins/overview.md): add a plugin that bundles skills with connectors and commands
* [Skills in Claude Code](https://code.claude.com/docs/en/skills): create, install, and invoke skills from the Claude Code CLI
* [Skills in the Microsoft 365 add-ins](https://claude.com/docs/office-agents/connectors-and-skills.md#skills): use your skills while you work in an add-in
