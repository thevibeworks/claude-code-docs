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

## What you can do with Claude Science in Claude

Point Claude at your raw data and work through your question together. You guide the analysis while Claude cleans the data, writes and runs the code, and makes the figures for your paper. Together, you can:

* **Decide what to test next:** Talk through your results with Claude. It checks papers and scientific databases, proposes hypotheses for you to refine, and designs the experiments with you.
* **Get figures ready to publish:** Click part of a figure and tell Claude what to change. Explore proteins, molecules, and genome tracks in interactive viewers.
* **Run large jobs where your data is:** Claude can work [on your lab machine or cluster](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), and run AlphaFold2, Boltz-2, and other models on your GPUs.
* **Check how a result was made:** See [the code that produced it](https://claude.com/docs/claude-science-in-claude/artifacts.md), or download the analysis as a Jupyter notebook to explore in your own tools.

Claude can review the literature and draft your manuscript, too. To [work with your team](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md), share an analysis or write up results together.

You can use the **Claude Science** plugin in any field of research. The [**Claude Science: Life sciences**](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#what-each-plugin-covers) plugins cover multidisciplinary fields in biology, chemistry, and clinical research.

Claude Science doesn't work in the [new version of projects (beta)](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e) yet. Use it in a chat outside a project, or in a project you added from the Claude Science desktop app.

## Who can use Claude Science in Claude

You need a Pro, Max, Ultra, Team, or Enterprise plan. On Team and Enterprise plans, an Owner turns it on once it's available for your organization.

Claude Science in Claude is in beta. It isn't available to some Enterprise organizations yet, or to organizations whose data and compliance configuration isn't supported yet.

## HIPAA organizations

Claude Science is not HIPAA eligible and isn't covered under your Business Associate Agreement (BAA), including the files you add and the code Claude runs on Anthropic's servers. You must keep protected health information out of Claude Science.

Where it's available, an Owner can still choose to turn on Claude Science, at your organization's own risk, by accepting this notice during setup.

## Compliance API coverage

On Enterprise plans with the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) turned on, your organization can retrieve members' Claude Science chats through the same [chat endpoints](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-chats-and-messages) as other chats in Claude. If your export pulls only sessions from the standalone Claude Science desktop app, add the chat endpoints so it also includes Claude Science chats from Claude.

For what these endpoints leave out, see [What chat messages do not return](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#what-chat-messages-do-not-return).

## Check Claude's work

Claude can make mistakes. Check results before you rely on them in research, publication, or decisions. To see how a number or figure was made, ask Claude. To have Claude check its work after it has run code with Claude Science, run the Reviewer from the chat's activity panel.

Claude Science in Claude is a research tool and isn't intended for clinical or diagnostic use.

## Next steps

* [Get started with Claude Science in Claude](https://claude.com/docs/claude-science-in-claude/get-started.md)
* [Open Claude Science in Claude](https://claude.ai/science)
* [Compare Claude Science in Claude with the Claude Science desktop app](https://claude.com/docs/claude-science-in-claude/whats-different-in-claude.md)
