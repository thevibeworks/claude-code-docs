# Get started with Claude in Chrome

Claude in Chrome is a browser extension that allows Claude to read, click, and navigate websites alongside you. You can launch Claude in Chrome tasks from the side panel in your Chrome browser, or through Claude Cowork or Claude Code.

## Availability

Claude in Chrome is available on paid plans (Pro, Max, Ultra, Team, and Enterprise), in the Chrome side panel, Claude Cowork, and Claude Code. The side panel runs as a Claude Cowork session. On Enterprise plans, this requires an owner to enable Claude in Chrome and Cowork in the cloud; until then, the side panel uses the classic experience.

**Important:** Claude in Chrome allows Claude to interact directly with websites on your behalf. Claude in Chrome is enhanced with our safety classifiers but is still risky. Please review **[Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428-using-claude-in-chrome-safely)** before use.

---

## Where you can use Claude in Chrome

### Claude Code integration

Claude Code and the Chrome extension work together for a build-test-verify workflow:

- Build with Claude Code in your terminal, then deploy to a URL Claude can reach.

- Test and verify in the browser with the Chrome extension.

- Debug issues using console logs—Claude can read errors, network requests, and DOM state directly.

This integration is especially useful for design verification (comparing Figma mocks to built output), live debugging, and automated testing.

### Control browser actions from Claude Desktop (Chat, Claude Cowork, and Claude Code)

When you start a chat, task, or session in Claude Cowork that touches a website, Claude can open the browser directly in Chrome and do the work, clicking, typing, and filling out forms the way a person would. You can let Claude handle work in the browser without switching windows.

**Note:** Claude Cowork also has a browser built into the Claude Desktop app, with nothing to install. It's rolling out gradually this week. If you already use Claude in Chrome, it stays your preferred browser for Cowork; otherwise Cowork uses the built-in browser by default. Choose either one in **Settings > Cowork > Preferred browser**. Learn more in **[Use the built-in browser in Claude Cowork](https://support.claude.com/en/articles/16607400)**.

Follow these steps to connect Claude in Chrome in your desktop app:

1. Click your initials in the lower left corner, then select “Settings.”

2. Go to **[the connectors page](https://claude.ai/customize/connectors)**.

3. Find **Claude in Chrome** in the list and click “Configure.”

4. Toggle the connector on, then download and install the extension if you haven’t already.

Completing these steps will add Claude in Chrome to the “Connectors” drop-down on your chats with Claude. This is disabled by default, so you’ll need to enable it manually for each conversation.

### Chat with Claude in the browser side panel

Open the Claude side panel to work with Claude right next to the page you're on. Claude sees what's on the page and can act on it, reading, clicking, typing, navigating, and filling forms, so you can get help without leaving your browser window.

On Max, Ultra, and Team plans, on Pro plans as the rollout reaches you, and on Enterprise plans where your admin has enabled it, the side panel runs as a Claude Cowork session, which means:

- **Your conversations are saved.** Every side panel session appears in your history like any other Cowork session.

- **Sessions move with you.** Start a session in the side panel and pick it up on the web, in Claude Desktop, or on Claude Mobile. Sessions live with your Claude account rather than with the machine you started on.

- **Your skills, plugins, and connectors work here.** They behave the same way they do in Cowork on desktop. Save a skill in the side panel and run it from any surface.

The side panel is a good fit for in-the-moment browsing tasks:

- Summarize or compare what's open across your tabs.

- Pull details off a page into a note, doc, or form.

- Walk through a task on a site step by step while you watch.

The side panel starts in "Automatically approve" mode: Claude works continuously, reviews each action for safety, and pauses to ask you when something needs your approval. If you switch to a different mode, **the side panel keeps your choice for future sessions**. Learn more in the[**Claude in Chrome permissions guide**](https://support.claude.com/en/articles/12902446).

**Note:** On Enterprise plans, the Cowork side panel requires your admin to enable Cowork in the cloud and Claude in Chrome for your organization. If you see the classic side panel, contact your admin. Learn more in **[Claude in Chrome admin controls](https://support.claude.com/en/articles/13065128-claude-in-chrome-admin-controls#h_bdb63199e1)**.

To open the side panel, click the Claude icon in your Chrome toolbar. It stays visible while you browse. If you haven't installed the extension yet, see **[Install Claude in Chrome](#h_e0aabae2db)** below.

**Note:** The side panel reads the tab you're on with no extra setup. Tasks that need your local files, your computer, or Claude driving Chrome from another surface still need the Claude Desktop app open and connected, even though your session runs in the cloud.

**Note:** Recorded workflows are available in the classic side panel only.

## Model selection

Claude in Chrome is available on all public models.

---

## Install Claude in Chrome

1. Open a Google Chrome browser window.

  1. **Note:** Claude in Chrome is not supported on other Chromium-based web browsers or mobile devices.

2. Visit the **[Chrome Web Store](https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn)** to find Claude in Chrome.

3. Click "Add to Chrome" to install the extension.

4. Sign in with your Claude account credentials when prompted.

5. Pin the extension by clicking the puzzle piece icon, then the thumbtack next to "Claude."

6. Grant the necessary permissions to enable Claude to interact with your browser.

The Claude icon will appear in your Chrome toolbar. Click it to open Claude in a side panel that stays visible while you browse.

---

## Permissions required to install Claude in Chrome

You will need to grant Claude in Chrome the following permissions to install and use the extension:

| **Permission**                      | **Why Claude needs this**                                                                                                                                              |
| ----------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| sidePanel                           | This lets Claude appear as a panel on the side of your browser, so you can chat with Claude while browsing any website.                                                |
| storage                             | This lets Claude save your preferences so they're still there when you close and reopen your browser.                                                                  |
| scripting                           | This lets Claude read text on webpages so it can help you with tasks.                                                                                                  |
| debugger                            | This is what allows Claude to actually control your browser – clicking buttons, typing text, and taking screenshots – when you ask it to complete tasks for you.       |
| tabGroups                           | This lets Claude organize tabs it opens into a separate group with a different color, so you can easily tell which tabs Claude is using versus your personal browsing. |
| tabs                                | This lets Claude open, close, and switch between browser tabs when completing tasks for you.                                                                           |
| alarms                              | This lets Claude run scheduled tasks at specific times you choose – like checking something on a website at a set time every day.                                      |
| notifications                       | This lets Claude send you a notification on your computer when it finishes a task or needs you to take action.                                                         |
| system.display                      | This lets Claude know the size of your screen so it can accurately click in the right places when automating tasks.                                                    |
| webNavigation                       | This lets Claude intervene if it detects that you are on a high-risk website.                                                                                          |
| declarativeNetRequestWithHostAccess | This lets the extension identify itself to Anthropic's servers, helping us understand how the browser extension is being used and troubleshoot any issues.             |
| offscreen                           | This lets Claude play notification sounds in the background when your attention is needed.                                                                             |
| nativeMessaging                     | This will let the extension seamlessly integrate with other Anthropic products on your computer like Claude Desktop or Claude Code once we enable that capability.     |
| downloads                           | This lets Claude download files from websites and open them when you ask it to save or work with files as part of an automated workflow.                               |
| unlimitedStorage                    | This lets Claude store more data locally (like complex instructions for a detailed workflow) beyond the normal limits that Chrome sets for extensions.                 |

Refer to the **[Google Chrome Permissions documentation](https://developer.chrome.com/docs/extensions/reference/permissions-list)** for more information.

## Core capabilities

### Record a workflow (classic side panel)

Recording a workflow is only available in the classic side panel, which some Enterprise organizations still have. If your side panel runs as a Cowork session, you can't switch back to the classic one. On Pro, Max, Ultra, and Team plans, you can **[record a skill](https://support.claude.com/en/articles/12512198)** in Claude for Mac instead.

In the classic side panel, you can teach Claude a workflow by recording the steps yourself, and Claude learns to repeat them. This is useful for repetitive browser tasks that follow the same pattern each time. To record a workflow:

1. Click the record icon in the extension panel.

2. Perform the steps you want Claude to learn.

3. Stop recording when finished.

4. Save the workflow as a shortcut for future use.

### Console logs

Claude can now read browser console output, including errors, network requests, and DOM state. This helps developers identify and debug issues without leaving the browser.

### Scheduled tasks

To run a task on a schedule, use **[scheduled tasks in Claude](https://support.claude.com/en/articles/13854387)**. If the task needs Chrome, set it up in Claude Desktop and turn on **Require this computer**. It runs while your computer is awake and Claude Desktop is open.

On Team and Enterprise plans, shortcuts you already scheduled in the extension keep running, and the classic side panel can still schedule new ones.

### Multi-tab functionality

Claude can manage multiple browser tabs simultaneously. Drag tabs into Claude's designated tab group to enable Claude to view and interact with all grouped tabs at once—eliminating the need to manually switch between tabs to compile information.

### Enhanced site navigation

Claude has built-in knowledge of how to navigate popular platforms including Slack, Google Calendar, Gmail, Google Docs, and GitHub. Simple commands like "schedule a meeting" or "update the doc" work without detailed step-by-step instructions. We're continuously expanding Claude's site-specific capabilities.

### Sign in with 1Password

When a task requires signing in, Claude can request the login from 1Password instead of stopping at the login page. You approve each request with biometrics, and 1Password fills the credential directly so Claude never sees your password or one-time code. 1Password for Claude is in beta on macOS. Learn more in **[Get started with 1Password for Claude](https://support.claude.com/en/articles/15936181)**.

### Sign in with the secure form

When a task requires signing in, Claude can show you a secure sign-in form in Claude Desktop, on the computer where Chrome is open. Check that the form names the site you expect, then enter your password or one-time code. The browser fills it in for you. Support for PINs and API keys is rolling out gradually. Claude can also look for a one-time code in your connected apps, such as email, and ask you to approve it.

The form and codes work in chats and Cowork tasks when Claude Desktop is open on macOS or Windows. They aren't available for some organizations, including those that have enabled HIPAA. Learn more about what Claude can see in **[Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428)**.

The form isn't available on every site. If it doesn't appear, sign in on the site yourself, and don't type your password into the chat.

### Background workflows

Claude handles complex, multi-step workflows and keeps working even when you switch tabs (as long as Chrome is open). Enable notifications to receive alerts when Claude requires permission or completes a task, allowing you to focus on other work while Claude processes tasks in the background.

### Visual context sharing

Share visual information directly with Claude by uploading images or capturing screenshots of specific screen regions. Point Claude to the exact button, field, or detail—much faster than describing complex layouts in words.

### Image uploads

Give Claude an image and tell it where to upload, whether it's an expense report, form attachment, or picture upload.

### Skills and shortcuts

To reuse instructions, save them as a **[skill](https://support.claude.com/en/articles/12512180)** and type "/" in the side panel to run it.

Shortcuts are the older way to do this. They work only in the classic side panel, on Team and Enterprise plans:

1. After crafting a prompt that works well, save it as a shortcut.

2. Access your saved shortcuts by typing "/" in the chat.

3. Select your shortcut to instantly apply the same instructions.

4. Edit or delete shortcuts through the extension settings.

On Pro and Max plans, shortcuts no longer run. If you saved some, you can still see and copy them in the extension's settings.

### Contextual suggestions

Get prompt suggestions and helpful tips based on the website you're visiting, so you always have a starting point with Claude.

---

## For Team and Enterprise users

If you're using Claude in Chrome on a Team or Enterprise plan, your admin may have configured settings that affect your experience:

- **Extension availability:** Your admin controls whether the extension is enabled for your organization.

- **Site access:** Your admin can restrict which websites Claude is allowed to access using allowlists and blocklists.

If you're unable to install or use the extension, contact your organization's admin. For admin documentation, see **[Claude in Chrome admin controls](https://support.claude.com/en/articles/13065128-claude-for-chrome-admin-controls)**.