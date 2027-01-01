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

# Design and Slides in Claude Desktop on 3P

> Turn on Design and Slides in Claude Desktop on 3P so that users can make designs and slide decks with Claude, and give Claude your brand with a design system

Design and Slides let users of [Claude Desktop on third-party (3P)](https://claude.com/docs/third-party/claude-desktop/overview.md) ask Claude for a slide deck or a design, such as a wireframe, and directly edit the result in the artifact. With design systems, you can provide brand and style templates that Claude follows when it creates designs and slides. Design and Slides require Claude Desktop 4.16336.0 or later, and they're off by default.

## Turn on Design and Slides

### In the Enterprise Admin Console

In the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md):

1. Go to **Organization settings > Desktop 3P > Capabilities**.
2. Turn on the **Artifacts** switch. The **Design** and **Slides** switches appear under it.
3. Turn on the **Design** switch, the **Slides** switch, or both.
4. Click **Save changes**.

A [group's permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) has the same switches, and its settings override the organization's settings for that group.

### In MDM or a bootstrap server

Set these keys in your [MDM configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md) or [bootstrap response](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#response-schema). To turn on only one of Design and Slides, leave out the other's key.

```json theme={null}
{
  "artifactsEnabled": true,
  "artifactsDesignEnabled": true,
  "artifactsSlidesEnabled": true
}
```

The other two keys work only while `artifactsEnabled` is `true`. `artifactsEnabled` controls only Design and Slides artifacts. In Claude Desktop 20.3155.0 or later, the three keys also decide whether users have Design and Slides in [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions.

### Settings for live artifacts

Live artifacts are interactive pages that Claude saves on the device. In Claude Desktop 20.10192.0 or later, Claude can also make and change live artifacts in [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions that run on the user's computer, including live artifacts that a chat or task made. In **Manual** mode, Claude asks before it makes a live artifact in a Code session, and before it first changes one that it hasn't saved in that session.

These keys control live artifacts, in Code sessions too, whatever the value of `artifactsEnabled`:

* **Turn off live artifacts**: set [`liveArtifactsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#liveartifactsenabled) to `false`.
* **Stop live artifacts from asking Claude**: set [`artifactsClaudeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#artifactsclaudeenabled) to `false`. Requires Claude Desktop 19.9903.0 or later.
* **Stop live artifacts from calling users' connectors**: set [`artifactsConnectorsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#artifactsconnectorsenabled) to `false`. Requires Claude Desktop 19.9903.0 or later. In Claude Desktop 20.10192.0 or later, this setting also stops users from [sending designs to other apps](#send-a-design-to-another-app).
* **Let live artifacts use the camera and the microphone**: set [`artifactsDeviceAccessEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#artifactsdeviceaccessenabled) to `true`. The key is off until you set it, and requires Claude Desktop 20.3155.0 or later, so [update your devices first](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). Claude Desktop asks the user before a live artifact first uses the camera or the microphone, and the user can change the answer under **Permissions** in the live artifact's **⋯** menu. On Windows, the camera works from the next start of Claude Desktop after the app has received the key. It doesn't work there if **Keep only your organization ID and restrictions on disk** is on in the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-data.md#configuration-kept-on-devices). Because the key is on, Windows can then also ask the user to let Claude use the camera when the user only chooses a microphone in Claude Desktop, for example to dictate a message. A live artifact can save what it captures or send it to Claude.

In Claude Desktop 20.3155.0 or later, users can click **Comment** on a live artifact that is open beside its chat or task, and the comment goes into the message box for Claude. In Claude Desktop 20.10192.0 or later, users can also comment on the live artifact's own page. Claude Desktop then opens the chat or task that the comment goes to. If that task is archived or deleted, the comment starts a new task.

In Claude Desktop 20.3155.0 or later, users can also export a live artifact from **Export** in its **⋯** menu, as PDF, HTML, or Markdown.

## Use Design and Slides

Design and Slides work in [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md), which is on by default. In Claude Desktop 20.3155.0 or later, they also work in [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions that run on the user's computer. All of a user's designs and decks are listed under **Artifacts** in the sidebar. To export one, users open it and click **Export**. To copy one, users open it, click its name, and click **Duplicate**. To delete one, they right-click it in the list and click **Delete**. You don't need to allow any hosts for Design and Slides, with two exceptions: your plugin marketplace, if you provide design systems, and the video sites, if users play [videos on slides](#videos-on-slides). Design and Slides work with [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) on, without videos.

On the home screen, users can start a design or a deck by typing `/design` or `/slides` in the message box, followed by what they want to make. In Claude Desktop 20.3155.0 or later, the same commands work in a Code session that runs on the user's computer, and the design or deck opens beside the session. Claude's design and deck tools aren't available in Code sessions that run over [SSH](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) or in WSL, or that start through a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md). Before Claude Desktop 20.3155.0, the tools aren't available in any Code session.

In Claude Desktop 19.56994.0 or later, Claude can also create and change designs and decks in runs of [scheduled tasks](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md). In those versions, **Manual** mode has these approvals:

* **In a task**: Claude asks before it creates a design or a deck, and before the task first saves each one. Claude can make later saves without asking.
* **In a chat, or in a scheduled run in the Claude tab**: Claude can create and save designs and decks without asking.
* **In a Code session**: in Claude Desktop 20.3155.0 or later, Claude asks before it creates a design or a deck and before it saves files to one. After Claude has saved a design or a deck in the session, Claude can make small changes to it without asking. The user can choose **Always allow** on these approvals, and **Always allow** for saves then also covers files from the session's folders. Scheduled runs in Code have the same approvals.
* **In all of these sessions**: Claude still asks before some changes, such as uploading an image or a font. Outside Code, Claude also asks before it adds a file directly from one of the user's folders, unless the user's **Allow for this task** choice covers that file.

In Claude Desktop 20.3155.0 or later, when Claude asks to create a design or a deck, save one, or upload a file to one in a task, the user can choose **Allow for this task**. Claude then doesn't ask again in that task for the same kind of change to any of the user's designs and decks, within these limits:

* **Files from the user's folders**: in Claude Desktop 20.10192.0 or later, the choice for saves also covers files in folders that the user connected to the task, if Claude can read the file in that task without asking. In Claude Desktop 20.12914.0 or later, the choice for uploads also covers files in these folders, and both choices cover files that the user attached to the task. Earlier versions ask before each upload of a file from outside the task's outputs folder. With either choice, Claude still asks about a file in a connected folder that is named like a file of passwords or keys, about attached files with some such names, such as `.env`, and while a [hook](https://claude.com/docs/third-party/claude-desktop/hooks.md) could run when Claude reads a file. Before Claude Desktop 20.10192.0, Claude asks about every change that uses a file from outside the task's outputs folder.
* **How long the choice lasts**: in Claude Desktop 20.10192.0 or later, the choice for creating and saving stays with the task after the app restarts, and after the same user signs out and signs in again. The choice ends when the task is deleted or when another person writes in the task. Where the sign-in doesn't name the user, as with an API key, the choice also ends when the user signs out. The choice for uploads ends at the latest when the app quits. Before Claude Desktop 20.10192.0, that is true of every choice.
* **How you remove the choice**: set [`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) to `false`. Claude Desktop then also offers **Allow for this session** instead of **Always allow** in Code.

These restrictions apply to Design and Slides in Claude Desktop on 3P:

* **Sharing with other users**: not available.
* **Comments**: users can comment on designs and decks. They can also send a comment to Claude, with **Send to Claude** or `@claude`. The comment goes to the chat or task that the design or deck was last open beside, or else to the one that made it. If neither is available, a comment sent from the design's or deck's own page starts a new task, unless the Claude tab is off. In Claude Desktop 20.3155.0 or later, a comment sent while the design or deck is open beside a Code session goes to that Code session.
* **Comments that Claude sees**: in Claude Desktop 19.56994.0 or later, when Claude reads the comments on a design or a deck, Claude also sees the comments that the user didn't send to Claude. Before that release, Claude sees only the comment threads sent to Claude. Claude can mark the threads that it sees as resolved without asking the user. Claude can also reply to them without asking in a chat, a task, or a scheduled run in the Claude tab, but asks before it replies in a Code session.
* **Export**: designs export to HTML, PDF, and PNG, and **Entire project (.zip)** exports a design's pages, files, and uploads. Decks export to PowerPoint, PDF, and HTML. In Claude Desktop 6.28899.2 or later, users can also export a slide as PNG. Users can't export a design to PowerPoint, or send designs and decks to Google Slides. In Claude Desktop 20.10192.0 or later, users can [send a design to some other apps](#send-a-design-to-another-app). Where users have Code sessions on the computer, they can also open a design's menu and click **Hand off to Claude Code** to open the **Code** tab with a prompt that asks Claude to build the design. Neither option is available for decks.
* **Connectors**: designs and decks can't use connectors.
* **Web content**: designs and decks don't load images, fonts, or scripts from the web in Claude Desktop. Their exported HTML files can, when someone opens them in a browser. In Claude Desktop 20.3155.0 or later, decks can play [videos](#videos-on-slides) from some sites. In Claude Desktop 18.57950.0 or later, links in designs and decks open in the user's web browser. In Claude Desktop 20.10192.0 or later, a link to another of the user's designs or decks opens in Claude Desktop instead.
* **Migration**: the [migration to Claude Enterprise](https://claude.com/docs/third-party/claude-desktop/move-to-claude-enterprise.md) leaves out designs, decks, and the design systems that users added on the computer. Before you move to Claude Enterprise, have users export to files the designs and decks that they need. The originals stay on the computer. In Claude Desktop 7.37095.0 or later, the [automatic import of earlier third-party sessions](https://claude.com/docs/third-party/claude-desktop/import.md#automatic-import-of-earlier-third-party-sessions) includes designs and decks. In Claude Desktop 18.19841.0 or later, a [Claude Desktop export](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#what-a-claude-desktop-export-moves) also includes designs and decks. The automatic import and the export leave out the design systems that users added on the computer. To use those design systems on a new device, users [add the design systems again](#add-a-design-system-on-one-computer) on the new device.

### Videos on slides

In Claude Desktop 20.3155.0 or later, decks can play videos from YouTube, Vimeo, Loom, and Google Drive. Users paste the video's link onto a slide. The video's player loads directly from the video's site, so the device must be able to reach the [hosts of that site](https://claude.com/docs/third-party/claude-desktop/firewall.md#hosts-for-optional-features).

Videos are on by default. In these cases, a slide links to the video instead of playing it:

* **You turn videos off**: set [`artifactsEmbeddedVideosEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#artifactsembeddedvideosenabled) to `false`. Update your devices to Claude Desktop 20.3155.0 or later first, because an [earlier version doesn't recognize the key](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize).
* **You turn off non-essential services**: [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) is `true`.
* **Your organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans)**: this applies to organizations on the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).
* **You use [Claude for Government](https://claude.com/docs/government/deploy-desktop/configure.md)**: videos are off by default.

### Send a design to another app

In Claude Desktop 20.10192.0 or later, users can send a design to an app such as Canva, Gamma, or Miro. When a user opens a design and clicks **Export**, **Send to** lists the supported apps whose [connector](https://claude.com/docs/third-party/claude-desktop/extensions.md#provide-connectors-and-plugins) is set up for the user and that the user hasn't turned off.

After the user selects an app and confirms, Claude Desktop gives Claude the design as a file, in the chat or task beside the design or in a new task. Claude reads the file and makes a copy in the other app with the connector's tools. The content of the design therefore goes to your inference provider and, through the connector, to the other app. Your [tool permissions](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-permissions-for-managed-mcp-servers) for the connector apply to each call.

In these cases, users can't send a design to another app:

* **You turn off connectors for artifacts**: set [`artifactsConnectorsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#artifactsconnectorsenabled) to `false`
* **Your organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans)**: this applies to organizations on the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)
* **The design is open beside a chat without [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis)**: users can open the design from **Artifacts** in the sidebar and send it from there

## Design systems

A design system gives Claude your brand: your colors, type, logos, and rules, in a folder of plain files. Claude uses it when it creates designs and slide decks. Design systems require Claude Desktop 5.11492.0 or later. **Artifacts** must be on, and so must **Design**, **Slides**, or both. In versions before 6.6395.0, **Design** must be on.

| | On one computer | For your organization |
| - | - | - |
| **Who sets it up** | Any user, in Settings | An admin, as a plugin |
| **Who can use it** | The user who added it | All users your settings reach |
| **How you update it** | Choose the folder again, or [ask Claude](#ask-claude-to-change-a-design-system) | Publish a new version and change the commit in your settings |

Users can have both kinds and choose which one Claude uses.

### Create a design system

Write the files yourself, or have Claude draft them with a skill:

1. Put your brand's logos, fonts, guidelines, and any decks or code that show the brand well in one folder.
2. Start a conversation from the home screen, add that folder with **Project or folder**, type `/`, choose **draft-design-system**, and describe what you want. For example: "Draft a design system for Acme from the files in this folder."
3. Claude writes the design system as a new folder, and tells you what it assumed and what's missing.
4. In Claude Desktop 20.10192.0 or later, Claude can also give you the design system as one file. Click **Save plugin** on the file's card to add the design system under **Settings > Design systems** on your computer. If the card has no **Save plugin** button, [add the folder](#add-a-design-system-on-one-computer) instead.

In Claude Desktop 20.10192.0 or later, you can also start in **Settings > Design systems**: click **New design system** and select **Using Claude**. This option and **Save plugin** aren't available where an administrator sets [`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled) to `false`.

A design system has these files. To change them later, edit them yourself or ask Claude.

| File or folder | What it holds |
| - | - |
| `README.md` | Your brand in words: voice, look, and the rules that always apply. Claude reads all of it every time, so keep it short. Claude finds your other files through it, so name each one by its path. You can also use this file to list skills that you want Claude to follow, but Claude may not always use them, so write the rules that matter most here. |
| `tokens.json` | Your exact colors, text styles, spacing, and corner radius. Give each a name and a note on when to use it. |
| `tokens.css` | The same values as a stylesheet, which also loads your fonts in designs. If you edit `tokens.json`, make the same change here. |
| `fonts/` | Font files: `.woff2`, `.woff`, `.ttf`, or `.otf`. Include only fonts whose license lets you share them. |
| `assets/` | Logos, icons, and pictures, with one folder for each group. Leave out design source files such as `.ai`, `.psd`, and `.tiff`. |
| `components/` | Optional: interface parts, such as buttons, as code. |

To create a design system yourself instead of with the skill, write a `README.md`, a `tokens.json`, and a `tokens.css`. Below is an example `tokens.json`. Keep its structure, use each name only once, and write colors as hex, `rgb()`, `hsl()`, or `oklch()`.

> [accordion] Example tokens.json
>
> ```json tokens.json theme={null}
> {
>   "version": 1,
>   "color": {
>     "themes": [{ "id": "light", "name": "Light" }],
>     "tokens": [
>       { "name": "surface", "value": "#ffffff", "usage": "Page background." },
>       { "name": "ink", "value": "#1f2933", "usage": "Text on surface." },
>       { "name": "brand", "value": "#0b5fff", "usage": "Main buttons." },
>       { "name": "on-brand", "value": "#ffffff", "usage": "Text on brand." }
>     ]
>   },
>   "type": {
>     "fonts": [
>       { "family": "Acme Sans", "file": "fonts/AcmeSans-Regular.woff2", "weight": "400" },
>       { "family": "Acme Sans", "file": "fonts/AcmeSans-Bold.woff2", "weight": "700" }
>     ],
>     "families": { "sans": "\"Acme Sans\", Arial, sans-serif" },
>     "groups": [
>       {
>         "name": "Text",
>         "family": "sans",
>         "styles": [
>           { "name": "heading", "fontSize": "32px", "lineHeight": "40px", "fontWeight": 700, "usage": "Page and slide titles." },
>           { "name": "body", "fontSize": "16px", "lineHeight": "24px", "fontWeight": 400, "usage": "All other text." }
>         ]
>       }
>     ]
>   },
>   "spacing": {
>     "tokens": [
>       { "name": "space-1", "value": "8px", "usage": "Small gaps." },
>       { "name": "space-2", "value": "24px", "usage": "Large gaps." }
>     ]
>   },
>   "radius": {
>     "tokens": [{ "name": "radius-md", "value": "8px", "usage": "Cards." }]
>   }
> }
> ```

Below is an example `tokens.css` with the same values.

> [accordion] Example tokens.css
>
> ```css tokens.css theme={null}
> /* Acme Design System */
> :root {
>   --surface: #ffffff;
>   --ink: #1f2933;
>   --brand: #0b5fff;
>   --on-brand: #ffffff;
>   --space-1: 8px;
>   --space-2: 24px;
>   --radius-md: 8px;
>   --font-sans: "Acme Sans", Arial, sans-serif;
> }
>
> .heading {
>   font-family: var(--font-sans);
>   font-size: 32px;
>   line-height: 40px;
>   font-weight: 700;
> }
> .body {
>   font-family: var(--font-sans);
>   font-size: 16px;
>   line-height: 24px;
>   font-weight: 400;
> }
>
> @font-face {
>   font-family: "Acme Sans";
>   src: url("fonts/AcmeSans-Regular.woff2") format("woff2");
>   font-weight: 400;
> }
> @font-face {
>   font-family: "Acme Sans";
>   src: url("fonts/AcmeSans-Bold.woff2") format("woff2");
>   font-weight: 700;
> }
> ```

In Claude Desktop 6.6395.0 or later, you can leave out `tokens.css` when you add a folder in Settings. Claude Desktop generates it from `tokens.json`. It also replaces any `tokens.css` whose first comment says it was generated from `tokens.json`. Plugins must always include `tokens.css`.

### Add a design system on one computer

1. Go to **Settings > Design systems**, click **New design system**, and select **From a folder**. Before Claude Desktop 20.10192.0, **New design system** opens the folder picker directly.
2. Choose the folder, with `README.md` at its top level, and confirm. The folder's name becomes the design system's title.
3. Open the **⋯** menu on its row to make it the default, update it, or remove it.

![The Design systems page in Settings, with one design system named Acme Design System. Its menu offers Update, Set as your default, and Remove.](https://mintcdn.com/claude-ai/xEU5aUrWogVFdhjp/images/third-party/design-systems-settings.png?fit=max\&auto=format\&n=xEU5aUrWogVFdhjp\&q=85\&s=9e1936ba20dc3a271c2c5e7e419917b6)

A design system added from a folder, with its menu open.

You can add up to 4,080 files and 256 MB. Files larger than 20 MB are skipped. Before Claude Desktop 20.10192.0, the limit is 1,024 files. If you set [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders), the design system folder must be inside one of the folders you allow.

### Ask Claude to change a design system

In Claude Desktop 20.10192.0 or later, you can ask Claude, in a chat, a task, or a Code session that runs on the computer, to change a design system that you added on the computer. In **Manual** mode, Claude asks before the task first saves to the design system. In a chat, Claude saves without asking. If you added the design system before Claude Desktop 20.10192.0, Claude asks before every save, in a chat too.

Claude changes the copy that Claude Desktop keeps, and not the folder that you added. If you later click **Update** and choose that folder again, the folder's files replace Claude's changes.

### Package a design system as a plugin

To share a design system with your organization, put it in a [plugin marketplace](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md), such as a Git repository. Make one plugin for each design system. Inside the plugin, name the folder exactly `design-system`:

> [accordion] Example repository
>
> ```text theme={null}
> acme/brands                      your repository
>   .claude-plugin/
>     marketplace.json
>   acme-design-system/            one plugin
>     .claude-plugin/
>       plugin.json
>     design-system/               the design system folder
>       README.md
>       tokens.json
>       tokens.css
>       fonts/  assets/
> ```

Add the following to `.claude-plugin/marketplace.json`:

> [accordion] Example marketplace.json
>
> ```json .claude-plugin/marketplace.json theme={null}
> {
>   "name": "acme-brands",
>   "owner": { "name": "Acme" },
>   "plugins": [
>     {
>       "name": "acme-design-system",
>       "source": "./acme-design-system"
>     }
>   ]
> }
> ```

Add the following to `acme-design-system/.claude-plugin/plugin.json`:

> [accordion] Example plugin.json
>
> ```json acme-design-system/.claude-plugin/plugin.json theme={null}
> {
>   "name": "acme-design-system",
>   "displayName": "Acme Design System",
>   "version": "1.0.0",
>   "description": "The Acme brand."
> }
> ```

| Field | Value |
| - | - |
| `name` in marketplace.json | The marketplace's name, without spaces. |
| `owner.name` | Your company or team. |
| `plugins[].name` | The plugin's name, without spaces. Put the same name in plugin.json. |
| `plugins[].source` | The plugin's folder. It must be in the same repository, not a Git submodule. |
| `displayName` | The title users see. If you leave it out, users see the plugin's name. |
| `version` | Raise it whenever you change the files. |

If you don't use Git, a marketplace can also be a [file on a web server](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#host-the-marketplace-over-https-instead-of-git). For design systems, serve it from your inference gateway or bootstrap server. In Claude Desktop 6.6395.0 or later, you can use another web server if you set `manifestSha256` in the marketplace's entry and `sha256` for the plugin's archive in marketplace.json.

### Choose which plugins are design systems

Write each design system as `plugin@marketplace`, using both names from marketplace.json. The first design system that you list is your organization's default. In the marketplace entry, set `ref` to a full 40-character commit, not a branch or tag. For the other fields, see [Plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md).

In the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md):

1. Go to **Organization settings > Desktop 3P > Plugins** and add the marketplace. Enter the commit in **Ref**.
2. Go to **Organization settings > Desktop 3P > Capabilities** and list the plugins in the **Design systems** row.
3. Click **Save changes**.

![The Design systems row in the Enterprise Admin Console, listing acme-design-system@acme-brands and acme-events@acme-brands.](https://mintcdn.com/claude-ai/msdr55ad2blOjJDO/images/third-party/design-systems-console.png?fit=max\&auto=format\&n=msdr55ad2blOjJDO\&q=85\&s=8f02c0a866cc775591417eb7de33e560)

The Design systems row on the console's Capabilities page.

In MDM or on a bootstrap server, set `allowedPluginMarketplaces` and `artifactsDesignSystemPlugins`. In an MDM profile, write each list as a string, as shown in [Configuration format](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types-in-a-profile-or-registry-policy).

> [accordion] Example configuration
>
> ```json theme={null}
> {
>   "allowedPluginMarketplaces": [
>     {
>       "source": "github",
>       "repo": "acme/brands",
>       "ref": "3f9c1a7be04d52816f0c9d3e8a7b64125de0f983",
>       "credentialKind": "userGit"
>     }
>   ],
>   "artifactsDesignSystemPlugins": [
>     "acme-design-system@acme-brands"
>   ]
> }
> ```

After you change the list of design systems, users see the new list once they restart Claude Desktop.

![The Design systems page in Settings, with Acme Design System marked Org default and Acme Events marked Organization.](https://mintcdn.com/claude-ai/xEU5aUrWogVFdhjp/images/third-party/design-systems-organization.png?fit=max\&auto=format\&n=xEU5aUrWogVFdhjp\&q=85\&s=de8332f7979e60fa646e9948debde343)

What users see in Settings.

Users can choose their own default, but they can't update or remove your organization's design systems. When a user asks for a design or a deck, Claude uses the default or the one the user requests.

### Turn off design systems

To keep Design and Slides on without design systems, set [`artifactsDesignSystemsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#artifactsdesignsystemsenabled) to `false`. Design systems are on while the key is unset. The key requires Claude Desktop 19.9903.0 or later.

While design systems are off:

* **Settings**: Claude Desktop hides **Settings > Design systems**, so users can't add, update, or remove a design system, or change their default. Claude can't change a design system either.
* **Conversations**: users can't pick a design system for a conversation, and Claude applies neither your organization's default nor the user's own.
* **Earlier work**: Claude Desktop deletes nothing, and a conversation keeps the design system that it already uses.

### If a design system doesn't appear

Open `main.log` in the app's [logs folder](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) and look for the plugin's name and one of these words:

| Word in the log | What to fix |
| - | - |
| `unpinned` | For a Git marketplace, set `ref` to the full commit. For a web server, set `manifestSha256`. |
| `external` | Move the plugin into the marketplace's own repository. |
| `unverified` | In marketplace.json, add the `sha256` of the plugin's archive. |
| No line for the plugin | Check that `plugin@marketplace` is spelled correctly, that the computer can fetch the repository, and that Artifacts and Design, Slides, or both are on. |

If the design system appears but Claude can't read it, check that its folder is named `design-system`.
