> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Skills overview

> Find, turn on, and use skills: directories of instructions, scripts, and resources that Claude loads to handle specific tasks

Skills are directories containing instructions, scripts, and resources that Claude dynamically loads to handle specific tasks. Each skill has a `SKILL.md` file that defines when it should be activated and what instructions Claude should follow.

This page is for people who want to find, turn on, and use skills in Claude.

> [!NOTE]
>
> * Skills are available on [Pro, Max, Ultra, Team, and Enterprise plans](https://claude.com/pricing). They run in Claude's code sandbox, so **Code execution and file creation** must be on. On Pro, Max, and Ultra plans, turn it on under [**Settings > Capabilities**](https://claude.ai/settings/capabilities), where it can also be named **Create and edit files**
> * On Team and Enterprise plans, ask an Owner to turn on **Code execution and file creation** under **Organization settings > Capabilities**
> * If you want to write a skill of your own, see [Create custom skills](https://claude.com/docs/skills/how-to.md)

For the steps, go to [Find, turn on, and use skills](#find-turn-on-and-use-skills).

## Understand how skills work

Claude doesn't read every skill in full at the start of a conversation. It works through three stages:

* **Knows what's available**: Claude sees each skill's name and one-line description
* **Loads the one that fits**: when your request matches a description, Claude reads that skill's `SKILL.md` instructions
* **Opens extra files only when needed**: if the instructions point to scripts or reference files, Claude opens them at that point

A skill's description matters because it's the only part Claude sees before deciding to use the skill.

## Find, turn on, and use skills

You find, turn on, and use skills in claude.ai or the Claude desktop app.

**1. Open your skills**

In claude.ai, go to [your skills](https://claude.ai/customize/skills/yours). In the desktop app, select **Customize** in the sidebar, then **Skills**, or select **Plugins** if the sidebar shows that instead. To add a skill that isn't in your list, [browse the directory](https://claude.ai/customize/skills) and select **Add** on the skill.

**2. Turn a skill on**

Skills someone shares with you, and skills you upload yourself, aren't reviewed by Anthropic. A skill's instructions and any scripts it carries run as part of your conversation, so open the skill and read its `SKILL.md` and files before you use it. To turn it on, select **Turn on** or **Enable** on the skill's row or in its three-dot menu, whichever your list shows. You can also open the skill and turn it on with the switch or the **Enable** button at the top of its page, whichever it shows.

On an Enterprise plan, a skill that someone shares with you can arrive turned on, and a notice in claude.ai tells you so. [What the people you share with get](https://claude.com/docs/plugins/share.md#what-the-people-you-share-with-get) covers when. If you don't want Claude to use the skill, turn off the switch at the top of its page, or turn the skill off from its menu if the page has no switch.

**3. Use it in a conversation**

Describe your task, and Claude loads a skill that's turned on when the task matches the skill's description. To pick one yourself, type `/` in the message box and select the skill.

Skills that come inside a plugin turn on and off with the plugin. Manage them from the plugin's page in [your plugins](https://claude.ai/customize/plugins/yours).

On Team and Enterprise plans, a skill's page can also show **Adoption** and **Activity** figures for how much your organization has used it. On those plans, when you open the skill from your own list, the page can also show a **You** figure for your own runs. [How a plugin is used in your organization](https://claude.com/docs/plugins/overview.md#track-plugin-usage-in-your-organization) explains each one.

## Types of skills

The skills available to you come from several sources:

* **Anthropic skills**: pre-built skills for creating Excel, Word, PowerPoint, and PDF documents that activate automatically when relevant
* **Partner skills**: skills from Anthropic's partners, built to work with their MCP connectors
* **Organization-provisioned skills**: skills that an Owner on a Team or Enterprise plan deploys organization-wide
* **Custom skills**: skills you create for specialized workflows, such as generating emails, applying brand guidelines, and integrating with your issue tracker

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
