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

# Chat in Claude Desktop on 3P

> What Chat can and cannot do in Claude Desktop on 3P, and how to configure it

> [!NOTE]
>
> [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) is [on by default](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#enabling-unified-claude) in current versions of Claude Desktop, and tasks are on with it, even where `coworkTabEnabled` is `false`. With Unified Claude on, a message sent from the home screen starts a task. On [some devices with an earlier version](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude) of Claude Desktop, the message starts a Chat conversation instead.

Chat in Claude Desktop on third-party (3P) is a conversational surface for quick questions and drafting. Unlike [tasks](https://claude.com/docs/cowork/overview.md) and [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions, which have access to folders you grant and a code-execution environment, a Chat conversation gives Claude a deliberately small set of tools. Claude can use what [What a Chat conversation can reach](#what-a-chat-conversation-can-reach) lists, and nothing else on the machine.

Chat conversations run against your configured inference provider, and their history is stored on the user's device. What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider). Nothing is synced to a server, and there is no server-side index of past conversations. See [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#chat-conversations) for exactly what is written where and what can leave the device.

## What a Chat conversation can reach

| Capability | Scope |
| - | - |
| Web search | Same options as tasks and Code sessions, and the same approval rules as tasks; depends on your provider or a configured search server. See [Web search](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-search). |
| Web fetch | Runs in the app on the device, never inside a sandbox. Every fetch is checked against `allowedEgressHosts`; with no allowlist configured, fetch is disabled. If you [route Web Fetch through your own MCP server](https://claude.com/docs/third-party/claude-desktop/web-tools.md#route-web-fetch-through-your-own-mcp-server), that server fetches instead and the allowlist doesn't apply. See [Web fetch](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch). |
| Attached files | Read-only access to files the user attaches to the conversation. |
| Memory | For a conversation inside a project, that project's [memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory): Claude can read, add to, and update the notes that chats and tasks in that project share. In Claude Desktop 20.3155.0 or later, Claude can also read, add to, and update the user's memory in a conversation outside a project, and tasks outside a project share those notes. In Claude Desktop 20.10192.0 or later, projects [share memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-memory) by default: Claude can also read, but not change, the user's memory in a conversation inside a project, and the projects' memory in a conversation outside a project. In Claude Desktop 20.12914.0 or later, Claude can also delete a note that it can update, when the user asks it to [forget something](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory-controls-for-users). Not used if memory was paused when the conversation started, or, in Claude Desktop 19.9903.0 and later, from the next message after a pause. Not used for conversations outside a project before Claude Desktop 20.3155.0 or in Claude for Government. |
| Project folders | For a conversation inside a project, read-only access to folders added to the project in Claude Desktop. Claude can list and read files in them. See [Project folders in Chat](#project-folders-in-chat). |
| Earlier chats and tasks | In Claude Desktop 19.56994.0 or later, Claude can search and read the user's other chats and tasks on the device without asking first. See [Access between chats and tasks](https://claude.com/docs/third-party/claude-desktop/data-storage.md#access-between-tasks), which also says how to turn this off. |
| Live artifacts, designs, and slide decks | Claude can make live artifacts (interactive pages) and, where you [turn on Design and Slides](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#turn-on-design-and-slides), designs and slide decks. In Claude Desktop 20.3155.0 or later, Claude can also list, read, and change those that other chats and tasks made on the device. See [Access between chats and tasks](https://claude.com/docs/third-party/claude-desktop/data-storage.md#access-between-tasks). |
| Scratch directory | A per-conversation working directory where Claude can create and edit files (documents, data files, HTML artifacts) and offer them to the user for download or preview. |
| Managed MCP servers | The servers you provision via [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) are available in Chat with the same [tool permissions and approvals](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-permissions-for-managed-mcp-servers) as tasks. A plugin's [mod](https://claude.com/docs/third-party/claude-desktop/code-mods.md#what-a-mod-can-do-without-approval) can skip the prompt when it calls a tool that has no policy. The [built-in web search](https://claude.com/docs/third-party/claude-desktop/web-tools.md#built-in-web-search) runs without a prompt, and so do, in Claude Desktop 20.3155.0 or later, [some read-only tools](https://claude.com/docs/third-party/claude-desktop/configuration.md#read-only-tools-that-run-without-a-prompt). |
| Remote MCP servers in plugins | In a conversation that loads the plugin, Claude can use a remote MCP server that a marketplace plugin or a user-added plugin bundles. If the server requires OAuth sign-in, the user signs in first. See [Remote MCP servers in plugins](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md). |
| Clarifying questions | Claude can present multiple-choice questions to the user (the `AskUserQuestion` tool). |
| Charts, diagrams, and question forms | Claude can draw them in the conversation. A drawing's frame can reach at most a few public library sites, each only if [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) allows the site. A click in a drawing can open a web link. See [Drawings and charts in conversations](https://claude.com/docs/third-party/claude-desktop/telemetry.md#drawings-and-charts-in-conversations). |
| Skills and plugin hooks | [User-created skills](https://claude.com/docs/third-party/claude-desktop/extensions.md#controlling-user-extensions) and skills from [organization plugins](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md), [plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md), and [user-added plugins](https://claude.com/docs/third-party/claude-desktop/extensions.md#user-extensions) are available in Chat, including as slash commands. Hooks from those plugins also run in chats as they do in tasks, as described under [Plugin hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md#plugin-hooks). Plugin sub-agents do not run in Chat, and a skill that runs scripts needs [advanced file analysis](#advanced-file-analysis). In Chat, skills require Claude Desktop 1.44121.4 or later, and plugin hooks require 1.52386.0 or later. |
| Code execution | When [advanced file analysis](#advanced-file-analysis) is on, Claude can additionally run code in a local sandbox against attached files and, inside a project, files in the project's folders. See [Sandbox network access](#sandbox-network-access). |

`disabledBuiltinTools` and `builtinToolPolicy` apply in Chat the same way they do in tasks and Code sessions, except that an entry for a web tool can [leave Code out, or cover Code alone](https://claude.com/docs/third-party/claude-desktop/web-tools.md#disabling-web-tools). For example, adding `"WebFetch"` removes web fetch from Chat conversations too, unless you [route Web Fetch through your own MCP server](https://claude.com/docs/third-party/claude-desktop/web-tools.md#route-web-fetch-through-your-own-mcp-server).

### Project folders in Chat

For a conversation inside a project, Claude can list and read files in folders added to the project in Claude Desktop, and can't change them.

* **Folders the user adds.** To have Claude read a folder, the user adds it to the project in Claude Desktop and starts a new conversation. For a folder that an [import](https://claude.com/docs/third-party/claude-desktop/import.md) put on the project, or that was on the project before Chat could read folders, the user adds it to the project again. For the steps, see [Make an imported project folder readable in Chat](https://claude.com/docs/third-party/claude-desktop/import.md#make-an-imported-project-folder-readable-in-chat).
* **Folders you allow.** If you set [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders), the list also limits which of a project's folders Claude reads.
* **Files the user adds.** In Claude Desktop 20.3155.0 or later, users can add files to a project on its page. The app keeps these files in a folder that it creates under `~/Claude/Projects/` and adds to the project. If you set `allowedWorkspaceFolders` and the list doesn't allow that folder, users can't add files.

## What a Chat conversation cannot do

Apart from reading [the folders added to a project](#project-folders-in-chat) and, in Claude Desktop 19.56994.0 or later, [the user's earlier chats and tasks](https://claude.com/docs/third-party/claude-desktop/data-storage.md#access-between-tasks), in a Chat conversation Claude cannot:

* **Read or write the filesystem** beyond the conversation's own uploads and scratch directories, its own transcript and saved tool results (read-only), the [memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory) that the conversation uses, and [live artifacts, designs, and slide decks](https://claude.com/docs/third-party/claude-desktop/data-storage.md#access-between-tasks), which Claude can change only with its artifact tools. The tool for requesting folder access is removed, and the app refuses folder grants to a Chat conversation even when requested through internal interfaces.
* **Run code on the host.** There is no shell access. With advanced file analysis off, the sandbox VM is never started for Chat; with it on, code runs only inside the sandbox described under [Advanced file analysis](#advanced-file-analysis), never on the host itself.
* **Run in auto mode.** Chat conversations always run in the default permission mode. Auto mode and other reduced-supervision modes are rejected for Chat regardless of `autoModeEnabled`.
* **Create or run scheduled tasks**, or list the ones that exist.
* **Escalate into an agentic session.** The tools that launch Code sessions or dispatch background agent tasks are removed. When a request needs capabilities Chat doesn't have, Claude says so and suggests starting a task instead.
* **Read Code sessions.** Claude can search and read the user's [earlier chats and tasks](https://claude.com/docs/third-party/claude-desktop/data-storage.md#access-between-tasks), but not Code sessions. Before Claude Desktop 19.56994.0, Claude can't read other chats and tasks either.

The app enforces these restrictions on Claude, not only in the UI. Some of them don't apply to a plugin that the conversation loads: its [hooks and mods](https://claude.com/docs/third-party/claude-desktop/data-storage.md#chat-conversations) run on the device as the user.

## Advanced file analysis

Without advanced file analysis, Chat can read attached files only in the formats Claude understands natively. With it, Claude can also run code against attachments and, inside a project, against files in [the project's folders](#project-folders-in-chat). This is useful for spreadsheets, PowerPoint files, and other formats that need parsing, and for inline data analysis on attached data.

On a device that can run Claude's virtual machine, [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) turns on advanced file analysis, even where [`chatAdvancedFileAnalysisEnabled`](#configuration) is `false`. Advanced file analysis uses the same shell tool as a task's sandbox, so adding `"Bash"` to `disabledBuiltinTools` disables it. Running it requires the sandbox VM bundle, which the app downloads from Anthropic unless you deployed the offline installer (see [Always required hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#always-required-hosts)).

The execution environment is intentionally narrower than a task's sandbox:

* Code runs in the same isolated local VM that tasks use, and each command runs independently. For Chat, the VM starts only on the first analysis call, or at the start of a turn with files attached.
* The only conversation data the sandbox sees is the conversation's attached files (read-only), its scratch directory (writable), its own transcript and saved tool results, such as connector results (read-only), and the memory that the conversation uses (read-only), plus read-only reference material bundled by the app. The sandbox sees no user folders except, for a conversation inside a project, [the project's folders](#project-folders-in-chat) (read-only), and no other sessions' working directories or transcripts. The conversation's own transcript and saved tool results can include text that Claude read from the user's [other chats and tasks](https://claude.com/docs/third-party/claude-desktop/data-storage.md#access-between-tasks).
* The sandbox doesn't see project folders in a conversation that starts while a rule for `"Read"`, `"Grep"`, or `"Glob"` is set in `disabledBuiltinTools`, in `builtinToolPolicy` with a value other than `"allow"`, or as a deny or ask rule in Claude Code's own managed settings on the device.

File content leaves the device by the same routes as the rest of the conversation, listed under [Chat conversations](https://claude.com/docs/third-party/claude-desktop/data-storage.md#chat-conversations).

### Sandbox network access

Commands that Claude runs in the advanced file analysis sandbox can reach the hosts in [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts). A command-line tool that a [plugin](https://claude.com/docs/third-party/claude-desktop/extensions.md#controlling-user-extensions) adds to the sandbox can also reach the hosts that its plugin declares. Those hosts don't need to be in the list. If the list is unset or empty, no host is allowed for other commands.

* **Other hosts.** A web request to any other host gets a `403 Forbidden` response with the header `X-Proxy-Error: blocked-by-allowlist`. `pip install` reports this as `Tunnel connection failed: 403 Forbidden`.
* **Package installs.** Package managers contact their default index, so list its hosts. For pip, list `pypi.org` and `files.pythonhosted.org`. To open the sites of common package managers with one entry, see [Open public pages or package sites](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites). To install from a private mirror, list its host. The command must name the mirror, for example with pip's `--index-url`.

> [!WARNING]
>
> By default, commands in the sandbox run without an approval prompt. A command can upload anything the sandbox can read to a listed host, and can run what it downloads from one. [Web fetch](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) in Chat uses the same list, so a host you list for web fetch is also open to sandbox commands, unless its entry [opens the host to web fetch alone](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites). With `"*"` in the list, network filtering in the sandbox is off, so commands can reach any host.
>
> * **To have Claude ask before each command**, set `"Bash"` to `"ask"` in [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy). That policy also applies to tasks and Code sessions.
> * **To keep web fetch but turn off sandbox commands**, add `"Bash"` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools). With that entry, Claude also can't run commands with its shell tool in tasks or Code sessions, including the tasks that users start from the [home screen](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude).

Sandbox network access requires Claude Desktop 2.42304.0 or later. After a device updates from an earlier version, commands can reach the listed hosts with no change to your configuration, in existing conversations too. If Claude says in an existing conversation that the sandbox has no network access, ask the user to start a new conversation.

## Configuration

[Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) decides whether users have Chat:

* **Unified Claude is on** ([the default](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#enabling-unified-claude)): chats and tasks are combined into one experience.
* **Unified Claude is off** ([`desktopHome`](https://claude.com/docs/third-party/claude-desktop/configuration#desktophome) is set to `off`): users don't have the Claude tab.

In both cases, Claude Desktop [ignores](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#how-unified-claude-interacts-with-other-settings) `chatTabEnabled`, `chatAdvancedFileAnalysisEnabled`, and `coworkTabEnabled`.

Where `desktopHome` is unset and Unified Claude is off, for example in some earlier versions of Claude Desktop, these keys control Chat:

| Key | Default | Effect |
| - | - | - |
| [`chatTabEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#chattabenabled) | off | Makes Chat available. |
| `chatAdvancedFileAnalysisEnabled` | off | Allows code execution in the sandbox described under [Advanced file analysis](#advanced-file-analysis), on attached files and, inside a project, on files in the project's folders. Has no effect unless Chat is enabled. |

While `desktopHome` is unset and Unified Claude is off:

* The app refuses to start or continue a Chat conversation unless `chatTabEnabled` is `true`. This includes conversations created before an admin turned the key off.
* If a configuration leaves `chatTabEnabled`, `coworkTabEnabled`, and `isClaudeCodeForDesktopEnabled` all off, Claude Desktop ignores the `false` in `coworkTabEnabled` and shows a validation warning.
