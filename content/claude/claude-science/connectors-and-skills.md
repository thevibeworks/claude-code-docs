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

# Connectors and skills in the Claude Science desktop app

> In the Claude Science desktop app, the terms that apply to connectors, how to turn them off, and how skills load.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

In the Claude Science desktop app, connectors give Claude access to external data sources during an analysis. Skills are written instructions Claude loads when relevant, covering how to run a method, which tools to use, and what to verify. Both are managed in Settings and apply across all projects.

## Featured connectors

Claude Science includes Featured connectors to public research databases, most of them in the life sciences. They're on by default and can be turned off individually in **Settings > Connectors**. On Team and Enterprise plans, your organization can also turn individual Featured connectors off for everyone, and in organizations with HIPAA compliance enabled they start off until an admin turns them on. A connector your organization has off stays listed, grayed, and Claude can't use it (see [Featured connectors and skills](https://claude.com/docs/claude-science/admin-controls.md#featured-connectors-and-skills)). Featured connectors are read-only and don't require an account or key, except that the Literature Graph needs a free OpenAlex API key to search OpenAlex, because OpenAlex requires a key on every request. Add it in the **Services** list under **Settings > Credentials** (create one on the [OpenAlex API settings page](https://openalex.org/settings/api)). Some underlying databases have non-commercial or attribution terms; review each source's license for your use case.

NCBI, EBI, and OurResearch (Unpaywall) ask callers to provide a contact email. The first time this applies, a **Share a contact email with research data services?** card appears. You can also set or change it on the **General** tab of **Settings**, under **Contact email**.

By choosing to enable connectors, you represent that you have the necessary rights to access these resources and you authorize Claude to do so on your behalf. You can review their terms in Settings. On Team and Enterprise plans, an admin in your organization gives this authorization for the team when turning Claude Science on and choosing which connectors members can use, and you remain responsible for complying with those terms.

## Using connectors

Name a source in your request, or describe what you need and Claude chooses from available connector tools. Connector queries appear in the conversation as expandable code steps. Featured connectors you've previously enabled run without a permission card. Connectors you add yourself, and connectors that your organization's plugins add, prompt for approval per tool, with Once, This conversation, This project, or Global scope. With [auto mode](https://claude.com/docs/claude-science/auto-mode.md) on, Claude Science's own check can allow a call to a remote connector without a card.

The databases behind Featured connectors are on the network allowlist in groups under Settings > Network. Turning off a group disables the connectors that depend on it.

## Skills

**Settings > Skills** lists the skills Claude can load.

The AlphaFold2, Boltz-2, Chai-1, and OpenFold3 skills can build sequence alignments on the public ColabFold server (api.colabfold.com), and AlphaFold2 and Boltz-2 do so unless you supply your own alignment files. When a skill uses that server, the job sends your protein sequences to it directly from the computer or your own compute, not through Anthropic.

Claude loads a skill automatically when the work calls for it. Type **/** in the composer to open the skill picker and insert one explicitly. On Team and Enterprise plans, your organization can turn individual Featured skills off; a skill it has off stays listed, grayed, and Claude doesn't load it.

On Team and Enterprise plans, skills you added yourself keep working whether or not your organization allows custom skills. Skills you publish from the app are in your Claude account, so they reappear when you sign in to the same organization on another computer. Other skills you added stay on this computer.

Your admin can also add skills for your organization from claude.ai. See [Organization skills](https://claude.com/docs/claude-science/admin-controls.md#organization-skills).
