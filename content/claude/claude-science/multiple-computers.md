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

# Use the Claude Science desktop app on more than one computer

> What to expect when you sign in to the Claude Science desktop app on another computer, or under another sign-in on the same computer.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

The Claude Science desktop app runs on your own computer by design, and your projects, artifacts, and conversation history live there with it, under your control rather than in your Claude account. Each computer where it's installed keeps its own projects, so another computer starts fresh when you sign in, and your earlier work stays on the first computer. On one computer, Claude Science also keeps the work from each sign-in in its own folder. Signing in to a different organization or personal account starts fresh too, and you can access the earlier work (see [Access work from another sign-in on your computer](#access-work-from-another-sign-in-on-your-computer)).

## Your work stays on your computer

Anthropic doesn't sync your projects, artifacts, or conversation history to your Claude account, so there's no cloud copy for you to browse or sync from another computer. Claude reads and writes your files in place, in the folders you grant, and your work sits alongside them on your computer, where your own backup tools can cover it like any other application data. Your prompts, Claude's responses, and the file content Claude reads to answer them still go to Anthropic as part of each conversation, and Anthropic retains them as [How Claude Science works with your data](https://claude.com/docs/claude-science/how-claude-science-works-with-your-data.md) describes.

If the Claude Science desktop app is already installed on more than one computer, you can sign in to each with the same Claude account. The app is no longer offered for download (see [Reinstalling and new computers](https://claude.com/docs/claude-science/update-claude-science.md#reinstalling-and-new-computers)). Your account carries your plan and usage limits to every computer. Skills from your organization, along with any you published from the app, also reappear when you sign in on another computer (to the same organization, if your account belongs to more than one). Memory, most settings, and the connectors you added in the app stay with each computer.

Because the only copy is on the computer or server where you use the app, include the app's data folder in your regular backups. In the app, **Settings > Storage > Data location** shows where the folder is.

To take a single result to another computer, choose **Download** from the artifact's menu. To save more than one artifact, or a session's chat, see [Download your work](https://claude.com/docs/claude-science/artifacts.md#download-your-work).

## Access work from another sign-in on your computer

Claude Science keeps the work from each sign-in in its own folder on your computer. When you sign in to a different organization or personal account on that computer (for example, a Team plan after a personal plan), a banner at the top of the home screen offers access to the earlier work. Select the **Review** button on the banner, select the folders to access, choose the **Copy** option (the original folder keeps the work too) or the **Move** option (what's accessed is then removed from the original folder), and select the **Copy** or **Move** button. To access later instead, select **Review** next to **Access previously saved Claude Science work on this computer** under **Settings** > **General** > **Account**.

The access happens entirely on your computer and uploads nothing. Credentials such as API keys and connector sign-ins aren't copied or moved and stay in their original folder. On Team and Enterprise plans, your admin controls whether the app offers this access (it's off by default on Enterprise plans). Content your organization doesn't allow, such as memory, isn't copied or moved and stays in its original folder (see [Previously saved Claude Science work](https://claude.com/docs/claude-science/admin-controls.md#previously-saved-claude-science-work)).
