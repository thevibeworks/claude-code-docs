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

# Telemetry and connections to Anthropic

> What Claude Desktop on 3P sends to Anthropic, how to turn telemetry and other connections off, and which connections remain

When Claude Desktop on third-party (3P) is configured with Google Cloud's Agent Platform, Amazon Bedrock, or Microsoft Foundry, the app sends conversation content only to your configured inference endpoint.

The app does, by default, send a small amount of operational telemetry (crash reports and product analytics) that helps Anthropic diagnose issues and improve the product. It also checks for updates and fetches the published model catalog, and in [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions Claude Code checks each fetched domain with Anthropic. You can [turn off each of these connections](#turn-off-connections-to-anthropic) in managed configuration, except `apt` updates on Linux and, if you use the Enterprise Admin Console, the model catalog.

![Diagram of where Claude Desktop on a user's device sends data, for a deployment on Google Cloud's Agent Platform or Amazon Bedrock that doesn't use the Enterprise Admin Console. A solid arrow carries conversation content to your inference provider. A second solid arrow is the download of the workspace and the Claude CLI from Anthropic, which devices with the offline installer don't need. A dashed arrow, for connections that you can turn off, carries telemetry, update checks, model catalog requests, and domain checks to Anthropic. A second dashed arrow, for a connection that is off until you set it up, carries the OpenTelemetry export to your own collector.](https://mintcdn.com/claude-ai/a6BdppoXz6Wm4vdx/images/third-party/diagrams/telemetry-data-paths.svg?fit=max\&auto=format\&n=a6BdppoXz6Wm4vdx\&q=85\&s=3881a64a780e0db63b4b6ec6324bf65b)

The diagram shows a deployment on Google Cloud's Agent Platform or Amazon Bedrock that doesn't use the [Enterprise Admin Console](#connections-to-anthropic-that-remain). The diagram leaves out some connections, such as sign-in, artifact previews, MCP App widgets, [optional features](#connections-that-optional-features-add), and third-party hosts.

Data handling at the inference endpoint depends on the provider. For Google Cloud's Agent Platform and Amazon Bedrock, data handling is governed by the cloud provider. For Microsoft Foundry, Anthropic operates the Claude models and handles conversation data as an independent processor for Microsoft. On the Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed), conversations are sent to Anthropic. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider) for each provider's data path.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Opening hosts on your firewall**: see [Firewall rules](https://claude.com/docs/third-party/claude-desktop/firewall.md)
> * **Keeping your own audit trail**: see [Export telemetry to your collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md)

## Turn off connections to Anthropic

Each of these connections has a managed-configuration key that turns it off, except `apt` updates on Linux, which you turn off on the device, and the [model catalog](#model-catalog), which you can't turn off in the Enterprise Admin Console. Before you set the keys, check [where the telemetry keys apply](#where-the-telemetry-keys-apply) and the [effect on support](#essential-telemetry). For a complete configuration, see the [Locked down profile](https://claude.com/docs/third-party/claude-desktop/security-profiles.md#locked-down-profile).

| Connection | What it carries | Key that turns it off |
| - | - | - |
| [Crash, error, and performance reporting](#essential-telemetry) | Diagnostic metadata, never prompt or response content | [`disableEssentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disableessentialtelemetry) set to `true` |
| [Product analytics](#non-essential-telemetry) | Feature adoption, session counts, and UI interactions, plus Claude Code usage telemetry, which [includes names](#claude-code-usage-telemetry) such as those of skills and plugins, and the answer to the [question for a new user](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#first-start-for-a-new-user). No prompt or response content. | [`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry) set to `true` |
| [Connector and site icons, artifact previews, and MCP App widgets](#non-essential-services) | Icon fetches, and the sandboxed iframe pages that render previews and widgets. Some of these requests go to third-party hosts rather than to Anthropic, such as the icon fetches to `www.google.com` and `*.gstatic.com`. | [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) set to `true` |
| [Auto-updates](#auto-updates) | Requests to Anthropic's update feed, and downloads of new builds | [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set to `true`. On Linux, also [keep Anthropic's apt repository off the device](#updates-through-apt-on-linux). |
| [Model catalog](#model-catalog) | Requests for the signed model catalog that labels the model picker | [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled) set to `false`, or [`modelCatalogUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogurl) set to a mirror inside your network. The [Enterprise Admin Console](#model-catalog) has neither key. |
| [Web Fetch domain check](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) in [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions | The hostname of each page Claude Code fetches, sent to `api.anthropic.com` before the fetch | [`skipWebFetchPreflight`](https://claude.com/docs/third-party/claude-desktop/configuration#skipwebfetchpreflight) set to `true`, or `WebFetch` added to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) |

> [!WARNING]
>
> These settings control only the application's telemetry, update, and non-essential service connections. They do not change how your inference provider handles conversation content at the endpoint. On Microsoft Foundry, the Claude models behind your inference endpoint run in an Anthropic-operated service, so conversation content reaches Anthropic-operated infrastructure regardless of these settings. The same is true on the Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed).

### Where the telemetry keys apply

Check where your devices get their configuration and where their sessions run:

* **A [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)**: essential and non-essential telemetry are each off unless the server's response sets the category's key to `false`
* **The [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: you turn the telemetry categories on and off on the console's **Telemetry & updates** page. To find out whether a managed profile's keys apply on a device that uses the console, see [Which settings apply on a device with a managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#which-settings-apply-on-a-device-with-a-managed-profile).
* **A deployment that runs every session on a server and none on the device**: `disableEssentialTelemetry` and `disableNonessentialTelemetry` don't apply. The app sends Anthropic no crash, error, or performance reports and no product analytics. Where that server sends Anthropic a usage report and accepts counts from the app, the app gives the server counts of the app's starts and failures, and the totals go into that report.

### Connections to Anthropic that remain

With Microsoft Foundry or the Claude API as your provider, conversation content reaches Anthropic-operated infrastructure whichever connections you turn off. The same is true on Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed).

With all six connections turned off, on a device that doesn't use the Enterprise Admin Console or the [optional features](#connections-that-optional-features-add), what remains depends on the installer:

* **Standard installer**: the only remaining Anthropic-operated egress is `downloads.claude.ai`, for the VM workspace bundle and Claude CLI binary at session start. The only other required egress is your inference provider.
* **[Offline installer variant](https://claude.com/docs/third-party/claude-desktop/offline-installation.md)**: `downloads.claude.ai` is not needed either, and your inference provider is the only required egress

An app that receives its configuration from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) still connects to Anthropic with all of these keys set:

* **Configuration**: the app contacts `api.anthropic.com` at every launch and at each configuration check (every 10 minutes by default) to download its configuration
* **Sign-in**: the app contacts `claude.ai` when the user signs in. For the other sign-in hosts, see [Required hosts](https://claude.com/docs/third-party/claude-desktop/admin-console.md#required-hosts).
* **Model catalog**: in Claude Desktop 20.10192.0 or later, the app requests the [model catalog](#model-catalog) from `downloads.claude.ai`
* **Usage analytics**: while the organization's **Report desktop usage to this organization** switch is on, the app also sends [usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#usage-analytics) counts to `api.anthropic.com` every few minutes during use

Some connections to other hosts also remain. The virtual machine of tasks [checks for its own updates](https://claude.com/docs/third-party/claude-desktop/firewall.md#updates-inside-the-virtual-machine) directly, and the [Locked down profile](https://claude.com/docs/third-party/claude-desktop/security-profiles.md#locked-down-profile) names the hosts that the app reaches for Code sessions.

### Connections that optional features add

These optional features add connections to Anthropic when you turn them on. For the hosts that each one needs, see [Hosts for optional features](https://claude.com/docs/third-party/claude-desktop/firewall.md#hosts-for-optional-features).

* **[SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)**: they download the remote-session components from `downloads.claude.ai`. See [SSH remote sessions with the offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#ssh-remote-sessions-with-the-offline-installer).
* **Sign in with Claude Console**: used for the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) with no static key or credential helper
* **[Import from claude.ai](https://claude.com/docs/third-party/claude-desktop/import.md)**: only while a user signs in to claude.ai and fetches an export in the import wizard
* **The [built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md)**: for its [site safety check](https://claude.com/docs/third-party/claude-desktop/browser.md#site-safety-check)
* **The [remote Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md)**: the app connects to the connector service that Anthropic hosts, at the host in the entry's `url` (`microsoft365.mcp.claude.com` in the setup steps)

## Telemetry categories

Each category has its own key. Check [where the telemetry keys apply](#where-the-telemetry-keys-apply).

### Essential telemetry

Essential telemetry is crash reports, error stack traces, and performance timings. It contains diagnostic metadata (app version, OS, error type, redacted stack frames) but **never prompt or response content**. It's tagged with an organization ID. Set [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid) so Anthropic support can find issues you report.

With `disableEssentialTelemetry` set to `true`, the app and Claude Code send Anthropic no crash or error reports. [Claude Code's usage telemetry](#claude-code-usage-telemetry) can continue, and some of its events describe errors, such as a failed request. Before Claude Desktop 20.12914.0, the same applies to the app's own [product analytics](#non-essential-telemetry). In Claude Desktop 20.12914.0 or later, the key also stops those. To stop all of these events, also set `disableNonessentialTelemetry` to `true`. To keep sending product analytics, set both keys to `false`.

The default of `disableEssentialTelemetry` is `false`. With a bootstrap server, both keys count as `true` until your response sets them. For where the reports go, see [Essential telemetry hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#essential-telemetry-hosts).

In Claude Desktop 20.3155.0 or later, an app that gets its configuration from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) keeps these reports on the device until a user signs in and Anthropic tells the app which data terms your organization has. If your organization has any of these terms, the app deletes the reports and sends none:

* HIPAA: your organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans)
* Zero data retention, or a retention period other than Anthropic's default for the data that Anthropic stores for your organization. The console's retention periods for chats, tasks, and Code sessions on the device don't count
* Encryption keys that your organization manages, or approval to add them
* Data storage outside the US

One report can still leave the device: if the app fails to start before it has read your organization's terms for the first time, it sends a report about that failed start. To get help while the app sends no reports, collect application logs from affected devices yourself and send them to Anthropic.

> [!WARNING]
>
> Disabling essential telemetry opts you into a **manual support model**. Anthropic receives no crash or error reports from your fleet, so to get help with an issue your team will need to collect application logs from affected machines and send them to Anthropic directly. Leave this enabled during initial rollout.

On Claude Desktop 2.7032.0 and later, the [**Keep only your organization ID and restrictions on disk**](https://claude.com/docs/third-party/claude-desktop/admin-console-data.md#configuration-kept-on-devices) switch in the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) also stops the app's crash reports, even while `disableEssentialTelemetry` is `false`. Error stack traces and performance timings still leave the device while `disableEssentialTelemetry` is `false`.

### Non-essential telemetry

Non-essential telemetry is product-usage analytics: feature adoption, session counts, and UI interactions. It's used to understand how Claude Desktop is used in aggregate, and it contains no prompt or response content. In Claude Desktop 20.3155.0 or later, it can include a new user's answer to the [question about what kind of work they do](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#first-start-for-a-new-user). On Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed), Anthropic can link usage metrics to your organization's workspace.

With `disableNonessentialTelemetry` set to `true`, no product analytics leave the device. The default is `false` (`true` with a bootstrap server).

In Claude Desktop 20.3155.0 or later, the same key also removes **Send feedback** and the `/feedback` command from Code sessions. **Send feedback** [saves a report as a file](https://claude.com/docs/third-party/claude-desktop/data-storage.md#removing-data) and doesn't send the report to Anthropic.

The same key stops the requests for Anthropic's list of plugins that Claude Code makes for automatic plugin updates in local Code sessions. [Automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions stop, unless a user sets Claude Code's `FORCE_AUTOUPDATE_PLUGINS` variable.

#### Claude Code usage telemetry

Claude Code's usage telemetry is part of non-essential telemetry and goes to `api.anthropic.com`. While the category is on, [allow that host at the perimeter](https://claude.com/docs/third-party/claude-desktop/firewall.md#non-essential-telemetry-hosts). Claude Code sends this telemetry from outside the agent's sandbox, so the host needs no entry in `allowedEgressHosts`.

Claude Code's usage telemetry includes these names:

* **Skills, slash commands, and plugins**: Claude Code sends their names.
* **Marketplaces**: Claude Code sends the name of a marketplace that is in the device's [Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings). In Code sessions, Claude Code also sends the name of a marketplace that the user adds or that a project's Claude Code settings list. For plugins from [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces) or the [`org-plugins/` directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins), Claude Code sends the word `inline` instead of a marketplace name.
* **Connectors and their tools**: Claude Code sends a hash of each connector's name, each connector's address, and each tool's name. Someone who guesses a name or an address can match the guess to its hash. Claude Code can send the names without hashing when Anthropic lists the connector publicly, or when a user runs a slash command that the connector provides.
* **Models**: Claude Code sends the model ID as you entered it, but masks the AWS account ID in an Amazon Bedrock ARN. On a gateway or the Claude API, Claude Code sends a placeholder word for an ID that doesn't name a Claude model.

The hashes for connector and tool names in the Claude tab, and the masked AWS account ID, require Claude Desktop 18.19841.1 or later.

### Non-essential services

Non-essential services include icons for connectors and websites shown in the UI, the sandboxed iframe that renders interactive artifact previews, and the sandboxed iframes that render [MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md), the interactive widgets connectors can display. For each host, see [Non-essential service hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#non-essential-service-hosts).

In Claude Desktop 20.10192.0 or later, the app shows an icon for each website that Claude finds in a web search or cites. The app asks Google for the icon by the site's main domain, such as `example.com`, and doesn't send the address of the page. For a name without a public domain, such as an intranet host, the app sends no request. In a [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans) organization that uses the Enterprise Admin Console, the app sends none of these requests. In any other organization that handles protected health information, set `disableNonessentialServices` to `true` to stop them.

With `disableNonessentialServices` set to `true` (the default is `false`), icon, artifact-preview, and MCP App widget fetches are blocked, with these effects:

* **Connectors, websites, and artifacts**: connectors and websites show generic icons. In the Claude tab, HTML files that Claude creates still open in the app as working pages. In Claude Desktop 20.3155.0 or later, React files that Claude creates in the Claude tab also open as working pages, which the app shows without Anthropic's preview page.
* **Videos on slides**: [videos in slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#videos-on-slides) don't play
* **MCP App widgets**: in place of a widget, the conversation shows "There was a problem displaying content from" and the connector's name
* **Spellcheck on Linux**: the setting also applies to the spellcheck dictionary download. Without the dictionary, misspelled words aren't underlined.
* **Code sessions**: the app doesn't read the status of GitLab merge requests or Gerrit changes. The setting doesn't affect GitHub pull requests. To find a session's pull request, the app looks up the name of the session's branch on the repository's GitHub host with the user's own GitHub sign-in, also before the branch is pushed.

The key doesn't turn off [drawings and charts in conversations](#drawings-and-charts-in-conversations).

### Auto-updates

The app checks Anthropic's update feed and downloads new builds. With `disableAutoUpdates` set to `true` (the default is `false`), the app never checks for or downloads updates, and your IT team must redistribute new builds. [Automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions also stop, unless a user sets Claude Code's `FORCE_AUTOUPDATE_PLUGINS` variable.

#### Updates through apt on Linux

On Linux, installing the standard `claude-desktop` package adds Anthropic's apt repository. `apt upgrade` then installs new versions from `downloads.claude.ai`, and so do unattended upgrades on devices that have them turned on, whatever the value of `disableAutoUpdates`. To keep Linux devices on the versions you distribute:

* **Before you install the package**: add the line `CLAUDE_DESKTOP_ADD_REPO=false` to `/etc/default/claude-desktop`, creating the file if it doesn't exist
* **On a device that already has the package**: add the same line, and also delete `/etc/apt/sources.list.d/claude-desktop.list`

The [offline package for Linux](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#install-the-offline-package-on-linux) doesn't add the repository. If the device had the standard package before, [remove the repository](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#from-the-standard-package-to-the-offline-package) that it added.

### Model catalog

The app fetches the signed model catalog that labels the model picker from `downloads.claude.ai` at launch and then every 5 to 15 minutes, including on devices installed with the offline installer. In Claude Desktop 20.10192.0 or later, an app that receives its configuration from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) fetches the catalog too, and you can't turn the fetch off or use a mirror in the console. What the console's settings say about a model takes priority over the catalog. Before Claude Desktop 20.10192.0, such an app never fetches the catalog.

The catalog isn't needed to run the app, and a blocked catalog request affects nothing else. While the catalog is unreachable, sessions still start and the model picker keeps the names and effort options the app last fetched or shipped with. If you don't use the Enterprise Admin Console, you can [turn the fetch off or use a mirror](#turn-off-connections-to-anthropic).

## Drawings and charts in conversations

Claude can draw charts, diagrams, and question forms in a conversation, without an approval prompt. Claude Desktop shows each drawing in a frame that the app serves itself. Drawings require Claude Desktop 19.9903.0 or later.

In Claude Desktop 20.3155.0 or later, a drawing can load code libraries, map data, and fonts from six public sites: `cdnjs.cloudflare.com`, `cdn.jsdelivr.net`, `unpkg.com`, `esm.sh`, `fonts.googleapis.com`, and `fonts.gstatic.com`. A drawing reaches each site only if an entry of [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) that isn't an [object](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites) allows the site, for example `"*"`. Your perimeter firewall must [allow the site](https://claude.com/docs/third-party/claude-desktop/firewall.md#hosts-for-optional-features) too. These cases differ:

* **No list**: drawings in tasks and chats reach no site. In a Code session on a device whose only configuration is the local configuration file, a drawing can reach all six.
* **[`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) is `true`**: drawings still work, but reach no site.

Before Claude Desktop 20.3155.0, a drawing's frame has no network access.

> [!WARNING]
>
> When the user clicks in a drawing, the drawing can open a web link without asking the user, and the link's address can carry text from the conversation to that site. Claude Desktop still asks the user first if there was no click, and for some links, such as an address of about 150 characters or more. Before Claude Desktop 19.28495.1, Claude Desktop asks about every link in a drawing, except in a [project chat](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats).

* **Turn drawings off**: add `mcp__visualize__show_widget` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools)
* **Offer ready-made cards**: in Claude Desktop 20.10192.0 or later, set [`mcpAppWidgetsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpappwidgetsenabled) to `true` to let Claude also answer with ready-made cards, such as a comparison, a quiz, an itinerary, or a list of products. The cards are off by default. If your collector [records Claude's responses](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#content-capture), the records leave the cards out.
* **Turn Claude Code's charts off**: in Claude Desktop 19.28495.1 or later, in a Code session on a macOS or Linux device, or over SSH on a macOS or Linux host, Claude can also draw charts with Claude Code's own chart tool. A session on Windows or in WSL has no such charts. To turn those charts off, add `mcp__easel__chart` to `disabledBuiltinTools`.
* **In an organization managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: Claude doesn't draw if the organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans), and Claude Code's chart tool is off if the organization has zero data retention

## Telemetry for your own collector

Independently of what's sent to Anthropic, you can [export session activity to your own OpenTelemetry collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md).

* **[Content capture](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#content-capture)**: content is exported only to your configured `otlpEndpoint`. Anthropic does not receive it.
* **[User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution)**: the `enduser.id` and `process.owner` attributes are attached only to the OpenTelemetry export. The Anthropic-bound telemetry does not carry them.
* **[Traces (beta)](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#traces-beta)**: spans for model requests and tool executions
* **[Tags (beta)](https://claude.com/docs/third-party/claude-desktop/usage-tags.md)**: what work costs, by a tag that you define
* **[EDR install events](https://claude.com/docs/third-party/claude-desktop/telemetry-edr-events.md)**: what Claude's virtual machine reports about an EDR sensor's install
* [Store the logs in files](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#store-the-opentelemetry-logs-in-files), and [check content capture on a device](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#check-content-capture-on-a-device)

## Hosts to allow on your firewall

Follow [Firewall rules](https://claude.com/docs/third-party/claude-desktop/firewall.md) to allow these hosts on your firewall, which [differs from the agent egress allowlist](https://claude.com/docs/third-party/claude-desktop/firewall.md#perimeter-firewall-versus-agent-egress-allowlist):

* [Always required hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#always-required-hosts)
* [Inference provider hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider-hosts)
* [Hosts for updates, telemetry, and services](https://claude.com/docs/third-party/claude-desktop/firewall.md#hosts-for-updates-telemetry-and-services)
* [Hosts for optional features](https://claude.com/docs/third-party/claude-desktop/firewall.md#hosts-for-optional-features)
* [Updates inside the virtual machine](https://claude.com/docs/third-party/claude-desktop/firewall.md#updates-inside-the-virtual-machine)

If devices connect through a proxy, see [Network proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md).
