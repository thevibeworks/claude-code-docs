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

# Models in Claude Desktop

> Switch models in Claude Desktop on Claude for Government, see what the 1M context window does, and find what controls which models you see.

> **Who this is for:** Anyone who uses Claude Desktop in Claude for Government. The last section is for administrators.

The model picker shows which Claude model answers you and lets you switch to another. Which models it lists depends on the [seat tier](https://claude.com/docs/government/account/profile.md) your organization has assigned to you, so a colleague may see a different list.

If a model leaves your tier, it stops working at once, and the app can show **Access denied** or say that a model isn't available to you. Fully quit and reopen the app to update the picker, then choose another model.

Some models need a newer version of Claude Desktop. If an error says so, or you are missing a model that a colleague on the same seat tier has, update Claude Desktop, or ask your IT administrator to update it.

## Larger context window

The context window is how much of a conversation Claude can keep in view at once, measured in tokens (a token is a short piece of text, roughly a word or part of one). Some models offer a window of about one million tokens (1M), and new conversations and tasks on such a model use it.

> [!NOTE]
>
> Before Claude Desktop 2.31226.0, such a model appears twice. To be sure of the larger window, check that the entry marked **1M context window**, or **1M** in Code, is selected when you start new work.

When a conversation or task gets long, Claude summarizes the earlier part to make room and carries on from the summary, which the app calls compacting. With a 1M window this happens later than with a window of about 200,000 tokens (200K). Until Claude compacts, each message sends the whole conversation, so a longer conversation uses more of your [allowance](https://claude.com/docs/government/account/usage.md) and responses can take longer to start.

A note that begins **This conversation is long** shows the conversation's size in tokens. You can keep going.

## Fast mode

Claude Code's [fast mode](https://code.claude.com/docs/en/fast-mode) isn't available in Claude for Government.

## Model availability for administrators

The models a member sees come from the **Allowed models** of their [seat tier](https://claude.com/docs/government/org-admin/seat-tiers.md). Whether a model offers the [1M context window](#larger-context-window) is set by Anthropic for each model rather than in the admin portal. When you change a tier's allowed models, access changes straight away, and the member's model picker shows the change the next time they start Claude Desktop, so have members fully quit and reopen the app after you remove a model.

If your agency holds devices on an older version of Claude Desktop, keep allowing the models that those members use today, because newer models can need a newer version.
