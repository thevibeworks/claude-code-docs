---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://code.claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://code.claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Claude Code in Slack

> What to use in place of the earlier Claude Code in Slack, on Team, Enterprise, Pro, Max, and Ultra plans.

The earlier Claude Code in Slack is retired. In a workspace that isn't connected to Claude Tag, `@Claude` replies that the workspace isn't set up for Claude Tag.

* **Team and Enterprise plans:** use [Claude Tag](https://claude.com/docs/claude-tag/overview) if it's in your channel. If it isn't, see [how to set it up](https://claude.com/docs/claude-tag/admins/setup-overview). To move a workspace from the earlier version, see [the migration guide](https://claude.com/docs/claude-tag/admins/migrate-from-earlier).
* **Pro, Max, and Ultra plans:** Claude Tag isn't available on individual plans. Start tasks in [Projects](https://code.claude.com/docs/en/claude-projects.md) if your account has them, or in [cloud sessions](https://code.claude.com/docs/en/claude-code-on-the-web.md).
