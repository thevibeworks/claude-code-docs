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

> Connect Gmail so Claude can search your email, answer questions, draft, send, reply to, forward, and label email, move it to Trash, or mark it as spam.

The Gmail connector lets Claude search your email and answer questions from what it finds. Claude can also draft, send, reply to, forward, and label email for you, move it to Trash, or mark it as spam. The connector is available on [every Claude plan](https://claude.com/pricing): Free, Pro, Max, Ultra, Team, and Enterprise.

> [!NOTE]
>
> In some settings, such as **Auto**, Claude can send and change email without asking you first. To approve each change yourself, see [Approve changes to your email](#approve-changes-to-your-email) before you start.

By the end of this page you have connected your Google account and asked Claude a first question about your email.

> [!NOTE]
>
> If your organization uses Outlook, see [Microsoft 365](https://claude.com/docs/connectors/microsoft/365.md) instead.

## Connect Gmail

You connect Gmail once from your connector settings, and Claude can then use it in any conversation where you turn the connector on.

**1. Open the Connectors directory**

Go to the [Connectors directory](https://claude.ai/customize/connectors) in claude.ai.

**2. Connect Gmail**

Find **Gmail** and select it to open its page. Then select **Connect**, **Connect to Claude**, or **Add**, whichever the page shows.

**3. Sign in to Google**

Sign in to your Google account and grant the requested permissions.

When sign-in finishes and you're back in Claude, Gmail is in [the list of your connectors](https://claude.ai/customize/connectors/yours), with no **Connect** button.

On Team and Enterprise plans, Gmail doesn't appear in your connector list until an Owner or Primary Owner enables it for your organization. For the full walkthrough, including troubleshooting, see [Get started with connectors](https://claude.com/docs/connectors/getting-started.md).

## Try the connector

In a conversation, select **+** at the lower left of the message box, find **Gmail** under **Connectors** or **Plugins**, and turn it on. Then ask a question that needs your email, or ask Claude to write one. For example, ask Claude:

* What did Sarah say about the project deadline?
* Find emails about the Q4 budget review
* Summarize my conversation with the sales team last week
* Draft an email to the sales team about next week's review

You can follow up in the same conversation to ask for more detail, find related threads, or summarize a longer exchange.

In a chat with [code execution and file creation](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude) on, Claude can also read an email's attachments of up to 12 MB each, unless your organization's settings prevent it. For example, ask Claude to summarize the PDF attached to an email.

## Approve changes to your email

By default, Claude searches and reads your email without asking once connected. To approve each change yourself, such as sending a message, moving it to Trash, or marking it as spam, check these settings before you ask for a change:

* **Permission mode**: if your message box has this setting, select **Manual**, which can also read **Manually approve**. In Claude for iOS and Android, select **+** to find it. In **Auto**, Claude can use a **Needs approval** tool without asking unless an automated check flags the action as risky, and new conversations can start in **Auto**. The check can miss risky actions. If you select **Skip all approvals** in Cowork, you lose that check too.
* **Tool permissions**: go to [your connectors](https://claude.ai/customize/connectors/yours), select **Gmail**, and find **Tool permissions**. Tools that make changes start at **Needs approval**. If you select **Always allow**, Claude can use that tool without asking until you select **Needs approval** again. To turn a tool off, select **Blocked**.
* **Scheduled tasks**: each task has its own approval mode, so select **Manual** for a task that uses Gmail. If you select **Allow for all scheduled runs** when Claude asks, later runs can use that tool without asking. To undo that, open the scheduled task, set it to **Manual**, and remove any approval under **Always allowed**.

> [!NOTE]
>
> If the message box shows **Chat** and **Cowork**, a conversation you start in **Chat** doesn't have **Permission mode**, and Claude follows the connector's **Tool permissions** there.

On Team and Enterprise plans, an Owner or Primary Owner can limit these choices. Claude can also still ask there before it makes a change, even at **Always allow** or in **Auto**.

When Claude asks, read the request and select **Allow once** to approve that change. Claude asks again next time.

## Privacy and data handling

You authenticate directly with your Google account, and Claude's access follows these rules:

* Claude accesses only data from the Google account you connected
* Claude searches your email only when your request calls for it, except in [Claude Duet](https://support.claude.com/en/articles/17631495-get-started-with-claude-duet), which checks your connected apps every few hours
* Claude retrieves the minimum information needed to answer your question
* Your existing Gmail permissions apply, so Claude can search only the email you can access

## Next steps

* [Google Calendar](https://claude.com/docs/connectors/google/calendar.md): access your calendar information
* [Google Drive](https://claude.com/docs/connectors/google/drive.md): search and read your Drive files
* [Add a connector from the directory](https://claude.com/docs/connectors/getting-started.md#add-a-connector-from-the-directory): find a connector for another service in the directory and connect it
* [Connectors directory](https://claude.com/docs/connectors/directory.md): browse verified and community integrations
* [Use Google Workspace connectors](https://support.claude.com/en/articles/10166901-use-google-workspace-connectors): edit Google Docs, Sheets, and Slides live, and find the setup steps for a Google Workspace admin
