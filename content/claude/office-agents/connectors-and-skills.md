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

# Connectors and Skills

> Extend Claude for Excel, PowerPoint, Word, and Outlook with external context and reusable task recipes.

Connectors and Skills work the same way across Claude for Excel,
PowerPoint, Word, and Outlook. Both are enabled in your Claude settings.

> [!NOTE]
>
> This page describes Connectors and Skills when you sign in with your
> Claude account directly. When connecting through a third-party platform
> such as Amazon Bedrock, Google Cloud Vertex AI, Microsoft Foundry, or an
> LLM gateway, connectors are the MCP servers your admin configures.
> Skills from your Claude settings aren't available there, but built-in
> skills, skills your admin provides, and skills you upload are. See the
> feature comparison in
> [Use Claude for M365 with third-party platforms](https://claude.com/docs/office-agents/third-party-platforms.md)
> for the current status by connection mode.

## Connectors

Connect external tools to give Claude context beyond what's in the file
or email you have open. In any Claude for M365 add-in, click the **+** button below
the chat input and select **Connectors** to see available options.

Common connectors used with Claude for M365 include S\&P Global, LSEG, and
Daloopa for financial data, plus any custom connectors your
organization has enabled.

> [!WARNING]
>
> Custom connectors can introduce security risks. Before enabling one,
> review [Get started with custom connectors using remote MCP](https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp)
> for guidance on what to consider.

## Skills

Skills you've enabled in your Claude settings are available in all
Claude for M365 add-ins. Claude applies relevant Skills automatically
based on what you're doing.

You can also invoke a Skill directly: type `/` in the sidebar to see
Skills available for the app you're in, then select one, such as
`/deck-check` in PowerPoint. Skills that aren't relevant to the current
app are excluded from this list.

See [Use Skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude)
for details on enabling and managing Skills.

## Related

See the per-app guides for setup and feature details.

* [Use Claude for Excel](https://claude.com/docs/office-agents/excel.md)
* [Use Claude for PowerPoint](https://claude.com/docs/office-agents/powerpoint.md)
* [Use Claude for Word](https://claude.com/docs/office-agents/word.md)
* [Use Claude for Outlook](https://claude.com/docs/office-agents/outlook.md)
