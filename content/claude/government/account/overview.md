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

# Your account

> Check your own account details, usage limits, and active sessions in the Claude for Government web portal.

> **Who this is for:** Anyone with a Claude for Government account.

The Account portal is where you view your own details rather than manage other people. Nothing you do here affects any other user. Open the web portal in a browser at your agency's Claude for Government address followed by `/gateway`. You use Claude itself in a Claude app, such as Claude Desktop, not in this portal.

If you are a regular user with no administrative role, this is where you land immediately after signing in, and it is the only part of the web portal you will see.

> **For organization owners:** You land in the organization admin area instead when you sign in. You can reach your own account pages at any time from the **Switch to user view** link in the page footer.

## What's here

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/YDtHc5-l5SyaZ87y/images/government/videos/user-05-your-account-usage-limits-and-getting-help-v4.mp4?fit=max&auto=format&n=YDtHc5-l5SyaZ87y&q=85&s=958cd63c3c91a3e7b3ad3fb2d41e8ddf" aria-label="Video walkthrough: Your account, usage limits, and getting help" />

Video: Your account, usage limits, and getting help (1 min 16 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> Your account pages are in the web portal. In a browser, open your agency's Claude for Government address followed by /gateway, and sign in. Account shows who you are and what access you have.
>
> Usage shows how much of your allowance you have used, and when it resets. If a limit fills, your access pauses until it resets.
>
> Sessions lists every place you are signed in. To sign one out, select Sign out on its row.
>
> In the app, your session ends after a period of inactivity that your agency sets. Claude Desktop then asks you to sign in again.
>
> Select the Sign in again button. Your browser opens. Finish signing in there, and the app reconnects. Your chats stay on your computer.
>
> If something isn't working, your help desk may ask for a diagnostic report. In Claude Desktop, you make one from the Help menu, under Troubleshooting.
>
> Export it to a file, then review it before you attach it to your ticket, so you know what you are sharing.
>
> Ask your organization's owner about your access or allowance, and your IT help desk about the app.

* The [**Account**](https://claude.com/docs/government/account/profile.md) tab shows who you are, including your name, email address, organization, role, and seat tier.
* The [**Usage**](https://claude.com/docs/government/account/usage.md) tab shows how much of your personal allowance you have used and when it next resets.
* The [**Sessions**](https://claude.com/docs/government/account/sessions.md) tab lists every browser and Claude application where you are currently signed in, with the option to sign any of them out remotely.

## The page footer

At the bottom of every page in this portal you will find your email address and a **Sign out** button. Signing out from the footer ends the session you are currently using. Whether your next sign-in asks for your credentials depends on your agency's single sign-on setup.

> **For organization owners and tenant administrators:** The footer also includes a **Switch to admin view** link that takes you back to the administrative area.

## Make a diagnostic report

If your help desk asks for a diagnostic report, open Claude Desktop, go to **Help > Troubleshooting > Generate Diagnostic Report**, and click **Export to file**. On Windows and Linux, **Help** is in the application menu (☰). Review [what the report contains](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report) before you share the file.
