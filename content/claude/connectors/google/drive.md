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

# Google Drive

> Connect Google Drive so Claude can search, read, and create files, and use Drive files in chats and projects.

The Google Drive connector lets Claude search your Google Drive, read the files it finds, and make changes there, such as creating, sharing, moving, or trashing a file. Google limits what the connector can change, so Claude may not be able to rename, share, move, or trash a file it didn't create. Make those changes in Google Drive.

The connector is available on [every Claude plan](https://claude.com/pricing): Free, Pro, Max, Ultra, Team, and Enterprise.

Google builds and runs the connector, and each person who uses it signs in with their own Google account, so Claude can reach only the files that account can open. Once you connect it, you can turn it on in any Claude conversation and pick Drive files to add to a chat or to a project's knowledge.

> [!NOTE]
>
> In some settings, such as **Auto**, Claude can create files, and share, move, or trash the files it created, without asking you first. To approve each change yourself, see [Approve changes to your files](#approve-changes-to-your-files) before you start.

To get going, [connect Google Drive](#connect-google-drive) and then [try a first question](#try-the-connector).

> [!NOTE]
>
> If you want Claude to search your email or calendar rather than your files, see [Gmail](https://claude.com/docs/connectors/google/gmail.md) or [Google Calendar](https://claude.com/docs/connectors/google/calendar.md).

## Connect Google Drive

You connect Google Drive once from your connector settings, and Claude can then use it in any conversation where you turn the connector on.

**1. Open the Connectors directory**

Go to the [Connectors directory](https://claude.ai/customize/connectors) in claude.ai.

**2. Connect Google Drive**

Find **Google Drive** and select it to open its page. Then select **Connect**, **Connect to Claude**, or **Add**, whichever the page shows.

**3. Sign in to Google**

Sign in to your Google account and grant the requested permissions.

When sign-in finishes and you're back in Claude, Google Drive is in [the list of your connectors](https://claude.ai/customize/connectors/yours), with no **Connect** button.

On Team and Enterprise plans, Google Drive doesn't appear in your connector list until an Owner adds it for your organization. Each member then connects their own Google account. For the full walkthrough, including troubleshooting, see [Get started with connectors](https://claude.com/docs/connectors/getting-started.md).

## What Claude can read from Drive

With the connector turned on in a conversation, Claude can search your Drive, list your recent files, check a file's details and who it's shared with, and read a file's content. The table shows which file types Claude can read this way.

| File type | Claude can read it |
| - | - |
| Google Docs | Yes |
| Google Sheets | Yes |
| Google Slides | Yes |
| PDF | Yes |
| Word, Excel, and PowerPoint files | Yes |
| OpenDocument text, spreadsheet, and presentation files | Yes |
| PNG and JPEG images | Yes |

To have Claude read the comments in a Google Doc, Sheet, or Slides file, ask about them in your message.

For a very large file of any type, the content Claude receives can be incomplete.

## Add Drive files to a chat or project

Besides letting Claude search on its own, you can pick specific Drive files yourself. A file you pick is attached to the conversation, or added to a [project](https://support.claude.com/en/articles/9517075-what-are-projects)'s knowledge so every chat in that project can use it. The picker lists your Google Docs, Sheets, and Slides.

> [tab] In a chat
>
> **1. Open the add menu**
>
> In the conversation, select **+** at the lower left of the message box.
>
> **2. Choose Google Drive**
>
> Select **Connectors**, then **Add from Google Drive**. If your menu has no **Connectors** row, select **Plugins**, then **Files**, then **Add from Google Drive** if it's listed.
>
> **3. Pick a file**
>
> Search for the file by name, or select it from the list. If the list has no search box, type the name in **Search plugins**, in the **Plugins** list.
>
> **4. Send your message**
>
> Write your question and send it.
>
> Claude works from a copy of the file made when you pick it, so edits you make in Drive afterward aren't in that copy. To use the edited version, add the file again in a later message. With the connector [turned on in the conversation](#try-the-connector), you can also ask Claude to read the file from Drive.

> [tab] In a project
>
> You can add Drive files only to a private project. In a project that isn't private, the **Drive** option is dimmed and shows **Only accessible from private projects**. To add a file to a private project's knowledge:
>
> **1. Open the add menu**
>
> Open the project. In the **Files** or **Context** section, select **Add** or the **+** button, whichever you see.
>
> **2. Choose Drive**
>
> Select **Drive**.
>
> **3. Pick a file**
>
> Search for the file, paste its Google Drive URL, or select it from the list.
>
> The file appears in the project's knowledge and is available to Claude in every chat in that project. Its content refreshes from Drive periodically when you open the project.

Claude receives a text version of each file you add this way:

* **Google Docs**: converted to Markdown, without the images in the document
* **Google Sheets**: converted to CSV, with every tab included
* **Google Slides**: converted to plain text

Google caps exports of Docs, Sheets, and Slides at about 10 MB. For a file over that cap, Claude receives the file's name and details but not its content.

## Try the connector

In a conversation, select **+** at the lower left of the message box, find **Google Drive** under **Connectors** or **Plugins**, and turn it on. Then ask a question that needs your files, or ask Claude to create a file. For example, ask Claude:

* Find the design brief for the onboarding project in my Drive and summarize the open decisions
* Read the Q3 budget spreadsheet and tell me which lines are over plan
* What files have I worked on in the last week?
* Create a file in my Drive with the summary you just wrote

You can follow up in the same conversation to ask about another file or a detail in the same one.

To have Claude edit a Google Doc, Sheet, or Slides file, connect the separate Google Docs, Google Sheets, or Google Slides connector from the [Connectors directory](https://claude.ai/customize/connectors).

## Approve changes to your files

By default, Claude searches and reads your files without asking once connected. To approve each change yourself, such as creating a file or sharing one that Claude created, check these settings before you ask for a change:

* **Permission mode**: if your message box has this setting, select **Manual**, which can also read **Manually approve**. In Claude for iOS and Android, select **+** to find it. In **Auto**, Claude can use a **Needs approval** tool without asking unless an automated check flags the action as risky, and new conversations can start in **Auto**. The check can miss risky actions. If you select **Skip all approvals** in Cowork, you lose that check too.
* **Tool permissions**: go to [your connectors](https://claude.ai/customize/connectors/yours), select **Google Drive**, and find **Tool permissions**. Tools that make changes start at **Needs approval**. If you select **Always allow**, Claude can use that tool without asking until you select **Needs approval** again. To turn a tool off, select **Blocked**.
* **Scheduled tasks**: each task has its own approval mode, so select **Manual** for a task that uses Google Drive. If you select **Allow for all scheduled runs** when Claude asks, later runs can use that tool without asking. To undo that, open the scheduled task, set it to **Manual**, and remove any approval under **Always allowed**.

> [!NOTE]
>
> If the message box shows **Chat** and **Cowork**, a conversation you start in **Chat** doesn't have **Permission mode**, and Claude follows the connector's **Tool permissions** there.

On Team and Enterprise plans, an Owner or Primary Owner can limit these choices. Claude can also still ask there before it makes a change, even at **Always allow** or in **Auto**.

When Claude asks, read the request and select **Allow once** to approve that change. Claude asks again next time.

## Reconnect or remove Google Drive

Everything about the connector after you've added it is on its own page. Go to [your connectors](https://claude.ai/customize/connectors/yours) and select **Google Drive**. From that page you can:

* **Reconnect**: if Claude has lost access to your Google account, the connector's row shows **Reconnect**. Select it and sign in again
* **Disconnect**: select **Disconnect**, on the page or in its three-dot menu, to sign Claude out of Google. To sign in again later, [connect Google Drive](#connect-google-drive) again
* **Remove**: open the three-dot menu and select **Remove** to take the connector off your account

If a reconnection error keeps coming back, select **Disconnect**, then [connect Google Drive](#connect-google-drive) again.

## Next steps

* [Gmail](https://claude.com/docs/connectors/google/gmail.md): search and analyze your emails
* [Google Calendar](https://claude.com/docs/connectors/google/calendar.md): access your calendar information
* [Get started with connectors](https://claude.com/docs/connectors/getting-started.md#manage-or-disconnect-a-connector): set tool permissions and manage any connector
* [Add a connector from the directory](https://claude.com/docs/connectors/getting-started.md#add-a-connector-from-the-directory): find a connector for another service in the directory and connect it
* [Connectors directory](https://claude.com/docs/connectors/directory.md): browse verified and community integrations
* [Use Google Workspace connectors](https://support.claude.com/en/articles/10166901-use-google-workspace-connectors): edit Google Docs, Sheets, and Slides live, and find the setup steps for a Google Workspace admin
