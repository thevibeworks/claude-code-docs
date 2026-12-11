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

# Skills in Claude Desktop

> Skills in Claude Desktop for Claude for Government: where they come from, how to create and manage your own, and how administrators distribute them.

> **Who this is for:** Anyone who uses Claude Desktop in Claude for Government. The last section is for administrators who distribute skills to members.

A skill is a set of instructions, with optional scripts and resources, that Claude loads when a task matches it, so you can teach Claude a workflow once and reuse it.

## Where skills come from

In Claude for Government, your skills come from these places:

* Skills you create yourself.
* Skills bundled in plugins your administrators deliver, which arrive with the plugin as described in [Plugins in Claude Desktop](https://claude.com/docs/government/desktop/plugins.md).
* Skills that ship with Claude Desktop for common document tasks, such as working with spreadsheets and presentations, which Claude loads automatically when a task calls for them.

## Create and manage skills

Go to **Plugins > Skills** (**Customize > Skills** on [earlier versions](https://claude.com/docs/government/desktop/plugins.md#find-and-install-plugins) of Claude Desktop) to see your skills and turn them on or off. If your administrators let you create skills, **Add** on that page lets you write one or upload a skill file you have, and you can ask Claude to save a workflow as a skill while you work on a task. If those options are missing, your administrators haven't allowed them. The [skill authoring guide](https://claude.com/docs/skills/how-to.md) describes the file format for skills you write yourself.

Open a skill you created to delete it. Skills you create are stored on your device, so they are available only there.

## Skills for administrators

To distribute a skill to the members you manage, upload it in the admin portal, on its own or in a plugin, as described under [Distribute skills](https://claude.com/docs/government/config/plugins-and-connectors.md#distribute-skills). Either way, members get the skill in a plugin, so to change or retire the skill, [update or remove the plugin](https://claude.com/docs/government/config/plugins-and-connectors.md#update-or-remove-a-plugin).

[**Let members create skills**](https://claude.com/docs/government/config/settings.md#let-members-create-skills) controls whether members can create or upload skills of their own.
