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

# Features

> Feature comparison between Claude Enterprise and Claude Desktop on third-party (3P)

Claude Desktop on third-party (3P) is a deployment mode of Claude Desktop that routes all model inference through [a provider you configure](https://claude.com/docs/third-party/claude-desktop/overview.md). Pricing is token-based consumption billed by your cloud provider, with no seat licensing.

## Key differences from Claude Enterprise

The Claude Enterprise features in this table are enduring differences between Claude Enterprise and Claude Desktop on 3P. Anthropic doesn't have the technical ability to bring these features to Claude Desktop on 3P based on its local and third-party [architecture](https://claude.com/docs/third-party/claude-desktop/overview.md#architecture).

| Feature | Claude Enterprise | Claude Desktop on 3P |
| - | :-: | :-: |
| [Connect to your cloud provider for inference](https://claude.com/docs/third-party/claude-desktop/configuration.md#connection) |  No |  **Yes** |
| [Data residency in multiple regions](https://claude.com/docs/third-party/claude-desktop/overview.md#data-residency-and-international-deployment) |  No |  **Yes** |
| [Conversation history stored on device](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) |  No |  **Yes** |
| Mobile and claude.ai web-based access |  **Yes** |  No |
| Sessions in Anthropic's cloud |  **Yes** |  No |
| Sharing between users |  **Yes** |  No |
| Voice mode |  **Yes** |  No |
| [Claude Tag](https://claude.com/docs/claude-tag/overview.md) |  **Yes** |  No |
| Claude Security |  **Yes** | Only as a [plugin](https://code.claude.com/docs/en/claude-security) in the Code tab |

## Features in Claude Desktop on 3P

Some features have limits or need setup, described in [Good to know about Claude Desktop on 3P](#good-to-know-about-claude-desktop-on-3p).

Claude Desktop on 3P is administered from the web-based [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), and can also be configured through [MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md) or a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md).

> [card] Everyday work
>
> * [Chat](https://claude.com/docs/third-party/claude-desktop/chat.md)
> * [Claude tab](https://claude.com/docs/third-party/claude-desktop/unified-claude.md)
> * Projects
> * Artifacts
> * [Design and Slides](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md)
> * [Memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory)
> * [Scheduled tasks](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md)
> * [Code execution for analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis)
> * [File access, upload, and export](https://claude.com/docs/third-party/claude-desktop/local-access.md)
> * Global languages
> * [Auto mode in the Claude tab](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled)

> [card] Web and browser
>
> * [Built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md#built-in-browser)
> * [Web search](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-search)
> * [Claude in Chrome](https://claude.com/docs/third-party/claude-desktop/browser.md#claude-in-chrome)

> [card] Connectors and extensions
>
> * [Microsoft 365](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md) and [GitHub](https://claude.com/docs/third-party/claude-desktop/connectors-github.md) connectors
> * [Local MCP](https://claude.com/docs/third-party/claude-desktop/extensions.md#user-extensions)
> * [Remote MCP](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md)
> * [Skills, plugins, and hooks](https://claude.com/docs/third-party/claude-desktop/extensions.md)
> * [Plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md)

> [card] Code
>
> * [Code](https://claude.com/docs/third-party/claude-desktop/code.md)
> * [Auto mode in Code](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled)
> * [Fast mode in Code](https://claude.com/docs/third-party/claude-desktop/models.md#offer-fast-mode-in-code)
> * [SSH remote Code sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)
> * [iOS Simulator](https://claude.com/docs/third-party/claude-desktop/code.md#ios-simulator)

> [card] Administration
>
> * [Admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)
> * [Endpoint or gateway configuration](https://claude.com/docs/third-party/claude-desktop/configuration.md#connection)
> * [Skills, hooks, and plugins distribution](https://claude.com/docs/third-party/claude-desktop/extensions.md#provide-connectors-and-plugins)
> * [Skill scanning](https://claude.com/docs/third-party/claude-desktop/extensions.md#skill-scanning)
> * [Status line](https://claude.com/docs/third-party/claude-desktop/status-line.md)
> * [Organization announcement](https://claude.com/docs/third-party/claude-desktop/configuration.md#organizationannouncement)
> * [MCP server allowlist](https://claude.com/docs/third-party/claude-desktop/extensions.md#controlling-user-extensions)
> * [Feature toggles](https://claude.com/docs/third-party/claude-desktop/configuration.md#capabilities)
> * [Ready-made projects for users](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#give-users-ready-made-projects)
> * [Incognito chats for users](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#let-users-start-incognito-chats)
> * [Auto-updates](https://claude.com/docs/third-party/claude-desktop/updates.md)
> * [Per-user usage caps](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemaxtokensperwindow)
> * [User management via UI](https://claude.com/docs/third-party/claude-desktop/admin-console.md#connect-your-identity-provider)
> * [RBAC](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies)

> [card] Monitoring and retention
>
> * [OpenTelemetry export](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md)
> * [Turning off telemetry](https://claude.com/docs/third-party/claude-desktop/telemetry.md#telemetry-categories)
> * [Data retention policies](https://claude.com/docs/third-party/claude-desktop/data-storage.md#automatic-deletion-of-idle-sessions)

## Good to know about Claude Desktop on 3P

> [accordion] Notes on setup, limits, monitoring, and data handling
>
> | Topic | What to know |
> | - | - |
> | Sessions and scheduled tasks | Sessions are local, except [Code sessions over SSH](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), and the device must be awake to run long processes and scheduled tasks. If a [scheduled task](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) is missed because the device is asleep, it runs when the device wakes up. |
> | Memory | [Memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory) in Claude Desktop on 3P is stored on the device, not on Anthropic infrastructure. Nightly summary generation is not available in Chat on 3P. In Claude Desktop 19.56994.0 or later, Claude can [search the user's earlier chats and tasks](https://claude.com/docs/third-party/claude-desktop/data-storage.md#access-between-tasks) on the device. What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider). |
> | Web search | Amazon Bedrock deployments and gateways that do not forward Anthropic server tools need a [web search provider](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-search-options) configured first. |
> | Claude in Chrome | Claude in Chrome works with Claude Desktop on 3P only in organizations managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md). |
> | Auto mode in the Claude tab | A task in the Claude tab offers the **Auto** mode, which needs a [model that supports it](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode), when an administrator sets [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) to `true`. A new task then starts in the mode that the user last picked on the device, or in **Manual** if the user hasn't picked one. Scheduled tasks have [their own permission mode](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md#permission-mode-of-a-scheduled-task-in-the-claude-tab). |
> | Skip all approvals in the Claude tab | In Claude Desktop 20.3155.0 or later, a task in the Claude tab offers the **Skip all approvals** mode when an administrator sets [`skipApprovalsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#tasks-that-skip-all-approvals) to `true`. |
> | User management via UI and RBAC | With the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), administrators add users and groups, connect single sign-on and SCIM, assign administrator roles, and set per-group permission policies from **Organization settings** on claude.ai. Deployments configured through MDM or a bootstrap server manage access through those channels. |
> | Monitoring | Many capabilities of the Compliance API and Analytics API can be achieved via [OpenTelemetry export](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) to your own collector. In organizations managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), you can turn on the Compliance API and [read administrator activity](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#audit-administrator-changes) from its Activity Feed. |
> | Telemetry | Claude Desktop on 3P sends [crash reports and product analytics](https://claude.com/docs/third-party/claude-desktop/telemetry.md#telemetry-categories) to Anthropic by default. This telemetry contains no prompt or response content, and you can fully disable it via managed configuration. |
> | Data handling | [Data handling](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider) at the inference endpoint depends on the provider you configure. |
