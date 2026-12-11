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

# Google Calendar

> Connect the Google Calendar connector so Claude can answer questions about your meetings, attendees, and availability.

The Google Calendar connector lets Claude read your calendar so it can answer questions about your meetings, attendees, and availability. It's available on Pro, Max, Ultra, Team, and Enterprise plans. On Team and Enterprise plans, an Owner or Primary Owner enables it for the organization before members can connect.

By the end of this page you have connected your Google account and asked Claude a first question about your schedule. Claude reads your calendar only; it can't create or change events or send invitations.

> [!NOTE]
>
> If your organization uses Outlook or Teams calendars, see [Microsoft 365](https://claude.com/docs/connectors/microsoft/365.md) instead.

## Connect Google Calendar

You connect Google Calendar once from your connector settings, and Claude can then read your calendar in any conversation where you turn the connector on.

**1. Open the Connectors directory**

Go to the [Connectors directory](https://claude.ai/customize/connectors) in claude.ai.

**2. Connect Google Calendar**

Find **Google Calendar** and select it to open its page. Then select **Connect**, **Connect to Claude**, or **Add**, whichever the page shows.

**3. Sign in to Google**

Sign in to your Google account and grant the requested permissions.

When sign-in finishes and you're back in Claude, Google Calendar is in [the list of your connectors](https://claude.ai/customize/connectors/yours), with no **Connect** button.

On Team and Enterprise plans, Google Calendar doesn't appear in your connector list until an Owner or Primary Owner enables it for your organization. For the full walkthrough, including troubleshooting, see [Get started with connectors](https://claude.com/docs/connectors/getting-started.md).

## Try the connector

In a conversation, select **+** at the lower left of the message box, find **Google Calendar** under **Connectors** or **Plugins**, and turn it on. Then ask a question about your schedule. Claude detects when calendar data is needed and reads your calendar to answer. For example, ask Claude:

* What meetings do I have tomorrow?
* When is my next meeting with the product team?
* Do I have any conflicts next week?
* Who's attending the budget review meeting?

Claude's answer includes citations that show which calendar events it used, with links to the original events where applicable. You can follow up in the same conversation to ask about attendees, event timing and duration, or related meetings and patterns.

## Privacy and data handling

You authenticate directly with your Google account, and Claude's access follows these rules:

* Claude accesses only data from the Google account you connected
* Claude reads your calendar only when your request calls for it
* Claude retrieves the minimum information needed to answer your question
* Your existing calendar permissions apply, so Claude can search only the calendars you can access

## Limitations

The connector is read-only:

* Claude can't create, modify, or delete calendar events
* Claude can't send calendar invitations
* Claude can search only the calendars you have access to

## Next steps

* [Gmail](https://claude.com/docs/connectors/google/gmail.md): search and analyze your emails
* [Google Drive](https://claude.com/docs/connectors/google/drive.md): search and read your Drive files
* [Add a connector from the directory](https://claude.com/docs/connectors/getting-started.md#add-a-connector-from-the-directory): find a connector for another service in the directory and connect it
* [Connectors directory](https://claude.com/docs/connectors/directory.md): browse verified and community integrations
