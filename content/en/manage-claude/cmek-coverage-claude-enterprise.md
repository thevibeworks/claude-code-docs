---
title: What CMEK covers on Claude Enterprise
url: https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise
description: Look up which Claude Enterprise data your key encrypts, what turns off or changes, and what stays under Anthropic's key.
---

For Claude Platform, see [What CMEK covers on Claude Platform](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-platform).

## Encrypted with your key

* Chat content, including skills and plugins. Skills that your connectors provide have two exceptions: cached skill lists and saved skill approvals. See [Encrypted with Anthropic’s key](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise#encrypted-with-anthropics-key).

* Chat attachments and project attachments.

* Artifact content in conversations and the **Artifacts** tab. For the standalone Claude Design app, see [Encrypted with Anthropic’s key](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise#encrypted-with-anthropics-key). Artifact content includes these types:

  * Claude Design
  * Claude Slides
  * Claude Docs
  * Claude Data
  * Claude Motion
  * Claude Sheets
  * Claude Whiteboards
  * Design systems, which are in beta

* Claude Code on the CLI, including message content.

* Cowork in Claude Desktop.

* Chats in the unified Claude experience on the web, in Claude Desktop, and in the mobile apps. The unified Claude experience brings chat and Cowork together.

* Office agents, including Claude for Outlook.

* Scheduled tasks in the unified Claude experience: each task’s name and instructions, and the content of its runs.

* Claude in Chrome.

* Claude Science, which is in beta.

* Plugin versions in the [Plugins API](https://platform.claude.com/docs/en/manage-claude/plugins-api#customer-managed-encryption-keys): each version’s display name, description, version number, release notes, files, and list of components, such as its skills and commands.

* Compliance API [local session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) from sessions on users’ machines. If your key can’t be used, the messages endpoint returns [503 Service Unavailable](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-sessions-temporarily-unavailable) instead of transcript content. Session metadata is still listed.

* [Comments on Security posture attestations](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/attestation-retention#data-handling-settings), but not the rest of each attestation.

* Backups and snapshots, which inherit the key.

## Turned off or changed

Beta and research preview features might not be covered by customer-managed encryption keys (CMEK) and can break in CMEK organizations.

This list is not exhaustive. Review it with your team before you set up CMEK.

| Feature | What people see |
| ----- | ----- |
| Claude Code on the web | Off. Members can’t start new sessions, even if an owner turns the product on. |
| Claude Code Desktop | Off by default. An owner can turn Claude Code Desktop on for local sessions on the [Claude Code](https://claude.ai/admin-settings/claude-code) page under **Organization settings** in claude.ai. |
| [Code Review](https://code.claude.com/docs/en/code-review) | Off. Code Review doesn’t run on pull requests. |
| Artifact publishing and sharing | Changed. Artifacts can be shared within your organization, but not publicly. |
| Analytics: skills and connectors | Changed. Admin analytics for skills and connectors don’t include usage in chat, including chat in the unified Claude experience. They also hide the names of custom connectors and replace the names of custom skills and custom plugins with a placeholder. These changes apply in the claude.ai analytics dashboard and through the [Claude Enterprise Analytics API](https://platform.claude.com/docs/en/manage-claude/analytics-api). |
| Response ratings: thumbs up and thumbs down | Off. Members can’t rate Claude’s responses. |
| [Skill and plugin security scanning](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/enterprise#skill-content-scanning) | Off. You can’t turn the setting on, and skills and plugins are installed without a scan. |
| [OpenTelemetry export](https://support.claude.com/en/articles/14477985-monitor-claude-cowork-activity-with-opentelemetry) from Cowork sessions in the cloud | Off. In the unified Claude experience, this includes cloud runs of scheduled tasks and the part of a chat that runs in the cloud. |
| Computer access | Off. You can’t turn the setting on. It lets Claude use a member’s computer in cloud runs of scheduled tasks and in chats on the web or in the mobile apps. The setting doesn’t govern chats in Claude Desktop on that computer. Claude in Chrome lets Claude use a member’s browser. You reach its setting from the [Claude in Chrome](https://claude.ai/admin-settings/browser-extension) item under **Organization settings** in claude.ai. |
| Claude in Slack | Off. Claude declines requests, even if an admin turns the product on. |
| Analytics: smart reports and contribution metrics | Off, regardless of your organization’s settings: [Claude smart reports](https://claude.ai/analytics/insights) and [Claude Code contribution metrics](https://claude.ai/analytics/claude-code) from GitHub. Contribution metrics are in beta. |
| Claude Security (beta) | Off, regardless of your organization’s settings. |

## Encrypted with Anthropic’s key

This data isn’t encrypted with your key. The features that store it stay available, except the standalone Claude Design app, which is retired. You can turn off some of these features in **Settings**.

| Data | Details |
| ----- | ----- |
| Existing data before key setup | Written before [your key takes effect](https://platform.claude.com/docs/en/manage-claude/cmek-how-it-works#when-your-key-takes-effect). |
| Search indexes from before key setup | Content indexed before your key takes effect stays under Anthropic’s key until it’s updated or deleted. Revoking your key doesn’t lock it. See [Search and your key](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise#search-and-your-key). |
| Standalone Claude Design app (retired) | Data from the standalone Claude Design app at claude.ai/design might not be encrypted under your key. For what happens to that data, see [Move from standalone Claude Design to Claude](https://support.claude.com/en/articles/17440474-move-from-standalone-claude-design-to-claude). Claude Design content in conversations and the **Artifacts** tab is encrypted under your key, as listed under [Encrypted with your key](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise#encrypted-with-your-key). |
| Personal preferences and Cowork Global instructions | Cowork **Global instructions** and the **Instructions for Claude** section of [Personal preferences](https://claude.ai/new#settings/account). These are set at the account level and shared across all of a user’s organizations. |
| Account data for users in your organization | Includes names, email addresses, profile pictures, and device names. |
| Cached lists of skills from connectors | If an owner [turns on skills from connectors](https://code.claude.com/docs/en/mcp#turn-on-skills-for-an-organization), Anthropic caches each connector’s list of skills. The list holds each skill’s frontmatter, such as its name and description, and the paths, sizes, and hashes of its files. |
| Saved approvals for skills from connectors | If skills from connectors are on, a user can select **Always allow** to let Claude load one. Anthropic saves that choice for the user, with the connector’s ID and the skill’s name and version. |
| Preserved records | Anthropic can preserve specific records [in three narrow cases](https://platform.claude.com/docs/en/manage-claude/cmek-data-retention#limited-preservation-outside-your-key). |
| Search terms in request URLs | [Some searches](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise#search-and-your-key) send the typed terms in the request URL, so they might be recorded in logs outside your key. |
| Claude Code telemetry | When Claude Code connects through an LLM gateway or proxy (a custom `ANTHROPIC_BASE_URL`), CMEK does not apply to Claude Code’s operational telemetry. To turn this telemetry off, set the `DISABLE_TELEMETRY` environment variable to `1`, as described under [Telemetry services](https://code.claude.com/docs/en/data-usage#telemetry-services) in the Claude Code documentation. |

### Search and your key

Your key takes effect up to a day after you add it. Chats and project files added or updated after that are indexed under your key.

The following content might be missing from search until it’s next updated:

* Content added on the day you add your key.
* Content added between key setup and December 10, 2026, if you added your key before that date.

Cowork sessions in the cloud, including cloud runs of scheduled tasks, aren’t indexed, so search matches only their titles.

Searches that send the typed terms in the request URL include:

* Search boxes that look up items such as projects, artifacts, or members by name, on the web and in the apps. The search panel in the mobile apps’ side menu is one of them.
* Chat search in Claude for iOS earlier than 1.260916 and Claude for Android earlier than 1.261123. Update those apps to keep chat search terms out of the URL.
