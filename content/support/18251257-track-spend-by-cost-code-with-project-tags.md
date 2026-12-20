# Track spend by cost code with project tags

This article explains how to tag projects, chats, and sessions with the codes your organization already uses, such as a work breakdown structure (WBS) code, charge code, or client-matter number. You can then see most spend by tag, in your organization settings or through the API.

Tags on projects, chats, and sessions are available on Claude Enterprise plans. They aren't available to organizations with a HIPAA configuration, customer-managed encryption keys (CMEK), zero data retention (ZDR), including ZDR for Claude Code, minimal data retention, FERPA, Access Transparency, or data stored outside the US. They also aren't available to organizations that route Claude Desktop through their own model provider.

**Important:** Work in a project uses the project's tags. Work outside a project can be tagged on the chat or session.

## How project tags work

Project tags use two pieces:

- **Tag:** The category you report on, like `cost_code` or `client_matter`.

- **Value:** The code itself, like `CC-1042`.

An owner creates the tag and its values, and anyone who can edit a project can set the value for that project. Each tag holds one value per project, and a project can have up to 16 tags.

## Before you begin

- **Role required to create tags and manage their values:** Primary Owner, Owner, or a custom role with Owner access or with **Tags** set to "Can manage"

- **Role required to set a project's tags:** "Can edit" access to the project

- **Role required to view spend by tag:** Primary Owner, Owner, or a custom role with Analytics view and Billing view access

- **Role required to create API keys:** Primary Owner

## Where project tags apply

| **Where the work happens**                          | **Is spend reported by project?**                                                                                                                                                          |
| --------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Chat in a project                                   | Yes                                                                                                                                                                                        |
| The unified chat and Cowork experience in a project | Yes                                                                                                                                                                                        |
| Cowork task on your computer                        | Yes. Update to Claude Desktop 3.6556.1 or later and pick one project for the task.                                                                                                         |
| The new version of projects (beta)                  | Yes, with limits                                                                                                                                                                           |
| Claude Code in your terminal or on desktop          | Yes, after you **[set the project for Claude Code](#h_7e7b25dba6)**. Requires Claude Code 2.1.305 or later (2.1.318 for the new version of projects), or Claude Desktop 3.6556.1 or later. |

Project tags don't apply to:

- Claude Code on the web, except in projects on the new version

- Claude for Office

- Claude in Chrome

- Claude Design

- Claude in Slack and Microsoft Teams

- Claude Meetings

- Artifacts

- Voice mode

- The Claude API or the Claude Console

- Claude Code through Amazon Bedrock, Google Cloud Vertex AI, a gateway, or an API key

## Set up project tags

Project tags are on automatically for eligible organizations, with no setting to turn on. To get started, create a tag.

## Create a tag and add its values

Owners can follow these steps to create a tag:

1. Navigate to **[Organization settings > Organization > Tags](https://claude.ai/admin-settings/tags)**.

2. Click "Create tag."

3. Enter a name, like `cost_code`. Names are lowercase with no spaces, and you can't change a name later. Claude shows `cost_code` as "Cost code," but CSV files and the APIs use the name you entered.

4. Under **Allowed values**, select "Predefined values only" to have users choose from your list, or "Any value" to let them enter their own.

5. If you selected "Predefined values only," add your list under **Values**. Enter one value per line, or add a CSV file with a single column with `value` as the header.

6. (Optional) Set **Projects** to "Required" to make users set a value on new projects.

7. (Optional) Set **Chats and sessions** to "Optional" to allow the tag on chats and sessions, or "Required" to make users set a value on new ones.

8. Click "Continue."

To add values later, open the tag on the **Tags** page and click "Add values" or "Import CSV."

**Note:** Tag names and values are visible to all users in your organization, so keep sensitive information out of them.

## Add a tag to a project

Anyone with "Can edit" access can add a tag to a project:

1. Open the project.

2. Under **Tags**, click "Add tag."

3. Select the tag, then pick or enter a value.

**Note:** Tag names and values are visible to all users in your organization, so keep sensitive information out of them.

## Tag a chat or session

To allow a tag on chats, Owners can follow these steps. It's off by default.

1. Navigate to **[Organization settings > Organization > Tags](https://claude.ai/admin-settings/tags)**.

2. Open the tag's **Tag settings**.

3. Set **Chats and sessions** to "Optional." To make users set a value on new chats and sessions, select "Required" instead. The tag must be set to "Predefined values only."

To add a tag:

1. In the message box, click "+" and select "Tags."

  1. In a chat or a new Cowork task, you can also type `/tags`.

  2. In a Cowork task that's already running, add tags from the menu on the task's name.

  3. In the Claude Code terminal or VS Code (2.1.345 or later), type `/tags`.

2. Pick a value.

A chat can have up to five tags, with one value each. A tag applies from your next message. If Claude is still working when you change a tag, the rest of that work may count under the new tag, so wait until it finishes.

In the terminal, a conversation's tags come back when you resume it on the same computer (Claude Code 2.1.346 or later). On earlier versions or in a new conversation, run `/tags` again. In VS Code, run it again after you reload the window. If `/tags` isn't available, restart Claude Code, or in VS Code, run **Developer: Reload Window**. `/tags` and `/project` need **[feature-flag fetching](https://code.claude.com/docs/en/env-vars#features-that-need-feature-flag-fetching)**, so they don't appear when telemetry is turned off.

If a tag allows any value, you can type one on web and desktop. Admins in your organization can see it, and it stays even if you remove the tag or the chat is deleted, so don't include sensitive information.

Tags work on:

- Chats outside projects on web and desktop, including Research

- Claude Code in your terminal, on the web, in VS Code (2.1.345 or later), in the desktop Code tab (sessions on your computer need Claude Desktop 19.9903.0 or later), and in routines

- Cowork, in the cloud or on your computer

Tags don't work on:

- Chats in a project, and Claude Code with a project set. These use the project's tags.

- Incognito chats and Claude Mobile

- Remote Control, self-hosted runners, and Cowork scheduled tasks in the cloud

- Everything listed under "Project tags don't apply to," other than Claude Code on the web

## Set the project for Claude Code

In Claude Code 2.1.345 or later, sign in with your Claude account on your own computer. Then, run `/project` with the project's ID or URL to set it until Claude Code restarts. In the terminal, add `--save` to keep it for that folder. A project your admin set with `attributionProject` can't be changed this way.

Claude Code and Cowork usage on your own computer only counts toward a project you can open. If a shared settings file names a private project, share the project with everyone who uses it, or use a separate project just for tracking spend. Anyone you share a project with can see its contents. If someone can't open the project, their usage shows as "Not in a project," or as "No tag" when grouped by a tag.

You can also set it in a settings file, using the steps below. If no project or tag is set, Claude Code usage isn't tagged. There's no warning unless your organization requires a tag, so let your users know.

1. Open the project in Claude and copy the ID that follows /project/ in its URL, stopping at any question mark.

2. Open `.claude/settings.json` in a repository, or `~/.claude/settings.json` to apply it across repositories.

3. Add the line below, using your project ID.

4. If you used a repository's settings file, trust the folder when Claude Code asks. The setting takes effect after that.

```
{ "attributionProject": "PROJECT_ID" }
```

**Warning:** Make sure the file stays valid JSON. A stray comma can break Claude Code on that computer.

## View spend by tag

Primary Owners, Owners, and custom roles with Analytics view and Billing view access can view spend by tag:

1. Navigate to **Organization settings > Spend > Usage > Spend by tag**.

2. Use the "Group by" menu to select your tag. Each value shows its split between projects and chats and sessions

3. Use the "Period" and "Product" menus to narrow the results.

Data runs through the end of yesterday (UTC). To download the results, click "Export CSV."

**Note:** The names of private projects are shown as “Private project” on this page and in the CSV. For classic projects, the Analytics dashboard, the Analytics API, and the Compliance API still show their real names.

Keep these points in mind when you read the numbers:

- **Add tags before work starts.** Spend only counts toward a tag from the time it's added. Earlier spend in that project doesn’t count toward it.

- **Projects with no usage won’t appear.** A project shows up after it’s been used in the dates you pick.

- **Reporting starts when project tags become available to your organization.** Don't treat earlier dates as the full history.

- **Recent usage can show under the previous tag or none**. This is usually corrected within a few days.

- **Changing a tag doesn't change past spend.** Usage stays under whatever tag the project had at the time.

- **Grouped by project, spend outside a project shows as "Not in a project."** Grouped by a tag, spend with no value shows as "No tag."

- **Amounts may not match your invoice.** They're shown after your discount and before credits. Past months can still change.

- **Usage covered by seats isn't counted.** A project used mostly on seats may show little or no spend.

## Manage tags and pull spend with the APIs

You can set tags and pull spend from your own systems. Both APIs are in beta, so paths and names may change. Your Primary Owner creates API keys in **[Organization settings > Organization > API](https://claude.ai/admin-settings/api-access)**.

### Set tags with the Admin API

Create a key with the read:project_tags and write:project_tags scopes. The Admin API can list your tags, add values to a tag's list, and set a project's tags. It can't create tags, archive values, or create projects.

```
POST /v1/organizations/apps/projects/claude_proj_.../tags

Header: anthropic-version: 2026-10-21

Header: anthropic-beta: ce-project-tags-2026-10-09

Body: {"tags": {"cost_code": "CC-1042"}}
```

The Admin API uses the `claude_proj_` ID, not the ID in the project's URL. For the new version, use the `chan_ ID` from the URL. To list IDs, call `GET /v1/organizations/analytics/apps/chat/projects?date=YYYY-MM-DD` with a date at least one day old. It only returns projects that had chat activity on that date. This call needs the `read:analytics` scope, so turn on the Analytics API and add that scope to your key. For the full guide, see **[Classify Claude Enterprise usage and cost with project tags](https://platform.claude.com/docs/en/manage-claude/project-tags)**.

### Pull spend with usage and cost reports

Turn on the Analytics API and create a key with the `read:analytics` scope. Daily buckets cover up to 31 days per call, so use them to pull a full month. For the full guide, see **[Report usage and cost by project and project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags)**.

```
GET /v1/organizations/analytics/cost?starting_at=...&ending_at=...&time_bucket_width=1d&group_by[]=tags.claude_project[cost_code]&limit=1000

Header: anthropic-version: 2026-10-21

Header: anthropic-beta: analytics-usage-cost-2026-08-24
```

- To group by a tag across projects, chats, and sessions, use `tags.claude_apps[cost_code]`. `tags.claude_project[cost_code]` only counts projects.

- Amounts are in cents, can include fractions of a cent, and already include your discount, but may not match your invoice.

- Each call returns up to 1000 rows. If `has_more` is true, keep paging or your totals will come up short.

- Tag filter text travels in the URL, so it may appear in request logs.

## Current limitations

- **Sharing:** Tag names and values are visible to all users in your organization, so keep sensitive information out of them.

- **Editing:** Anyone who can edit a project can change its tags, and can clear one unless it's required. You can't lock a tag.

- **Required tags:** For projects, these only apply to new ones created on the web, so existing projects aren't affected. On the web, a required tag's value can be changed but not removed. The Admin API can still remove it. You can require up to five tags on chats and sessions, and each must be set to "Predefined values only." Claude asks for a value before the first message of a new chat, Cowork task, or Claude Code session (2.1.345 or later in the terminal and VS Code), or when someone creates a routine. It doesn't ask in existing chats or in projects. It's a prompt, not a block, so some work can still go untagged. This includes work in Claude Mobile, Claude for Office, Claude in Chrome, voice mode, incognito chats, the Claude API, Remote Control, background sessions, Cowork scheduled tasks, and earlier versions of Claude Code.

- **Characters:** Values can be up to 256 characters and can include spaces and commas. Values that rely on invisible characters, like combined emoji or some Persian or Sinhala words, are rejected.

- **Self-reported:** People choose the project or tag for their work. Claude doesn't check that the work belongs to it.

- **Chat tags:** Some background work isn't tagged, and organization and personal data exports may not include chat tags yet. If a tag can't be checked in time, the message still sends without it, and that usage can't be tagged later.

- **Research:** Part of each Research run's cost isn't tagged. The chat's own messages still count under its project or tags.

- **Not included:** Splitting spend across tags, renaming tags or values, and spend limits by tag.

- **The new version of projects:** Only the project's creator or an Admin API key can tag it. Upgrading a project copies its tags, but projects upgraded on or before November 30, 2026 may need them added again. They show as "Private project" in the **Spend by tag** section of **Organization settings > Spend > Usage** unless your whole organization can open them. Projects protected with trusted devices can't be tagged yet.

## Frequently asked questions

### Can a project have more than one tag?

Yes, using separate tags like `cost_center` and `client_matter`, up to 16 per project. Each tag holds one value, so a project's spend can't be split across two values of the same tag.

### Does Claude check our tag values?

No. A list limits what users can pick, but values aren't checked against your finance systems.

### How do I turn off project tags?

Project tags don't change anything until an Owner creates a tag. To turn them off, reach out to your account team.