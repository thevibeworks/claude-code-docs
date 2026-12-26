---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://modelcontextprotocol.io/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://modelcontextprotocol.io/llms.txt
> Use this file to discover all available pages before exploring further.

# Roadmap

> The Model Context Protocol roadmap, covering the priority areas Core Maintainers and Working Groups are driving for the next specification release and how they shape SEP review.

> [!NOTE]
>
> Last updated: **2026-11-16**

This page outlines the Core Maintainers' vision for the protocol over the coming six to twelve months, highlighting objectives targeted for the next specification update and beyond. It describes our primary strategic goals and the expected deliverables from [Working and Interest Groups](https://modelcontextprotocol.io/community/working-interest-groups.md).

For when specification releases ship and how SEPs are scheduled into them, see the [release cycle](https://modelcontextprotocol.io/community/release-cycle.md).

> [!NOTE]
>
> This roadmap reflects current thinking rather than firm commitments. Priorities may shift, some items may be delivered differently than described or deferred, and work not listed here may still be included in the release.

## Next Release

The next specification release is targeted for **March 30, 2027**. This replaces the earlier December 2026 target. It is the first release on the six-month [release cycle](https://modelcontextprotocol.io/community/release-cycle.md), and it uses the planning completed in August 2026. Its Core Maintainer review window closes at the soft freeze date, **2.5 months** before the release. The [2027-03-30 release page](https://voting.modelcontextprotocol.io/p/releases/2027-03-30) lists the exact milestone dates and the SEPs targeted for the release, and the [review agenda](https://voting.modelcontextprotocol.io/p/agenda) lists the scheduled review meetings.

Planning for the September 2027 release begins in late January 2027, and planning for the March 2028 release begins in late July 2027.

SEP pull requests that were opened before the release cycle took effect remain valid. They keep their numbers, discussions, and completed decisions, and authors do not need to close and recreate them. Before its next formal review, each of these proposals needs [sponsorship](https://modelcontextprotocol.io/community/sep-guidelines.md#sponsors) from a working group or the Core Maintainer group and an entry in the [SEP review queue](https://modelcontextprotocol.io/community/release-cycle.md#sep-review-queue). Proposals that were already accepted remain accepted and must be Final and merged by the soft freeze date to be included in the release.

## SEP Prioritization

**[Specification Enhancement Proposals](https://modelcontextprotocol.io/community/sep-guidelines.md) (SEPs) that fall within the priority areas below get expedited review and have the best chance of acceptance.** SEPs outside them aren't rejected automatically, but expect a longer queue and a higher bar for justification. Maintainer review time is scarce. We spend it here first.

If you're considering writing a SEP, start by identifying which priority area it belongs to and raising it with the relevant Working Group, then bring that group's support with the proposal. SEPs with a Working Group behind them and a clear line to this roadmap move fastest. See the [SEP guidelines](https://modelcontextprotocol.io/community/sep-guidelines.md) for the full process.

Each priority area names the Core Maintainers responsible for it, who can be reached on [Discord](https://modelcontextprotocol.io/community/communication.md#discord) by anyone interested in contributing. The items listed under each area are the deliverables prioritized for this roadmap period. The remainder of each area is open scope, and Working Groups are expected to define and contribute further work within it.

## Priority Areas

### 1. Agentic Messaging Primitives

Core Maintainers: [**Caitie McCaffrey**](https://github.com/CaitieM20), [**Clare Liguori**](https://github.com/clareliguori), [**Peter Alexander**](https://github.com/poita)

Agentic workloads need [messaging patterns](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns.md) beyond request and response: work that runs for minutes, servers that push, results that stream, and a way to steer work mid-flight. MCP has grown a set of concepts for this, including [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview.md), [`subscriptions/listen`](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/subscriptions), and [progress notifications](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/progress.md), spread across multiple Working Groups. The risk is three answers to "the server isn't done yet" that don't share a lifecycle, a cancellation model, or an error surface. We want them to compose.

**This roadmap period:**

* **Server-initiated events**: [Tasks & Events WG](https://modelcontextprotocol.io/community/working-groups/tasks-events.md). Channels and subscriptions for push delivery, including webhooks. As we take on asynchronous workloads through Tasks and other events, we need extensions that let servers tell clients when work has finished, without relying purely on expensive client-side polling.
* **A composition review**: [Tasks & Events](https://modelcontextprotocol.io/community/working-groups/tasks-events.md) and Transports WGs, with the [Agents](https://modelcontextprotocol.io/community/interest-groups/agents.md) IG. Primitives in the making, such as Tasks and Triggers, need to compose cleanly with each other and fit concrete use cases.

Beyond these, we expect continued work on Tasks ([SEP-2663](https://modelcontextprotocol.io/seps/2663-tasks-extension.md)) toward eventual inclusion of the extension in the core protocol.

### 2. HTTP-Native Transport Unification and Hardening

Core Maintainers: [**Kurtis Van Gent**](https://github.com/kurtisvg), [**Nick Cooper**](https://github.com/nickcoai)

The [2026-07-28 release](https://modelcontextprotocol.io/specification/2026-07-28/changelog.md) made a remote MCP server a normal HTTP workload, and we increasingly rely on HTTP specifics such as headers and status codes to carry transport-level information. Every HTTP-native feature needs a second stdio-specific design or doesn't work locally. SDKs maintain two transport pipelines, and protocol metadata is now duplicated across HTTP headers and message fields that servers have to cross-validate. We want one transport model, with standard HTTP practice on top of it.

**This roadmap period:**

* **HTTP over stdio**: Transports WG. Streamable HTTP as the single binding, spoken over stdin/stdout for local servers. We believe we can use HTTP/2 over stdio to get multiplexed HTTP transport while retaining the security and lifecycle guarantees of a subprocess.
* **Caching**: Transports WG. The most recent protocol revision made strides toward caching, adding `ttlMs` and `cacheScope` to list results and resource reads ([SEP-2549](https://modelcontextprotocol.io/seps/2549-TTL-for-list-results.md)). As part of this work, we want to extend our caching approach to support ETags, which should allow versioning the results of primitives, in particular tool calls.

Beyond these, we want to look at standardized error handling across all surfaces, capability scoping for tool lists after [SEP-2575](https://modelcontextprotocol.io/seps/2575-stateless-mcp.md), and providing servers with configuration options in a secure way.

### 3. Agent Identity and Enterprise-Ready Security

Core Maintainers: [**Paul Carleton**](https://github.com/pcarleton), [**Den Delimarsky**](https://github.com/localden)

MCP authorization assumes a person with a browser at consent time. Increasingly the caller is an agent: a cloud workload with its own identity, acting for a user who isn't present, or spawning sub-agents that should get narrower authority than their parent. Existing MCP servers lean on pasted API keys and long-lived refresh tokens. We need a standardized way for MCP servers to handle agent identities, and we will continue improving security by adopting existing standards.

**This roadmap period:**

* **DPoP**: Agent Identity WG (forming during this roadmap period). Finalize the specification for Demonstrating Proof of Possession (DPoP) and focus on getting widespread adoption.
* **Agent identity and delegation**: Agent Identity WG. We want an opinionated way for MCP servers to be reached by agents through their own identity or a user-delegated identity. The work will focus on [Workload Identity Federation](https://github.com/modelcontextprotocol/ext-auth/blob/main/specification/experimental/workload-identity-federation.mdx), the Identity Assertion JWT Authorization Grant (ID-JAG) used by [Enterprise-Managed Authorization](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization.md), and [RFC 8693](https://www.rfc-editor.org/rfc/rfc8693) token exchange, coordinated with the IETF OAuth and [WIMSE](https://datatracker.ietf.org/wg/wimse/about/) working groups.

Beyond these, several other topics are under discussion and may come into scope as the Working Group forms, including human-presence attestation for distinguishing interactive clients from headless agents and other agent identity concerns.

### 4. Improved Primitives

Core Maintainers: [**Kurtis Van Gent**](https://github.com/kurtisvg), [**Peter Alexander**](https://github.com/poita), [**Den Delimarsky**](https://github.com/localden)

MCP's tool calling interface has served well. However, `tools/call` allows returning both `content` and `structuredContent` at the same time, which has confused server and client authors alike and produced diverging implementations. We want to spend this roadmap period improving the shape of the `tools/call` interface for more consistent semantics. We also hear repeatedly from the community that servers need more options to guide clients through large sets of tools, resources, and other primitives, so we're starting a dedicated effort around **progressive discovery** to define what an experimental server-side discovery mechanism would look like.

**This roadmap period:**

* **Tool result shape**: Core Primitives WG (forming during this roadmap period). Redesign the `tools/call` interface to resolve fidelity disparities among return types and streamline the handling of structured and unstructured output.
* **Progressive discovery**: Core Primitives WG. Clients learn a server's tools and resources as they need them instead of ingesting the full catalog up front, with a defined interaction with the caching work under [HTTP-Native Transport Unification and Hardening](#2-http-native-transport-unification-and-hardening).
* **Primitive annotations**: Core Primitives WG. [Content annotations](https://modelcontextprotocol.io/specification/2026-07-28/server/resources.md#annotations) in the specification declare a piece of content's intended audience and priority. Applying them to tool results and resources could resolve the visibility confusion described in [SEP-2200](https://github.com/modelcontextprotocol/modelcontextprotocol/pull/2200), but most implementers haven't adopted these annotations and may not be aware of their purpose. If they aren't useful, we should consider deprecating them.

In addition, the [File Uploads WG](https://modelcontextprotocol.io/community/working-groups/file-uploads.md) continues on scoped file operations and filesystem-like resource semantics (range reads, hierarchical listing).

### 5. Improved SDK Developer Experience

Core Maintainers: [**Den Delimarsky**](https://github.com/localden), [**David Soria Parra**](https://github.com/dsp-ant)

Our SDKs, reference servers, and quickstarts are maintained by hand. While this works, we believe the specification and a human-reviewed conformance test suite can serve as the source of truth from which more of these artifacts are derived, so that both SDKs and examples are regenerated and revalidated as part of each release rather than repaired after it.

**This roadmap period:**

* **The extension contract**: [SDK WG](https://modelcontextprotocol.io/community/working-groups/sdk.md) with the Core Maintainers. Which role an extension binds (host, client, server, agent) and what each does when the capability is declared; what SDKs must support natively; how extensions are packaged; capability additions as versioned changes to the extension; auth treated as its own area.
* **The generated-artifacts experiment**: [SDK WG](https://modelcontextprotocol.io/community/working-groups/sdk.md). Generate a candidate [Tier 1 SDK](https://modelcontextprotocol.io/community/sdk-tiers.md) and its companion quickstart examples from the specification, validate both against the [conformance test suite](https://modelcontextprotocol.io/community/sdk-tiers.md#conformance-testing), and publish findings with a recommendation for the next cycle, including which layers should be deterministic codegen versus model-assisted.

Beyond these, we want to revisit ownership and freshness expectations for the reference servers and quickstart repositories, and treat spec clarity issues surfaced by generation failures as documentation bugs.

## Get Involved

Every priority area above has a Working Group behind it or forming around it, and all of them have room for more contributors. There are several ways to participate:

* **Join a Working Group or Interest Group**: see the [Working and Interest Groups](https://modelcontextprotocol.io/community/working-interest-groups.md) page and the [community channels](https://modelcontextprotocol.io/community/communication.md).
* **Propose or comment on a SEP**: read the [SEP guidelines](https://modelcontextprotocol.io/community/sep-guidelines.md), then open one or weigh in.
* **Start an experimental extension**: [SEP-2133](https://modelcontextprotocol.io/seps/2133-extensions.md) lets any WG or IG experiment in an `experimental-ext-` repository before a formal SEP.
* **Contribute directly**: the [contributing guide](https://modelcontextprotocol.io/community/contributing.md) covers the specification, SDKs, and tooling.


This documentation is built and hosted on [Mintlify](https://mintlify.com), a developer documentation platform.