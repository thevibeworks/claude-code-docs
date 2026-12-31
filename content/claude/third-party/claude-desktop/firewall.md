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

# Firewall rules

> Allow the hosts that Claude Desktop on 3P needs on your perimeter firewall, by inference provider, setting, and optional feature

Devices that run Claude Desktop on third-party (3P) need to reach a set of hosts that depends on your inference provider, your settings, and the features you turn on.

> [!NOTE]
>
> For what the app sends to Anthropic and how to turn it off, see [Telemetry and connections to Anthropic](https://claude.com/docs/third-party/claude-desktop/telemetry.md).

## Build your allowlist

**1. Export the list for your settings**

Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) and go to the **Egress** section. It computes the allowlist from your current settings and can export the list as a text file for your firewall team. Where that list and the tables on this page differ, go by that list for the version that you export it from, and also add the hosts in the next step.

**2. Add hosts to the exported list**

Add these hosts where they apply to your devices:

* **Optional features**: check [Hosts for optional features](#hosts-for-optional-features), and add the [hosts that the **Egress** list can leave out](#hosts-that-the-egress-list-can-leave-out)
* **In-app AWS sign-in**: see [Allow network egress](https://claude.com/docs/third-party/claude-desktop/bedrock.md#allow-network-egress)
* **An AWS profile that uses IAM Identity Center**: see your provider's tab under [Inference provider hosts](#inference-provider-hosts)
* **A credential helper**: add the hosts that the script calls
* **Enterprise Admin Console**: add the [console's required hosts](https://claude.com/docs/third-party/claude-desktop/admin-console.md#required-hosts)
* **Security updates for the virtual machine of tasks**: see [Updates inside the virtual machine](#updates-inside-the-virtual-machine)
* **Earlier versions of Claude Desktop**: see the [Sentry hosts](#essential-telemetry-hosts) and the [earlier update hosts and ports](#updates-inside-the-virtual-machine)

**3. Allow the hosts on your perimeter firewall**

Allowlist HTTPS traffic by hostname (SNI). Path-level rules aren't required.

* **Hosts that this page spells out**, such as `downloads.claude.ai`: traffic is HTTPS on port 443, unless the entry says otherwise, as for [plugin updates over SSH](#ports-for-plugin-updates)
* **URLs that you configure**, such as `inferenceGatewayBaseUrl` or `otlpEndpoint`: the URL can name another port, and `otlpEndpoint` can use plain `http://`. The exported list shows such an entry as `host:port`.

If devices connect through a proxy, see [Network proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md) for the default behavior, the traffic that bypasses the proxy, and [TLS-intercepting proxies](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#tls-intercepting-proxies).

## Perimeter firewall versus agent egress allowlist

Claude Desktop on 3P has two independent network boundaries:

* **Perimeter firewall**: your corporate network controls what the device can reach. Allow [the app's hosts](#build-your-allowlist) on this firewall.
* **Agent egress allowlist**: the [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) key controls what the agent's web-fetch and shell tools can reach. A host that the key allows still isn't reachable if your perimeter firewall blocks it.

The agent egress allowlist doesn't limit all traffic from a device, and the diagram shows only the main cases. For where the key applies, see [Web Fetch](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) and [How the egress allowlist applies in Code sessions](https://claude.com/docs/third-party/claude-desktop/web-tools.md#how-the-egress-allowlist-applies-in-code-sessions).

![Diagram of two network boundaries. On the user's device, Web Fetch in the Claude tab and sandboxed shell commands pass the agent egress allowlist, and then go to your perimeter firewall. Some other traffic, such as inference, hooks that run a command, unsandboxed shell commands, and Web Fetch in Code sessions, isn't blocked by the allowlist and goes to your perimeter firewall. The firewall lets traffic through to the hosts that you allow.](https://mintcdn.com/claude-ai/a6BdppoXz6Wm4vdx/images/third-party/diagrams/network-boundaries.svg?fit=max\&auto=format\&n=a6BdppoXz6Wm4vdx\&q=85\&s=371f7798b66e743249146ce16e43fe62)

## Always required hosts

Allow this host on devices that use the standard installer, whatever your settings are:

| Host | Purpose |
| - | - |
| `downloads.claude.ai` | VM workspace bundle and Claude CLI binary, fetched in the background or at session start |
| `downloads.claude.ai` | Claude Code model catalog (signed picker metadata), polled every 5–15 minutes |

Without this host reachable, chats, tasks, and Code sessions can't start on a device that hasn't yet downloaded the VM workspace bundle and the Claude CLI binary. App updates often change one or both of these components, and the app then downloads the new versions from the same host. Devices installed with the [offline installer variant](https://claude.com/docs/third-party/claude-desktop/offline-installation.md), which includes both components in the installer package, aren't affected.

The [model catalog](https://claude.com/docs/third-party/claude-desktop/telemetry.md#model-catalog) isn't needed to run the app. Devices installed with the offline installer request it too.

## Inference provider hosts

Allow the hosts for your configured provider. Conversation content goes to the host whose purpose is model inference.

> [tab] Google Cloud's Agent Platform
>
> | Host | Purpose |
> | - | - |
> | `<region>-aiplatform.googleapis.com` | Model inference for single regions. The `global` region uses `aiplatform.googleapis.com`, and the `eu` / `us` multi-regions use `aiplatform.eu.rep.googleapis.com` / `aiplatform.us.rep.googleapis.com`. Replaced by the host of `inferenceVertexBaseUrl` if set. |
> | `oauth2.googleapis.com` | Google auth token exchange |
> | `sts.googleapis.com` | Google auth token exchange |
> | `accounts.google.com` | Google auth token exchange |
> | `iamcredentials.googleapis.com` | Google auth token exchange |

> [tab] Google Cloud (Anthropic managed)
>
> | Host | Purpose |
> | - | - |
> | `claude.googleapis.com` | Model inference and the model list |
> | `oauth2.googleapis.com`, `sts.googleapis.com`, `accounts.google.com`, `iamcredentials.googleapis.com` | Google auth token exchange, including from a helper script that runs `gcloud` |

> [tab] Amazon Bedrock
>
> | Host | Purpose |
> | - | - |
> | `bedrock-runtime.<region>.amazonaws.com` | Model inference. Replaced by the host of `inferenceBedrockBaseUrl` if set. |
> | `bedrock.<region>.amazonaws.com` | Control plane (model discovery). In Claude Desktop 19.28495.1 or later, your own gateway's host in `inferenceBedrockBaseUrl` replaces it, unless devices use an Amazon Bedrock API key. |
> | `sts.amazonaws.com`, `sts.<region>.amazonaws.com` | STS token exchange (profile auth only) |
> | `portal.sso.<sso-region>.amazonaws.com`, `oidc.<sso-region>.amazonaws.com` | IAM Identity Center sign-in and token refresh, for [in-app AWS sign-in](https://claude.com/docs/third-party/claude-desktop/bedrock.md#in-app-aws-sign-in) and for named profiles that use IAM Identity Center. `<sso-region>` is `inferenceBedrockSsoRegion` (or the profile's `sso_region`) and can differ from the inference region. |
>
> For AWS GovCloud regions (`us-gov-*`), the app automatically uses the FIPS endpoints instead: `bedrock-runtime-fips.<region>.amazonaws.com` and `bedrock-fips.<region>.amazonaws.com`.

> [tab] Amazon Bedrock Mantle
>
> | Host | Purpose |
> | - | - |
> | `bedrock-mantle.<region>.api.aws` | Model inference. Replaced by the host of `inferenceBedrockBaseUrl` if set. |

> [tab] Claude Platform on AWS
>
> | Host | Purpose |
> | - | - |
> | `aws-external-anthropic.<region>.api.aws` | Model inference and the model list |
> | `sts.amazonaws.com`, `sts.<region>.amazonaws.com` | Temporary AWS credentials (AWS sign-in and AWS profiles only) |
> | `oidc.<sso-region>.amazonaws.com`, `portal.sso.<sso-region>.amazonaws.com` | IAM Identity Center sign-in (AWS sign-in and AWS profiles only). `<sso-region>` is the region where IAM Identity Center is turned on, which can differ from the workspace's region. |
>
> For IAM Identity Center sign-in, the browser also needs to reach your AWS access portal (such as `*.awsapps.com`) and your external identity provider, if IAM Identity Center uses one.

> [tab] Microsoft Foundry
>
> | Host | Purpose |
> | - | - |
> | `<resource>.services.ai.azure.com` | Model inference. Replaced by the host of `inferenceFoundryBaseUrl` if set. |
> | `login.microsoftonline.com` | Entra ID auth (interactive sign-in only) |

> [tab] Gateway
>
> | Host | Purpose |
> | - | - |
> | Host of `inferenceGatewayBaseUrl` | Model inference |

> [tab] Claude API
>
> | Host | Purpose |
> | - | - |
> | `api.anthropic.com` | Model inference; token exchange, renewal, and revocation for browser sign-in |
> | `platform.claude.com` | Browser sign-in page. Contacted only when no static key or credential helper is configured. Browser sign-in also needs the hosts listed for **Sign in with Claude Console** under [Hosts that the **Egress** list can leave out](#hosts-that-the-egress-list-can-leave-out). |

After a local Code session loses its connection to the model inference host, Claude Desktop sends that host `HEAD` requests with no API key, token, or conversation content. When the host answers, Claude Desktop sends **Try again** in the session, up to three times.

## Hosts for updates, telemetry, and services

To turn one of these connections off, see [Turn off connections to Anthropic](https://claude.com/docs/third-party/claude-desktop/telemetry.md#turn-off-connections-to-anthropic).

### Auto-update hosts

Allow these hosts while `disableAutoUpdates` is `false`:

| Host | Purpose |
| - | - |
| `claude.ai` | Update feed |
| `api.anthropic.com` | Update feed (releases.claude.com when updateViaUpdatesHost is set) |
| `api.anthropic.com` | Update feed (Linux) |
| `downloads.claude.ai` | Update binaries |

With [`updateViaUpdatesHost`](https://claude.com/docs/third-party/claude-desktop/configuration#updateviaupdateshost) set to `true`, the app reads the update feed from `releases.claude.com` instead of `api.anthropic.com`, so updates no longer need `api.anthropic.com`. Update binaries still come from `downloads.claude.ai`.

### Essential telemetry hosts

Allow these hosts while `disableEssentialTelemetry` is `false`:

| Host | Purpose |
| - | - |
| `claude.ai` | Crash and error reporting |
| `claude.ai` | Performance timing |
| `browser-intake-datadoghq.com` | Performance timing |
| `browser-intake-us3-datadoghq.com` | Performance timing |
| `browser-intake-us5-datadoghq.com` | Performance timing |
| `browser-intake-ap1-datadoghq.com` | Performance timing |
| `browser-intake-ap2-datadoghq.com` | Performance timing |
| `browser-intake-datadoghq.eu` | Performance timing |
| `browser-intake-ddog-gov.com` | Performance timing |

Claude Desktop 18.19841.0 and later send the app's crash and error reports to `claude.ai`, so blocking the Sentry hosts doesn't stop the reports from these versions. To stop the reports, set [`disableEssentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disableessentialtelemetry) to `true`. Earlier versions send the reports to Sentry, at `sentry.io`, `*.sentry.io`, and `*.ingest.us.sentry.io`, so keep those hosts allowed until every device has updated.

### Non-essential telemetry hosts

Allow these hosts while `disableNonessentialTelemetry` is `false`:

| Host | Purpose |
| - | - |
| `claude.ai` | Analytics events |
| `api.anthropic.com` | Claude Code usage telemetry, Anthropic’s list of plugins, which Claude Code checks for plugin updates, and, on Gateway and Claude API only, Anthropic’s list of MCP servers, which Claude Code reads when it starts |

### Non-essential service hosts

Allow these hosts while `disableNonessentialServices` is `false`:

| Host | Purpose |
| - | - |
| `www.google.com` | Connector and site icons |
| `*.gstatic.com` | Connector and site icons |
| `www.claudeusercontent.com` | Artifact preview iframe |
| `cdnjs.cloudflare.com` | Artifact preview asset CDNs |
| `fonts.googleapis.com` | Artifact preview asset CDNs |
| `cdn.jsdelivr.net` | Artifact preview asset CDNs |
| `*.claudemcpcontent.com` | MCP App widget iframe |
| `assets.claude.ai` | Fonts loaded by MCP App widget iframes |
| `redirector.gvt1.com` | Spellcheck dictionary download (Linux) |
| `*.gvt1.com` | Redirect targets of the spellcheck dictionary download (Linux) |

Each [MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md) widget loads in a sandboxed iframe on its own generated subdomain of `claudemcpcontent.com`, so allowlist the wildcard.

## Hosts for optional features

Allow these hosts, and the [hosts that the **Egress** list can leave out](#hosts-that-the-egress-list-can-leave-out), for the features that you use.

| Required when | Host |
| - | - |
| [OpenTelemetry export](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) is configured | Host of `otlpEndpoint` |
| Python-based desktop extensions are enabled | `github.com`, `objects.githubusercontent.com`, `release-assets.githubusercontent.com`, `pypi.org`, `files.pythonhosted.org` |
| Managed MCP servers are configured | Hosts of each entry in `managedMcpServers` (server URL, plus `oauth.authorizationServer` and `login.microsoftonline.com` if configured, and `gmail.googleapis.com` for Google's Gmail server) |
| The [remote Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md) is configured | See [Allow the required network hosts](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#allow-the-required-network-hosts) |
| [Built-in web search](https://claude.com/docs/third-party/claude-desktop/web-tools.md#built-in-web-search) is configured | Search provider host of a built-in `websearch` server (`api.search.brave.com`, `api.tavily.com`, `api.exa.ai`, or the host of your `customUrl`). [Image search with Brave](https://claude.com/docs/third-party/claude-desktop/web-tools.md#image-search-with-brave) also needs `imgs.search.brave.com`. |
| Sandbox web access is configured | Hosts in `allowedEgressHosts`. For `$packageManagers`, the in-app **Egress** section lists each host. With [public web pages open to Web Fetch](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites), also the websites that Claude should open. |
| [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions can use Web Fetch and [`skipWebFetchPreflight`](https://claude.com/docs/third-party/claude-desktop/configuration#skipwebfetchpreflight) is not `true` | `api.anthropic.com`, for Claude Code's Web Fetch [domain check](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) |
| The [built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md) is turned on (`builtinBrowserEnabled` set to `true`) | `releases.claude.com`, for its [site safety check](https://claude.com/docs/third-party/claude-desktop/browser.md#site-safety-check) |
| [Drawings](https://claude.com/docs/third-party/claude-desktop/telemetry.md#drawings-and-charts-in-conversations) load libraries, maps, and fonts (Claude Desktop 20.3155.0 or later, where `allowedEgressHosts` allows these sites) | `cdnjs.cloudflare.com`, `cdn.jsdelivr.net`, `unpkg.com`, `esm.sh`, `fonts.googleapis.com`, and `fonts.gstatic.com` |
| Users play [videos on slides](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#videos-on-slides) (Claude Desktop 20.3155.0 or later, with `artifactsEnabled` set to `true`) | `www.youtube-nocookie.com`, `player.vimeo.com`, `www.loom.com`, and `drive.google.com`, and the hosts that each of these sites serves its videos from. The sites choose those hosts, and Anthropic has no list of them. |
| [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) are enabled (`sshHostAllowlist` set) | `downloads.claude.ai`. See [Network access](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#network-access) for what devices and hosts download, and for the offline installer. |

### Hosts that the Egress list can leave out

Allow the hosts for these features even when the in-app **Egress** list doesn't show them.

| Required when | Host |
| - | - |
| The local Microsoft 365 connector is configured | `login.microsoftonline.com`, `graph.microsoft.com`, your tenant's SharePoint and OneDrive hosts, and `*.svc.ms`. For the GCC High and DoD hosts, see the network hosts step of [Set up the local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#set-up-the-local-connector). |
| You want [automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions to work | Host of each plugin marketplace that has auto-update on, and the hosts that its plugins come from, such as `github.com`. In Claude Desktop 20.3155.0 or later, or 19.39161.0 or later with the Enterprise Admin Console, an SSH host also needs to reach these hosts for the plugins that are installed on it. See [Ports for plugin updates](#ports-for-plugin-updates). |
| Users sign in with **Sign in with Claude Console** (the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) with no static key or credential helper), which opens the Claude Console sign-in and approval pages in the user's default browser | `platform.claude.com`, `hcaptcha.com`, `*.hcaptcha.com`, `challenges.cloudflare.com`, and, if users sign in to Claude Console with single sign-on, `api.workos.com` and `sso.claude.com` |
| [Import from claude.ai](https://claude.com/docs/third-party/claude-desktop/import.md) is enabled (`claudeAiImport` with `enabled` set to `true`) | `claude.ai`, `assets-proxy.anthropic.com`, `hcaptcha.com`, `*.hcaptcha.com`, `challenges.cloudflare.com`, `api.anthropic.com`, `storage.googleapis.com`, and, if users sign in to claude.ai with single sign-on, `api.workos.com` and `sso.claude.com` |

Import uses its hosts only while a user signs in to claude.ai and fetches an export in the import wizard. Importing a downloaded export file needs none of them. `storage.googleapis.com` serves the export download, and `assets-proxy.anthropic.com` serves the scripts of the claude.ai sign-in and approval pages.

The claude.ai and Claude Console sign-in and approval pages run a browser check from `hcaptcha.com` and `*.hcaptcha.com`. If those two hosts are blocked, signing in or approving in Claude Console can fail with a message that the browser couldn't be verified. Cloudflare can also check the browser, from `challenges.cloudflare.com`, before a page loads.

### Ports for plugin updates

For automatic plugin updates, Claude Code reaches a Git host on a port that depends on the marketplace's or the plugin's address:

* **An address that starts with `https://`**: HTTPS
* **An address that starts with `git@`**: SSH, port 22
* **A plugin that a marketplace lists only by a GitHub `owner/repo` name**: the plugin updates only over SSH, so it needs port 22 to `github.com` and a device with SSH set up for GitHub

If a host is blocked, sessions still start and a plugin that Claude Code can't fetch stays at its installed version.

## Updates inside the virtual machine

The virtual machine that runs the shell commands of tasks checks these hosts for security updates to its own operating system, about once a day while the virtual machine is running.

| Host | Port | Used for |
| - | - | - |
| `archive.ubuntu.com`, `security.ubuntu.com` | HTTPS, port 443 | Ubuntu updates on x64 devices |
| `ports.ubuntu.com` | HTTPS, port 443 | Ubuntu updates on Arm devices, including Macs with Apple silicon |

These requests connect directly from the device. They don't use your [proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#what-is-and-is-not-routed), and `allowedEgressHosts` doesn't limit them. If your firewall blocks the hosts, tasks keep working, and the virtual machine's operating system gets updates only when a Claude Desktop update brings a new version of the virtual machine.

Earlier versions differ:

* **Before Claude Desktop 19.9903.0**: the virtual machine reaches the three Ubuntu hosts over HTTP, port 80
* **Before Claude Desktop 19.28495.1**: the virtual machine also checks `deb.nodesource.com` over HTTPS, port 443, for the Node.js package list
