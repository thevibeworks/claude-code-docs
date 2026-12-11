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

# How Claude Science in Claude compares with the Claude Science desktop app

> Compare Claude Science in Claude with the Claude Science desktop app: how you set up each one and where code runs.

Claude Science is moving from its own desktop app into Claude, and the app works until December 16, 2026 (January 8, 2027 on Enterprise plans). If you've used the app, see what changes when you work in Claude.

> [!NOTE]
>
> If you're not sure which one you have, see [Find which Claude Science you have](https://claude.com/docs/claude-science-in-claude/find-your-claude-science.md).

## Setup, code, and databases compared

This table compares the two in a few areas.

| | The Claude Science desktop app | Claude Science in Claude |
| - | - | - |
| How you set it up | You installed it on macOS, Windows, or Linux | You turn it on at [claude.ai/science](https://claude.ai/science). On Team and Enterprise plans, an Owner turns it on first in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science) |
| Where code runs | On your computer or a Linux server, and on remote compute you connected | In the cloud by default, or on [your own computer, server, lab machine, or cluster](https://claude.com/docs/claude-science-in-claude/your-own-compute.md) |
| Scientific databases | Featured connectors, on by default | Skills and connectors in the Claude Science plugins |
| The Reviewer | Runs by itself after responses, except on Pro | You run it from the chat's activity panel |

## Alternatives for Claude Science desktop app features

Some Claude Science desktop app features work differently in Claude.

* **Specialists**: the Specialists you made come over as plugins if you use [claude.ai/move-claude-science](https://claude.ai/move-claude-science) to add your app work to Claude. To recreate one yourself, make a new [plugin](https://claude.com/docs/plugins/create-with-claude.md) with the same skills and instructions. Claude uses them when they match the task or when you pick a skill.
* **SSH hosts**: [connect each server or cluster again](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-a-server-lab-machine-or-cluster) with remote control (recommended) or SSH. With remote control, code runs in a [sandbox](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#turn-off-the-sandbox) by default. Over SSH, shell commands run without one.
* **Modal**: connections don't come over. New [plugin](https://claude.ai/directory/modal) for Modal available in the Claude Directory. You keep your Modal account, images, and data.
* **BioNeMo NIM**: connections don't come over. New plugin for BioNeMo NIM coming soon from NVIDIA. Check the [Claude Directory](https://claude.ai/directory) for updates.

## Add work from the Claude Science desktop app to Claude

Go to [claude.ai/move-claude-science](https://claude.ai/move-claude-science) to add your Claude Science app work to Claude or to get answers about moving. On Team and Enterprise plans, an admin may need to allow it first.
