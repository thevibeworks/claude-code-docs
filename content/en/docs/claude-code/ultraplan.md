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

# Ultraplan is no longer available

> Replace the removed Ultraplan research preview with plan mode for local planning, or a cloud session to plan and review in your browser.

Anthropic has removed the Ultraplan research preview. Research previews are experimental and may change or be removed based on feedback. The removal covers:

* The `/ultraplan` command
* The `ultraplan` keyword trigger
* The **No, refine with Ultraplan on Claude Code on the web** option in the plan approval dialog

For planning workflows, use:

* [Plan mode](https://code.claude.com/docs/en/permission-modes.md#analyze-before-you-edit-with-plan-mode): in your local session, have Claude research your codebase and present a plan for your approval before it makes any changes
* [Use Claude Code in the cloud](https://code.claude.com/docs/en/claude-code-on-the-web.md): run Claude Code sessions in the cloud and review changes in your browser
