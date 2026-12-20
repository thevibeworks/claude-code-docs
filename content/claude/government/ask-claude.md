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

# Ask Claude in the admin portal

> Ask Claude answers administrators' questions in the Claude for Government admin portal. See what it reads, what is kept, and how it drafts a support case.

> **Who this is for:** Organization owners, tenant administrators, and reviewers who assess what Ask Claude reads.

Ask Claude is a panel in the admin portal where you ask Claude about Claude for Government and about your own deployment, such as what a setting does or which members are near a usage limit. Claude can read parts of your deployment and can't change anything. Asking Claude in this panel doesn't use your organization's credits.

The **Ask Claude** button is at the top of the [organization admin](https://claude.com/docs/government/org-admin/overview.md) and [tenant](https://claude.com/docs/government/tenant-admin/overview.md) views. If you don't see it, or want Ask Claude turned off for your agency, contact your Anthropic representative.

## Draft a support case

When **Draft a support case** appears under an answer, click it to have Claude write a case for Anthropic support. Ask Claude doesn't send the draft to support. To send it, click **Copy and open Support** and paste it into Anthropic's support chat, which is outside the Claude for Government FedRAMP High boundary.

The draft can include what Claude read from the portal, with `[email address]` in place of each email address that you didn't type.

## What Ask Claude reads

Claude answers from Anthropic's documentation and from your deployment's data:

* **For every administrator**: Claude is given your role and the open organization's name and saved settings with every question. When a question calls for more, Claude reads that organization's members and their access, seat tiers and their names, seats, usage, limits, credits, and [**Readiness**](https://claude.com/docs/government/org-admin/readiness.md) steps.
* **For tenant administrators, in either view**: Claude is also given your organizations' names, the tenant's saved settings, and other organizations' settings where they differ from the tenant's. It can read the same data for any of your organizations, usage totals across them (deactivated ones included), and summaries of the tenant's **Identity and access**, **Seats**, **Billing**, **Readiness**, and **Admins** pages. Those summaries include the names of billing accounts.

These limits apply to every question:

* A question can't point Claude at an organization that you don't administer, or at another tenant
* Claude isn't given email addresses. The service replaces each one, including any that you type, with a stand-in, and shows you the real address in the answer. Other words that you type, such as a name or an address spelled out in words, are sent as typed
* For a list or free text that you type into a setting, Claude is given how much is saved, such as "2 hosts", and not what is saved
* Claude isn't given tokens, keys, or values that the portal masks
* While the [**Organization Analytics connector**](https://claude.com/docs/government/config/settings.md#organization-analytics-connector) setting is off and [locked](https://claude.com/docs/government/config/overview.md#locks) at the tenant level, Claude isn't given usage or credit reports, though it can still tell that a limit has been reached. If the setting is off but not locked, Claude can still read those reports

## Where questions go and what is kept

Each question in Ask Claude, with the conversation so far and what Claude reads for it, goes to a model endpoint inside the Claude for Government FedRAMP High boundary. Anthropic chooses the model. The models that your seat tiers allow don't limit that choice.

The Claude for Government service records who asked, when, which kinds of data Claude read, and counts such as tokens used. It doesn't log or keep the questions, the answers, or the data that Claude read. For what Anthropic keeps from model requests, see [Data storage and retention](https://claude.com/docs/government/security/security-and-data-handling.md#data-storage-and-retention).

Your browser tab holds the conversation until you reload the page or click **Start over**.
