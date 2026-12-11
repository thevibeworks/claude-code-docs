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

# Config at the organization level

> Set product settings for everyone in your organization on the Config page, and see how connectors and plugins inherited from your tenant behave there.

> **Who this is for:** Organization owners who set product behavior for everyone in their organization.

In the organization view of the admin portal, go to **Settings > Config**. The Config page works the same way at the tenant and organization levels, with the same list of settings. See [How Config works](https://claude.com/docs/government/config/overview.md) for how levels, locks, and groups combine, and [Available settings](https://claude.com/docs/government/config/settings.md) for what each setting does.

A setting marked **Locked by your tenant** can be changed only by a tenant administrator; see [Locks](https://claude.com/docs/government/config/overview.md#locks). Connectors and plugins the tenant has added are labeled **Inherited from your tenant** and cannot be changed from here. A connector or plugin you add with the same name takes priority over the inherited one for your members. See [Change or stop an inherited connector](https://claude.com/docs/government/connectors/overview.md#change-or-stop-an-inherited-connector) and [Where plugins are added](https://claude.com/docs/government/config/plugins-and-connectors.md#where-plugins-are-added).
