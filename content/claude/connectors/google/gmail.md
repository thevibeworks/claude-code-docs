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

# Gmail

> Connect the Gmail connector so Claude can search your email and answer questions from your messages, with citations back to each one.

The Gmail connector lets Claude search your email and answer questions from what it finds, with citations that link back to the messages it used. It's available on Pro, Max, Ultra, Team, and Enterprise plans. On Team and Enterprise plans, an Owner or Primary Owner enables it for the organization before members can connect.

By the end of this page you have connected your Google account and asked Claude a first question about your email. Claude reads and searches email only; it can't create, send, or modify messages.

> [!NOTE]
>
> If your organization uses Outlook, see [Microsoft 365](https://claude.com/docs/connectors/microsoft/365.md) instead.

## Connect Gmail

You connect Gmail once from your connector settings, and Claude can then search your email in any conversation where you turn the connector on.

**1. Open the Connectors directory**

Go to the [Connectors directory](https://claude.ai/customize/connectors) in claude.ai.

**2. Connect Gmail**

Find **Gmail** and select it to open its page. Then select **Connect**, **Connect to Claude**, or **Add**, whichever the page shows.

**3. Sign in to Google**

Sign in to your Google account and grant the requested permissions.

When sign-in finishes and you're back in Claude, Gmail is in [the list of your connectors](https://claude.ai/customize/connectors/yours), with no **Connect** button.

On Team and Enterprise plans, Gmail doesn't appear in your connector list until an Owner or Primary Owner enables it for your organization. For the full walkthrough, including troubleshooting, see [Get started with connectors](https://claude.com/docs/connectors/getting-started.md).

## Try the connector

In a conversation, select **+** at the lower left of the message box, find **Gmail** under **Connectors** or **Plugins**, and turn it on. Then ask a question that needs your email. Claude detects when email data is needed and searches Gmail to answer. For example, ask Claude:

* What did Sarah say about the project deadline?
* Find emails about the Q4 budget review
* Summarize my conversation with the sales team last week

Claude's answer includes citations that show which emails it used, with links to the original messages where applicable, so you can open a message to verify the answer or read more context. You can follow up in the same conversation to ask for more detail, find related threads, or summarize a longer exchange.

## Privacy and data handling

You authenticate directly with your Google account, and Claude's access follows these rules:

* Claude accesses only data from the Google account you connected
* Claude searches your email only when your request calls for it
* Claude retrieves the minimum information needed to answer your question
* Your existing Gmail permissions apply, so Claude can search only the email you can access

## Limitations

The connector is read-only, and some email content isn't visible to Claude:

* Claude can't create, send, or modify emails
* Claude can't see images embedded in emails
* Claude can search only the emails you have access to

## Next steps

* [Google Calendar](https://claude.com/docs/connectors/google/calendar.md): access your calendar information
* [Google Drive](https://claude.com/docs/connectors/google/drive.md): search and read your Drive files
* [Add a connector from the directory](https://claude.com/docs/connectors/getting-started.md#add-a-connector-from-the-directory): find a connector for another service in the directory and connect it
* [Connectors directory](https://claude.com/docs/connectors/directory.md): browse verified and community integrations
