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

# The reviewer in the Claude Science desktop app

> The reviewer in the Claude Science desktop app is a built-in verification step that re-reads Claude's work and checks its claims against what ran.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

In the Claude Science desktop app, the reviewer is a built-in verification step that independently re-reads Claude's recent responses, the approved plan, saved artifacts, and the execution record, then checks whether Claude's claims match what actually ran. It runs automatically after responses and periodically during long work, and you can trigger it any time with **Request review**. Automatic review is on by default on Max, Ultra, Team, and Enterprise plans; on the Pro plan it starts off, and you can turn it on per session.

## Examples of what the reviewer checks

* A result reported as computed when nothing ran.
* A value in the response that contradicts the file it came from.
* A citation that doesn't support the claim attributed to it.
* A reference whose DOI resolves to a different article.
* An approved plan step that wasn't completed.
* A conclusion not supported by the method used.

This isn't a complete list. The reviewer checks whether claims match the record; it doesn't re-run analyses. It can flag a conclusion that doesn't follow from the method that was run, but it doesn't judge whether that method was the right choice for your research question.

## Controls

Auto-review is a per-session toggle in the session settings menu. It starts on for Max, Ultra, Team, and Enterprise plans and off for the Pro plan. If you turn Auto-review off while Claude is working, no new automatic reviews start, including for delegated work that is already running. Reviews that have already started or are waiting to start still finish. Turning Auto-review back on resumes automatic reviews, starting with the work done while it was off. Reviews run against your plan's usage.
