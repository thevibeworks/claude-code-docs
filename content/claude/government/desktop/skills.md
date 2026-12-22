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

* Skills you create or upload yourself.
* Skills bundled in plugins your administrators deliver, which arrive with the plugin as described in [Plugins in Claude Desktop](https://claude.com/docs/government/desktop/plugins.md).
* Skills that ship with Claude Desktop for common document tasks, such as working with spreadsheets and presentations, which Claude loads automatically when a task calls for them.

## Create and manage skills

Go to **Plugins > Skills** (**Customize > Skills** on [earlier versions](https://claude.com/docs/government/desktop/plugins.md#find-and-install-plugins) of Claude Desktop) to see your skills, and to turn the ones you created or uploaded on or off.

If your administrators let you create skills, click **Add** on that page, then select **Create a plugin** to write a skill or **Upload plugin** to upload a skill file. You can also ask Claude to save a workflow as a skill while you work on a task. The [skill authoring guide](https://claude.com/docs/skills/how-to.md) describes the file format for skills you write yourself.

If you can create skills, you can also turn instructions you already have into one. Give them to Claude in Chat, ask for a file named `SKILL.md`, and select **Save plugin** on the file that Claude shows in the conversation. On Windows, saving or updating a skill this way needs Claude Desktop 4.16336.0 or later.

> [!NOTE]
>
> On Claude Desktop versions earlier than 19.39161.0, select **Create a skill**, **Upload skill**, or **Save skill** instead.

Open a skill you created or uploaded to delete it. These skills are stored on your device, so they are available only there unless you [move them to another computer](https://claude.com/docs/government/desktop/import.md#move-your-data-to-another-computer).

### If an uploaded skill is missing files

A skill uploaded before Claude Desktop 2.19675.1 kept its instructions (`SKILL.md`) and none of its other files. To get them back, update the app, upload the original file again, and select **Upload and replace**, which overwrites any changes you made to the skill.

## Update a skill in Chat

To change a skill that your administrators delivered, ask them. To change your own skill in Chat, ask Claude for a new version to apply, because it can't edit a saved skill itself:

1. Describe the change. Ask Claude to read the skill's `SKILL.md`, write the whole updated skill to a new file named `SKILL.md`, keep the skill's name, and show you the file.
2. Read the file, select [**Save plugin**](#create-and-manage-skills) or **Update** on it, and confirm. You can't undo the update.

## Change a skill that has several files

When you upload new instructions (`SKILL.md`) for a skill, or save the ones that Claude rewrites in Chat, the skill's other files stay as they are. A `.skill` or `.zip` file that holds several files replaces the whole skill and deletes any file that it leaves out. To change or delete a single file:

1. Go to **Plugins > Skills** (**Customize > Skills** on [earlier versions](https://claude.com/docs/government/desktop/plugins.md#find-and-install-plugins)), and open the skill. In its three-dot menu, select the item that starts with **Show in**.
2. Open the highlighted folder, and change or delete the file.
3. Go back to Claude Desktop, select **View > Reload** (F5 on Windows), and start a new chat.

## Word, Excel, and PowerPoint files in a skill

In Chat, Claude needs [**Advanced file analysis in Chat**](https://claude.com/docs/government/config/settings.md#advanced-file-analysis-in-chat) to open Word, Excel, and PowerPoint files in a skill. If Claude says that it can't open one, try again a few minutes later, because part of this feature downloads in the background. If it still can't, ask your administrator. Claude reads text files (`.md` or `.txt`) without this feature, so save reference material as text where the layout doesn't matter.

## Skills for administrators

To distribute a skill to the members you manage, upload it in the admin portal, on its own or in a plugin, as described under [Distribute skills](https://claude.com/docs/government/config/plugins-and-connectors.md#distribute-skills). Either way, members get the skill in a plugin, so to change or retire the skill, [update or remove the plugin](https://claude.com/docs/government/config/plugins-and-connectors.md#update-or-remove-a-plugin).

[**Let members create skills**](https://claude.com/docs/government/config/settings.md#let-members-create-skills) controls whether members can create or upload skills of their own.
