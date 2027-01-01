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

# Recommended security profiles

> Start your Claude Desktop on 3P configuration from a Standard, Restricted, or Locked down example, and see which connections remain when locked down.

A security profile is a set of [configuration keys](https://claude.com/docs/third-party/claude-desktop/configuration.md) that an administrator can start from for Claude Desktop on third-party (3P). These profiles are examples, not built-in presets. Adjust them for your environment, and add the inference-provider keys for your cloud to the profile you choose.

On a Claude apps gateway, and before Claude Desktop 19.28495.0, write `allowedEgressHosts` under its [earlier name](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys), `coworkEgressAllowedHosts`.

## Standard profile

Recommended for most enterprise deployments. Telemetry and auto-updates stay on so Anthropic can diagnose issues and ship fixes; users can extend Claude Desktop with their own connectors.

| Key | Value |
| - | - |
| [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid) | `<your-org-uuid>` |
| [`autoUpdaterEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#autoupdaterenforcementhours) | `24` |
| [`isDesktopExtensionSignatureRequired`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionsignaturerequired) | `true` |
| [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) | `<your-collector>` |

## Restricted profile

For regulated environments that need to control what users can connect Claude Desktop to, while keeping Anthropic supportability.

| Key | Value |
| - | - |
| [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid) | `<your-org-uuid>` |
| [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentmode) | `3p` |
| [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser) | `true` |
| [`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry) | `true` |
| [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) | `true` |
| [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) | `false` |
| [`isDesktopExtensionEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionenabled) | `false` |
| [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) | `[{"path":"~/Documents/Claude"}]` |
| [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkegressallowedhosts) | `["*.example.corp"]` |
| [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) | `<your-collector>` |

## Locked down profile

For air-gapped or maximally restricted environments. **The app's own traffic goes only to your inference endpoint and OTLP collector**, plus `downloads.claude.ai` for the VM bundle and Claude CLI binary at session start unless you deploy the [offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md), plus GitHub and a repository's `origin` for Code sessions.

* **Code sessions**: the app reads pull request status from GitHub with the user's own `gh` sign-in, and fetches from `origin`.
* **Virtual machine**: Claude's virtual machine still [checks for its own updates](https://claude.com/docs/third-party/claude-desktop/firewall.md#updates-inside-the-virtual-machine) directly.
* **Shell commands**: Code sessions on Windows, and on Linux without Claude Code's sandbox dependencies, [run shell commands unsandboxed](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#where-the-sandbox-runs), so those commands can reach any host your network allows. To prevent that, [turn off Code](https://claude.com/docs/third-party/claude-desktop/code.md#turn-off-code) on those devices.
* **Logs and updates**: with this profile, Anthropic receives no telemetry or logs from the app and does not deliver updates, so your team owns log collection and update distribution.
* **Conversation content**: on Microsoft Foundry, the Claude models behind your inference endpoint run in an Anthropic-operated service, so conversation content still reaches Anthropic-operated infrastructure under this profile, as described under [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider). The same is true on the Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed).

| Key | Value |
| - | - |
| [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentmode) | `3p` |
| [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser) | `true` |
| [`disableEssentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disableessentialtelemetry) | `true` |
| [`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry) | `true` |
| [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) | `true` |
| [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) | `true` |
| [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled) | `false` |
| [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) | `false` |
| [`isDesktopExtensionEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionenabled) | `false` |
| [`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled) | `false` |
| [`userPluginMarketplacesEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginmarketplacesenabled) | `false` |
| [`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled) | `false` |
| [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) | `false` |
| [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) | `["WebSearch","WebFetch"]` |
| [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkegressallowedhosts) | `[]` |
| [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) | `[{"path":"~/Documents/Claude"}]` |
| [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) | `<your-collector>` |
