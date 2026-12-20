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

# Monitor Claude Science desktop app usage

> The Claude Science desktop app uses the same seat as the rest of claude.ai. Track its adoption and usage in Analytics and through the Admin API.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

The Claude Science desktop app uses the same seat as the rest of claude.ai, and its usage counts the same way as Claude Code and Cowork usage (see [Plans and usage](https://claude.com/docs/claude-science/overview.md#plans-and-usage)). You can track adoption in Analytics and through the Admin API.

Use of the [Claude Science plugin](https://claude.com/docs/claude-science-in-claude/overview.md) in Claude adds to counts of active members, sessions, and skills, while other counts, such as messages, cover only the standalone app.

Once Claude uses one of the plugin's tools or skills in a chat, the rest of that reply counts as Claude Science spend. These count as Chat or Cowork spend:

* Replies that don't use the plugin, even in the same chat
* Plugin use in organizations with restrictions such as HIPAA or customer-managed encryption keys
* Plugin use before December 18, 2026

## Analytics

Open Analytics from the user menu and select the Claude Science tab to see adoption and session metrics for this product. To see spend, or to compare active members across products, select Claude Science in the product filter on the Overview tab.

The Monitor usage link in Organization settings > Claude Science opens Analytics.

## Admin API

The Claude Enterprise Admin API (Enterprise plans only) returns Claude Science usage alongside your other products.

Per-member metrics (GET /v1/organizations/analytics/users, science\_metrics object):

| Field | Description |
| - | - |
| distinct\_session\_count | Number of distinct Claude Science sessions. Null on aggregated rows where a distinct count can't be computed. |
| message\_count | Number of messages sent in Claude Science sessions. |
| delegation\_count | Number of delegations (handoffs to a specialized agent) in Claude Science sessions. |
| remote\_compute\_job\_count | Number of remote compute jobs launched from Claude Science sessions. |
| skills\_used\_count | Total number of skill invocations in Claude Science sessions. |

See the Admin API reference for authentication and the full schema.
