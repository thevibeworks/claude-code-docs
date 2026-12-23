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

# Claude Science in Claude

> Claude Science in Claude adds tools for scientific research to Claude. Learn what it does, who can use it, and where to start.

[Claude Science in Claude](https://claude.ai/science) adds tools for scientific research to Claude. Once it's turned on, you can use it in chat on the web, desktop, and mobile.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **You installed a separate app called Claude Science**: see the [Claude Science desktop app overview](https://claude.com/docs/claude-science/overview.md)
> * **You want to add work from the Claude Science desktop app to Claude**: go to [claude.ai/move-claude-science](https://claude.ai/move-claude-science). On Team and Enterprise plans, an admin may need to allow it first
> * **You're not sure which one you have**: see [Find which Claude Science you have](https://claude.com/docs/claude-science-in-claude/find-your-claude-science.md)

## Turn on Claude Science

* **Pro, Max, and Ultra:** Go to [claude.ai/science](https://claude.ai/science), select **Turn on Claude Science**, and follow the steps to set it up.
* **Team and Enterprise:** If you're an Owner, go to [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science), select **Set up**, and follow the steps. Then members go to [claude.ai/science](https://claude.ai/science) and select **Turn on Claude Science**, unless an Owner installed it for them.
* **HIPAA compliance enabled:** See [HIPAA organizations](#hipaa-organizations).
* **Zero data retention for Claude Code:** See [Organizations with zero data retention](#organizations-with-zero-data-retention).
* **Keeping Chat and Cowork unified off:** See [Organizations without Chat and Cowork unified](#organizations-without-chat-and-cowork-unified).

## What you can do with Claude Science in Claude

Point Claude at your raw data and work through your question together. You guide the analysis while Claude cleans the data, writes and runs the code, and makes the figures for your paper. Together, you can:

* **Decide what to test next:** Talk through your results with Claude. It checks papers and scientific databases, proposes hypotheses for you to refine, and designs the experiments with you.
* **Get figures ready to publish:** Click part of a figure and tell Claude what to change. Explore cell types, gene expression, and proteins in [interactive viewers](https://claude.com/docs/claude-science-in-claude/interactive-viewers.md).
* **Run large jobs where your data is:** Claude can work [on your lab machine or cluster](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), and run AlphaFold2, Boltz-2, and other models on your GPUs.
* **Check how a result was made:** See [the code that produced it](https://claude.com/docs/claude-science-in-claude/artifacts.md), or download the analysis as a Jupyter notebook to explore in your own tools.

Claude can review the literature and draft your manuscript, too. To [work with your team](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md), share an analysis or write up results together.

You can use the **Claude Science** plugin in any field of research. The [**Claude Science: Life sciences**](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#what-each-plugin-covers) plugins cover multidisciplinary fields in biology, chemistry, and clinical research.

In the [new version of projects (beta)](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e), Claude Science works in projects that are private to you, but not yet in shared ones.

## Who can use Claude Science in Claude

You need a Pro, Max, Ultra, Team, or Enterprise plan. On Team and Enterprise plans, an Owner turns it on once it's available for your organization.

Claude Science in Claude is in beta. It isn't available to some Enterprise organizations yet, or to organizations whose data and compliance configuration isn't supported yet.

## HIPAA organizations

Claude Science is not HIPAA eligible and isn't covered under your Business Associate Agreement (BAA), including the files you add and the code Claude runs on Anthropic's servers. You must keep protected health information (PHI) out of Claude Science. Only give access to members who don't use PHI in Claude.

You don't need to turn on Claude Science to [let members add their work](https://claude.com/docs/claude-science/migration-faq.md#admin-faqs) from the standalone app, which they can do until March 31, 2027.

### Set up Claude Science in a HIPAA organization

Where it's available, an Owner can still choose to turn on Claude Science, at your organization's own risk:

1. If you don't have the [unified HIPAA configuration](https://support.claude.com/en/articles/17318731) yet, members [back up their Cowork and Claude Code work](https://support.claude.com/en/articles/17318731#h_b88fe29411), then the Primary Owner applies the configuration. This can't be undone, and your organization loses Claude Tag, Claude Code Review, Claude Security, and [some other features](https://support.claude.com/en/articles/17318731#h_a469256e6b). It also [ends zero data retention for Claude Code](https://support.claude.com/en/articles/17318731#h_4ba8fc7e17), if you have it.
2. At least an hour after it's applied, an Owner goes to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) and turns on **Cloud code execution and file creation**, then **Chat and Cowork unified**. If you use custom roles, select only the ones you want, and check that they include **Chat** and **Code execution and file creation**.
3. An Owner checks that [**Skills**](https://claude.ai/admin-settings/skills?tab=policy) and [**Artifacts**](https://claude.ai/admin-settings/artifacts) are on in **Organization settings**, since applying the configuration can turn them off. Before turning them on, review [what your BAA covers](https://support.claude.com/en/articles/17318731#h_4ac1002022).
4. An Owner selects **Set up** in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science), accepts the notice, and chooses who gets access.

An Owner can also [let members run code on their own computers and over SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#hipaa-organizations).

## Organizations with zero data retention

If your organization has zero data retention (ZDR) for Claude Code, you can't use Claude Science in chat. You can use it in Cowork on your own computer, unless your organization also has HIPAA compliance or customer-managed encryption keys enabled. Cowork sessions are [not covered by ZDR](https://code.claude.com/docs/en/zero-data-retention#what-zdr-does-not-cover).

1. An Owner checks that [Cowork is on](https://claude.com/docs/cowork/team-enterprise-legacy.md#turn-cowork-on-or-off), selects **Set up** in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science), and turns on [**Members' computers**](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#team-and-enterprise-plans).
2. Members add **Claude Science** from **Plugins** or **Customize** in the sidebar, unless an Owner installed it for them.
3. Members start a Cowork task in the Claude desktop app, version 19.28495.1 or later.

To use PubMed, UniProt, and other research sites in Cowork, an Owner turns on **Allow network egress** in **Organization settings > Capabilities**, then adds them from **Science sites** in **Organization settings > Claude Science**. This adds the sites to your organization's allowed domains. Claude can then send them data, and some can pass it on.

You can also use a server or cluster from Cowork. Go to **Settings > Capabilities** in the desktop app and select **Add compute**. Pick or add a machine to [connect over SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-over-ssh), select **Start new task**, then send the message.

To use the Reviewer, start a new Cowork task in the Claude desktop app, version 19.56994.0 or later. After Claude has used Claude Science, select **Review** in the task's side panel. Auto-review doesn't run in Cowork. [Interactive viewers](https://claude.com/docs/claude-science-in-claude/interactive-viewers.md) work there.

## Organizations without Chat and Cowork unified

If your Team or Enterprise organization keeps **Chat and Cowork unified** off, you can still use Claude Science in Cowork tasks on your own computer. It doesn't run in Cowork tasks in the cloud. This option isn't available if your organization has HIPAA compliance or customer-managed encryption keys enabled.

1. An Owner checks that [Cowork is on](https://claude.com/docs/cowork/team-enterprise-legacy.md#turn-cowork-on-or-off). If these settings appear, they also need to be on: **Local tasks** in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities), and **Allow local MCP servers** in [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors). **Allow local MCP servers** also lets members run local servers they add themselves, and a [device policy](https://claude.com/docs/desktop/enterprise-configuration.md) can override it.
2. An Owner selects **Set up** in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science), then **Use Cowork instead** if it appears.
3. After set-up, an Owner checks that [**Members' computers**](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#team-and-enterprise-plans) is on. Custom roles also need **Local code execution**.
4. Members add **Claude Science** from **Plugins** or **Customize** in the sidebar, unless an Owner installed it for them.
5. Members start a Cowork task on their computer in the Claude desktop app, version 19.28495.1 or later.

Research sites, SSH, the Reviewer, and interactive viewers work as they do for [organizations with zero data retention](#organizations-with-zero-data-retention).

## Compliance API coverage

On Enterprise plans with the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) turned on, your organization can retrieve members' Claude Science chats through the same [chat endpoints](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-chats-and-messages) as other chats in Claude. If your export pulls only sessions from the standalone Claude Science desktop app, add the chat endpoints so it also includes Claude Science chats from Claude.

For what these endpoints leave out, see [What chat messages do not return](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#what-chat-messages-do-not-return). For Cowork sessions, see [Retrieve session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions).

## Check Claude's work

Claude can make mistakes. Check results before you rely on them in research, publication, or decisions. To see how a number or figure was made, ask Claude. To have Claude check its work after it has run code with Claude Science, run the Reviewer from the chat's activity panel, or turn on [auto-review](https://claude.com/docs/claude-science-in-claude/core-concepts.md#auto-review), which draws down your usage faster.

Claude Science in Claude is a research tool and isn't intended for clinical or diagnostic use.

## Next steps

* [Get started with Claude Science in Claude](https://claude.com/docs/claude-science-in-claude/get-started.md)
* [Open Claude Science in Claude](https://claude.ai/science)
* [Compare Claude Science in Claude with the Claude Science desktop app](https://claude.com/docs/claude-science-in-claude/whats-different-in-claude.md)
