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

# Claude for M365 overview

> Claude for Excel, PowerPoint, Word, and Outlook.

Claude for M365 is a set of Claude-powered add-ins that work inside your Microsoft
365 apps. Chat with Claude about the file or email you have open, ask it
to read or edit content, and move work between Excel, PowerPoint, Word,
and Outlook without leaving the app.

For Google Docs, Google Sheets, and Google Slides, see
[Use Claude in Google Docs, Sheets, and Slides](https://support.claude.com/en/articles/16951679).

## What's available today

The pages below cover each surface and the features that span them.

* [Claude for Excel](https://claude.com/docs/office-agents/excel.md): read and write cells,
  formulas, formatting, pivot tables, and charts.
* [Claude for PowerPoint](https://claude.com/docs/office-agents/powerpoint.md): read, edit,
  and generate slides using your existing templates.
* [Claude for Word](https://claude.com/docs/office-agents/word.md): draft, redline, and
  review documents with tracked changes and comment-driven editing.
* [Claude for Outlook](https://claude.com/docs/office-agents/outlook.md): triage your inbox,
  draft replies in your voice, summarize threads, and find meeting times.
  Admins must complete a one-time
  [Microsoft Graph consent](https://claude.com/docs/office-agents/outlook.md#grant-microsoft-graph-consent)
  before deployment.
* [Work across M365 apps](https://claude.com/docs/office-agents/work-across-apps.md):
  Claude for Excel, PowerPoint, Word, and Outlook share conversation
  state, so actions in one app are informed by what happened in the
  others.
* [Connectors and Skills](https://claude.com/docs/office-agents/connectors-and-skills.md):
  extend Claude with external context and reusable task recipes.
* [Dictation](https://claude.com/docs/office-agents/dictation.md): speak prompts instead
  of typing them.

## Deployment

These pages cover enterprise admin setup and observability.

* [Use Claude for M365 with third-party platforms](https://claude.com/docs/office-agents/third-party-platforms.md):
  connect through Amazon Bedrock, Google Cloud Vertex AI, Microsoft Foundry,
  or an LLM gateway.
* [Security, admin auditability, and analytics](https://claude.com/docs/office-agents/enterprise-readiness.md):
  security architecture diagrams, OpenTelemetry audit, usage analytics,
  and spend tracking.
* [Configure a custom OpenTelemetry collector](https://claude.com/docs/office-agents/opentelemetry.md):
  route the audit trail to a collector you operate, with the
  configuration keys and span reference.
* [Data storage and retention](https://claude.com/docs/office-agents/data-storage.md):
  what the add-ins store on each device, what leaves the device, and how
  long it is kept.
