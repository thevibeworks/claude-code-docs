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

> Connect Google Calendar so Claude can answer questions about your meetings and availability, and add, change, or delete events for you.

The Google Calendar connector lets Claude answer questions about your meetings, attendees, and availability. Claude can also add, change, or delete events for you and respond to invitations. It's available on [every Claude plan](https://claude.com/pricing): Free, Pro, Max, Ultra, Team, and Enterprise.

> [!NOTE]
>
> In some settings, such as **Auto**, Claude can change your calendar without asking you first. To approve each change yourself, see [Approve changes to your calendar](#approve-changes-to-your-calendar) before you start.

By the end of this page you have connected your Google account and asked Claude a first question about your schedule.

> [!NOTE]
>
> If your organization uses Outlook or Teams calendars, see [Microsoft 365](https://claude.com/docs/connectors/microsoft/365.md) instead.

## Connect Google Calendar

You connect Google Calendar once from your connector settings, and Claude can then use it in any conversation where you turn the connector on.

**1. Open the Connectors directory**

Go to the [Connectors directory](https://claude.ai/customize/connectors) in claude.ai.

**2. Connect Google Calendar**

Find **Google Calendar** and select it to open its page. Then select **Connect**, **Connect to Claude**, or **Add**, whichever the page shows.

**3. Sign in to Google**

Sign in to your Google account and grant the requested permissions.

When sign-in finishes and you're back in Claude, Google Calendar is in [the list of your connectors](https://claude.ai/customize/connectors/yours), with no **Connect** button.

On Team and Enterprise plans, Google Calendar doesn't appear in your connector list until an Owner or Primary Owner enables it for your organization. For the full walkthrough, including troubleshooting, see [Get started with connectors](https://claude.com/docs/connectors/getting-started.md).

## Try the connector

In a conversation, select **+** at the lower left of the message box, find **Google Calendar** under **Connectors** or **Plugins**, and turn it on. Then ask a question about your schedule, or ask Claude to add or change an event. For example, ask Claude:

* What meetings do I have tomorrow?
* When is my next meeting with the product team?
* Do I have any conflicts next week?
* Who's attending the budget review meeting?
* Add a 30-minute budget review to my calendar on Friday at 2 PM

You can follow up in the same conversation to ask about attendees, event timing and duration, or related meetings and patterns.

> [!NOTE]
>
> When Claude adds, changes, or deletes an event, Google Calendar can email its guests. To avoid that, tell Claude not to notify them.

## Approve changes to your calendar

By default, Claude reads your calendar without asking once connected. To approve each change yourself, such as adding or deleting an event, check these settings before you ask for a change:

* **Permission mode**: if your message box has this setting, select **Manual**, which can also read **Manually approve**. In Claude for iOS and Android, select **+** to find it. In **Auto**, Claude can use a **Needs approval** tool without asking unless an automated check flags the action as risky, and new conversations can start in **Auto**. The check can miss risky actions. If you select **Skip all approvals** in Cowork, you lose that check too.
* **Tool permissions**: go to [your connectors](https://claude.ai/customize/connectors/yours), select **Google Calendar**, and find **Tool permissions**. Tools that make changes start at **Needs approval**. If you select **Always allow**, Claude can use that tool without asking until you select **Needs approval** again. To turn a tool off, select **Blocked**.
* **Scheduled tasks**: each task has its own approval mode, so select **Manual** for a task that uses Google Calendar. If you select **Allow for all scheduled runs** when Claude asks, later runs can use that tool without asking. To undo that, open the scheduled task, set it to **Manual**, and remove any approval under **Always allowed**.

> [!NOTE]
>
> If the message box shows **Chat** and **Cowork**, a conversation you start in **Chat** doesn't have **Permission mode**, and Claude follows the connector's **Tool permissions** there.

On Team and Enterprise plans, an Owner or Primary Owner can limit these choices. Claude can also still ask there before it makes a change, even at **Always allow** or in **Auto**.

When Claude asks, read the request and select **Allow once** to approve that change. Claude asks again next time.

## Privacy and data handling

You authenticate directly with your Google account, and Claude's access follows these rules:

* Claude accesses only data from the Google account you connected
* Claude reads your calendar only when your request calls for it, except in:
  * [Claude Duet](https://support.claude.com/en/articles/17631495-get-started-with-claude-duet), which checks your connected apps every few hours
  * [Claude Meetings](https://support.claude.com/en/articles/18325154-use-claude-meetings) (beta), which also uses your Google Calendar connection and works differently
* Claude retrieves the minimum information needed to answer your question
* Your existing calendar permissions apply, so Claude can search only the calendars you can access

## Next steps

* [Gmail](https://claude.com/docs/connectors/google/gmail.md): search and analyze your emails
* [Google Drive](https://claude.com/docs/connectors/google/drive.md): search and read your Drive files
* [Add a connector from the directory](https://claude.com/docs/connectors/getting-started.md#add-a-connector-from-the-directory): find a connector for another service in the directory and connect it
* [Connectors directory](https://claude.com/docs/connectors/directory.md): browse verified and community integrations
* [Use Google Workspace connectors](https://support.claude.com/en/articles/10166901-use-google-workspace-connectors): edit Google Docs, Sheets, and Slides live, and find the setup steps for a Google Workspace admin
