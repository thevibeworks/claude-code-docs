> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Core concepts in Claude Science in Claude

> Understand how plugins, files, code, and permissions work together in Claude Science in Claude.

Claude Science in Claude is a set of plugins that Claude uses in a chat, where it runs code on your files and sends you the results. Read these ideas before you rely on the results.

> [!NOTE]
>
> For the Claude Science desktop app, see its [core concepts](https://claude.com/docs/claude-science/core-concepts.md).

## How plugins work

A [plugin](https://claude.com/docs/plugins/overview.md) packages skills, connectors, and commands so that you add them to Claude as one unit. On a Pro, Max, or Ultra plan, you choose which sets of Claude Science plugins to add. On Team and Enterprise plans, an Owner turns on Claude Science in Claude.

[Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md) lists them, and [Get started](https://claude.com/docs/claude-science-in-claude/get-started.md) shows how to add them.

## Files you attach and get back

Attach the files you want Claude to use. Claude sends you the files it makes, such as figures and tables.

## How Claude runs code

Claude runs code in the cloud by default to work on your data. You can also [connect your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), such as an HPC cluster, for GPU and other large jobs. On Pro, Max, and Ultra, you can also run code on your own computer through the Claude desktop app. Ask Claude how it made a number or a figure. Check any result you rely on. After Claude has run code with Claude Science, you can also run the Reviewer from the chat's activity panel to have Claude check its work.

[Tools and environments](https://claude.com/docs/claude-science-in-claude/tools-and-environments.md) covers languages, packages, and what the code keeps between steps.

## When Claude shows a plan

Before long work, or when a choice is yours to make, Claude may show you a plan. You can ask for a plan first, or to skip it.

## Permission settings

A permission setting in the message box controls how independently Claude works. With **Auto**, Claude keeps working without stopping to ask about each step, and automated safety checks run before it takes most actions. With **Manual**, it asks before using new tools or opening new sites. The setting applies to the whole conversation, and you can change it at any time. For more, see [Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823).
