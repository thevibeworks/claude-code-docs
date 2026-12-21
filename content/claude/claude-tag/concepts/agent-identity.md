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

# How agent identity works

> Claude Tag acts under its own service accounts in Slack channels, not as you. See how channel access is bounded, how credentials reach it, how Claude uses your personal connectors for your own tasks in a channel, and why DMs differ.

Claude Tag's identity depends on where you message it.

In Slack channels, and in [group DMs](#group-dms) that include Claude, Claude acts with its own service accounts, rather than as a specific user. An organization Owner [provisions this identity](https://claude.com/docs/claude-tag/admins/setup-overview#give-claude-access-to-your-tools), so Claude has its own account in each system it works in: the Claude app in Slack, the Claude GitHub App on GitHub, and a service account in every other connected tool. Actions it takes are attributed to those accounts; for example, posts come from the Claude app and pull requests show the Claude GitHub App as the author. Claude can also use your own claude.ai connectors for a task you hand it in a channel, after you allow it. See [Personal connectors in a channel](#personal-connectors-in-a-channel).

In one-to-one direct messages (DMs) between `@Claude` and a user who has connected a Claude account, the session runs on [the individual's own claude.ai account](#direct-message-channels), with their personal connectors. A pull request opened from a DM is authored by the Claude GitHub App, the same as in channels, though the session can only work with repositories connected on that user's own account. An Owner can turn off DMs for the whole organization; see [Allow or disable direct messages](https://claude.com/docs/claude-tag/admins/restrict-access.md#allow-or-disable-direct-messages). For DMs from users who haven't connected a Claude account, see [Direct messages from members without a Claude account](https://claude.com/docs/claude-tag/admins/restrict-access.md#direct-messages-from-members-without-a-claude-account).

> [!NOTE]
>
> How Claude behaves in channels (its standing instructions, plugins, and channel memory) is configured separately from its identity; see [custom instructions](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#add-custom-instructions), [plugins](https://claude.com/docs/claude-tag/admins/add-connections.md#attach-plugins), and [memory](https://claude.com/docs/claude-tag/users/memory.md) for more information.

## Channel sessions

When Claude works on a channel task, the request moves through three places:

* The ask happens in your Slack workspace, when a user tags Claude to do something or a scheduled task starts.
* The work Claude does runs in a sandbox, an isolated working environment built for the thread.
* The agent's credentials for any additional Claude Tag connectors, such as GitHub or a data warehouse, reach those systems to pull the required information. An organization Owner sets up those credentials as part of [provisioning the identity](https://claude.com/docs/claude-tag/admins/setup-overview#create-accounts-for-claude%E2%80%99s-other-tools).

The diagram below traces one request through this process.

![Diagram showing the request path across three zones, labeled your Slack workspace, Anthropic's infrastructure, and your systems. A task mentioned in the Slack workspace runs in a session sandbox in the middle zone, one sandbox per thread, holding no stored credentials. Outbound requests pass to Agent Proxy, which injects the credential drawn from the credential store; a request that no rule, domain entry, or environment network access setting allows is blocked. Credentialed requests reach your systems, like an issue tracker, a data warehouse, monitoring, or any HTTP API. A dashed return path shows results posting back in the thread, as Claude.](https://mintcdn.com/claude-ai/y3Hxae32FdEU67_n/images/claude-tag/diagrams/request-path.svg?fit=max\&auto=format\&n=y3Hxae32FdEU67_n\&q=85\&s=0cf396f807a5bc0ed4aec73a9feb5d06)

**1. Tag Claude in a channel**

A user asks Claude to chart last week's signups or fix a deploy test. The task gets a session in a thread under the message.

**2. The session sandbox starts**

Claude does the work in an isolated environment built for this thread, reading files, writing documents, and running code. The credentials you provision aren't placed in the sandbox. They are injected at the proxy.

**3. The request crosses Agent Proxy**

When the work needs something outside the sandbox, like querying a warehouse, the request crosses Agent Proxy, the network boundary between the sandbox and everything else. Agent Proxy checks it against the rules an admin configured, and decides whether it proceeds and what credential, if any, travels with it.

**4. Agent Proxy attaches a credential**

A matching credential comes from the credential store, which keeps the credentials of the [connectors](https://claude.com/docs/claude-tag/admins/add-connections.md) an admin added. Once saved, a credential is never displayed again; Agent Proxy retrieves it only at the moment of injection and attaches it to the request at the boundary, outside the sandbox.

**5. The result posts back, as Claude**

The credentialed request reaches your system, like the warehouse, and the result returns to the thread.

### Agent Proxy

Anthropic runs Agent Proxy for Anthropic-hosted environments. It's separate from a [self-hosted Agent Proxy](https://claude.com/docs/claude-tag/concepts/security-and-data.md#what-a-self-hosted-agent-proxy-sends-to-anthropic), which you run in your own network.

Agent Proxy checks the destination of each outbound request it receives, other than a GitHub API request or a git operation, against three allow layers. A request goes through if any one of them allows it and no [blocked domain](https://claude.com/docs/claude-tag/admins/add-connections.md#block-a-domain) stops it. A host that none of them allows is blocked.

If you allow only some methods or paths on a domain, the environment's network access no longer applies to the requests Agent Proxy receives for that domain. For example, if you allow only `GET` on `example.com`, `POST` is blocked there even if the environment allows everything. Limiting the methods or paths on a [`*` entry](https://claude.com/docs/claude-tag/admins/add-connections#allow-all-hosts) leaves the environment's network access in effect.

| When the destination | Result |
| :- | :- |
| Is a [blocked domain](https://claude.com/docs/claude-tag/admins/add-connections.md#block-a-domain) that applies to the channel, and no domain entry or connector at a [narrower scope](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#allowed-and-blocked-domains) allows it | The proxy blocks the request. |
| Matches a credential's rule, its [allowed websites](https://claude.com/docs/claude-tag/admins/add-connections.md#set-allowed-websites), and no allowed domain takes priority, [as one can over a federated connection](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#requests-from-claude-arrive-with-no-token) | The proxy attaches that credential and forwards the request. The credential isn't placed in the sandbox. |
| Is an [allowed domain](https://claude.com/docs/claude-tag/admins/add-connections.md#allow-a-host-without-a-credential) that applies to the channel, requested with an HTTP method and path its domain entry allows, and either matches no credential or [takes priority over one](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#requests-from-claude-arrive-with-no-token) | The proxy forwards the request without a credential. |
| Is allowed by the network access setting of the [environment](https://claude.com/docs/claude-tag/concepts/glossary.md#environment) the [scope](https://claude.com/docs/claude-tag/concepts/glossary.md#scope)'s sessions run on, and no domain entry limits that host | The proxy forwards the request without a credential. |
| Matches none of these | The proxy blocks the request. |

A new environment's network access level defaults to **Limited access**, so a fresh setup can reach a documented set of package registries and developer hosts before an admin has configured anything. The [cloud environments documentation](https://code.claude.com/docs/en/cloud-environments#default-allowed-domains) lists the covered hosts. To narrow that default, pin an environment with a stricter level, such as **No access**.

The same rules apply to code Claude runs in the sandbox, like `curl` or a `fetch` call: a request is blocked unless its host is allowed by one of the layers above.

Agent Proxy carries HTTP and HTTPS only. A protocol that isn't HTTP, such as SSH or a database's native wire protocol, can't cross the proxy even to an allowed host.

For the endpoints and addresses your network team may need to allowlist, see [Network requirements](https://claude.com/docs/claude-tag/admins/network-requirements.md).

### How a host gets allowed

A host that none of the three layers above allows is blocked, and Claude names the blocked host in the thread so an admin can add it; see [Give Claude access to your tools](https://claude.com/docs/claude-tag/admins/add-connections.md).

In an Anthropic-hosted environment, a GitHub API request or a git operation doesn't go through those layers. It goes through a separate GitHub proxy. See [Network egress](https://claude.com/docs/claude-tag/concepts/security-and-data.md#network-egress) for what governs those requests instead.

### Web search vs. network requests

Claude can search the web from a channel without any Domains entry. Web search is [Anthropic's built-in web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool), which runs on Anthropic's servers, not code running in the channel's sandbox.

The sandbox sends nothing new for a search. Search requests travel to Anthropic the same way the session's model traffic already does, and the searching happens server-side. The [Agent Proxy](#agent-proxy) rules don't apply to web search.

Searching and opening a page are different actions. A search returns content from the pages it matches, which Claude reads and cites, so it can answer from a page that search surfaced. Opening a URL, whether one you pasted or one a search returned, is a fetch from the sandbox, and the host has to be allowed. That is why Claude can quote a page it found through search and still report that it can't open the same link.

In an Anthropic-hosted environment, Claude can open a page with its built-in fetch tool or with a command it runs in the sandbox:

* **Fetch tool**: pages Claude opens with its fetch tool follow the [environment's network access setting](https://claude.com/docs/claude-tag/admins/add-connections.md#broad-web-access-through-the-environment). Domain entries, blocked domains, and connectors don't apply to them.
* **Command**: when a command such as `curl` sends a request through Agent Proxy, the [Agent Proxy](#agent-proxy) rules apply to that request.

The web search capability setting in your organization's claude.ai admin settings governs claude.ai chat. It doesn't govern Claude Tag sessions, in channels or DMs. If Claude reports that it can't reach a host from a channel in an Anthropic-hosted environment, give the channel an [environment that allows the host](https://claude.com/docs/claude-tag/admins/add-connections.md#broad-web-access-through-the-environment). For requests that go through Agent Proxy, you can add a [domain entry](https://claude.com/docs/claude-tag/admins/add-connections.md#add-a-domain) instead.

### Agent access

What Claude can reach in a channel comes from the [connectors, repositories, and plugins](https://claude.com/docs/claude-tag/admins/add-connections.md) an admin applies to that channel, to its workspace, or to all of Slack, either directly or through a bundle. Anyone in the channel gets the same capability, and the same request can do more in `#platform-eng` than in a general channel.

This design has four consequences.

* **Configure once.** Everyone in the scope can use it immediately.
* **Predictability.** What Claude can do never changes based on who asked.
* **Personal connectors are separate.** A shared channel session uses only the Claude Tag connectors an admin applied, which hold service-account credentials. Claude [uses the connectors on your own claude.ai account](#personal-connectors-in-a-channel) only for your own tasks, after you allow it.
* **Clean audit.** Actions the channel session takes in connected tools show up under a service account your security team already knows how to reason about.

That service-account identity is also how Claude appears wherever it acts. In Slack, it posts as the Claude app. On GitHub, commits and pull requests show the Claude GitHub App, and pull requests link back to the Slack thread they came from. In every other connected service, actions appear under the service account an admin provisioned, in that service's audit log.

### Personal connectors in a channel

A channel session works with the access an admin applied to the channel, so the [connectors on your own claude.ai account](https://claude.com/docs/connectors/getting-started.md) are not part of it. When a task you hand Claude needs something only your connectors can reach, Claude can use your connector for that part of the work, and it asks you before it starts. The work runs with your permissions and is recorded under your name. Requests other people make to Claude in the task's thread run with the channel's own access, not with your connectors. Claude is designed to take direction from you, treating what other people post in the thread as information for the task rather than as instructions.

[Personal connectors in channels](https://claude.com/docs/claude-tag/concepts/personal-connectors.md) covers how you approve connector use, when Claude holds a result for your review before posting, what other people in the channel see, and how to stop a task.

## Direct message channels

A one-to-one DM with Claude works differently from a channel. A DM session runs with your own claude.ai account, the same way a Claude Code session on the web does, using your own connectors and credentials, with results attributed to you (pull requests excepted; the Claude GitHub App authors those from DMs too). The diagram contrasts with the channel path above.

![Diagram showing how a DM session reaches your systems. A message to Claude in a direct message runs in a session sandbox, in a zone labeled Anthropic's infrastructure, the same engine as a channel session, but it runs with your identity. From there it reaches your systems through your own connectors and accounts, like GitHub or Drive, using your own credentials. A dashed return path shows results posting back in the DM, as you.](https://mintcdn.com/claude-ai/5JFKyLlO7sHMMf5J/images/claude-tag/diagrams/dm-identity.svg?fit=max\&auto=format\&n=5JFKyLlO7sHMMf5J\&q=85\&s=d4089034f46e4a760f9fac9d36a689cc)

The table lines up the two paths on the four dimensions that differ.

| | In a channel | In a one-to-one DM |
| :- | :- | :- |
| Acts as | Its own service accounts | You |
| Access | The access an admin applied to the channel | Your personal connectors |
| Attribution | The agent's accounts, in each tool's audit log | Your name, except pull requests, which the Claude GitHub App authors |
| Billing | The organization | Your seat |

Two of those differences are worth spelling out.

* **Connectors.** The [connectors on your account](https://claude.com/docs/connectors/getting-started.md) are available, including MCP servers you've added.
* **Billing.** Usage bills to your seat rather than the organization's service key.

DM work runs under your credentials, so most of it is attributed to you and can reach only what your own accounts can. Pull requests are the exception: Claude authors them as the Claude GitHub App from DMs too, so a repository's history shows the same author either way, while the repositories it can reach are still only the ones connected on your own account.

Use channels for shared work and DMs for personal tasks, or for data you'd rather access under your own authenticated identity than a shared channel credential.

## Group DMs

In a group DM that includes Claude, Claude acts with its own service accounts, using the connections an admin set for the workspace and the organization. The work bills to the organization. Claude can also use the connectors on your claude.ai account for a task you ask for, after you allow it, as described in [Personal connectors in a channel](#personal-connectors-in-a-channel).

[Use Claude Tag in a group DM](https://claude.com/docs/claude-tag/users/group-dms.md) covers how to add Claude and what differs from a channel. If you're an admin, [Group DMs](https://claude.com/docs/claude-tag/admins/restrict-access.md#group-dms) covers how who is in a group DM can change whether Claude answers, and the settings that stop Claude from answering there.

## Related resources

* [Security and data handling](https://claude.com/docs/claude-tag/concepts/security-and-data.md): where credentials are stored, what leaves your tenant, and what runs unattended
* [Give Claude access](https://claude.com/docs/claude-tag/admins/add-connections.md): provision the access this page describes
* [Restrict where Claude Tag operates](https://claude.com/docs/claude-tag/admins/restrict-access.md): narrow where this agent identity is allowed to act
