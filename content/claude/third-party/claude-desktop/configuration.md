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

# Configuration reference

> Every managed-configuration key Claude Desktop on 3P supports, and what each key controls

| Key | Name in the app | Category | Works with (Unless a label in its entry says otherwise, a key can be set in an MDM profile or the local configuration file, or returned from a bootstrap server. A badge marks another kind of deployment that the key also works with.) |
| - | - | - | - |
| [`inferenceProvider`](#inferenceprovider) | Inference provider | Connection | Admin Console |
| [`inferenceCredentialKind`](#inferencecredentialkind) | Credential kind | Connection | Admin Console |
| [`inferenceSessionLifetimeSec`](#inferencesessionlifetimesec) | Sign-in session lifetime | Connection | Admin Console |
| [`userContentRendererUrl`](#usercontentrendererurl) | Artifact preview iframe origin | Connection | Admin Console |
| [`inferenceCustomHeaders`](#inferencecustomheaders) | Custom inference headers | Connection | Admin Console |
| [`inferenceCredentialHelper`](#inferencecredentialhelper) | Helper script | Connection | Admin Console |
| [`inferenceCredentialHelperWindows`](#inferencecredentialhelperwindows) | Helper script (Windows) | Connection | Admin Console |
| [`inferenceCredentialHelperArgs`](#inferencecredentialhelperargs) | Helper script arguments | Connection | Admin Console |
| [`inferenceCredentialHelperTtlSec`](#inferencecredentialhelperttlsec) | Helper script TTL | Connection | Admin Console |
| [`inferenceCredentialHelperTimeoutSec`](#inferencecredentialhelpertimeoutsec) | Credential helper timeout | Connection | Admin Console |
| [`inferenceCredentialHelperSilentRefreshEnabled`](#inferencecredentialhelpersilentrefreshenabled) | Re-run helper for silent refresh | Connection | Admin Console |
| [`egressProxyUrl`](#egressproxyurl) | Proxy server URL | Connection | |
| [`egressProxyPacUrl`](#egressproxypacurl) | Proxy auto-config (PAC) URL | Connection | |
| [`workspaceVmIpv6Enabled`](#workspacevmipv6enabled) Before 19.28495.0: `coworkVmIpv6Enabled` | Enable IPv6 in the workspace VM | Connection | Admin Console |
| [`inferenceGatewayBaseUrl`](#inferencegatewaybaseurl) | Gateway base URL | Connection | Admin Console |
| [`inferenceGatewayApiKey`](#inferencegatewayapikey) | Gateway API key | Connection | |
| [`inferenceGatewayAuthScheme`](#inferencegatewayauthscheme) | Gateway auth scheme | Connection | Admin Console |
| [`inferenceGatewayOidcAuthFlow`](#inferencegatewayoidcauthflow) | Gateway sign-in flow | Connection | Admin Console |
| [`inferenceGatewayOidc`](#inferencegatewayoidc) | Gateway SSO IdP (OIDC) | Connection | Admin Console |
| [`inferenceIdpAuthFlow`](#inferenceidpauthflow) | Identity provider sign-in flow | Connection | Admin Console |
| [`inferenceIdpOidc`](#inferenceidpoidc) | Identity provider (OIDC) | Connection | Admin Console |
| [`inferenceStreamIdleTimeoutSec`](#inferencestreamidletimeoutsec) | Stream idle timeout | Connection | Admin Console |
| [`inferenceGatewayAutoModeServerChecks`](#inferencegatewayautomodeserverchecks) | Server-side Auto mode checks | Connection | Admin Console |
| [`inferenceAnthropicApiKey`](#inferenceanthropicapikey) | Claude API key | Connection | |
| [`inferenceBedrockRegion`](#inferencebedrockregion) | AWS region | Connection | Admin Console |
| [`inferenceBedrockBaseUrl`](#inferencebedrockbaseurl) | Bedrock base URL | Connection | Admin Console |
| [`inferenceBedrockServiceTier`](#inferencebedrockservicetier) | Bedrock service tier | Connection | Admin Console |
| [`inferenceBedrockBearerToken`](#inferencebedrockbearertoken) | AWS bearer token | Connection | |
| [`inferenceBedrockSsoStartUrl`](#inferencebedrockssostarturl) | AWS SSO start URL | Connection | Admin Console |
| [`inferenceBedrockSsoRegion`](#inferencebedrockssoregion) | AWS SSO region | Connection | Admin Console |
| [`inferenceBedrockSsoAccountId`](#inferencebedrockssoaccountid) | AWS SSO account ID | Connection | Admin Console |
| [`inferenceBedrockSsoRoleName`](#inferencebedrockssorolename) | AWS SSO role name | Connection | Admin Console |
| [`inferenceBedrockProfile`](#inferencebedrockprofile) | AWS profile name | Connection | Admin Console |
| [`inferenceBedrockAwsDir`](#inferencebedrockawsdir) | AWS config directory | Connection | Admin Console |
| [`inferenceBedrockAwsCliPath`](#inferencebedrockawsclipath) | AWS CLI path | Connection | Admin Console |
| [`inferenceAnthropicAwsRegion`](#inferenceanthropicawsregion) | Workspace region | Connection | Admin Console |
| [`inferenceAnthropicAwsWorkspaceId`](#inferenceanthropicawsworkspaceid) | Workspace ID | Connection | Admin Console |
| [`inferenceAnthropicAwsApiKey`](#inferenceanthropicawsapikey) | AWS API key | Connection | |
| [`inferenceVertexProjectId`](#inferencevertexprojectid) | GCP project ID | Connection | Admin Console |
| [`inferenceVertexRegion`](#inferencevertexregion) | GCP region | Connection | Admin Console |
| [`inferenceVertexBaseUrl`](#inferencevertexbaseurl) | Vertex AI base URL | Connection | Admin Console |
| [`inferenceVertexOAuthClientId`](#inferencevertexoauthclientid) | Google OAuth client ID | Connection | Admin Console |
| [`inferenceVertexOAuthClientSecret`](#inferencevertexoauthclientsecret) | Google OAuth client secret | Connection | Admin Console |
| [`inferenceVertexOAuthScopes`](#inferencevertexoauthscopes) | Google OAuth scopes | Connection | Admin Console |
| [`inferenceVertexOAuthLoginHint`](#inferencevertexoauthloginhint) | Google OAuth login hint | Connection | Admin Console |
| [`inferenceVertexWorkforceAudience`](#inferencevertexworkforceaudience) | Workforce Identity audience | Connection | Admin Console |
| [`inferenceVertexWorkforceUserProject`](#inferencevertexworkforceuserproject) | Workforce Identity billing project | Connection | Admin Console |
| [`inferenceVertexWorkforceAuthFlow`](#inferencevertexworkforceauthflow) | Workforce Identity sign-in flow | Connection | Admin Console |
| [`inferenceVertexWorkforceOidc`](#inferencevertexworkforceoidc) | Workforce Identity IdP (OIDC) | Connection | Admin Console |
| [`inferenceVertexCredentialsFile`](#inferencevertexcredentialsfile) | GCP credentials file path | Connection | Admin Console |
| [`inferenceAnthropicGoogleCloudProjectId`](#inferenceanthropicgooglecloudprojectid) | Google Cloud project ID | Connection | Admin Console |
| [`inferenceAnthropicGoogleCloudWorkspaceId`](#inferenceanthropicgooglecloudworkspaceid) | Claude workspace ID | Connection | Admin Console |
| [`inferenceFoundryResource`](#inferencefoundryresource) | Azure AI Foundry resource name | Connection | Admin Console |
| [`inferenceFoundryBaseUrl`](#inferencefoundrybaseurl) | Azure AI Foundry base URL | Connection | Admin Console |
| [`inferenceFoundryApiKey`](#inferencefoundryapikey) | Azure AI Foundry API key | Connection | |
| [`inferenceFoundryTenantId`](#inferencefoundrytenantid) | Entra ID tenant ID | Connection | Admin Console |
| [`inferenceFoundryClientId`](#inferencefoundryclientid) | Entra ID client ID | Connection | Admin Console |
| [`inferenceFoundryAuthFlow`](#inferencefoundryauthflow) | Entra ID sign-in flow | Connection | Admin Console |
| [`enforceConsoleSignInOrgList`](#enforceconsolesigninorglist) | Enforce Required organization for Claude Console sign-in | Connection | |
| [`modelDiscoveryEnabled`](#modeldiscoveryenabled) | Model discovery | Connection | Admin Console |
| [`modelPrefer1mContext`](#modelprefer1mcontext) | Use 1M wherever it’s available | Connection | Admin Console |
| [`inferenceModels`](#inferencemodels) | Model list | Connection | Admin Console |
| [`deniedModels`](#deniedmodels) | Disabled models | Connection | Admin Console |
| [`defaultModelEffort`](#defaultmodeleffort) | Default model effort | Connection | Admin Console |
| [`alwaysStartWithDefaultModel`](#alwaysstartwithdefaultmodel) | Always start with the default model | Connection | Admin Console |
| [`inferenceModelPricingEnabled`](#inferencemodelpricingenabled) | Show estimated cost | Connection | Admin Console |
| [`inferenceModelPricingMultiplier`](#inferencemodelpricingmultiplier) | Price multiplier | Connection | Admin Console |
| [`inferenceModelPricing`](#inferencemodelpricing) | Model pricing | Connection | Admin Console |
| [`modelCatalogEnabled`](#modelcatalogenabled) | Model catalog metadata | Connection | |
| [`modelCatalogUrl`](#modelcatalogurl) | Model catalog URL | Connection | |
| [`coworkTabEnabled`](#coworktabenabled) | Allow tasks | Capabilities | Admin Console |
| [`isClaudeCodeForDesktopEnabled`](#isclaudecodefordesktopenabled) | Allow Code | Capabilities | Admin Console |
| [`disableDesktopLocalSessions`](#disabledesktoplocalsessions) | Disable local Code sessions | Capabilities | Admin Console |
| [`iosSimulatorEnabled`](#iossimulatorenabled) | Allow the iOS Simulator | Capabilities | Admin Console |
| [`sshHostAllowlist`](#sshhostallowlist) | SSH host allowlist | Capabilities | Admin Console |
| [`sshConfigs`](#sshconfigs) | SSH connections | Capabilities | Admin Console |
| [`sshClientPath`](#sshclientpath) | SSH client program | Capabilities | Admin Console |
| [`sshTransport`](#sshtransport) | SSH connection engine | Capabilities | Admin Console |
| [`sshHostSandboxUnavailable`](#sshhostsandboxunavailable) | When the sandbox cannot start on an SSH host | Capabilities | Admin Console |
| [`codeModeWithSandboxEnabled`](#codemodewithsandboxenabled) | Allow Code Mode where the sandbox is required | Capabilities | |
| [`remoteFileDownloads`](#remotefiledownloads) | SSH and WSL file downloads | Capabilities | Admin Console |
| [`sshHostProgramsPreinstalled`](#sshhostprogramspreinstalled) | Use preinstalled programs on SSH hosts | Capabilities | |
| [`chatTabEnabled`](#chattabenabled) | Allow Chat | Capabilities | Admin Console |
| [`desktopHome`](#desktophome) | Desktop home | Capabilities | Admin Console |
| [`disableWslSessions`](#disablewslsessions) | Block WSL sessions | Capabilities | |
| [`claudeCodeProcessWrapperEnabled`](#claudecodeprocesswrapperenabled) | Use Claude Code’s corporate launcher | Capabilities | Admin Console |
| [`allowedEgressHosts`](#allowedegresshosts) Before 19.28495.0: `coworkEgressAllowedHosts` | Allowed egress hosts | Capabilities | Admin Console |
| [`allowedWorkspaceFolders`](#allowedworkspacefolders) | Allowed workspace folders | Capabilities | Admin Console |
| [`blockReadsOutsideWorkingDirectories`](#blockreadsoutsideworkingdirectories) | Block reads outside working directories | Capabilities | Admin Console |
| [`autoModeEnabled`](#automodeenabled) | Allow Auto mode | Capabilities | Admin Console |
| [`autoModeClassifierModel`](#automodeclassifiermodel) | Auto mode classifier model | Capabilities | Admin Console |
| [`autoModeRules`](#automoderules) | Auto mode rules | Capabilities | Admin Console |
| [`disableBypassPermissionsMode`](#disablebypasspermissionsmode) | Disable bypass permissions mode | Capabilities | Admin Console |
| [`skipApprovalsEnabled`](#skipapprovalsenabled) | Allow “Skip all approvals” mode | Capabilities | Admin Console |
| [`disableBundledSkills`](#disablebundledskills) | Disable bundled skills and workflows | Capabilities | Admin Console |
| [`skillCreationEnabled`](#skillcreationenabled) | Allow user-created skills | Capabilities | Admin Console |
| [`skillScanningEnabled`](#skillscanningenabled) | Skill and plugin security scanning | Capabilities | Admin Console |
| [`userPluginMarketplacesEnabled`](#userpluginmarketplacesenabled) | Allow user-added plugin marketplaces | Capabilities | Admin Console |
| [`userPluginUploadsEnabled`](#userpluginuploadsenabled) | Allow user-added plugins | Capabilities | Admin Console |
| [`locationMetadataEnabled`](#locationmetadataenabled) | Location metadata | Capabilities | Admin Console |
| [`scheduledTasksEnabled`](#scheduledtasksenabled) | Allow scheduled tasks | Capabilities | Admin Console |
| [`projectsEnabled`](#projectsenabled) | Allow projects | Capabilities | Admin Console |
| [`managedProjects`](#managedprojects) | Managed projects | Capabilities | Admin Console |
| [`projectCoordinatorEnabled`](#projectcoordinatorenabled) | Project coordinator | Capabilities | Admin Console |
| [`incognitoChatsEnabled`](#incognitochatsenabled) | Allow incognito chats | Capabilities | Admin Console |
| [`keepAwakeEnabled`](#keepawakeenabled) | Allow keep awake | Capabilities | Admin Console |
| [`developerModeEnabled`](#developermodeenabled) | Allow Developer Mode | Capabilities | Admin Console |
| [`quickEntryDefaultShortcut`](#quickentrydefaultshortcut) | Default Quick Entry shortcut | Capabilities | Admin Console |
| [`quickEntryScreenshotsEnabled`](#quickentryscreenshotsenabled) | Allow screenshots of the screen and other apps | Capabilities | Admin Console |
| [`quickEntryFileSharingEnabled`](#quickentryfilesharingenabled) | Allow sharing files open in other apps | Capabilities | Admin Console |
| [`workspaceVmDiskSizeGB`](#workspacevmdisksizegb) Before 19.28495.0: `coworkVmDiskSizeGB` | Workspace VM disk size | Capabilities | Admin Console |
| [`skipWebFetchPreflight`](#skipwebfetchpreflight) | Skip WebFetch domain check | Capabilities | Admin Console |
| [`builtinToolPolicy`](#builtintoolpolicy) | Built-in tool policy | Capabilities | Admin Console |
| [`disabledBuiltinTools`](#disabledbuiltintools) | Disabled built-in tools | Capabilities | Admin Console |
| [`toolSearchEnabled`](#toolsearchenabled) | Enable tool search | Capabilities | Admin Console |
| [`organizationInstructions`](#organizationinstructions) | Organization instructions | Capabilities | Admin Console |
| [`requireCoworkFullVmSandbox`](#requirecoworkfullvmsandbox) | Require full VM sandbox | Capabilities | |
| [`disableDeploymentModeChooser`](#disabledeploymentmodechooser) | Disable Claude.ai sign-in | Capabilities | |
| [`deploymentMode`](#deploymentmode) | Deployment mode | Capabilities | |
| [`disableDeepLinkRegistration`](#disabledeeplinkregistration) | Disable claude:// deep-link handling | Capabilities | Admin Console |
| [`builtinBrowserEnabled`](#builtinbrowserenabled) | Allow the built-in browser | Capabilities | Admin Console |
| [`builtinBrowserDefaultDomainPolicy`](#builtinbrowserdefaultdomainpolicy) | Default site policy in the built-in browser | Capabilities | Admin Console |
| [`builtinBrowserAllowedDomains`](#builtinbrowseralloweddomains) | Allowed sites in the built-in browser | Capabilities | Admin Console |
| [`builtinBrowserBlockedDomains`](#builtinbrowserblockeddomains) | Blocked sites in the built-in browser | Capabilities | Admin Console |
| [`builtinBrowserDataImportEnabled`](#builtinbrowserdataimportenabled) | Import cookies from other browsers | Capabilities | |
| [`builtinBrowserSignInCodesEnabled`](#builtinbrowsersignincodesenabled) | One-time sign-in codes | Capabilities | |
| [`builtinBrowserClientCertificateHosts`](#builtinbrowserclientcertificatehosts) | Sites allowed a client certificate in the built-in browser and preview panes | Capabilities | |
| [`claudeAiImport`](#claudeaiimport) | Claude.ai data import | Capabilities | Admin Console |
| [`artifactsEnabled`](#artifactsenabled) | Allow Artifacts | Capabilities | Admin Console |
| [`artifactsDesignSystemPlugins`](#artifactsdesignsystemplugins) | Design systems | Capabilities | Admin Console |
| [`artifactsDesignSystemsEnabled`](#artifactsdesignsystemsenabled) | Allow design systems | Capabilities | Admin Console |
| [`artifactsDesignEnabled`](#artifactsdesignenabled) | Allow Design | Capabilities | Admin Console |
| [`artifactsSlidesEnabled`](#artifactsslidesenabled) | Allow Slides | Capabilities | Admin Console |
| [`liveArtifactsEnabled`](#liveartifactsenabled) | Allow Live Artifacts | Capabilities | Admin Console |
| [`artifactsClaudeEnabled`](#artifactsclaudeenabled) | Allow Claude in artifacts | Capabilities | Admin Console |
| [`artifactsConnectorsEnabled`](#artifactsconnectorsenabled) | Allow artifact connectors | Capabilities | Admin Console |
| [`artifactsDeviceAccessEnabled`](#artifactsdeviceaccessenabled) | Allow artifacts to use devices | Capabilities | Admin Console |
| [`artifactsEmbeddedVideosEnabled`](#artifactsembeddedvideosenabled) | Allow embedded videos in artifacts | Capabilities | Admin Console |
| [`managedMcpServers`](#managedmcpservers) | Managed MCP servers | Connectors | Admin Console |
| [`mcpPersistentAlwaysAllowEnabled`](#mcppersistentalwaysallowenabled) | Allow persistent tool approvals | Connectors | Admin Console |
| [`mcpWriteToolsAlwaysAllowEnabled`](#mcpwritetoolsalwaysallowenabled) | Allow persistent approvals for write tools | Connectors | Admin Console |
| [`mcpScheduledTaskApprovalLifetimeDays`](#mcpscheduledtaskapprovallifetimedays) | Scheduled-task tool approval lifetime | Connectors | Admin Console |
| [`mcpAppWidgetsEnabled`](#mcpappwidgetsenabled) | Interactive content | Connectors | Admin Console |
| [`mcpFileUploadsEnabled`](#mcpfileuploadsenabled) | Allow file uploads to managed MCP servers | Connectors | Admin Console |
| [`mcpFileDownloadsEnabled`](#mcpfiledownloadsenabled) | Allow file downloads from managed MCP servers | Connectors | Admin Console |
| [`mcpFileMentionsEnabled`](#mcpfilementionsenabled) | Let members add files with @ | Connectors | Admin Console |
| [`isLocalDevMcpEnabled`](#islocaldevmcpenabled) | Allow local MCP servers | Connectors | Admin Console |
| [`allowedPluginMcpServers`](#allowedpluginmcpservers) | Allowed plugin MCP servers | Connectors | Admin Console |
| [`deniedPluginMcpServers`](#deniedpluginmcpservers) | Blocked plugin MCP servers | Connectors | Admin Console |
| [`mcpToolTimeoutSec`](#mcptooltimeoutsec) | MCP tool call timeout | Connectors | Admin Console |
| [`microsoftAuthBroker`](#microsoftauthbroker) | Microsoft 365 native sign-in broker | Connectors | Admin Console |
| [`microsoftAuthDefaultAccount`](#microsoftauthdefaultaccount) | Microsoft 365 sign-in with the Windows account | Connectors | Admin Console |
| [`strictPluginOnlyCustomization`](#strictpluginonlycustomization) | Block MCP servers from users’ and repositories’ Claude Code files | Connectors | Admin Console |
| [`isDesktopExtensionEnabled`](#isdesktopextensionenabled) | Allow desktop extensions | Connectors | Admin Console |
| [`isDesktopExtensionSignatureRequired`](#isdesktopextensionsignaturerequired) | Require signed extensions | Connectors | Admin Console |
| [`deploymentOrganizationUuid`](#deploymentorganizationuuid) | Organization UUID | Telemetry & updates | Admin Console |
| [`disableEssentialTelemetry`](#disableessentialtelemetry) | Block essential telemetry | Telemetry & updates | Admin Console |
| [`disableNonessentialTelemetry`](#disablenonessentialtelemetry) | Block nonessential telemetry | Telemetry & updates | Admin Console |
| [`disableNonessentialServices`](#disablenonessentialservices) | Block nonessential services | Telemetry & updates | Admin Console |
| [`otlpEndpoint`](#otlpendpoint) | OTLP endpoint | Telemetry & updates | Admin Console |
| [`otlpProtocol`](#otlpprotocol) | OTLP protocol | Telemetry & updates | Admin Console |
| [`otlpHeaders`](#otlpheaders) | OTLP headers | Telemetry & updates | Admin Console |
| [`otlpAuthMode`](#otlpauthmode) | Collector authentication | Telemetry & updates | Admin Console |
| [`otlpHeadersHelper`](#otlpheadershelper) | OTLP headers helper script | Telemetry & updates | Admin Console |
| [`otlpResourceAttributes`](#otlpresourceattributes) | Resource attributes | Telemetry & updates | Admin Console |
| [`usageTags`](#usagetags) | Tags | Telemetry & updates | Admin Console |
| [`otlpDesktopLogLevel`](#otlpdesktoploglevel) | Desktop telemetry export level | Telemetry & updates | Admin Console |
| [`rateChatsEnabled`](#ratechatsenabled) | Rate chats | Telemetry & updates | Admin Console |
| [`otlpContentCapture`](#otlpcontentcapture) | Content capture | Telemetry & updates | Admin Console |
| [`otlpTracesEnabled`](#otlptracesenabled) | Export traces | Telemetry & updates | Admin Console |
| [`otlpAttrMaxChars`](#otlpattrmaxchars) | Telemetry attribute length limit | Telemetry & updates | Admin Console |
| [`disableAutoUpdates`](#disableautoupdates) | Block auto-updates | Telemetry & updates | Admin Console |
| [`installedUpdateEnforcementEnabled`](#installedupdateenforcementenabled) | Restart to apply installed updates | Telemetry & updates | Admin Console |
| [`installedUpdateEnforcementHours`](#installedupdateenforcementhours) | Installed-update enforcement window | Telemetry & updates | Admin Console |
| [`autoUpdaterEnforcementHours`](#autoupdaterenforcementhours) | Auto-update enforcement window | Telemetry & updates | Admin Console |
| [`autoUpdaterIdleRestartHours`](#autoupdateridlerestarthours) | Auto-update hold while Claude is in front | Telemetry & updates | Admin Console |
| [`updateViaUpdatesHost`](#updateviaupdateshost) | Check for updates on releases.claude.com | Telemetry & updates | Admin Console |
| [`releaseChannel`](#releasechannel) | Release channel | Telemetry & updates | Admin Console |
| [`relaunchEnforcementHours`](#relaunchenforcementhours) | Configuration relaunch window | Telemetry & updates | Admin Console |
| [`configRecheckIntervalMinutes`](#configrecheckintervalminutes) | Configuration re-check interval | Telemetry & updates | Admin Console |
| [`disableLocalConfigCache`](#disablelocalconfigcache) | Keep only your organization ID and restrictions on disk | Telemetry & updates | Admin Console |
| [`chatSessionRetentionDays`](#chatsessionretentiondays) | Chat retention period | Limits | Admin Console |
| [`taskSessionRetentionDays`](#tasksessionretentiondays) Before 19.28495.0: `coworkSessionRetentionDays` | Task retention period | Limits | Admin Console |
| [`codeSessionRetentionDays`](#codesessionretentiondays) | Code retention period | Limits | Admin Console |
| [`codeSessionRetentionIncludeSshAndWsl`](#codesessionretentionincludesshandwsl) | Delete idle SSH and WSL Code sessions | Limits | Admin Console |
| [`inferenceMaxTokensPerWindow`](#inferencemaxtokensperwindow) | Max tokens per window | Limits | Admin Console |
| [`inferenceTokenWindowHours`](#inferencetokenwindowhours) | Token cap window | Limits | Admin Console |
| [`inferenceTokenWarningPercent`](#inferencetokenwarningpercent) | Token limit warning | Limits | Admin Console |
| [`endUserAttribution`](#enduserattribution) | End-user attribution | Appearance | Admin Console |
| [`deploymentDisplayName`](#deploymentdisplayname) | Deployment display name | Appearance | Admin Console |
| [`deploymentDisplaySubtitle`](#deploymentdisplaysubtitle) | Deployment display subtitle | Appearance | |
| [`deploymentLogo`](#deploymentlogo) | Deployment logo | Appearance | |
| [`disableConfigDeprecationWarnings`](#disableconfigdeprecationwarnings) | Hide configuration deprecation warnings | Appearance | Admin Console |
| [`organizationAnnouncement`](#organizationannouncement) | Organization announcement | Appearance | Admin Console |
| [`banner`](#banner) | Organization banner | Appearance | Admin Console |
| [`sessionStatusLine`](#sessionstatusline) | Status line | Appearance | Admin Console |
| [`disableFeatureDiscovery`](#disablefeaturediscovery) | Hide feature announcements | Appearance | Admin Console |
| [`allowedPluginMarketplaces`](#allowedpluginmarketplaces) | Plugin marketplaces | Plugins | Admin Console |
| [`orgPluginSettings`](#orgpluginsettings) | Organization plugin settings | Plugins | Admin Console |
| [`bootstrapEnabled`](#bootstrapenabled) | Use bootstrap config | Source | |
| [`bootstrapUrl`](#bootstrapurl) | Bootstrap config URL | Source | |
| [`bootstrapOidc`](#bootstrapoidc) | Bootstrap OIDC parameters | Source | |
| [`bootstrapHeaders`](#bootstrapheaders) | Bootstrap request headers | Source | |
| [`bootstrapHeadersHelper`](#bootstrapheadershelper) | Bootstrap headers helper script | Source | |
| [`trustBootstrapDelivery`](#trustbootstrapdelivery) | Trust bootstrap-delivered settings | Source | |

## Connection

### `inferenceProvider`

enumSince 1.2581.0

**Inference provider.** Selects the inference backend. Setting this key activates third-party mode.

One of: `gateway`, `anthropic`, `anthropicAws`, `bedrock`, `mantle`, `vertex`, `anthropicGoogleCloud`, `foundry`

> [accordion] More detail
>
> The app opens in third-party mode unless the user chose to sign in to Claude.ai at the login screen. `deploymentMode` at `3p`, or `disableDeploymentModeChooser`, removes that choice.
>
> When this key is unset, the app opens in standard mode unless another key, such as `bootstrapUrl`, asks for third-party mode.
>
> A misspelt value from a machine-wide MDM profile still asks for third-party mode, which then shows a configuration error. From the local configuration file or Windows policy under `HKCU`, it reads as unset.

***

### `inferenceCredentialKind`

enumSince 1.8555.0

**Credential kind.** Selects the credential source. When set, only that source is used (no fallback).

One of: `static`, `helper-script`, `interactive`, `vendor-profile`, `workforce`, `external-idp`

> [!WARNING]
>
> **Deprecated**
>
> * `inferenceCredentialKind: "interactive" together with inferenceGatewayOidc (gateway)`; use "external-idp" once every desktop in the fleet is on a release that reads it. The original combination will keep working ("interactive" with inferenceGatewayOidc is read as "external-idp"), and no end date has been set.

***

### `inferenceSessionLifetimeSec`

integerRange: 1 or moreSince 1.14271.0

**Sign-in session lifetime.** Seconds your identity provider keeps a sign-in valid. The app shows a re-authenticate banner before then.

***

### `userContentRendererUrl`

stringSince 1.24012.0

**Artifact preview iframe origin.** HTTPS origin of the server that artifact and file previews load from. Unset: [www.claudeusercontent.com](http://www.claudeusercontent.com).

***

### `inferenceCustomHeaders`

object: name → valueSince 1.8089.0

**Custom inference headers.** Extra headers sent with every model request. Routing and tenant headers only: do not put credentials here.

> [accordion] More detail
>
> This key is stored and distributed as plain configuration. For tokens, and for values that differ per user, have `inferenceCredentialHelper` print JSON with a `headers` field. Neither this key nor the helper script can give a chat, task, or Code session its own header value, but a tag in `usageTags` can. On a conflict, the helper script's header takes priority.

***

### `inferenceCredentialHelper`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**Helper script.** Absolute path to an executable that prints the credential, optionally with headers to add to every model request.

> [accordion] More detail
>
> The helper script must exit with code `0`. Its standard output must hold only one of these, with no banners, prompts or log lines:
>
> * the token by itself
> * `{"token": "...", "headers": {"Name": "Value"}}`, to also send headers with each request
>
> The app sets `CLAUDE_HELPER_CONTEXT` so that the script can decide whether to prompt the user. [Write a credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md) lists its values.

***

### `inferenceCredentialHelperWindows`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 2.2553.0

**Helper script (Windows).** Full path to the script that Windows devices run instead of Helper script. Unset: Helper script runs on every platform.

***

### `inferenceCredentialHelperArgs`

string\[]

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 2.110.0

**Helper script arguments.** Arguments passed to the helper script, one per entry, in order. Leave unset to run it with none.

> [accordion] More detail
>
> Do not put secrets in arguments: the diagnostic report and other processes on the device can see them.
>
> A Windows `.cmd` or `.bat` helper script receives each argument in double quotes. Read it with `%~1` to strip them.

***

### `inferenceCredentialHelperTtlSec`

integerDefault: 3600

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Range: 1 or moreSince 1.2581.0

**Helper script TTL.** Seconds the helper script’s output is cached. When it expires, the script runs again. Unset: 3600.

***

### `inferenceCredentialHelperTimeoutSec`

integerDefault: 60

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Range: 1–600Since 1.8089.0

**Credential helper timeout.** Seconds to wait for the helper script to finish. Raise this if it opens a browser for sign-in. Unset: 60.

***

### `inferenceCredentialHelperSilentRefreshEnabled`

booleanDefault: true

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.10628.0

**Re-run helper for silent refresh.** When the credential expires mid-session, run the helper script again to recover silently. Turn off if it cannot run without user input.

***

### `egressProxyUrl`

string

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.44121.1

**Proxy server URL.** Send the app’s and the agent’s traffic through this HTTP proxy instead of the operating system’s proxy settings.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/network-proxy.md)

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> This sets a route. It is not a network access control. If the proxy is unreachable, requests fail instead of connecting directly.
>
> **Not proxied:** the workspace VM on Linux, EDR sensors, credential and header helper scripts, update downloads, the OS identity broker and the system browser.
>
> SOCKS proxies and embedded credentials (`user:pass@`) are rejected.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

### `egressProxyPacUrl`

string

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.44121.1

**Proxy auto-config (PAC) URL.** URL of a PAC file that decides the proxy per request. Wins over the proxy server URL when both are set.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/network-proxy.md)

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> If the PAC file can't be fetched, the app goes direct. On macOS and Windows, Claude's VM gets a copy at each start. If that fails, it goes direct until the next. If that's unacceptable, block direct connections.
>
> For your inference endpoint, return HTTP `PROXY host:port`. `DIRECT` or only `SOCKS` means none. If `DIRECT` follows a down proxy, new Code sessions skip it fully until it's back. They can skip it per `DIRECT` host: plugin marketplaces, `api.`, `codeload.`, `uploads.`, `gist.github.com`. `github.com` and other subdomains need `DIRECT` for it and all four.
>
> What skips `egressProxyUrl`, like EDR, skips the PAC file too.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

### `workspaceVmIpv6Enabled`

booleanSince 1.52386.0

Before Claude Desktop 19.28495.0, this key's name is `coworkVmIpv6Enabled`. Later versions read both names.

**Enable IPv6 in the workspace VM.** Give the workspace VM an IPv6 address so Claude’s tools can reach IPv6-only hosts through the device. macOS and Windows only.

> [accordion] More detail
>
> IPv6 works in the VM only where the device's own IPv6 works.
>
> This is not a network access control. `allowedEgressHosts` still decides which hosts tools can reach, by name, over either protocol. It does not accept IPv6 addresses. Make sure your network filters the allowed hosts over IPv6 the way you intend.

***

### Gateway

#### `inferenceGatewayBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 1.2581.0

**Gateway base URL.** Full URL of the inference gateway endpoint.

***

#### `inferenceGatewayApiKey`

stringSince 1.2581.0

**Gateway API key.** API key for the configured inference gateway.

[Admin Console](#the-works-with-column): Not available.

***

#### `inferenceGatewayAuthScheme`

enumDefault: bearerSince 1.3036.0

**Gateway auth scheme.** How the gateway credential is sent on the wire (Authorization: Bearer vs x-api-key header).

One of: `bearer` (default), `x-api-key`

> [!WARNING]
>
> **Deprecated**
>
> * `inferenceGatewayAuthScheme: "sso"`; use inferenceCredentialKind: "interactive". The original value will keep working, and no end date has been set.

***

#### `inferenceGatewayOidcAuthFlow`

enumSince 1.25927.0

**Gateway sign-in flow.** How the IdP sign-in runs: system browser (default) or the OS Microsoft Entra broker.

One of: `browser`, `broker`

> [!WARNING]
>
> **Deprecated**
>
> * Use inferenceIdpAuthFlow together with inferenceIdpOidc once every desktop in the fleet is on a release that reads them. The original key will keep working, and no end date has been set.

> [accordion] More detail
>
> * **`browser`:** register the redirect URI `http://127.0.0.1:<port>/callback` with your identity provider (for Entra, `http://127.0.0.1/callback`).
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies.
>
> `broker` needs Microsoft Entra ID, with the `issuer` in `inferenceGatewayOidc` set to `https://login.microsoftonline.com/{tenant-id}/v2.0`. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

#### `inferenceGatewayOidc`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6889.0

**Gateway SSO IdP (OIDC).** External IdP for gateway sign-in. The user’s token from this issuer is sent to the gateway as the Bearer credential.

> [!WARNING]
>
> **Deprecated**
>
> * Use inferenceIdpOidc with inferenceCredentialKind: "external-idp" once every desktop in the fleet is on a release that reads them. The original key will keep working, and no end date has been set.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/gateway.md#single-sign-on-with-your-identity-provider)

> [accordion] More detail
>
> Used with `inferenceCredentialKind` set to `interactive`. Leave it unset for a gateway that runs its own sign-in and serves `<baseUrl>/.well-known/oauth-authorization-server`.
>
> Your gateway must check the token's audience (`aud`). Otherwise it accepts any token from your tenant.
>
> Register the redirect URI given under `inferenceGatewayOidcAuthFlow`.

> [accordion] Child attributes (12)
>
> **clientId** `string` *required*
>
> OAuth client ID of the desktop app registration at your identity provider (public client, PKCE).
>
> **issuer** `string`
>
> HTTPS issuer with OIDC discovery. Set this, or set the authorization and token URLs instead.
>
> > [accordion] More detail
> >
> > Enter your identity provider's discovery URL without `/.well-known/openid-configuration`. End it with a slash if the `issuer` value in the discovery document ends with a slash.
>
> **authorizationUrl** `string`
>
> HTTPS authorization endpoint. Used with the token URL when no issuer is set.
>
> **tokenUrl** `string`
>
> HTTPS token endpoint. Used with the authorization URL when no issuer is set.
>
> **bearerTokenType** `enum` (default: id\_token)
>
> Which token to send as the bearer. Use access token for a gateway, proxy, or server that validates as an OAuth resource server.
>
> One of: `id_token` (default), `access_token`
>
> > [accordion] More detail
> >
> > An ID token's audience (`aud`) is `clientId`. An access token's audience must be your gateway, proxy, or server.
> >
> > With Entra ID the scopes decide the audience, so add its API scope to `scopes`, such as `api://<server-app-id>/.default`.
>
> **scopes** `string`
>
> Space-separated. Access-token mode: add your gateway, proxy, or server’s API scope, and the app adds offline\_access unless turned off below.
>
> > [accordion] More detail
> >
> > When unset, the browser sign-in requests `openid profile email offline_access`.
> >
> > In ID-token mode, `offline_access` is not added to scopes that you set. Include it yourself, or users sign in again each time the token expires.
>
> **appendOfflineAccess** `boolean` (default: true)
>
> In access-token mode, add offline\_access to scopes so the identity provider returns a refresh token for silent refresh.
>
> > [accordion] More detail
> >
> > Turn off only if your authorization server rejects `offline_access` as an unknown scope. Then add the server’s own refresh-token scope to `scopes`.
>
> **resource** `string`
>
> Access-token audience of the gateway or proxy: an https URL or an AD FS relying-party identifier. Leave unset for Entra ID.
>
> > [accordion] More detail
> >
> > Use it only with `bearerTokenType` set to `access_token`, and only if your identity provider supports RFC 8707. After you change it, users must sign in again.
> >
> > For AD FS, enter one of the relying-party trust's identifiers. A value with no scheme is sent as `https://<value>`, so a plain name or GUID does not match. Add an `https://…` or `urn:…` identifier to the trust and enter that.
>
> **redirectPort** `integer`
>
> Fixed loopback port for the sign-in redirect. Leave unset to use a free port each time.
>
> > [accordion] More detail
> >
> > Leave unset for Entra ID, which accepts any loopback port. Set it for an identity provider that requires an exact port match, such as Okta. Register `http://127.0.0.1:<port>/callback` there, or `http://localhost:<port>/callback` if `redirectHost` is `localhost`.
>
> **redirectHost** `enum`
>
> Use localhost only if your IdP’s registered redirect URI specifies it.
>
> One of: `127.0.0.1`, `localhost`
>
> **additionalRedirectReferrerHosts** `string`
>
> Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
>
> > [accordion] More detail
> >
> > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.
>
> **browserFallback** `boolean`
>
> With the broker sign-in flow, continue in the system browser if the OS broker is missing or reports a fault.
>
> > [accordion] More detail
> >
> > Register the redirect URIs of both flows, and leave `resource` unset. After a fallback, the app stores any refresh token that the identity provider returns. A Conditional Access policy that checks the device can refuse the browser sign-in.

***

#### `inferenceIdpAuthFlow`

enumSince 2.7032.0

**Identity provider sign-in flow.** How the identity-provider sign-in runs: system browser (default) or the OS Microsoft Entra broker.

One of: `browser`, `broker`

> [accordion] More detail
>
> * **`browser`:** register the redirect URI `http://127.0.0.1:<port>/callback` with your identity provider (for Entra, `http://127.0.0.1/callback`).
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies.
>
> `broker` needs Microsoft Entra ID, with the `issuer` in `inferenceIdpOidc` set to `https://login.microsoftonline.com/{tenant-id}/v2.0`. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

#### `inferenceIdpOidc`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 2.7032.0

**Identity provider (OIDC).** Your organization’s OpenID Connect identity provider. The user’s token is sent as the Bearer credential to your gateway, proxy, or server.

> [accordion] More detail
>
> Used when `inferenceCredentialKind` is `external-idp`. Register the redirect URI given under `inferenceIdpAuthFlow` with your identity provider.
>
> Your gateway, proxy, or server must check the token's audience (`aud`). Otherwise it accepts any token from your tenant.
>
> On Bedrock, set `inferenceBedrockBaseUrl` to a proxy that checks the token, because Amazon Bedrock itself does not accept it. Also list your models in `inferenceModels`.

> [accordion] Child attributes (12)
>
> **clientId** `string` *required*
>
> OAuth client ID of the desktop app registration at your identity provider (public client, PKCE).
>
> **issuer** `string`
>
> HTTPS issuer with OIDC discovery. Set this, or set the authorization and token URLs instead.
>
> > [accordion] More detail
> >
> > Enter your identity provider's discovery URL without `/.well-known/openid-configuration`. End it with a slash if the `issuer` value in the discovery document ends with a slash.
>
> **authorizationUrl** `string`
>
> HTTPS authorization endpoint. Used with the token URL when no issuer is set.
>
> **tokenUrl** `string`
>
> HTTPS token endpoint. Used with the authorization URL when no issuer is set.
>
> **bearerTokenType** `enum` (default: id\_token)
>
> Which token to send as the bearer. Use access token for a gateway, proxy, or server that validates as an OAuth resource server.
>
> One of: `id_token` (default), `access_token`
>
> > [accordion] More detail
> >
> > An ID token's audience (`aud`) is `clientId`. An access token's audience must be your gateway, proxy, or server.
> >
> > With Entra ID the scopes decide the audience, so add its API scope to `scopes`, such as `api://<server-app-id>/.default`.
>
> **scopes** `string`
>
> Space-separated. Access-token mode: add your gateway, proxy, or server’s API scope, and the app adds offline\_access unless turned off below.
>
> > [accordion] More detail
> >
> > When unset, the browser sign-in requests `openid profile email offline_access`.
> >
> > In ID-token mode, `offline_access` is not added to scopes that you set. Include it yourself, or users sign in again each time the token expires.
>
> **appendOfflineAccess** `boolean` (default: true)
>
> In access-token mode, add offline\_access to scopes so the identity provider returns a refresh token for silent refresh.
>
> > [accordion] More detail
> >
> > Turn off only if your authorization server rejects `offline_access` as an unknown scope. Then add the server’s own refresh-token scope to `scopes`.
>
> **resource** `string`
>
> Access-token audience of the gateway or proxy: an https URL or an AD FS relying-party identifier. Leave unset for Entra ID.
>
> > [accordion] More detail
> >
> > Use it only with `bearerTokenType` set to `access_token`, and only if your identity provider supports RFC 8707. After you change it, users must sign in again.
> >
> > For AD FS, enter one of the relying-party trust's identifiers. A value with no scheme is sent as `https://<value>`, so a plain name or GUID does not match. Add an `https://…` or `urn:…` identifier to the trust and enter that.
>
> **redirectPort** `integer`
>
> Fixed loopback port for the sign-in redirect. Leave unset to use a free port each time.
>
> > [accordion] More detail
> >
> > Leave unset for Entra ID, which accepts any loopback port. Set it for an identity provider that requires an exact port match, such as Okta. Register `http://127.0.0.1:<port>/callback` there, or `http://localhost:<port>/callback` if `redirectHost` is `localhost`.
>
> **redirectHost** `enum`
>
> Use localhost only if your IdP’s registered redirect URI specifies it.
>
> One of: `127.0.0.1`, `localhost`
>
> **additionalRedirectReferrerHosts** `string`
>
> Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
>
> > [accordion] More detail
> >
> > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.
>
> **browserFallback** `boolean`
>
> With the broker sign-in flow, continue in the system browser if the OS broker is missing or reports a fault.
>
> > [accordion] More detail
> >
> > Register the redirect URIs of both flows, and leave `resource` unset. After a fallback, the app stores any refresh token that the identity provider returns. A Conditional Access policy that checks the device can refuse the browser sign-in.

***

#### `inferenceStreamIdleTimeoutSec`

integerRange: 300–1,800Since 1.44121.1

**Stream idle timeout.** Extra seconds to wait for model output on a streaming response that is sending only keep-alive pings. Gateway provider only. Default 300.

> [accordion] More detail
>
> While pings arrive (SSE `ping` events or `:` comment lines), sessions wait at least about five minutes, then this many seconds more. With no pings, each attempt fails a minute or so after this many seconds of silence. An attempt with no response headers fails after 15 minutes at most. On the Code tab, 16 minutes of silence ends the session, so a value above 900 has no further effect on that tab.
>
> While this key is set, it takes priority over `CLAUDE_STREAM_IDLE_TIMEOUT_MS` in Claude Code's managed settings for sessions the app starts.

***

#### `inferenceGatewayAutoModeServerChecks`

booleanSince 4.16336.0

**Server-side Auto mode checks.** Sends session details so your provider checks risky actions. Deprecated for Auto mode: off will cover only shell commands outside it.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/gateway.md#auto-mode-checks)

> [accordion] More detail
>
> While off, Manual shell commands in the Claude tab get no check. A built-in check reviews other risky actions until Anthropic ends it. Apps then ignore off for those. This setting is deprecated in favor of **Allow Auto mode**: turn that off to keep session details from your provider in Code.
>
> While on, Auto and Claude tab Manual requests carry an `anthropic-beta` value and `safeguards`, session details such as rules, folder paths and a user name. Once that check ends, wherever Auto mode is allowed, other modes can send them too, for browser actions.
>
> Your gateway must forward both, and return `safeguard_results` and tool-use IDs, unchanged. Without the built-in check, a dropped result can block safe actions. If messages fail, turn both settings off and have users restart.

***

### Anthropic

#### `inferenceAnthropicApiKey`

stringSince 1.8089.0

**Claude API key.** Key for the Claude API. To sign in with your browser or use a helper script instead, change Credential kind.

[Admin Console](#the-works-with-column): Not available.

***

### Bedrock

#### `inferenceBedrockRegion`

stringSince 1.2581.0

**AWS region.** AWS region for the Bedrock runtime endpoint.

***

#### `inferenceBedrockBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 1.2581.0

**Bedrock base URL.** For VPC endpoints or gateway proxies. Enter https\:// and the host, plus any path it needs. Amazon’s Bedrock Mantle hosts need /anthropic.

***

#### `inferenceBedrockServiceTier`

enumSince 1.5186.0

**Bedrock service tier.** Sent as the X-Amzn-Bedrock-Service-Tier header. Leave unset for on-demand.

One of: `flex`, `priority`

***

#### `inferenceBedrockBearerToken`

stringSince 1.2581.0

**AWS bearer token.** Static bearer token for inference. For providers that support profile or helper-script credentials, prefer those.

[Admin Console](#the-works-with-column): Not available.

***

#### `inferenceBedrockSsoStartUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO start URL.** Enables in-app AWS sign-in (no AWS CLI needed). Set with the three SSO fields below.

***

#### `inferenceBedrockSsoRegion`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO region.** IAM Identity Center home region.

***

#### `inferenceBedrockSsoAccountId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO account ID.** 12-digit AWS account ID assigned to users in IAM Identity Center.

***

#### `inferenceBedrockSsoRoleName`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO role name.** IAM Identity Center permission set that lets users run Claude in the account above.

> [accordion] More detail
>
> The permission set needs:
>
> * **Bedrock:** `bedrock:InvokeModel*`
> * **Claude Platform on AWS:** `aws-external-anthropic:CreateInference`, `sts:GetWebIdentityToken` and `sts:TagGetWebIdentityToken`
>
> Code sessions over SSH to a Linux or macOS host sign in with an AWS profile of the host's that uses this account and role. Each user sets one up there with `aws configure sso --use-device-code`, which needs no browser on the host.

***

#### `inferenceBedrockProfile`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**AWS profile name.** AWS named profile to use for inference credentials.

> [accordion] More detail
>
> Code sessions over SSH to a Linux or macOS host sign in with that host's profile of this name.
>
> * **Set up:** each user needs the profile on each host.
> * **Permissions:** give it inference access only. Claude's `aws` commands there use it too.
> * **Launcher:** with `claudeCodeProcessWrapperEnabled` on, a host's launcher leads.
> * **Unset, or files outside the home:** see `inferenceBedrockAwsDir`.

***

#### `inferenceBedrockAwsDir`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**AWS config directory.** Folder with AWS config/credentials. Defaults to \~/.aws when no bearer token is set.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#amazon-bedrock-with-a-named-profile)

> [accordion] More detail
>
> Code sessions over SSH read the AWS files from the same folder under the user's home folder on the host. If it is not inside the home folder on this computer, they need a launcher. With `inferenceBedrockProfile` unset, the `default` profile is used, but never from `~/.aws`: there a launcher is needed too. Use regular files, not links, in a folder of their own. Keep a `credential_process` program where the user cannot write.

***

#### `inferenceBedrockAwsCliPath`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.13576.0

**AWS CLI path.** Absolute path to the aws executable. Leave unset to find it on PATH.

***

### Claude Platform on AWS

#### `inferenceAnthropicAwsRegion`

stringSince 19.9903.0

**Workspace region.** AWS region that the workspace belongs to.

***

#### `inferenceAnthropicAwsWorkspaceId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 19.9903.0

**Workspace ID.** Workspace that usage is billed to. Find its ID in the AWS Console, under Claude Platform on AWS > Workspaces.

***

#### `inferenceAnthropicAwsApiKey`

stringSince 19.9903.0

**AWS API key.** Key generated in the AWS Console, under Claude Platform on AWS. Claude Console keys do not work here.

[Admin Console](#the-works-with-column): Not available.

***

### Vertex

#### `inferenceVertexProjectId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**GCP project ID.** Google Cloud project ID for Vertex AI inference.

***

#### `inferenceVertexRegion`

stringSince 1.2581.0

**GCP region.** GCP region where your Vertex AI Claude models are deployed.

***

#### `inferenceVertexBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 1.2581.0

**Vertex AI base URL.** Private Service Connect endpoint, if you use one.

***

#### `inferenceVertexOAuthClientId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**Google OAuth client ID.** Desktop-app OAuth client ID. Enables Sign in with Google instead of a credentials file.

> [accordion] More detail
>
> With Claude Models on Google Cloud and its default scopes, Code sessions over SSH use this sign-in. On Vertex AI, or with wider scopes, its token stays on this computer. Each user then runs `gcloud auth application-default login --no-launch-browser` on each Linux or macOS host.

***

#### `inferenceVertexOAuthClientSecret`

stringSince 1.2581.0

**Google OAuth client secret.** Secret for the Desktop-app OAuth client above. Google does not treat such secrets as confidential, so the Admin Console can set it.

***

#### `inferenceVertexOAuthScopes`

stringSince 1.2581.0

**Google OAuth scopes.** Override the Google OAuth scopes (space-separated). The default uses claude.api, or cloud-platform on Vertex AI.

***

#### `inferenceVertexOAuthLoginHint`

stringSince 1.12603.0

**Google OAuth login hint.** Pre-fill Google's account chooser and forward to your federated IdP. \{username} expands to the OS login name.

***

#### `inferenceVertexWorkforceAudience`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.10628.0

**Workforce Identity audience.** Workforce-pool provider audience. When set, sign-in uses your own IdP plus a GCP STS exchange instead of a Google identity.

***

#### `inferenceVertexWorkforceUserProject`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.10628.0

**Workforce Identity billing project.** GCP project for STS billing and quota. Defaults to the Vertex project ID above.

***

#### `inferenceVertexWorkforceAuthFlow`

enumSince 1.25927.0

**Workforce Identity sign-in flow.** How the IdP sign-in runs: system browser (default) or the OS Microsoft Entra broker.

One of: `browser`, `broker`

> [accordion] More detail
>
> * **`browser`:** register the redirect URI `http://127.0.0.1:<port>/callback` with your identity provider (for Entra, `http://127.0.0.1/callback`).
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies.
>
> `broker` needs Microsoft Entra ID, with the `issuer` in `inferenceVertexWorkforceOidc` set to `https://login.microsoftonline.com/{tenant-id}/v2.0`. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

#### `inferenceVertexWorkforceOidc`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.10628.0

**Workforce Identity IdP (OIDC).** Your organization’s OpenID Connect identity provider. Users sign in there, and the app exchanges their ID token at GCP STS.

> [accordion] Child attributes (9)
>
> **clientId** `string` *required*
>
> OAuth client ID of the desktop app registration at your identity provider (public client, PKCE).
>
> **issuer** `string`
>
> HTTPS issuer with OIDC discovery. Set this, or set the authorization and token URLs instead.
>
> > [accordion] More detail
> >
> > Enter your identity provider's discovery URL without `/.well-known/openid-configuration`. End it with a slash if the `issuer` value in the discovery document ends with a slash.
>
> **authorizationUrl** `string`
>
> HTTPS authorization endpoint. Used with the token URL when no issuer is set.
>
> **tokenUrl** `string`
>
> HTTPS token endpoint. Used with the authorization URL when no issuer is set.
>
> **scopes** `string`
>
> Space-separated scopes. Defaults to openid profile email offline\_access.
>
> **redirectPort** `integer`
>
> Fixed loopback port for the sign-in redirect. Leave unset to use a free port each time.
>
> > [accordion] More detail
> >
> > Leave unset for Entra ID, which accepts any loopback port. Set it for an identity provider that requires an exact port match, such as Okta. Register `http://127.0.0.1:<port>/callback` there, or `http://localhost:<port>/callback` if `redirectHost` is `localhost`.
>
> **redirectHost** `enum`
>
> Use localhost only if your IdP’s registered redirect URI specifies it.
>
> One of: `127.0.0.1`, `localhost`
>
> **omitOfflineAccess** `boolean`
>
> Turn on only if your identity provider rejects offline\_access on this client. Users then sign in again each time the token expires.
>
> **additionalRedirectReferrerHosts** `string`
>
> Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
>
> > [accordion] More detail
> >
> > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.

***

#### `inferenceVertexCredentialsFile`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**GCP credentials file path.** Full path to a service-account JSON file. Unset: Application Default Credentials.

> [accordion] More detail
>
> Code sessions over SSH to a Linux or macOS host use the file at the same place under the user's home folder there. If it is not inside the home folder on this computer, they need a launcher. Unset, they use the file that `gcloud auth application-default login` leaves there.

***

### Claude Models on Google Cloud (Anthropic managed)

#### `inferenceAnthropicGoogleCloudProjectId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 19.9903.0

**Google Cloud project ID.** Google Cloud project that is subscribed to the service.

***

#### `inferenceAnthropicGoogleCloudWorkspaceId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 19.9903.0

**Claude workspace ID.** Workspace that usage is billed to. Find its ID in the Claude Console, under Settings > Workspaces.

***

### Foundry

#### `inferenceFoundryResource`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**Azure AI Foundry resource name.** Azure AI Foundry resource name used to construct the endpoint URL.

***

#### `inferenceFoundryBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 2.110.0

**Azure AI Foundry base URL.** Full base URL for a gateway or proxy in front of Foundry, path included (replaces [https://RESOURCE.services.ai.azure.com/anthropic](https://RESOURCE.services.ai.azure.com/anthropic)).

> [accordion] More detail
>
> Point it only at a gateway or proxy that you run. Requests carry the credential that the app would send to Foundry: the user's Entra ID token, the API key or the helper script's output.
>
> Use the value that you would give Claude Code as `ANTHROPIC_FOUNDRY_BASE_URL`. `inferenceFoundryResource` is still required and should name the resource behind the gateway.

***

#### `inferenceFoundryApiKey`

stringSince 1.2581.0

**Azure AI Foundry API key.** API key for Azure AI Foundry inference.

[Admin Console](#the-works-with-column): Not available.

***

#### `inferenceFoundryTenantId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.9255.0

**Entra ID tenant ID.** Directory (tenant) ID of the Entra ID app registration that has the Cognitive Services scope.

***

#### `inferenceFoundryClientId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.9255.0

**Entra ID client ID.** Application (client) ID of the Entra ID app registration. Device-code sign-in requires the app to allow public client flows.

***

#### `inferenceFoundryAuthFlow`

enumSince 1.19367.0

**Entra ID sign-in flow.** How Entra sign-in runs: device code (default), system browser, or the OS identity broker.

One of: `device-code`, `browser`, `broker`

> [accordion] More detail
>
> * **`device-code`:** shows a code to enter at microsoft.com/devicelogin. The app registration must have **Allow public client flows** enabled.
> * **`browser`:** register `http://127.0.0.1/callback` under **Mobile and desktop applications**. It works with **Allow public client flows** disabled. Conditional Access policies that block device-code sign-in do not affect it.
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

### Authentication

#### `enforceConsoleSignInOrgList`

boolean

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 5.11492.0

**Enforce Required organization for Claude Console sign-in.** Only organizations in Required organization can sign in with Claude Console. Off or unset: others still work, with a warning.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> MDM profile only. Applies where the profile sets `forceLoginOrgUUID` and uses Claude Console sign-in with the Anthropic (Claude API) provider.
>
> Off or unset, an unlisted organization’s sign-in works, with a configuration warning in main.log. When on, chats, tasks, and Code do not start on it, and the app renews the saved sign-in with Anthropic at each launch. If that fails, no session starts.
>
> Before you turn it on, add your Claude Console organization’s ID to the list. Your Claude organization’s ID does not cover it. People with a key saved by an earlier version must then sign in again. An unreadable value counts as on, and a `[]` or unreadable list then allows no organization. Update all devices first. An earlier version ignores this key, and on Linux can reject the whole file.

***

### Models

#### `modelDiscoveryEnabled`

booleanSince 1.8089.0

**Model discovery.** Auto-populate the model picker from the provider at launch.

> [accordion] More detail
>
> Turn this off if your network cannot reach your inference provider's model-list endpoint.
>
> * **Off:** `inferenceModels` is required and must use full model IDs. Tier aliases such as `sonnet` need discovery.
> * **Unset:** on. With a gateway or the Claude API, also on AWS or Google Cloud, the app skips discovery when `inferenceModels` is set without tier aliases.

***

#### `modelPrefer1mContext`

booleanSince 1.28929.0

**Use 1M wherever it’s available.** Every model that offers 1M context shows only its 1M option in the model picker.

> [accordion] More detail
>
> A listed model offers 1M when its `inferenceModels` entry sets `supports1m`. Without a list, a model offers 1M when your gateway's model list marks it.

***

#### `inferenceModels`

object\[]Since 1.2581.0

**Model list.** Models to show in the picker. They replace any that the app discovers. First entry is the default.

> [accordion] More detail
>
> Each entry is a model ID or an object:
>
> ```json theme={null} theme={null} theme={null}
> [
>   {"name": "claude-sonnet-5",
>    "supports1m": true},
>   "claude-opus-4-8"
> ]
> ```
>
> Use your provider's exact model ID:
>
> * **Vertex:** the publisher ID (`claude-sonnet-5`).
> * **Bedrock:** the inference-profile ID (`us.anthropic.claude-sonnet-5`).
> * **Foundry:** the deployment name.
> * **Gateway:** the ID its `/v1/models` endpoint returns.
>
> Until its built-in check ends, Auto mode on a gateway needs `claude-sonnet-5` here, or an Opus or older Sonnet entry tagged by tier.

> [accordion] Child attributes (9)
>
> **name** `string` *required*
>
> The provider’s exact ID, such as us.anthropic.claude-sonnet-5 on Bedrock, claude-sonnet-5 on Vertex AI, or your deployment name on Foundry.
>
> **labelOverride** `string`
>
> Shown in the model picker. Leave blank to auto-format from the ID.
>
> **supports1m** `boolean`
>
> Adds a 1M-context variant of this model to the picker. Set only if the deployment accepts 1M-token context for it.
>
> **prefer1m** `boolean`
>
> Shows one option for this model and requests 1M from your provider. Does nothing unless the entry offers 1M.
>
> **supportsFastMode** `boolean`
>
> Significantly faster output at the same model quality in Code, at a higher rate. Set only if your provider offers it for this model.
>
> > [accordion] More detail
> >
> > Users get fast mode only with the Claude API, Vertex AI, or a gateway. A model ID that ends in a date, or that cannot be matched to a Claude model that has fast mode, does not get it.
> >
> > If several entries name the same Claude model, set it on all of them. Otherwise none of them gets fast mode. On Vertex AI, it works for Claude Fable 5.2, with `inferenceVertexRegion` set to `global`, `us`, or `eu`.
>
> **anthropicFamilyTier** `enum`
>
> The Claude tier this model stands in for. A tier alias such as ‘opus’ then uses this model.
>
> One of: `sonnet`, `opus`, `haiku`, `fable`, `mythos`
>
> **isFamilyDefault** `boolean`
>
> When several models share a tier alias, marks this one as the model the alias resolves to. Otherwise it resolves to the first one listed.
>
> **behavesAs** `string`
>
> The Claude model behind an ID that the app cannot identify, such as a gateway alias. The ID gets that model’s effort levels and limits.
>
> > [accordion] More detail
> >
> > Enter a Claude model ID such as `claude-sonnet-5`. Region prefixes, dates and upper case are fine. A family name without `claude-`, such as `sonnet-5`, is ignored. The model picker also ignores a model that Claude Desktop does not know.
> >
> > If `name` contains a Claude model name with its version, as in `acme-claude-sonnet-4`, Claude Code uses that model and ignores this value. Enter that same model here. If that ID serves a different model, rename it so that it contains no version.
>
> **maxEffort** `enum`
>
> Highest effort level offered for this model. Claude Desktop hides higher levels and never requests them. An unrecognized value means low.
>
> One of: `low`, `medium`, `high`, `xhigh`, `max`

***

#### `deniedModels`

string\[]Since 20.10192.0

**Disabled models.** Models that are off in Claude Desktop, even if your model list has them. All others stay available, including new ones.

> [accordion] More detail
>
> * `opus`, `sonnet`, `haiku`, or `fable`: that whole family.
> * `claude-opus-5-5`: that version, with any date or provider prefix.
> * `claude-opus-5`: every 5.x version.
> * Any other text: the model or deployment with exactly that name.
>
> A deployment with a name of its own also goes by its `behavesAs`.
>
> Not covered: the Microsoft 365 add-in, Claude Code in a terminal, and sub-agents where an SSH host starts Claude Code through its own launcher.

***

#### `defaultModelEffort`

enumSince 2.110.0

**Default model effort.** Effort level the default model (the first listed model) starts at, instead of Anthropic’s recommended level.

One of: `low`, `medium`, `high`, `xhigh`, `max`

> [accordion] More detail
>
> * A user's own effort choice for that model still applies, unless `alwaysStartWithDefaultModel` is on.
> * A level that the model does not offer becomes the nearest lower level, or its lowest if none is lower.
> * In Code, the `CLAUDE_CODE_EFFORT_LEVEL` environment variable or `effortLevel` in Claude Code's settings takes priority.
>
> Without `inferenceModels`, the default model is the first one in the picker.

***

#### `alwaysStartWithDefaultModel`

booleanSince 2.110.0

**Always start with the default model.** Each new conversation or task starts on the default model and effort, not the user’s last choice. Users can then change both.

> [accordion] More detail
>
> When off, users keep their last choice until another model becomes the first entry of `inferenceModels`. When users next open Claude, that model replaces their picks, and they can pick again. If it is of the earlier one's family, such as a newer Claude Sonnet, picks of other families stay. In Code, a folder keeps the model that was last picked there. A pick can also stay if the two names differ in more than the model, such as in `eu.`.

***

#### `inferenceModelPricingEnabled`

booleanSince 1.37937.0

**Show estimated cost.** Show an estimated cost on the Usage page, at Anthropic list price unless you set a multiplier or per-model rates.

> [accordion] More detail
>
> The estimate is in USD. `inferenceModelPricingMultiplier` and `inferenceModelPricing` adjust it, and are ignored while this is off.
>
> Model IDs that cannot be matched to a Claude model, such as an opaque gateway alias, are left out until `inferenceModelPricing` gives them a rate.
>
> A `modelPricing` in Claude Code's managed settings takes priority over all three keys.

***

#### `inferenceModelPricingMultiplier`

numberRange: 0–1Since 1.37937.0

**Price multiplier.** Scales every estimated cost (0.85 = 85% of the price); between 0 and 1.

***

#### `inferenceModelPricing`

object\[]Since 1.37937.0

**Model pricing.** Per-model rates replacing Anthropic list price in the Usage page’s estimate.

> [accordion] Child attributes (5)
>
> **name** `string` *required*
>
> A model ID from the list above, or another ID or alias your provider serves. A built-in Claude ID also covers its dated and provider forms.
>
> **inputPerMtok** `number` *required*
>
> USD per million input tokens.
>
> **outputPerMtok** `number` *required*
>
> USD per million output tokens.
>
> **cacheReadPerMtok** `number` *required*
>
> USD per million prompt-cache read tokens.
>
> **cacheWritePerMtok** `number` *required*
>
> USD per million prompt-cache write tokens (5-minute and 1-hour writes alike).

***

#### `modelCatalogEnabled`

booleanSince 2.110.0

**Model catalog metadata.** Fetch Anthropic’s model catalog for model picker names, descriptions and effort options. When off, the app uses only its bundled copy.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> On unless set to `false`. The app fetches Anthropic's signed catalog from `downloads.claude.ai`, or from `modelCatalogUrl` if that is set. The catalog never changes which models people can use. On the Claude API, also on AWS or Google Cloud, without `inferenceModels`, it names the default model (the bundled copy does when off).
>
> When off, the app makes no catalog request. A newer model may then show no effort options until the app is updated.

***

#### `modelCatalogUrl`

stringSince 2.110.0

**Model catalog URL.** Get the model catalog from a mirror inside your network instead of downloads.claude.ai.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> Mirror two Anthropic files unchanged: `https://downloads.claude.ai/model-catalog/v1/catalog.json` and its signature file. The app looks for the signature at this URL with `.raw-sig.json` added to the path.
>
> * The app refuses an edited or re-signed copy and keeps its last good one.
> * Use `https://`. The app does not follow redirects.
> * An invalid value turns the catalog fetch off. The app does not fall back to `downloads.claude.ai`.

***

## Capabilities

### Task surface

#### `coworkTabEnabled`

booleanDefault: trueSince 1.9659.0

**Allow tasks.** Let Claude work on longer tasks like research, analysis, and documents.

> [!WARNING]
>
> **Deprecated**
>
> * `coworkTabEnabled` (accepted until December 17, 2026); use desktopHome. If it is still present after that, releases that follow 4.4212 and its hot fixes will ignore it, and earlier releases go on reading it. On the releases that ignore it, people who had only Code will get the Claude tab too, unless desktopHome is set to off, and a device profile that holds nothing but settings past their deprecation date will have no effect, as if it were not installed.

***

### Code surface

#### `isClaudeCodeForDesktopEnabled`

booleanDefault: trueSince 1.2581.0

**Allow Code.** Enable Code. Claude writes and runs code.

***

#### `disableDesktopLocalSessions`

booleanSince 2.42304.0

**Disable local Code sessions.** Turn off Code sessions that run on the device, WSL included, so Code offers only remote environments such as SSH.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)

> [accordion] More detail
>
> Set `sshHostAllowlist` too. While it allows no host, Code has nowhere to start a session. SSH to `localhost` counts as local. Other names for this device are blocked only by leaving them out of `sshHostAllowlist`.
>
> Chats and tasks still run on the device. A running session ends at its next message or later, and cannot be resumed. Claude Code started from a terminal ignores this key. Code routines set to run on the device are held while the key is set.
>
> `false` does not undo a `true` in Claude Code's managed setting of the same name. Where a bootstrap server or the Admin Console delivers configuration, set this key in it. That configuration replaces the MDM profile's value, even if it omits this key.

***

#### `iosSimulatorEnabled`

booleanSince 19.9903.0

**Allow the iOS Simulator.** Show the iOS Simulator in Code, on macOS 15 or later with Xcode. Claude’s simulator tools build and run apps outside Code’s sandbox.

> [accordion] More detail
>
> `allowedEgressHosts`, `allowedWorkspaceFolders` and `blockReadsOutsideWorkingDirectories` do not limit these tools. Builds run the project's scripts. The simulator uses the Mac's network and can open home folder files.
>
> Builds and launches ask. In Auto mode, the default unless `autoModeEnabled` is `false`, a safety check decides. Bypass never asks, nor do taps and typing once allowed. Screenshots and app debugging data go to your model provider.

***

#### `sshHostAllowlist`

string\[]Since 1.40609.0

**SSH host allowlist.** Turns on SSH sessions for these hosts. Unset: off, unless the device’s Claude Code managed settings list hosts. \* allows any host.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)

> [accordion] More detail
>
> The app may forward the session's inference credential to the SSH host (no AWS sign-in or Google credentials file). `otlpEndpoint` adds your collector endpoint and headers.
>
> * **Entries:** a hostname or a wildcard (`*.corp.example.com` also matches `corp.example.com`).
> * **Aliases:** list the `HostName` from `~/.ssh/config`, not the alias. Add jump hosts too.
> * **Removing a host:** ends its sessions and terminals within minutes.
>
> This does not limit network access. A host's own Claude Code managed settings replace the app's rules, unless they set `parentSettingsBehavior` to `"merge"`.

***

#### `sshConfigs`

object\[]

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 2.42304.0

**SSH connections.** SSH connections offered to everyone in Code’s environment menu. In Code, users can select them but not edit or remove them.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)

> [accordion] More detail
>
> Every connection is still checked against `sshHostAllowlist`. While that list allows no host, Code offers none of these.
>
> For a connection from this list, the app does not first ask the user to confirm the host. SSH's own host-key checks still apply, so a first connection to a host missing from the user's `known_hosts` may ask the user or fail. Users can still add connections of their own.
>
> While `disableDesktopLocalSessions` is on, new sessions default to the first SSH connection in the user's list, which can be one of these.

> [accordion] Child attributes (6)
>
> **id** `string` *required*
>
> Identifier of your choice, unique in the list. A user’s entry with the same ID in Claude Code’s user settings replaces yours.
>
> **name** `string` *required*
>
> Shown in Code’s environment menu.
>
> **sshHost** `string` *required*
>
> host, user\@host, or a host alias from the user’s \~/.ssh/config.
>
> **sshPort** `integer`
>
> A number from 1 to 65535.
>
> **sshIdentityFile** `string`
>
> Path of a private key file on the user’s device.
>
> **startDirectory** `string`
>
> Folder on the host where sessions start. Begins with / or \~/.

***

#### `sshClientPath`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.46388.1

**SSH client program.** Absolute path to the OpenSSH ssh program the app runs for SSH sessions. Unset: the first ssh on the user’s PATH.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)

> [accordion] More detail
>
> The app never runs another `ssh` in its place. If the program is missing, SSH sessions fail. So deliver this key only to devices that have it. Where a bootstrap server or the Admin Console delivers configuration, set this key there too: the MDM profile's value alone has no effect.
>
> It must be OpenSSH 7.6 or newer, and on Windows an `.exe`. Windows normally needs Microsoft OpenSSH 9.4 or newer. Without it, the built-in library connects if `sshTransport` is unset or `auto`. Under `system-openssh`, a Windows path may start with `%LOCALAPPDATA%\`. Device management must set such a path as a plain string. Admin Console organizations cannot use one.
>
> Choose a path that users cannot write to. Anyone who can replace the program can see SSH passwords and get around this key and `sshHostAllowlist`.

***

#### `sshTransport`

enumSince 1.52386.0

**SSH connection engine.** How Code connects over SSH: with the OpenSSH ssh program on the device, or with the app’s built-in SSH library. Unset: the app’s default.

One of: `auto`, `system-openssh`, `builtin`

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)

> [accordion] More detail
>
> With `system-openssh`, your OpenSSH client's own Kerberos, certificate and `ssh_config` support applies. See `sshClientPath` for which program runs.
>
> * The program must be OpenSSH 7.6 or newer, and on Windows normally Win32-OpenSSH 9.4 or newer.
> * If `sshClientPath` is unset and Windows has no usable client, the app uses its built-in library instead.
>
> Unset or `auto` normally means OpenSSH. On Windows devices, a host already reached with the built-in library stays on it. For one engine on every host, set `system-openssh` or `builtin`.
>
> A bootstrap server or the Admin Console that leaves this key out still overrides device management's value. So set it everywhere you manage settings.

***

#### `sshHostSandboxUnavailable`

enumSince 6.28899.2

**When the sandbox cannot start on an SSH host.** Choose whether sessions run without the sandbox or don’t run. By default, they run with a warning.

One of: `warn`, `refuse`

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#refuse-sessions-on-a-host-without-a-working-sandbox)

> [accordion] More detail
>
> `refuse` stops new SSH sessions where the sandbox cannot start, and all on Windows hosts.
>
> In an administrator’s configuration, it applies unless `allowedEgressHosts` holds `*` and `allowedWorkspaceFolders` is unset. Unreadable values count as `refuse`.
>
> It has no effect where a host’s launcher locates Claude Code. Where a host’s managed settings replace yours, it applies only if settings there turn a sandbox on. For both, see the guide: host settings can require one, but also apply outside SSH sessions.
>
> It does not protect against the host’s account, repository settings, hooks, MCP servers, `!` commands, or approved terminal commands.
>
> If a server or the Admin Console delivers configuration, set it there, not in MDM.

***

#### `codeModeWithSandboxEnabled`

booleanSince 19.39161.0

**Allow Code Mode where the sandbox is required.** Let people turn on Code Mode (experimental) in Code sessions that use the sandbox. Claude’s scripts then run outside the sandbox.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> If a web page or file misleads Claude, a script could act with the user's full access and reach hosts outside `allowedEgressHosts`.
>
> Claude Code's managed settings, on the device or an SSH host, can require a sandbox too. In each file or profile that does, set `allowCodeMode` to `true` under `sandbox`.
>
> Code Mode stays off if you set `allowedWorkspaceFolders`, limit built-in tools, or connect through a gateway, a proxy, or the Claude API.

***

#### `remoteFileDownloads`

enumSince 5.1231.0

**SSH and WSL file downloads.** Files users can download from an SSH host or WSL in Code. Unset: documents, images, small text; with no admin policy, all but blocked types.

One of: `all`, `limited`, `none`

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md)

> [accordion] More detail
>
> `all` can take files off a host in bulk where devices block `ssh`, with no app log. With no admin policy, unset means `all`, so set `limited` in a script-installed file.
>
> `none` is not a security boundary: users can still open files.
>
> In an MDM profile:
>
> * Update all devices first: older versions can lose settings.
> * If MDM sets your connection keys, set it beside them. On Windows and macOS, machine policy hides per-user policy.
> * Alone or beside app-behavior keys, it wins over the console. Otherwise a server or console that omits it wins.
> * Alone, this key marks the device as managed. WSL sessions need a machine-wide `disableWslSessions` of `false`. Shell commands can lose network until the user lists hosts in Setup. `allowedEgressHosts` here would replace the user's configuration.

***

#### `sshHostProgramsPreinstalled`

boolean

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 6.6395.0

**Use preinstalled programs on SSH hosts.** On SSH hosts, run Claude’s helper, and Claude Code unless a launcher locates it, only from a folder that you fill. Device management only.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#preinstall-the-remote-server-and-claude-code-on-ssh-hosts)

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> The app takes its helper, and Claude Code unless a host's launcher locates it, only from root-owned `/usr/libexec/claude-desktop-ssh`, and uploads neither. It refuses macOS, Windows and unprepared hosts. It does not stop code run as the user.
>
> Hold updates until hosts have each release's programs, or devices cannot connect. In Windows machine policy, it hides all user policy. Turning it on or off interrupts work. If no device policy can be read, the app may still upload.

***

### Chat surface

#### `chatTabEnabled`

booleanSince 1.13576.0

**Allow Chat.** Enable Chat. Quick questions and drafting.

> [!WARNING]
>
> **Deprecated**
>
> * `chatTabEnabled` (accepted until December 17, 2026); use desktopHome. If it is still present after that, releases that follow 4.4212 and its hot fixes will ignore it, and earlier releases go on reading it. On the releases that ignore it, people who had only Code will get the Claude tab too, unless desktopHome is set to off, and a device profile that holds nothing but settings past their deprecation date will have no effect, as if it were not installed.

***

#### `desktopHome`

enumSince 1.52386.0

**Desktop home.** Unified Claude: chats and tasks in one view. It replaces Allow Chat, Advanced file analysis, and Allow tasks.

One of: `standard`, `off`

> [accordion] More detail
>
> `standard` turns on Unified Claude. `off` turns it off, which leaves only Code, or nothing where Code is off. `isClaudeCodeForDesktopEnabled` still decides Code. Under `standard`, if you use `chatSessionRetentionDays`, set the task retention period as well: it covers new conversations that are tasks.
>
> **Unset:** the app reads `standard`.
>
> A non-empty value that the app does not recognize, such as `Standard`, is read as `off`.

***

### Workspace

#### `disableWslSessions`

boolean

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.19367.0

**Block WSL sessions.** Block Code sessions inside WSL, where Windows endpoint policy does not reach. MDM profile only. Unset: blocked on managed devices.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> MDM profile only. Only a machine-wide `false` (`HKLM`) allows WSL sessions on a device with any managed configuration.
>
> Under `allowedWorkspaceFolders`, a WSL session needs bubblewrap and socat in the distro, and its shell commands can read the Windows drives under `/mnt`. Claude Code's server-managed settings, among others, can remove its sandbox and `blockReadsOutsideWorkingDirectories`: see the Path help of `allowedWorkspaceFolders`.

***

#### `claudeCodeProcessWrapperEnabled`

booleanSince 2.7032.0

**Use Claude Code’s corporate launcher.** Start Claude Code through the launcher named in Claude Code’s managed settings (processWrapper).

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings)

> [accordion] More detail
>
> The launcher comes from the device's managed settings, not server-managed settings. SSH to Linux or macOS uses the host's managed-settings files.
>
> * **Credentials:** have the launcher supply a credential, such as `ANTHROPIC_AUTH_TOKEN`, and have it keep `ANTHROPIC_BASE_URL` or set your gateway's. Otherwise replies can fail.
> * **Not used:** for sessions on a Windows device or in WSL, tasks, connection tests, or title generation.
>
> To keep users from changing this key, set it in your MDM profile and on any bootstrap server named there. A profile with more than app-behavior keys also needs `disableDeploymentModeChooser`.

***

#### `allowedEgressHosts`

object\[]Since 1.2581.0

Before Claude Desktop 19.28495.0, this key's name is `coworkEgressAllowedHosts`. Later versions read both names.

**Allowed egress hosts.** Hosts for chats, tasks and Code’s sandbox. Empty: none. Unset: usually none. A plugin’s command-line tools can still reach hosts it lists.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch)

> [accordion] More detail
>
> Not covered: web search, models, MCP servers, and EDR.
>
> * **Entries:** a host, a wildcard (`*.corp.com`, subdomains only), `$packageManagers` or `*` for all.
> * **Limited:** `{"host": "*", "tools": ["WebFetch"]}` opens public pages to web fetch. With no plain entry, the rest is unset unless you add `none.invalid`. Older apps and terminal Claude Code see it empty or unset.
> * **Built-in browser:** limited by an empty list or any plain entry but `*`.
> * **Charts:** listed library sites.
> * **Connectors’ apps:** listed sites.
> * **Code:** any list but `*` locks any shell sandbox on. Unset too, unless only a local file sets up the app and `blockReadsOutsideWorkingDirectories` is off. Claude Code managed settings usually win without `parentSettingsBehavior: merge`.

> [accordion] Child attributes (3)
>
> **host** `string` *required*
>
> Host, `*`, or `$packageManagers` for GitHub and common package sites such as npm and PyPI.
>
> > [accordion] More detail
> >
> > A host or a wildcard can end in `:port`, which Code ignores.
> >
> > `$packageManagers` includes `github.com`, so a command that can reach it can also send data there, with any account.
>
> **surfaces** `enum[]`
>
> Where it applies: `claude` or `code`, the two parts of the app. Left out, both.
>
> Any of: `claude`, `code`
>
> **tools** `enum[]`
>
> Set to `WebFetch` to open the host to web fetch alone. Left out, commands can reach it too.
>
> Any of: `WebFetch`
>
> > [accordion] More detail
> >
> > With `*`, web fetch in tasks and chats opens any public web page. It refuses private addresses, but behind a proxy, the proxy can decide. Claude asks before it opens a page that the user did not name, no search found, and no page of the same site linked to. In **Auto**, a safety check judges it, and in **Skip all approvals** nobody is asked. Pages of a host that another entry names open without a question. In Code, web fetch is not limited to this list.

***

#### `allowedWorkspaceFolders`

object\[]Since 1.2581.0

**Allowed workspace folders.** Folders that Claude can use. Code’s shell commands are only partly limited. Unset: all folders.

> [accordion] More detail
>
> Claude can read and write in each listed folder unless its `mode` is `ro`. An empty list allows none.
>
> * **Paths:** `~` and these expand per user: `%OneDrive%`, `%OneDriveCommercial%`, `%OneDriveConsumer%`, `%APPDATA%`, `%LOCALAPPDATA%`, `%USERNAME%`, `%XDG_DOCUMENTS_DIR%`. Any other variable, or an unset one, adds no folder.
> * **Code shell commands:** this key turns on Claude Code's sandbox on macOS, and on Linux and WSL2 where bubblewrap and socat work. There, most writes outside the list are refused, and most reads are not. Elsewhere, Windows included, only file tools follow the list. Claude Code managed settings usually win without `parentSettingsBehavior: merge`.
>
> Do not list a home folder: it holds SSH keys and shell start-up files.

> [accordion] Child attributes (3)
>
> **path** `string` *required*
>
> Absolute folder path. May start with \~ or one of the listed %VAR% tokens, expanded per user. Subfolders are included.
>
> > [accordion] More detail
> >
> > Desktop checks this list inside the distro for a WSL session that starts under it. `~` also means the distro user's home. The session needs both bubblewrap and socat there to start. Shell commands can read the Windows drives under `/mnt`. To hide them, apart from listed `/mnt` folders, set `blockReadsOutsideWorkingDirectories`. Users can re-open them. Claude Code's server-managed settings, managed settings in the distro or a Windows policy with `wslInheritsWindowsSettings` replace Desktop's session settings. A session can then run with no sandbox, with or without those programs. Shell commands can read the drives and write outside the list, with no prompt in Auto or bypass mode. If the one in force sets `parentSettingsBehavior` to `merge`, those settings stay, but it can undo them.
>
> **isDefaultSelected** `boolean`
>
> Shows as a folder chip on the new-task page and skips the trust prompt. Users can remove it.
>
> **mode** `enum`
>
> With `ro`, Claude can view the folder but not change it. In Code this mostly limits file tools, not shell commands.
>
> One of: `rw`, `ro`
>
> > [accordion] More detail
> >
> > * **Code on the device:** Claude's file tools cannot change the folder. Shell commands can.
> > * **Code over SSH or in WSL:** the same, but shell commands are partly limited where Claude Code's sandbox runs there. Nothing is enforced on Windows hosts.
> >
> > In Code, a device or SSH host with Claude Code managed settings limits only file tools, unless they set `parentSettingsBehavior` to `merge`. Where a folder must not change, use operating system permissions. A read-only folder that holds Claude's own data, such as the home folder, is enforced in tasks only.

***

#### `blockReadsOutsideWorkingDirectories`

booleanSince 1.46388.1

**Block reads outside working directories.** Keep Claude’s file tools from reading outside a Code session’s working directories. Shell commands are only partly limited.

> [accordion] More detail
>
> * **File tools** refuse most reads outside the session folder and any `allowedWorkspaceFolders`, in every mode.
> * **Shell commands:** where Claude Code's sandbox runs (see `allowedWorkspaceFolders`), most reads in user folders are refused. Elsewhere, Claude Code asks if it spots such a read, unless Auto mode's check runs on Anthropic's API and decides. Claude Code cannot see what a script or program reads.
> * **Users** can re-open folders, even home, in their Claude Code settings.
>
> Git configuration stays readable and can hold credentials.
>
> Claude Code managed settings usually win without `parentSettingsBehavior: merge`.

***

#### `autoModeEnabled`

booleanSince 1.10628.0

**Allow Auto mode.** Offer Auto mode, where Claude decides which actions need approval. Unset: in Code only. True adds the Claude tab.

> [accordion] More detail
>
> Unless `false`, new Code sessions normally start in Auto mode.
>
> To check risky actions, Auto mode sends session details, such as folder paths and a user name, to your provider. [A gateway must forward the check and its result](https://claude.com/docs/third-party/claude-desktop/gateway.md#auto-mode-checks).
>
> Once the built-in check ends, where Auto mode is allowed, other modes can send those details too, for browser actions. In Auto mode, if a needed check then gets no result, Code asks the user or refuses the action. The Claude tab and scheduled tasks refuse. Even if `false`, your provider checks that tab's Manual shell commands, except on older Bedrock models and gateways with server-side checks off.
>
> Until then, the built-in check steps in. Your gateway must accept its model, by default `claude-sonnet-5`.

***

#### `autoModeClassifierModel`

stringSince 5.11492.0

**Auto mode classifier model.** The model that Claude Code’s built-in safety check uses until Anthropic ends that check. If unset, Claude Code chooses the model.

> [accordion] More detail
>
> Once the built-in safety check ends, up-to-date versions of the app don't use this model to review actions. Remove this setting then, once everyone has updated.
>
> Use your provider's ID for an Anthropic model. If you set `inferenceModels`, list it there and in any group's model list. If your provider refuses it, the check blocks every action it reviews.
>
> Don't use Claude Opus 5, Sonnet 5.5 or Opus 5.5: their IDs are ignored. Weaker models may allow what the default would block.

***

#### `autoModeRules`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 6.28899.2

**Auto mode rules.** Tell Auto mode what your organization trusts, and add rules for what it blocks and allows.

> [accordion] More detail
>
> Written as the value of [`autoMode`](https://code.claude.com/docs/en/auto-mode-config) in Claude Code's settings, in at most 16,384 characters.
>
> * **`$defaults`:** start each list with it to keep the built-in rules. A list without it can replace them.
> * **Other lists:** these rules join the app's own, the user's, and those in the device's Claude Code managed settings. An `allow` line can overrule a `soft_deny` line, but never a `hard_deny` line.
> * **Not a boundary:** a model applies these rules. To block a tool for certain, use `disabledBuiltinTools`.
> * **A malformed value,** such as an unknown member, turns Auto mode off on the user's device until you correct it.

> [accordion] Child attributes (5)
>
> **allow** `string[]`
>
> Exceptions to the soft deny rules.
>
> **soft\_deny** `string[]`
>
> Actions that Auto mode blocks unless the user asked for them.
>
> **hard\_deny** `string[]`
>
> Actions that Auto mode blocks even when the user asked for them.
>
> **environment** `string[]`
>
> The hosts, repositories, and services that Auto mode trusts.
>
> **classifyAllShell** `boolean`
>
> In Auto mode, suspend permission rules that allow Bash or PowerShell commands, so more of Claude’s commands wait for the check.

***

#### `disableBypassPermissionsMode`

booleanSince 1.46388.1

**Disable bypass permissions mode.** Remove the bypass permissions mode from Code sessions and tasks, so Claude always follows the permission policy. Off by default.

***

#### `skipApprovalsEnabled`

booleanSince 20.3155.0

**Allow “Skip all approvals” mode.** Let Claude work in tasks without asking for approval. This can put organizational data at risk. Off by default.

> [accordion] More detail
>
> In this mode, Claude uses tools, edits files, and fetches web pages in tasks without asking. In Claude in Chrome, it stops asking about most websites only if `autoModeEnabled` is `true` and the model supports Auto mode.
>
> Blocked tools stay blocked, and tools that you set to `ask` still ask. `disableBypassPermissionsMode`, or a ban on bypass mode in Claude Code's managed settings, turns this off. To end it in open tasks, write `false`. Code sessions do not use this key.

***

#### `disableBundledSkills`

booleanSince 1.15962.0

**Disable bundled skills and workflows.** Disables Claude Code’s bundled skills and workflows (deep-research and similar). Use where WebFetch/WebSearch aren’t available.

***

#### `skillCreationEnabled`

booleanSince 1.25927.0

**Allow user-created skills.** Let users create and upload their own skills, and let Claude save skills. Skill files added outside the app are not blocked.

> [accordion] More detail
>
> Skills already on the device stay usable. Plugins from your organization and bundled skills are not affected. To turn off bundled skills, use `disableBundledSkills`.

***

#### `skillScanningEnabled`

booleanSince 3.1623.0

**Skill and plugin security scanning.** Run a security scan on each skill or plugin a user creates or uploads before it can be used. Any that fail the security scan are blocked.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/skill-scanning.md)

> [accordion] More detail
>
> How well the scan catches unsafe skills and plugins depends on your model. One judged possibly unsafe becomes usable with a caution. Scan tokens count toward the user's usage and token limit.
>
> The app does not scan:
>
> * plugins from marketplaces
> * anything saved before you turn this on
> * files changed any other way, such as by a Code session
> * skills in `.claude/skills` folders
> * files named as PDFs, Office files, databases, lock files, or most media types
> * most programs and archives, and files such as `.docm`, which bring a caution
>
> With `otlpEndpoint` set and `otlpDesktopLogLevel` not `off`, your collector gets one record for each finished scan. It holds the name, a scan id, the verdict and the model's summary, which may quote the files.

***

#### `userPluginMarketplacesEnabled`

booleanSince 1.37937.0

**Allow user-added plugin marketplaces.** Let users add plugin marketplaces. When off, the app hides the ones your organization did not add and normally does not load their plugins.

> [accordion] More detail
>
> Turning it back on restores those marketplaces. Off normally also stops plugins in skills folders, with their hooks and servers, and /plugin-authoring.
>
> * It does not limit Claude Code in a terminal.
> * Claude Code managed settings usually win without `parentSettingsBehavior: merge`. Restrict marketplaces there too.
>
> Applies only while the app runs in third-party mode. A user who chooses Claude.ai at sign-in can leave that mode. To prevent that, see `deploymentMode`.

***

#### `userPluginUploadsEnabled`

booleanSince 1.37937.0

**Allow user-added plugins.** Allow users to add their own plugins. When off, the app hides every option for adding one and refuses uploads.

> [accordion] More detail
>
> Plugins that are already installed, or placed on disk outside the app, are not removed or blocked.
>
> Applies only while the app runs in third-party mode. A user who chooses Claude.ai at sign-in can leave that mode. To prevent that, see `deploymentMode`.

***

#### `locationMetadataEnabled`

booleanSince 20.10192.0

**Location metadata.** Allow Claude to use coarse location metadata (time zone) to improve product experiences. When off, users can’t turn it on.

> [accordion] More detail
>
> On unless `false`. While it is on, each user can turn it off for themselves in **Settings → Privacy**. Claude is given no city or region in either case.
>
> When off, Claude isn’t told the user’s time zone. A task or Code session on the user’s computer still goes by that computer’s clock. In a chat, the commands that Claude runs go by UTC.

***

#### `scheduledTasksEnabled`

booleanSince 2.110.0

**Allow scheduled tasks.** Allow scheduled tasks. When off, scheduled tasks stop running, and neither users nor Claude can create new ones.

> [accordion] More detail
>
> Existing tasks are kept, not deleted, and run again when this is turned back on. While off, they no longer keep their project's chats and tasks from being deleted under a retention period. Sessions also start without Claude Code's own scheduling tools, such as the `/loop` command.

***

#### `projectsEnabled`

booleanSince 4.4212.0

**Allow projects.** Let users group chats and tasks into projects. When off, projects are hidden, not deleted.

> [accordion] More detail
>
> Projects come back when you turn this on again. Until then, their tasks and chats are listed ungrouped, and **Free up space** deletes old ones with the files that Claude saved in them.
>
> A task open in a project keeps working. On the user's own computer, the chat that starts a project's tasks takes no messages. A scheduled task in a project keeps running, even if the project was paused. To stop all scheduled tasks, turn off `scheduledTasksEnabled`.

***

#### `managedProjects`

object\[]Since 20.10192.0

**Managed projects.** Ready-made projects. Each user gets their own copy.

> [accordion] More detail
>
> Claude gets a project's instructions in each task in it. Users can change, archive, or delete their copy. Your later changes reach only the copies that users haven't changed. When you remove a project here, users keep their copy.
>
> In **Ask your org**, Claude answers questions about your organization from the connectors that the user has on, as in claude.ai's project of that name.

> [accordion] Child attributes (4)
>
> **id** `string` *required*
>
> Identifier of your choice, unique in the list: lowercase letters, digits and hyphens. A new ID makes a new project.
>
> **name** `string` *required*
>
> Shown in the user’s list of projects.
>
> **description** `string`
>
> A short text that users see with the project.
>
> **instructions** `string`
>
> Instructions for Claude in this project.

***

#### `projectCoordinatorEnabled`

booleanSince 18.57950.1

**Project coordinator.** Let Claude coordinate your organization’s projects, working across threads, files, and repositories.

> [accordion] More detail
>
> `projectsEnabled` must be on too.
>
> With `autoModeEnabled`, project chats and their threads normally run in Auto mode, unless a user picks another.
>
> When you turn this off, people keep their projects and tasks, and can read project chats but not send messages there. **Free up space** then deletes a thread's files with the thread. Scheduled tasks keep running, even in paused projects. To stop them, turn off `scheduledTasksEnabled`.

***

#### `incognitoChatsEnabled`

booleanSince 20.10192.0

**Allow incognito chats.** Let users start incognito chats, which stay out of their history, memory, and search.

> [accordion] More detail
>
> Off unless set to `true`.
>
> Your model provider gets what any chat sends. Your telemetry collector gets nothing of incognito chats. A chat on the user’s computer leaves you no record. It is deleted when Claude quits or restarts (after a crash, when that user starts it again), or after 30 unused days (`chatSessionRetentionDays` if set).
>
> Turning this off stops new ones. Existing ones are still deleted.

***

#### `keepAwakeEnabled`

booleanSince 2.7032.0

**Allow keep awake.** Let Claude keep the device awake. When off, Claude never prevents sleep and hides its keep-awake switches.

***

#### `developerModeEnabled`

booleanSince 2.37337.1

**Allow Developer Mode.** Let users turn on Developer Mode. When off, the app’s developer tools and the option to install an unpacked extension are unavailable.

> [accordion] More detail
>
> Unpacked extensions that are already installed keep working. An extension folder that someone copies into the app's extensions folder is not blocked. Packaged (`.mcpb`) extensions follow `isDesktopExtensionEnabled`, not this key.

***

#### `quickEntryDefaultShortcut`

stringSince 3.1623.0

**Default Quick Entry shortcut.** Set the shortcut that opens Quick Entry, such as Ctrl+Alt+K, for users who haven’t set their own in Settings. Use “off” for no shortcut.

> [accordion] More detail
>
> Unset keeps the built-in shortcut: double-tap Option on macOS, `Ctrl+Alt+Space` elsewhere.
>
> * **Combination:** pair `Ctrl`, `Cmd` or `Super` with `Alt` or `Shift`, plus one key other than `Insert`, `Capslock` or `F5`. Names are case-sensitive.
> * `off`: the string, not `false`.
> * `double-tap-option`: macOS only.
>
> Claude ignores a value that it does not accept, as if unset. Other apps do not receive the shortcut while Claude runs, so choose one that users do not need elsewhere.

***

#### `quickEntryScreenshotsEnabled`

booleanSince 3.6556.1

**Allow screenshots of the screen and other apps.** Let users screenshot their screen or other apps’ windows in Quick Entry on macOS. When off, it never asks for Screen Recording access.

> [accordion] More detail
>
> When off, another app's window that a user mentions with @ in a chat also comes without its picture.
>
> Not covered: screenshots that users take with the operating system's own tools and paste in, and pictures that Claude takes of its own content. A local MCP server or desktop extension can still capture the screen (`isLocalDevMcpEnabled`, `isDesktopExtensionEnabled`).

***

#### `quickEntryFileSharingEnabled`

booleanSince 3.6556.1

**Allow sharing files open in other apps.** Let users attach the file open in another app’s window in Quick Entry on macOS. When off, it never asks for Accessibility access.

> [accordion] More detail
>
> Off applies even where the Accessibility permission is already granted. Another app's window that a user mentions with @ in a chat then also comes without its file. Not covered: Claude's other uses of that permission, and files that users attach themselves.

***

#### `workspaceVmDiskSizeGB`

integerRange: 10–100Since 19.9903.0

Before Claude Desktop 19.28495.0, this key's name is `coworkVmDiskSizeGB`. Later versions read both names.

**Workspace VM disk size.** The size of each user’s disk for Claude’s working files, from 10 to 100 GB. Lowering it does not shrink a disk. Unset: 10.

> [accordion] More detail
>
> An existing disk keeps its files and grows the next time the VM starts with at least 5 GB free on the device.
>
> Allow for the full size on devices and in backups. Deleting files may not free space on the device. On Windows with under 20 GB free, restarting Claude a few times can. With under 5 GB free, the app may clear idle tasks’ caches and old temporary files.
>
> To stop enlarging disks, set 10. Removing the key also turns off space reclaiming.

***

#### `skipWebFetchPreflight`

booleanSince 1.37937.0

**Skip WebFetch domain check.** Skip Claude Code’s WebFetch domain lookup against api.anthropic.com in Code sessions. Off by default; turn on when that host is blocked.

> [accordion] More detail
>
> Before fetching a page, Claude Code's WebFetch tool asks `api.anthropic.com` whether the domain is on Anthropic's content blocklist.
>
> * **Off:** where the host is reachable, every fetched hostname is sent to Anthropic. Where it is blocked, every WebFetch in Code sessions fails.
> * **On:** Code sessions fetch without the lookup and never contact that host for it.
>
> Where `disabledBuiltinTools` lists the tool name `WebFetch`, no lookup is made, whatever this key says.

***

#### `builtinToolPolicy`

object: name → valueSince 1.8089.0

**Built-in tool policy.** Approval per tool or rule such as Bash(curl \*). “Always ask”: each matching call needs user approval. To block, use Disabled built-in tools.

> [accordion] More detail
>
> Entries use the tool names, rules, and limits of `disabledBuiltinTools`.
>
> `ask` also turns off users' saved “always allow” choices for that tool. After two hours, a scheduled task in the Claude tab skips unapproved calls.
>
> With `ask` on `Write` and `Edit` alone, Claude's shell commands can change files without a prompt, so set `Bash` to `ask`.
>
> **Rules such as `Bash(curl *)`:** Claude Code managed settings usually win without `parentSettingsBehavior: merge`. A tool name like `Bash` still applies. Update all devices first: older versions drop these rules, so the tool runs without a prompt.

***

#### `disabledBuiltinTools`

object\[]Since 1.2581.0

**Disabled built-in tools.** Built-in tools, or rules such as Read(//etc/\*\*), blocked for Claude. Shell commands do not fully follow file-path rules.

> [accordion] More detail
>
> A [tool name](https://code.claude.com/docs/en/tools-reference) or [permission rule](https://code.claude.com/docs/en/permissions#permission-rule-syntax). Start full paths with `//`. A relative rule covers only a Code project folder. `Bash(…)` rules apply only in Code, not to `PowerShell`. Command rules aren't a security boundary.
>
> `mcp__visualize__show_widget` draws charts. `mcp__memory` is memory outside Code.
>
> The list doesn't stop all plugin code or hooks. A hook's connector call is stopped only in Code.
>
> Only Code's sandbox (`allowedWorkspaceFolders`) hides a denied folder from its shell: deny the full path.

> [accordion] Child attributes (2)
>
> **tool** `string` *required*
>
> The tool or rule, as in the list.
>
> **surfaces** `enum[]`
>
> Where it is blocked: `claude` or `code`, the two parts of the app. Left out, both.
>
> Any of: `claude`, `code`
>
> > [accordion] More detail
> >
> > Only `WebSearch` and `WebFetch` can have surfaces. Another tool is blocked everywhere. Older versions ignore an entry with surfaces and leave its tool on. If every entry of the list has surfaces, they turn every tool off, so keep one plain entry, such as `mcp__none__none`, which no tool has.

***

#### `toolSearchEnabled`

booleanSince 1.21459.0

**Enable tool search.** Load MCP tool definitions only when Claude needs them, which saves context (tool search). Unset: on for most gateways.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/gateway.md#mcp-tool-search)

> [accordion] More detail
>
> On a gateway, it is on unless set to `false`. It is also on for Vertex AI, Bedrock, and Bedrock Mantle with a base URL at Amazon’s or Google’s own host. With any other base URL on those three, and on Foundry, it is off unless set to `true`. With a base URL, and on Foundry, it also switches Claude Code’s other betas.
>
> Claude sends a beta: `advanced-tool-use-2025-11-20` on Foundry, and `tool-search-tool-2025-10-19` elsewhere. If that is refused with HTTP 400 or 422, Claude retries without tool search.
>
> On the Claude API, and on those three with no base URL, this key has no effect. PrivateLink and Private Service Connect names count as Amazon’s or Google’s.

***

#### `organizationInstructions`

stringSince 1.37937.0

**Organization instructions.** Appended to Claude’s system prompt. Guidance the model follows, not an enforced control. Up to 3,000 characters.

> [accordion] More detail
>
> Claude is told that they take priority over a user's personal preferences.
>
> A value over 3,000 characters is ignored with a configuration error, not shortened. The Group Policy (ADMX) and Intune text box holds a single line. JSON, `.mobileconfig` and `.reg` files keep line breaks.

***

#### `requireCoworkFullVmSandbox`

booleanDefault: false

Deprecated (On third-party deployments Claude Desktop no longer reads the key and ignores any value set for it. Remove it from your configuration.)

Since 1.2581.0

**Require full VM sandbox.** Runs tools inside an isolated VM instead of the host. Stronger isolation; slower file access and no host-process tools.

[Admin Console](#the-works-with-column): Not available.

***

### Authentication

#### `disableDeploymentModeChooser`

booleanDefault: falseSince 1.3834.0

**Disable Claude.ai sign-in.** Users see only this provider at the login screen. The option to sign in to Claude.ai is hidden.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> In an MDM profile, this key also keeps that profile in charge. Without it, a user can sign in to Claude.ai with an organization that configures Claude Desktop in the Admin Console. The device then mostly follows that organization's configuration, at later launches too.
>
> * A value sent only by the bootstrap server does not do this.
> * `forceLoginOrgUUID` in the profile limits the move to the organizations it lists.
> * Added to a profile that sets only app-behavior keys such as `disableAutoUpdates`, it makes that profile the device's whole configuration.

***

#### `deploymentMode`

enum

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 4.16336.0

**Deployment mode.** Whether Claude Desktop runs only on your third-party setup, only signed in to Claude.ai, or as each person chooses at sign-in.

One of: `any`, `3p`, `1p`

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> Replaces `disableDeploymentModeChooser`: use `3p` for its `true`. `3p` or `1p` wins over it. A bootstrap server can change it, not this key. Earlier versions do not read this key.
>
> * `3p`: keeps the app on the connection this configuration names, with no Claude.ai sign-in. With no connection, Claude.ai sign-in opens. To block Claude.ai sign-in, name a connection.
> * `1p`: always Claude.ai sign-in, even where a connection is named. No Claude API account sign-in and no setup of the user's own.
> * `any`: the same as unset.
>
> In an MDM profile, `3p` or `1p` blocks a move to an Admin Console organization. It also makes that profile the device's whole configuration, even one of app-behavior keys only. In a user's own saved configuration, the user can change it.
>
> A misspelled value counts as `3p`.

***

#### `disableDeepLinkRegistration`

booleanDefault: falseSince 1.6889.0

**Disable claude:// deep-link handling.** Stop external apps and websites from opening Claude Desktop via claude:// links.

> [accordion] More detail
>
> The Claude tab then offers no sign-in to a connector that a plugin brings. That sign-in returns to the app by a claude:// link.

***

### Built-in browser

#### `builtinBrowserEnabled`

booleanDefault: falseSince 2.2553.0

**Allow the built-in browser.** A browser in the app where users and Claude can open and work with web pages. Site sign-ins stay on the device until cleared.

[Admin Console](#the-works-with-column): Set automatically.

> [accordion] More detail
>
> The app checks the addresses of public sites that open or are framed in the browser (query removed) against Anthropic's site safety list on `releases.claude.com`.
>
> * The check is signed out, with no account, organization, or device identifier. In an Admin Console organization it is signed in, on the host that serves the configuration.
> * Private addresses, names resolving to them, and internal-suffix or single-label names are never sent. A name under a public domain is checked even if only your VPN resolves it.
> * Allow `releases.claude.com` through your firewall. If a check fails, users can browse but Claude's page tools stay off for that site.

***

#### `builtinBrowserDefaultDomainPolicy`

enumDefault: allowSince 2.2553.0

**Default site policy in the built-in browser.** Whether Claude may open sites in the built-in browser by default. Users can still view any site. Unset: allow.

One of: `allow` (default), `block`

[Admin Console](#the-works-with-column): Set automatically.

> [accordion] More detail
>
> Under `block`, allowed sites open even if `allowedEgressHosts` leaves them out.

***

#### `builtinBrowserAllowedDomains`

string\[]Since 2.2553.0

**Allowed sites in the built-in browser.** Sites Claude may open, read, and act on in the built-in browser when the default site policy is block. Users can still view other sites.

[Admin Console](#the-works-with-column): Set automatically.

> [accordion] More detail
>
> Entries are as the plain ones of `allowedEgressHosts`, except:
>
> * `example.com` also covers `www.example.com`, but no other subdomain.
> * `*`, `$packageManagers` and a wildcard on a public suffix, such as `*.co.uk`, are ignored.
>
> A site that `builtinBrowserBlockedDomains` or Anthropic's site safety list blocks stays blocked to Claude. Where the safety list only asks for confirmation, Claude works with a listed site and does not ask each time.

***

#### `builtinBrowserBlockedDomains`

string\[]Since 2.2553.0

**Blocked sites in the built-in browser.** Sites Claude may not open, read, or act on in the built-in browser, even if an allowed site covers them. Users can still view them.

[Admin Console](#the-works-with-column): Set automatically.

> [accordion] More detail
>
> Entries use the format of the plain ones in `allowedEgressHosts`, without `$packageManagers`. `*` blocks every external site under the `allow` policy, and does nothing under `block`. `example.com` also covers `www.example.com`, but no other subdomain.
>
> A blocked site is refused before the site safety check, so its address is never sent to Anthropic.

***

#### `builtinBrowserDataImportEnabled`

booleanSince 20.12914.0

**Import cookies from other browsers.** Let users import another browser’s cookies, so sites open signed in.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> Users confirm the import on their computer, then choose the browser and the sites. Claude can then use those sites signed in as the user, under the same site policy and safety check. From Chrome-based browsers, it also copies the chosen sites’ saved data. On Windows, only Firefox cookies can be imported. If you turn this off later, cookies already imported stay until they expire or the user clears the browser’s data.

***

#### `builtinBrowserSignInCodesEnabled`

booleanSince 20.10192.0

**One-time sign-in codes.** Let Claude find a one-time sign-in code in a user’s connected apps, such as email, and offer it for them to approve.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> Applies in the built-in browser and in Claude in Chrome. Users can always type a code themselves. Claude offers no code at sites that the app knows as banks or payment sites. Nor does it at the sign-in services of Google, Apple, Microsoft, Okta, Auth0 and GitHub.
>
> A code that Claude finds stays in the chat, and in any logs that hold the chat.

***

#### `builtinBrowserClientCertificateHosts`

string\[]

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 5.11492.0

**Sites allowed a client certificate in the built-in browser and preview panes.** Sites that get a client certificate from the device’s store when they ask for one in the built-in browser or a preview pane. Unset: none.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> Entries use the `allowedEgressHosts` format: `host`, `host:port`, or `*.example.com` for its subdomains only. An IPv6 address goes in brackets, such as `[2001:db8::5]`, and a single-label name such as `intranet` is matched exactly. A bare `*` admits every site. A listed site gets the first matching certificate without asking. If a TLS-inspecting proxy asks for a certificate in a site’s place, list that site, not the proxy. Unlisted sites get none from these panes, which also make no background requests to a host you declared unless an entry names it. Only machine-wide device management can set it: a value from per-user Windows policy or the local configuration file is shown but not applied. A change applies at the next start.

***

### Claude.ai data import

#### `claudeAiImport`

objectSince 1.10628.0

**Claude.ai data import.** Lets users import Claude.ai chats and projects, and earlier Claude sessions on this device.

> [accordion] Child attributes (5)
>
> **enabled** `boolean` (default: false)
>
> Lets users import a Claude.ai data export, earlier sessions here, or another device’s Claude Desktop export, in Settings → Import & export.
>
> > [accordion] More detail
> >
> > The user confirms another device’s export is their own. Memory and some app preferences apply at once. Artifacts other than live artifacts come where users can list and open them, unless the type’s setting is off. Tasks, plugins, and skills arrive turned off. Local MCP servers start when the user adds them in a dialog. Each needs its setting on: `scheduledTasksEnabled`, `userPluginUploadsEnabled`, `skillCreationEnabled`, `isLocalDevMcpEnabled`.
>
> **allowedOrganizationUuids** `string[]`
>
> When set, users import by sign-in only, and only from the Claude.ai organizations with these IDs.
>
> > [accordion] More detail
> >
> > * The list narrows `enabled`. It turns nothing on by itself and does not affect `automatic3pImport`.
> > * An empty list, or one that cannot be read, allows no organization, so no import is offered. A null or empty string counts as unset.
> > * Each import is reported to your OpenTelemetry collector with the ID of its organization. Set `otlpDesktopLogLevel` to `info` to receive it.
>
> **automatic3pImport** `boolean`
>
> Copy this computer’s earlier third-party sessions into the app once, in the background. Independent of `enabled`.
>
> > [accordion] More detail
> >
> > Unset is off except in Admin Console organizations. Without the Admin Console, also set `deploymentOrganizationUuid`: only sessions stored before then are copied.
> >
> > Most copied chats and tasks continue without confirmation. Without asking, it copies more, such as:
> >
> > * Memory, global and project instructions, Instructions for Claude, and project descriptions, used at once, unreviewed.
> > * Folders of projects and tasks. Claude can read and change them.
> > * Scheduled tasks, which run if they were on. One in Auto or bypass permissions mode gets Auto mode if its tab offers it (`autoModeEnabled`).
> > * Artifacts.
> > * Uploaded plugins, unless `userPluginUploadsEnabled` is off. They can run programs.
> > * Saved skills, unless `skillCreationEnabled` is off.
>
> **exportEnabled** `boolean` (default: false)
>
> Lets users export their Claude data on this device as a zip file, to import on another device. No effect unless Enable import is on.
>
> > [accordion] More detail
> >
> > The zip can contain sessions, projects and their files, memory, scheduled tasks, saved skills, and uploaded plugins. It can also contain artifacts other than live artifacts, some app preferences, and local MCP server commands. Passwords or API keys in them are included. Treat it as sensitive data.
> >
> > This setting does not cover the `/export` command.
>
> **bannerBehavior** `enum`
>
> Prompt to import on a new chat or task, if Enable import is on. `show`: always. `detect`: if earlier Claude sessions are found (default).
>
> One of: `off`, `detect`, `show`

***

### Artifacts

#### `artifactsEnabled`

booleanSince 4.16336.0

**Allow Artifacts.** Let users open and change designs and slide decks. To let them make new ones, also turn on Design, Slides, or both.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md)

> [accordion] More detail
>
> While this key is off or unset, designs and slide decks already on a device cannot be opened. They are not deleted. On a device, live artifacts (interactive pages) do not depend on this key.

***

#### `artifactsDesignSystemPlugins`

string\[]Since 5.11492.0

**Design systems.** Allow Claude to use these plugins as design systems in Design and Slides. Enter each plugin as name\@marketplace. The first is the default.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#design-systems)

> [accordion] More detail
>
> Has no effect until Artifacts, and Design, Slides, or both, are on. Add each plugin’s marketplace to Plugin marketplaces and pin it there, or the plugin is not offered. A Git marketplace needs a full commit SHA as its `ref`. A `url` marketplace needs `manifestSha256` and the archive’s `sha256` in its `marketplace.json`, unless your gateway’s or bootstrap server’s origin serves the marketplace. A plugin kept in another repository is never offered.

***

#### `artifactsDesignSystemsEnabled`

booleanSince 19.9903.0

**Allow design systems.** Let users capture colors, fonts, and components once so Claude applies them to new decks and designs.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#design-systems)

> [accordion] More detail
>
> Has no effect until Artifacts, and Design, Slides, or both, are on. When off, users cannot add or pick a design system, and neither your organization’s default nor their own applies. Nothing is deleted, and a conversation keeps the design system that it already uses. While this is unset, a plugin listed in `artifactsDesignSystemPlugins` stays available.

***

#### `artifactsDesignEnabled`

booleanSince 4.16336.0

**Allow Design.** Let users make new designs while Artifacts is on. If this is off, they can still open and change existing designs.

***

#### `artifactsSlidesEnabled`

booleanSince 4.16336.0

**Allow Slides.** Let users make new slide decks while Artifacts is on. If this is off, they can still open and change existing decks.

***

#### `liveArtifactsEnabled`

booleanSince 18.57950.0

**Allow Live Artifacts.** Let Claude save live artifacts (interactive pages) on users’ computers. When off, users see only a saved preview of each page, if any.

> [accordion] More detail
>
> Covers live artifacts made in chats, in tasks, and in Code sessions. While this is off, Claude cannot make or change one. Turning it off deletes none, but they no longer open, so they cannot use connectors or ask Claude. Viewing the saved preview is not use, so `chatSessionRetentionDays` can still delete those made in chats. `artifactsEnabled` does not govern live artifacts.

***

#### `artifactsClaudeEnabled`

booleanSince 19.9903.0

**Allow Claude in artifacts.** Let artifacts ask Claude. When off, an artifact still opens, and its requests to Claude fail.

> [accordion] More detail
>
> On a device, this covers every live artifact, and every other artifact whose page asks Claude itself. To stop live artifacts altogether, use `liveArtifactsEnabled`.

***

#### `artifactsConnectorsEnabled`

booleanSince 19.9903.0

**Allow artifact connectors.** Let artifacts call users’ connectors. When off, an artifact still opens, and those calls fail.

> [accordion] More detail
>
> On a device, this covers every live artifact. To stop live artifacts altogether, use `liveArtifactsEnabled`.

***

#### `artifactsDeviceAccessEnabled`

booleanSince 20.3155.0

**Allow artifacts to use devices.** Let artifacts ask each person for camera or microphone access.

> [accordion] More detail
>
> An artifact can save what it captures, or send it to Claude or to other people who have it open. In a browser, an artifact can also ask for motion access. On a device, this covers live artifacts, which can use the camera and microphone.

***

#### `artifactsEmbeddedVideosEnabled`

booleanSince 20.3155.0

**Allow embedded videos in artifacts.** Let artifacts play videos from YouTube, Vimeo, Loom, and Google Drive.

> [accordion] More detail
>
> On unless set to `false` (in Claude for Government, off unless `true`). Each player loads straight from its site. When off, a slide links to the video instead.
>
> Where Claude runs on people’s computers, `disableNonessentialServices` turns videos off too, and an organization under HIPAA gets none.
>
> In a firewall, allow `www.youtube-nocookie.com`, `player.vimeo.com`, `www.loom.com`, and `drive.google.com`, and the hosts that serve their videos.

***

## Connectors

### MCP

#### `managedMcpServers`

object\[]Since 1.2581.0

**Managed MCP servers.** Org-pushed MCP servers: remote (HTTP/SSE) or local (stdio command).

> [accordion] More detail
>
> `toolPolicy`, by tool name:
>
> * `allow`: pre-approves the tool, except in Code. GitHub tools that cannot be undone and Microsoft 365 tools that send or schedule need an exact name set in MDM or the Admin Console. Auto mode's safety check still applies.
> * `ask`: every call needs approval. After two hours, a scheduled task in the Claude tab skips unapproved calls.
> * `blocked`: removes the tool.
>
> A name can use `*`, like `read_*`. In third-party mode, an exact name takes priority on servers the app connects to, except over a `blocked` name like `delete_*`. Otherwise the strictest applies. To block by default, use `"*": "blocked"` plus exact `allow` names.

> [accordion] Child attributes
>
> **name** `string` *required*
>
> Must be unique. A rename resets each user’s on/off choice, tool permissions and device sign-in, and can break a plugin server’s match.
>
> > [accordion] More detail
> >
> > After a rename:
> >
> > * Users' own choices start over: a server they had turned off can be on again, and a tool they had blocked is no longer blocked.
> > * If a plugin's server matched this entry by name, the entry's `toolPolicy` may stop applying to it.
> > * In the Admin Console, enter a permission policy's rules for the server again. They do not carry over.
> > * Giving the entry its old name back restores users' choices and tool permissions.
> >
> > Do not reuse an old name for a different server. It can inherit choices that users made for the old one.
>
> **toolPolicy** `object: name → value`
>
> Sets tool approval. On third-party, “Always ask” and “Blocked” stop plugins’ own calls, except to SSH hosts. Hooks may need “Always allow”.
>
> > [accordion] More detail
> >
> > Plugins' own code can call an `allow` or unlisted tool without approval. Some built-in write tools ask by default. `blocked` can stop a hook. In SSH sessions, all but `allow` by exact name can. What the hook guards can still run.
> >
> > The policy also covers a plugin's server with this entry's URL or name.
> >
> > * It follows this entry, not `orgPluginSettings`, even with no `toolPolicy`. A built-in (`server`) entry applies only with `toolPolicy`, a local one only where it has a `command`.
> > * For a plugin-only server, use `transport: "policy-only"`.
> > * Claude Code runs some plugin servers. There, `allow` counts only in a `policy-only` entry or `orgPluginSettings`. Claude Code managed settings usually win without `parentSettingsBehavior: merge`. No value stops hooks there or to SSH hosts.
>
> > [tab] microsoft365
> >
> > Applies when `server` is `microsoft365`. The in-app configuration window calls it **Microsoft 365**.
> >
> > **server** `string` *required*
> >
> > Which bundled connector this entry turns on. Set instead of a transport; each built-in server has its own fields.
> >
> > Must be: `microsoft365`
> >
> > **tenantId** `string` *required*
> >
> > Your organization’s Microsoft Entra directory (tenant) ID.
> >
> > **clientId** `string` *required*
> >
> > OAuth app client ID for this built-in server. Optional for GitHub, where people can connect with their GitHub CLI sign-in instead.
> >
> > **azureCloud** `enum`
> >
> > Microsoft cloud for sign-in and Graph. Use global for commercial Microsoft 365. US Government clouds need your own app registration.
> >
> > One of: `global`, `us-gov-high`, `us-gov-dod`
> >
> > **continuousAccessEvaluation** `enum` (default: enabled)
> >
> > Requests Microsoft Graph tokens that last up to about 28 hours but can be revoked within minutes. “disabled” keeps one-hour tokens.
> >
> > One of: `enabled` (default), `disabled`
> >
> > > [accordion] More detail
> > >
> > > With a Conditional Access policy on IP named locations or Global Secure Access compliant networks, a token presented from outside that network is cut off. Tenants without such a policy get no network-based replay protection.
> > >
> > > After a change, users sign in again.
> >
> > **scope** `string`
> >
> > What the server may request at sign-in. If blank, the server requests Desktop’s default set of read scopes.
> >
> > **sensitivityLabels** `object[]`
> >
> > Blocks Outlook email and Word, Excel, PowerPoint, PDF and MP4 files in OneDrive and SharePoint with these Purview labels.
> >
> > > [accordion] More detail
> > >
> > > * **Checked:** files by extension, and email with its attachments by the email's label. Word, Excel, PowerPoint and PDF attachments are also checked by their own label, except .doc, .xls and .ppt attachments. OneNote, Loop and Whiteboard items are refused.
> > > * **Not checked:** new files and new email, calendar events, Teams messages, site pages and meeting transcripts. Nor are files in a folder that is moved, copied or deleted.
> > > * **Search** can show a blocked file's name or an email's headers until Microsoft indexes the label.
> > > * **Tenant:** `tenantId` must be your tenant's GUID. Give other Microsoft 365 entries that can reach your tenant the GUID and this list too, or remove them.
> > >
> > > Update all devices first: an older version blocks only files, or nothing.
> >
> > > [accordion] Child attributes (2)
> > >
> > > **sensitivityLabels.labelId** `string` *required*
> > >
> > > The Purview label’s GUID, not its name. A parent label does not cover its sublabels: list each sublabel too.
> > >
> > > **sensitivityLabels.effect** `string` *required*
> > >
> > > What the connector does with files and email that carry the label. The only effect is “block”: the connector refuses to read or change them.
>
> > [tab] websearch
> >
> > Applies when `server` is `websearch`. The in-app configuration window calls it **Web search**.
> >
> > **headers** `object: name → value`
> >
> > Static routing and tenant headers, sent only to the server’s own origin. No credentials here: use the headers helper script for those.
> >
> > **headersHelper** `string`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Script that prints the auth header as a JSON object to stdout. Runs before each request (cached for the TTL below).
> >
> > > [accordion] More detail
> > >
> > > The helper normally runs with `CLAUDE_CODE_MCP_SERVER_NAME` set to this entry's `name`, so one script can serve several servers. Put the variable in double quotes, compare it with the names you expect, and do not pass it to another command.
> >
> > **headersHelperArgs** `string[]`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Arguments passed to the headers helper script, one per entry, in order. Leave unset to run it with none.
> >
> > > [accordion] More detail
> > >
> > > * An argument cannot be empty or contain a double quote, a percent sign or a control character.
> > > * Do not put secrets in arguments. They are visible in the app log and to other processes on the device.
> > > * Have the script fail when a needed argument is missing. A version that does not know this setting passes none.
> >
> > **headersHelperTtlSec** `integer`
> >
> > How long the helper’s headers are reused before it runs again, in seconds. Defaults to 300.
> >
> > **headersHelperRefreshBufferSec** `integer`
> >
> > The helper re-runs mid-session this many seconds before the TTL expires. Defaults to 60. Keep it larger than the helper’s typical runtime.
> >
> > **server** `string` *required*
> >
> > Which bundled connector this entry turns on. Set instead of a transport; each built-in server has its own fields.
> >
> > Must be: `websearch`
> >
> > **provider** `enum` *required*
> >
> > Runs web search from the user’s device, for inference providers without built-in search. Supply the API key with the headers helper script.
> >
> > One of: `brave`, `tavily`, `exa`, `custom`
> >
> > > [accordion] More detail
> > >
> > > Not needed on the Anthropic API or Vertex, where the model's built-in web search is available.
> > >
> > > Every search provider except `custom` needs an auth header. The API key is a credential, so have `headersHelper` print the header rather than storing it in `headers`:
> > >
> > > * **Brave:** `X-Subscription-Token`
> > > * **Exa:** `x-api-key`
> > > * **Tavily:** `Authorization` (Bearer …)
> >
> > **platformOverrides** `object`
> >
> > On that operating system, each setting here replaces the entry’s own. A setting left out keeps the entry’s.
> >
> > > [accordion] More detail
> > >
> > > Lists and maps are replaced, not merged.
> > >
> > > * A local (`stdio`) entry can repeat `command`, `args`, `env`, `envHelper` and `envHelperArgs`.
> > > * A remote or web search entry can repeat `headersHelper` and `headersHelperArgs`. Set `headersHelper` here only if the entry sets it too.
> > > * A mistake under any operating system drops the server on all.
> > > * Older versions ignore this setting and use the entry's values. They and some later versions drop a local entry with no `command` of its own. Until all devices are updated, put the Windows values in the entry itself.
> >
> > > [accordion] Child attributes (3)
> > >
> > > **platformOverrides.win32** `object: name → value`
> > >
> > > On Windows, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> > >
> > > **platformOverrides.darwin** `object: name → value`
> > >
> > > On macOS, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> > >
> > > **platformOverrides.linux** `object: name → value`
> > >
> > > On Linux, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> >
> > **customUrl** `string`
> >
> > POST endpoint accepting \{q} JSON and returning a results\[] array. Only used when provider is Custom.
>
> > [tab] github
> >
> > Applies when `server` is `github`. The in-app configuration window calls it **GitHub**.
> >
> > **server** `string` *required*
> >
> > Which bundled connector this entry turns on. Set instead of a transport; each built-in server has its own fields.
> >
> > Must be: `github`
> >
> > **clientId** `string`
> >
> > GitHub OAuth app client ID (device flow must be enabled on the app). If blank, people connect with their GitHub CLI sign-in.
> >
> > > [accordion] More detail
> > >
> > > Without `clientId`, **Connect** asks whether Claude may use the person's GitHub CLI (`gh`) sign-in.
> > >
> > > * **Access:** Claude gets all of that sign-in's access, within `toolsets`, `readOnly`, and `toolPolicy`. A `scope`, or a `host` with a port, needs a `clientId`.
> > > * **Sign-in:** people first run `gh auth login`, adding `--hostname` for GitHub Enterprise Server.
> > > * **Older versions** drop an entry without `clientId`. Update them first.
> >
> > **host** `string`
> >
> > Leave blank for github.com. For GitHub Enterprise Server, your instance’s base URL.
> >
> > **scope** `string`
> >
> > Space-separated GitHub OAuth scopes for the client ID. Unset: Desktop’s defaults. Ignored for GitHub Apps: their registration sets them.
> >
> > **toolsets** `string`
> >
> > Comma-separated github-mcp-server toolsets to enable. If blank, the bundled server’s default toolsets are used.
> >
> > > [accordion] More detail
> > >
> > > A person approves tools that change something per call or, outside Code, per task, unless `toolPolicy` says otherwise. In a task in Auto mode, the safety check decides.
> > >
> > > A `"*"` or wildcard `allow` doesn't cover `merge_pull_request`, `push_files`, `create_or_update_file`, `delete_file`, `actions_run_trigger`, `pull_request_review_write`, `delete_repository`. An `allow` by name does, when MDM, a server that MDM names, or the Admin Console sets it.
> >
> > **readOnly** `boolean`
> >
> > Offer only read tools — the server registers no write tools at all.
>
> > [tab] http / sse
> >
> > Applies when `transport` is `http` or `sse`. The in-app configuration window calls it **Streamable HTTP** or **SSE (legacy)**.
> >
> > **transport** `enum` *required*
> >
> > How the app connects: HTTP, legacy SSE or a local command (stdio). policy-only connects to nothing: it sets a plugin server’s tool policy.
> >
> > One of: `http`, `sse`
> >
> > **url** `string` *required*
> >
> > HTTPS endpoint of the remote MCP server. Enter its final address: A redirect is followed only if it adds or drops a slash at the end.
> >
> > **oauth** `object`
> >
> > OAuth sign-in for a remote server: register a client automatically, use your own client ID, or use an Anthropic-hosted client identity.
> >
> > [Guide for this setting](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md)
> >
> > > [accordion] More detail
> > >
> > > Choose **Bring your own client** when the provider requires an OAuth client that you register, and set `clientId`. Add `clientSecret` and `authorizationServer` only when the provider also requires the secret.
> >
> > > [accordion] Child attributes
> > >
> > > > [tab] dcr
> > > >
> > > > Applies when `oauth.mode` is `dcr`. The in-app configuration window calls it **Auto-register (dynamic client registration)**. No other fields apply.
> > > >
> > > > Write `"oauth": true`. `{"mode": "dcr"}` means the same and takes no other member. To register automatically with scopes of your choice, write an object that sets any of `scope`, `appendOfflineAccess` and `additionalRedirectReferrerHosts` and nothing else, as Bring your own client describes.
> > >
> > > > [tab] byo
> > > >
> > > > Applies when `oauth.mode` is `byo`. The in-app configuration window calls it **Bring your own client**.
> > > >
> > > > `mode` can be left out. Without `clientId` the object may set only `scope`, `appendOfflineAccess` and `additionalRedirectReferrerHosts`, and the app registers a client automatically; with any other member listed here and no `clientId`, the app drops the entry.
> > > >
> > > > **oauth.clientId** `string`
> > > >
> > > > OAuth client ID from your identity provider’s app registration. Unset: auto-register (dynamic client registration).
> > > >
> > > > **oauth.clientSecret** `string`
> > > >
> > > > Only if the provider requires one. The Admin Console stores only a Google Desktop-app secret (GOCSPX-…). For others use the helper script.
> > > >
> > > > **oauth.clientSecretHelper** `string`
> > > >
> > > > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> > > >
> > > > Script that prints the client secret as a JSON object with a single clientSecret key. Takes priority over Client secret.
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > * Its standard output must be exactly `{"clientSecret": "…"}`, with no other keys or lines. Any other output stops the server from connecting.
> > > > > * It must exit with code `0` within 30 seconds.
> > > > > * It runs with no arguments each time the server connects and each time its sign-in is renewed in the background. Choose a script that does not prompt the user.
> > > > >
> > > > > The helper normally runs with `CLAUDE_CODE_MCP_SERVER_NAME` set to this entry's `name`, so one script can serve several servers. Put the variable in double quotes, compare it with the names you expect, and do not pass it to another command.
> > > >
> > > > **oauth.authorizationServer** `string[]`
> > > >
> > > > Issuer URLs the OAuth sign-in may use, as a JSON array. Pre-filled by presets; ask your IdP admin if unsure.
> > > >
> > > > **oauth.authorizationUrl** `string`
> > > >
> > > > Only for IdPs that don’t serve a .well-known discovery document. Set together with Token URL; requires Client ID.
> > > >
> > > > **oauth.tokenUrl** `string`
> > > >
> > > > Only for IdPs that don’t serve a .well-known discovery document. Set together with Authorization URL; requires Client ID.
> > > >
> > > > **oauth.tenantId** `string`
> > > >
> > > > Required for single-tenant Entra apps. Leave blank for multi-tenant or non-Microsoft IdPs.
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > For a GCC High or DoD tenant, leave this unset and set `authorizationServer` to `["https://login.microsoftonline.us/<tenant-id>/v2.0"]`.
> > > >
> > > > **oauth.authFlow** `enum`
> > > >
> > > > How Entra sign-in runs for this server: the system browser (default) or the OS identity broker.
> > > >
> > > > One of: `browser`, `broker`
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > `broker` can satisfy Conditional Access policies requiring a compliant or managed device, or token protection.
> > > > >
> > > > > * It requires `tenantId`, `clientId` and `scope`, an Entra-registered device, and Company Portal on macOS.
> > > > > * It works only with commercial and GCC tenants. For other tenants, do not set `tenantId`. See [GCC High and DoD tenants](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#gcc-high-and-dod-tenants).
> > > > > * The app registration must list the [broker redirect URIs](https://claude.com/docs/third-party/claude-desktop/entra-broker.md).
> > > > > * Where the broker is not available, as on Linux, sign-in uses the system browser.
> > > >
> > > > **oauth.autoConnect** `boolean`
> > > >
> > > > Signs each person in without a Connect press, if your identity provider can do it with no prompt. Otherwise they press Connect.
> > > >
> > > > [Guide for this setting](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md)
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > * **Requires:** `clientId`, `scope` (with `openid`, unless `authFlow` is `broker`), and `tenantId`, one `authorizationServer`, or `authorizationUrl` with `tokenUrl`. Otherwise the entry is not loaded.
> > > > > * **Windows:** for Entra ID set `authFlow` to `broker`. Another provider must accept the Windows sign-in.
> > > > > * **Same person:** the account must carry the user name or email address that the person has in Claude.
> > > > > * **If it fails:** `main.log` says why.
> > > >
> > > > **oauth.enterpriseManaged** `boolean`
> > > >
> > > > Your identity provider confirms each person to this server, so nobody presses Connect. If it cannot, they press Connect.
> > > >
> > > > [Guide for this setting](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md)
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > * **Requires:** `clientId`, one `authorizationServer`, and an API `scope`, all from the connector's service.
> > > > > * **App sign-in:** `inferenceIdpOidc` with `bearerTokenType` `access_token`, or `bootstrapOidc` with a `clientId` whose ID tokens your gateway never gets. Its `scopes` need `openid`, `profile`, `email`, and `offline_access`.
> > > > > * **At your identity provider:** let that client connect to the service. In Okta, make it an AI agent with `Client ID only`.
> > > >
> > > > **oauth.scope** `string`
> > > >
> > > > Space-separated scopes to request. Unset: the scopes the server advertises. Required with Tenant ID, Auto-connect, or no resource parameter.
> > > >
> > > > **oauth.appendOfflineAccess** `boolean`
> > > >
> > > > Requests offline\_access (for a refresh token) even where the app cannot see that your IdP supports it. Leave unset for Google.
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > Usually leave this unset: browser sign-in adds `offline_access` when your identity provider lists it in `scopes_supported`. **Off** does not stop that. Off only stops the app asking Google for a refresh token.
> > > > >
> > > > > **On** also adds it when it is not listed. With `authorizationUrl` and `tokenUrl` the app reads no such list: use On if your provider accepts that scope.
> > > > >
> > > > > If neither `scope` nor the MCP server names a scope, the app adds nothing, so set `scope`.
> > > >
> > > > **oauth.omitResource** `boolean`
> > > >
> > > > Sends no OAuth resource parameter. Use only if your identity provider rejects it. Requires Client ID, Scope and one sign-in server.
> > > >
> > > > [Guide for this setting](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#omit-the-resource-parameter)
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > By default, sign-in sends, as the OAuth `resource` parameter, the URL that this server publishes. That ties the token to this server. Entra ID rejects the parameter with `AADSTS9010010` when the URL is not an Application ID URI in your tenant.
> > > > >
> > > > > * **Requires:** `clientId`, a `scope` with an API scope, and exactly one of `tenantId`, a single `authorizationServer`, or `authorizationUrl` with `tokenUrl`. Otherwise the entry is not loaded.
> > > > > * **Risk:** `scope` alone now says which API the token is for, so check that it names this server's app. A scope for another app is accepted, and this server receives a token meant for that app.
> > > > > * **Entra ID:** write the scope in full, as in `api://<app-id>/<scope>`.
> > > >
> > > > **oauth.callbackHost** `enum`
> > > >
> > > > Use localhost only if your IdP’s registered redirect URI specifies it.
> > > >
> > > > One of: `127.0.0.1`, `localhost`
> > > >
> > > > **oauth.callbackPort** `integer`
> > > >
> > > > Only set if your IdP requires an exact-match redirect port. Entra accepts any.
> > > >
> > > > **oauth.additionalRedirectReferrerHosts** `string`
> > > >
> > > > Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
> > > >
> > > > > [accordion] More detail
> > > > >
> > > > > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.
> > >
> > > > [tab] hosted
> > > >
> > > > Applies when `oauth.mode` is `hosted`. The in-app configuration window calls it **Anthropic-hosted client identity (requires Claude.ai sign-in)**.
> > > >
> > > > Always write `"mode": "hosted"`. Without it the object is read as Bring your own client, which needs `clientId` beside `authorizationServer`, so the app drops the entry.
> > > >
> > > > **oauth.clientId** `string`
> > > >
> > > > Filled in by Claude.ai: the URL of Anthropic’s hosted client-metadata document. Do not set it.
> > > >
> > > > **oauth.authorizationServer** `string[]` *required*
> > > >
> > > > The exact issuer string(s) that the server’s authorization server advertises, as a JSON array. Anthropic signs the identity only for these.
> > > >
> > > > **oauth.scope** `string`
> > > >
> > > > Space-separated scopes to request. Unset: the scopes the server advertises. Required with Tenant ID, Auto-connect, or no resource parameter.
> >
> > **headers** `object: name → value`
> >
> > Static routing and tenant headers, sent only to the server’s own origin. No credentials here: use the headers helper script for those.
> >
> > **headersHelper** `string`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Absolute path to an executable that prints a JSON object of HTTP headers on stdout. Merged over static headers; the helper wins on conflict.
> >
> > > [accordion] More detail
> > >
> > > The helper normally runs with `CLAUDE_CODE_MCP_SERVER_NAME` set to this entry's `name`, so one script can serve several servers. Put the variable in double quotes, compare it with the names you expect, and do not pass it to another command.
> >
> > **headersHelperArgs** `string[]`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Arguments passed to the headers helper script, one per entry, in order. Leave unset to run it with none.
> >
> > > [accordion] More detail
> > >
> > > * An argument cannot be empty or contain a double quote, a percent sign or a control character.
> > > * Do not put secrets in arguments. They are visible in the app log and to other processes on the device.
> > > * Have the script fail when a needed argument is missing. A version that does not know this setting passes none.
> >
> > **headersHelperTtlSec** `integer`
> >
> > How long the helper’s headers are reused before it runs again, in seconds. Defaults to 300.
> >
> > **headersHelperRefreshBufferSec** `integer`
> >
> > The helper re-runs mid-session this many seconds before the TTL expires. Defaults to 60. Keep it larger than the helper’s typical runtime.
> >
> > **platformOverrides** `object`
> >
> > On that operating system, each setting here replaces the entry’s own. A setting left out keeps the entry’s.
> >
> > > [accordion] More detail
> > >
> > > Lists and maps are replaced, not merged.
> > >
> > > * A local (`stdio`) entry can repeat `command`, `args`, `env`, `envHelper` and `envHelperArgs`.
> > > * A remote or web search entry can repeat `headersHelper` and `headersHelperArgs`. Set `headersHelper` here only if the entry sets it too.
> > > * A mistake under any operating system drops the server on all.
> > > * Older versions ignore this setting and use the entry's values. They and some later versions drop a local entry with no `command` of its own. Until all devices are updated, put the Windows values in the entry itself.
> >
> > > [accordion] Child attributes (3)
> > >
> > > **platformOverrides.win32** `object: name → value`
> > >
> > > On Windows, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> > >
> > > **platformOverrides.darwin** `object: name → value`
> > >
> > > On macOS, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> > >
> > > **platformOverrides.linux** `object: name → value`
> > >
> > > On Linux, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> >
> > **toolTimeoutSec** `integer`
> >
> > Maximum time in seconds that Claude waits for one tool call to this server. Leave empty to use the MCP tool call timeout.
> >
> > > [accordion] More detail
> > >
> > > For Claude's calls to this server it takes the place of `mcpToolTimeoutSec`. Use a whole number from 5 to 3600: any other value is ignored.
> > >
> > > * Progress messages from the server do not extend the limit.
> > > * Time that a user spends on a sign-in or consent step during the call counts toward the limit. On a server that asks for sign-in, set a generous value.
> >
> > **icon** `string`
> >
> > Icon shown for this connector: a PNG or JPEG image as a base64 data: URI, at most 4,096 characters.
> >
> > > [accordion] More detail
> > >
> > > A PNG of 48 by 48 pixels or smaller works well. Keep icons small: Windows Group Policy holds the whole `managedMcpServers` list in one value of at most 65,535 characters.
> >
> > **defaultState** `enum`
> >
> > Whether this connector starts on or off for each person.
> >
> > One of: `on`, `off`
> >
> > > [accordion] More detail
> > >
> > > Unset means `on`.
> > >
> > > * This is a starting point, not a restriction: each user can turn the connector on. To withhold a connector, remove it or block its tools with `toolPolicy`.
> > > * Adding `off` to a connector already in use turns it off for all users who have not switched it on themselves, scheduled tasks included.
> > > * This setting does not apply to a plugin's server that matches this entry.
> >
> > **replacesBuiltinTools** `object`
> >
> > Makes Claude’s web fetch get every page through a tool of this server. Set it on one server only, or web fetch turns off.
> >
> > > [accordion] More detail
> > >
> > > * Also list `WebFetch` in `disabledBuiltinTools` for older versions, for Claude Code outside the app, and for groups without this server.
> > > * The server decides what it reaches: `allowedEgressHosts` and the sandbox do not limit it.
> > > * Write rules and hooks on `WebFetch`. Beside a `domain:` deny or ask rule, the tool must return `destination_url` in its structured content.
> > > * Web fetch stops for anyone given this server who has it turned off.
> >
> > > [accordion] Child attributes (1)
> > >
> > > **replacesBuiltinTools.WebFetch** `string`
> > >
> > > Name of the tool that returns a page as text. It gets the page’s URL in an argument named url. Unset keeps Claude Desktop’s own fetch.
>
> > [tab] stdio
> >
> > Applies when `transport` is `stdio`. The in-app configuration window calls it **Local command (stdio)**.
> >
> > **transport** `string` *required*
> >
> > How the app connects: HTTP, legacy SSE or a local command (stdio). policy-only connects to nothing: it sets a plugin server’s tool policy.
> >
> > Must be: `stdio`
> >
> > **command** `string`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Absolute path to the server executable on the user’s machine. Without it, the server runs only on operating systems with their own Command.
> >
> > > [accordion] More detail
> > >
> > > Required, unless `platformOverrides` gives a `command` for at least one operating system. The server then runs only where it has a `command`. Elsewhere its `toolPolicy` does not apply. It still counts as a managed server there, so Claude Code drops MCP servers that users add. No other entry can use its name.
> >
> > **args** `string[]`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Arguments passed to the command, one per entry.
> >
> > **env** `object: name → value`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Environment variables set for the command.
> >
> > **envHelper** `string`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Script that prints environment variables as a JSON object to stdout. Runs when the local server starts (cached for the TTL below).
> >
> > > [accordion] More detail
> > >
> > > * Its values take priority over `env`.
> > > * If the script fails, the server does not start. Make the script fail if a value is empty.
> > > * A script with nothing to set must print `{}`. Empty output is a failure.
> > > * The helper normally runs with `CLAUDE_CODE_MCP_SERVER_NAME` set to this entry's `name`, so one script can serve several servers. Put the variable in double quotes, compare it with the names you expect, and do not pass it to another command.
> >
> > **envHelperArgs** `string[]`
> >
> > Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
> >
> > Arguments passed to the environment helper script, one per entry, in order. Leave unset to run it with none.
> >
> > > [accordion] More detail
> > >
> > > * An argument cannot be empty or contain a double quote, a percent sign or a control character.
> > > * Do not put secrets in arguments. They are visible in the app log and to other processes on the device.
> > > * Have the script fail when a needed argument is missing. A version that does not know this setting passes none.
> >
> > **envHelperTtlSec** `integer` (default: 300)
> >
> > Maximum age of a cached helper result, in seconds (default 300). Applies when the server starts or restarts.
> >
> > > [accordion] More detail
> > >
> > > Set this at or below your token lifetime. Otherwise a server that crashes because its token expired can restart with the same cached values until this time is up.
> >
> > **startupTimeoutSec** `integer` (default: 120)
> >
> > Maximum wait in seconds for the server to start and list its tools.
> >
> > **platformOverrides** `object`
> >
> > On that operating system, each setting here replaces the entry’s own. A setting left out keeps the entry’s.
> >
> > > [accordion] More detail
> > >
> > > Lists and maps are replaced, not merged.
> > >
> > > * A local (`stdio`) entry can repeat `command`, `args`, `env`, `envHelper` and `envHelperArgs`.
> > > * A remote or web search entry can repeat `headersHelper` and `headersHelperArgs`. Set `headersHelper` here only if the entry sets it too.
> > > * A mistake under any operating system drops the server on all.
> > > * Older versions ignore this setting and use the entry's values. They and some later versions drop a local entry with no `command` of its own. Until all devices are updated, put the Windows values in the entry itself.
> >
> > > [accordion] Child attributes (3)
> > >
> > > **platformOverrides.win32** `object: name → value`
> > >
> > > On Windows, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> > >
> > > **platformOverrides.darwin** `object: name → value`
> > >
> > > On macOS, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> > >
> > > **platformOverrides.linux** `object: name → value`
> > >
> > > On Linux, these replace the entry’s own settings. A setting left out keeps the entry’s value.
> >
> > **toolTimeoutSec** `integer`
> >
> > Maximum time in seconds that Claude waits for one tool call to this server. Leave empty to use the MCP tool call timeout.
> >
> > > [accordion] More detail
> > >
> > > For Claude's calls to this server it takes the place of `mcpToolTimeoutSec`. Use a whole number from 5 to 3600: any other value is ignored.
> > >
> > > * Progress messages from the server do not extend the limit.
> > > * Time that a user spends on a sign-in or consent step during the call counts toward the limit. On a server that asks for sign-in, set a generous value.
> >
> > **icon** `string`
> >
> > Icon shown for this connector: a PNG or JPEG image as a base64 data: URI, at most 4,096 characters.
> >
> > > [accordion] More detail
> > >
> > > A PNG of 48 by 48 pixels or smaller works well. Keep icons small: Windows Group Policy holds the whole `managedMcpServers` list in one value of at most 65,535 characters.
> >
> > **replacesBuiltinTools** `object`
> >
> > Makes Claude’s web fetch get every page through a tool of this server. Set it on one server only, or web fetch turns off.
> >
> > > [accordion] More detail
> > >
> > > * Also list `WebFetch` in `disabledBuiltinTools` for older versions, for Claude Code outside the app, and for groups without this server.
> > > * The server decides what it reaches: `allowedEgressHosts` and the sandbox do not limit it.
> > > * Write rules and hooks on `WebFetch`. Beside a `domain:` deny or ask rule, the tool must return `destination_url` in its structured content.
> > > * Web fetch stops for anyone given this server who has it turned off.
> >
> > > [accordion] Child attributes (1)
> > >
> > > **replacesBuiltinTools.WebFetch** `string`
> > >
> > > Name of the tool that returns a page as text. It gets the page’s URL in an argument named url. Unset keeps Claude Desktop’s own fetch.
>
> > [tab] policy-only
> >
> > Applies when `transport` is `policy-only`. The in-app configuration window calls it **Tool permissions only (plugin server)**.
> >
> > **transport** `string` *required*
> >
> > How the app connects: HTTP, legacy SSE or a local command (stdio). policy-only connects to nothing: it sets a plugin server’s tool policy.
> >
> > Must be: `policy-only`
> >
> > > [accordion] More detail
> > >
> > > For a `policy-only` entry:
> > >
> > > * Set `name` to the server's name exactly as the plugin declares it. A name that matches no plugin server does nothing.
> > > * On a plugin server that Claude Code runs, `allow` in `toolPolicy` removes the prompt only in the Claude tab, in Manual mode. Its other limits are those listed for `permission` in `orgPluginSettings`.
> > > * The entry takes priority over `orgPluginSettings` for that server. With no `toolPolicy`, the server is left unrestricted.
> > > * An older version drops the entry and applies `orgPluginSettings` instead. Until all devices are updated, keep the same permissions there, and do not deploy a list made only of `policy-only` entries.

***

#### `mcpPersistentAlwaysAllowEnabled`

booleanDefault: trueSince 1.24012.9

**Allow persistent tool approvals.** Offer the persistent “Always allow” approval options for MCP tools. Disable to keep tool approvals per-call or session-scoped only.

> [accordion] More detail
>
> When off, saved approvals in the Claude tab stop applying, and read-only tools of known connectors ask. Scheduled tasks reuse none, unless `mcpScheduledTaskApprovalLifetimeDays` is 1 or more. Live artifacts ask at each call, unless you provide the server and `allow` the tool. In the built-in browser, Claude opens a saved private-network site unasked, but asks to read or act there.
>
> In Code, hooks and user or project allow rules still apply.

***

#### `mcpWriteToolsAlwaysAllowEnabled`

booleanSince 19.9903.0

**Allow persistent approvals for write tools.** Let people choose “Always allow” for MCP tools that are not marked read-only.

> [accordion] More detail
>
> When off, approvals that people have saved for these tools stop applying. People can still allow a tool for one task, and scheduled tasks keep their approvals.
>
> While `mcpPersistentAlwaysAllowEnabled` is off, this setting does nothing.

***

#### `mcpScheduledTaskApprovalLifetimeDays`

integerRange: 0–3,650Since 2.7032.0

**Scheduled-task tool approval lifetime.** Days a scheduled task reuses a persistent MCP tool approval before asking again. 0 is off. Unset: no limit (folder deletes: 30 days).

> [accordion] More detail
>
> * If `mcpPersistentAlwaysAllowEnabled` is off, a limit of 1 or more brings the persistent option back for scheduled tasks only.
> * In Code, any allow rule in a user's or a project's Claude Code settings keeps allowing the tool, even at `0`, until it is removed. Earlier approvals were usually saved as such rules.
> * If the bootstrap server sets this key, scheduled tasks ask again after each app start until the app has fetched the configuration.

***

#### `mcpAppWidgetsEnabled`

booleanSince 4.4212.0

**Interactive content.** Lets Claude answer with images, or with a chart, quiz, itinerary, or other card.

> [accordion] More detail
>
> On the computer, connectors’ widgets (MCP Apps) show whether this is on or off. Claude finds images where web search uses Brave.
>
> If you record Claude’s responses with OpenTelemetry, the cards are missing from them.

***

#### `mcpFileUploadsEnabled`

booleanSince 19.28495.0

**Allow file uploads to managed MCP servers.** Lets Claude send a session’s files to managed MCP servers that accept uploads.

> [accordion] More detail
>
> This covers `http` entries of `managedMcpServers`. Files go only to the server's host, or one that `allowedEgressHosts` names with no wildcard. Recent versions ask before Claude's first file to each server. Then tool policy and permission mode decide. Local Code sessions ask about files outside their folders, except in Bypass permissions. To stop people saving Claude's files to Google Drive, block `*create_file`. Risk: Servers can keep files.

***

#### `mcpFileDownloadsEnabled`

booleanSince 19.28495.0

**Allow file downloads from managed MCP servers.** Saves the files that tools of managed MCP servers return, so that Claude and the user can open them.

> [accordion] More detail
>
> This covers the `http` entries of `managedMcpServers`. Files come only from the server's host, or one that sessions may reach (`allowedEgressHosts`). Risk: Claude reads files that the server chose, and a hostile server can hide instructions in them. Recent versions ask before the first file from each server. Then tool policy and permission mode decide. A file inside a tool's answer, as from Google Drive or Microsoft 365, is saved at any value.

***

#### `mcpFileMentionsEnabled`

booleanSince 20.12914.0

**Let members add files with @.** Members can type @ in a chat to find and reference a file.

> [accordion] More detail
>
> Off unless `true`. Typing @ lists files from the member's own Google Drive and Box where `managedMcpServers` has them at Google's or Box's address. Google Drive also counts behind your gateway or on a server of that name. What members type after @ goes there before they send. Nothing is listed while `mcpPersistentAlwaysAllowEnabled` is `false`, where `toolPolicy` blocks or asks for the search tool, or in Admin Console organizations under HIPAA.

***

#### `isLocalDevMcpEnabled`

booleanDefault: trueSince 1.2581.0

**Allow local MCP servers.** Lets users run local (stdio) MCP servers added in Developer settings. Off also stops most plugins’ local MCP servers.

> [accordion] More detail
>
> Third-party, `false` stops plugins' bundles and local servers and, in Code, users' and projects' local servers.
>
> Hooks, language servers, and org-plugins servers run. What stopped servers check may pass.
>
> MDM `false` limits local `managedMcpServers` to its own.
>
> Claude Code managed settings usually win without `parentSettingsBehavior: merge`.

***

#### `allowedPluginMcpServers`

object\[]Since 2.2553.0

**Allowed plugin MCP servers.** Remote MCP servers that user-installed and marketplace plugins can connect, as URL patterns. Empty list: none. Unset: no limit.

> [accordion] More detail
>
> * **Entries:** `{"serverUrl": "https://*.example.com/*"}` only.
> * **Once set:** no entry allows a plugin's local (`stdio`) server, and Claude Code connects no server a user or project configures. Actions a hook checks through any of these go ahead by default.
> * **`policy-only`:** a `managedMcpServers` entry with that `transport` does not allow its server. List its URL here too.
>
> Claude Code managed settings usually win without `parentSettingsBehavior: merge`.

> [accordion] Child attributes (1)
>
> **serverUrl** `string` *required*
>
> URL pattern a plugin’s remote server must match, with \* wildcards.

***

#### `deniedPluginMcpServers`

object\[]Since 2.16120.0

**Blocked plugin MCP servers.** URL patterns of remote MCP servers that plugins cannot connect, even if the Allowed plugin MCP servers list allows them.

> [accordion] More detail
>
> An entry matches an address, not a server. The same server under another host name or IP, or behind a plugin's local server, is not matched. To keep plugin servers out at any address, set `allowedPluginMcpServers`.
>
> * **Entries:** `{"serverUrl": "https://*.example.com/*"}`. This example does not match `http://`, `wss://` or `example.com` itself. A pattern with no scheme matches nothing.
> * **Not affected:** `managedMcpServers` and servers from the device's org-plugins directory.
> * **Other forms**, such as `serverName`, are reported and block all remote plugin servers.
>
> Claude Code managed settings usually win without `parentSettingsBehavior: merge`.

> [accordion] Child attributes (1)
>
> **serverUrl** `string` *required*
>
> URL pattern of the remote servers to block, with \* wildcards.

***

#### `mcpToolTimeoutSec`

integerRange: 60–3,600Since 1.37937.0

**MCP tool call timeout.** Per-call timeout for MCP tool calls, in seconds, time on forms included. Unset: 180 in the Claude tab, plus time on forms on the device.

> [accordion] More detail
>
> * **Unset:** 180 seconds in the Claude tab, none in Code. On the device, forms, approvals, and transfers for `managedMcpServers` do not count, up to an hour a call. Calls to user-added local servers also end after 30 minutes without progress.
> * **Set:** applies in Code too. Forms, file approvals, and transfers count, so 180 allows less.
> * **One server:** `toolTimeoutSec` on its entry.
> * **Claude tab's shell tool:** up to 600 seconds, or this value if lower.

***

### Authentication

#### `microsoftAuthBroker`

enumDefault: autoSince 1.19367.0

**Microsoft 365 native sign-in broker.** How Microsoft 365 signs in. “auto”: OS identity broker, else browser. “disabled”: browser only. “required”: fails without the broker.

One of: `auto` (default), `disabled`, `required`

> [accordion] More detail
>
> The OS identity broker is Web Account Manager on Windows and the Company Portal SSO extension on macOS. Linux has no broker, so `required` is not supported there.
>
> With `required` the refresh token stays held by the broker.
>
> Update all devices first: an older version treats `required` as `disabled`, so it signs in through the browser.

***

#### `microsoftAuthDefaultAccount`

enumDefault: disabledSince 2.26454.0

**Microsoft 365 sign-in with the Windows account.** “enabled”: on Windows, connecting Microsoft 365 uses the work account already signed in to Windows. “disabled”: account picker.

One of: `enabled`, `disabled` (default)

> [accordion] More detail
>
> It needs both of these:
>
> * `microsoftAuthBroker` is not `disabled`.
> * The `tenantId` of the `microsoft365` entry in `managedMcpServers` is a tenant GUID, not `common`, `organizations` or `consumers`.
>
> Users still get the account picker in some cases, such as a failed silent sign-in or a guest or personal account. They also get it once they have disconnected Microsoft 365 on the device.
>
> Turning this off signs nobody out.

***

### Workspace

#### `strictPluginOnlyCustomization`

enum\[]Since 19.56994.0

**Block MCP servers from users’ and repositories’ Claude Code files.** Set to “mcp” to stop the MCP servers that users and repositories add to Claude Code. Plugins’ servers still run.

Any of: `skills`, `agents`, `hooks`, `mcp`

> [accordion] More detail
>
> Only `["mcp"]` has an effect: Claude Code connects no server from a repository's `.mcp.json` or sub-agent files, or from a user's Claude Code files. Servers that users add in this app still connect.
>
> A server in `managedMcpServers` does the same until January 6, 2027, at the earliest. Before then, update all devices to a version with this key, then set it.
>
> Claude Code managed settings usually win without `parentSettingsBehavior: merge`.

***

### Extensions

#### `isDesktopExtensionEnabled`

booleanDefault: falseSince 1.2581.0

**Allow desktop extensions.** Let Claude Desktop load desktop extensions (.dxt and .mcpb files). Unset: off in a third-party deployment, on otherwise.

> [accordion] More detail
>
> In a third-party deployment, turning this on loads extensions that are already installed. Users cannot install new ones.
>
> `false` also stops plugins' `.mcpb` bundles, your organization's own too. In a third-party deployment, leaving it unset does not stop them. Hooks still run, but cannot check actions through a stopped server. By default those actions go ahead.

***

#### `isDesktopExtensionSignatureRequired`

booleanDefault: falseSince 1.2581.0

**Require signed extensions.** Reject desktop extensions that are not signed by a trusted publisher.

> [accordion] More detail
>
> `true` stops every plugin's `.mcpb` bundle, signed ones too. Hooks still run, but cannot check actions through a stopped server. By default those actions go ahead.

***

## Telemetry & updates

### `deploymentOrganizationUuid`

stringSince 1.2581.0

**Organization UUID.** A UUID you generate. Tags telemetry so Anthropic support can find your events, and users’ local data is stored under it. Not used for auth.

[Admin Console](#the-works-with-column): Set automatically.

> [accordion] More detail
>
> If unset, the app uses the organization of your Anthropic sign-in, where the connection has one. Otherwise, local data is stored under a placeholder UUID shared with other unconfigured deployments. Telemetry is then tagged with a value the app derives from your connection settings, or with that placeholder.
>
> **Changing this value leaves data behind.** Sessions, skills and plugins stored under the previous value do not move to the new one.

***

### `disableEssentialTelemetry`

booleanDefault: falseSince 1.2581.0

**Block essential telemetry.** Crash, error, and performance reports to Anthropic.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/telemetry.md#essential-telemetry)

> [accordion] More detail
>
> Reports include **error messages and stack traces**, **the process that crashed**, **startup failure reasons**, **performance timings**, and **version/OS metadata**. This also stops the app's product-usage analytics and Claude Code's error reports. Reports carry a random install ID and organization ID (see `deploymentOrganizationUuid`).
>
> Reports can also include:
>
> * a few settings, such as the inference provider
> * a one-way digest of a session ID
>
> The app sends no memory dumps. With this on, it only logs crashes.

***

### `disableNonessentialTelemetry`

booleanDefault: falseSince 1.2581.0

**Block nonessential telemetry.** Product-usage analytics (no message content).

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/telemetry.md#non-essential-telemetry)

> [accordion] More detail
>
> The product-usage analytics come from the app and from Claude Code. Turning this on also stops Claude Code's error reports, its plugin auto-updates unless its settings allow them, and other nonessential requests to Anthropic.
>
> Applies only while the app runs in third-party mode. A user who chooses Claude.ai at sign-in can leave that mode. To prevent that, see `deploymentMode`.

***

### `disableNonessentialServices`

booleanDefault: falseSince 1.2581.0

**Block nonessential services.** Connector and site icons, hosted previews, MCP Apps widgets, Linux spellcheck, and GitLab and Gerrit status. Blocked widgets show an error.

> [accordion] More detail
>
> With this on:
>
> * Artifacts still render locally, without online videos.
> * Excel files in the Code tab preview only through Claude’s workspace (the local VM).
> * Spellcheck underlines are off on Linux.
> * The Code tab’s pull request bar stops updating or adding GitLab merge requests and Gerrit changes. GitHub pull requests still show. Claude Code may still check GitLab or Gerrit unless Block nonessential telemetry is on.
>
> Windows still downloads a dictionary for a language it cannot check natively.

***

### OTLP

#### `otlpEndpoint`

stringSince 1.2581.0

**OTLP endpoint.** Where OpenTelemetry logs and metrics are sent. Leave blank to disable.

> [accordion] More detail
>
> Code sessions on an SSH host or in WSL send to this collector too. Their telemetry includes `process.owner` (the OS login name on the computer that runs the app) and, unless `endUserAttribution` is off, `enduser.id`.
>
> An SSH host must be able to reach the address. If the address is a loopback address, sessions over SSH send nothing to it.

***

#### `otlpProtocol`

enumDefault: http/protobufSince 1.2581.0

**OTLP protocol.** Transport protocol for the OpenTelemetry exporters.

One of: `http/protobuf` (default), `http/json`, `grpc`

> [accordion] More detail
>
> With `grpc`, some exports still go over HTTP to the same endpoint, such as the app's own events.
>
> Choose `grpc` only if your collector also accepts OTLP/HTTP at that address. Otherwise keep `http/protobuf` and point `otlpEndpoint` at the collector's OTLP/HTTP receiver, usually port 4318.

***

#### `otlpHeaders`

object: name → valueSince 1.2581.0

**OTLP headers.** Static headers for routing and tenants only. No credentials here: use Collector authentication or the OTLP headers helper script.

***

#### `otlpAuthMode`

enumSince 1.30096.1

**Collector authentication.** inference-credential sends a user’s bearer-token inference credential to the collector. Use it only for a collector you operate.

One of: `none`, `inference-credential`

> [accordion] More detail
>
> The credential can also make model requests as the user. For a collector you do not operate, use `otlpHeadersHelper` with a credential that can only send telemetry.
>
> The collector must accept the credential as issued. Some credentials are never sent, such as an AWS profile, a Google credentials file or a Claude Console sign-in. Telemetry then exports without the header, so use `otlpHeadersHelper` instead.

***

#### `otlpHeadersHelper`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.30096.1

**OTLP headers helper script.** Full path to a helper script that prints collector headers as JSON. They take priority over OTLP headers and Collector authentication.

> [accordion] More detail
>
> The app runs it with no arguments. Sample output: `{"Authorization": "Bearer …"}`.
>
> Chats, tasks, and Code sessions run it again as tokens rotate. If it fails, they send no telemetry until it works.
>
> The app runs it once, at the start, for SSH and WSL sessions, and any that use `grpc` or a `.ps1` file. If that run fails, telemetry is sent without its headers. So are the app's own events. On Windows, use an `.exe`, `.cmd`, or `.bat` file.

***

#### `otlpResourceAttributes`

object: name → valueSince 1.5354.0

**Resource attributes.** Extra attributes to attach to every span, metric and log. An enduser.id set here takes priority over the signed-in user’s identity.

> [accordion] More detail
>
> `process.owner` (the OS login name) is always sent to your collector. Set it here to replace the value. A `service.name` set here applies to Code sessions only.

***

#### `usageTags`

object\[]

Beta (The feature that the key configures is in beta.)

Since 18.57950.0

**Tags.** Tags, such as client, that users add to projects and, if you allow it, chats and sessions. For your collector or model provider.

> [accordion] Child attributes (5)
>
> **name** `string` *required*
>
> Up to 64 letters, digits, dots, hyphens and underscores. The tag client is sent as claude.project.client, for chats and sessions too.
>
> **values** `string[]`
>
> Users pick one of these. If unset, they type any text.
>
> **required** `boolean`
>
> Users must fill in this tag to create a project.
>
> **chatsAndSessions** `enum` (default: off)
>
> Whether users can tag a chat or session outside a project.
>
> One of: `off` (default), `optional`, `required`
>
> **header** `string`
>
> If set, each model request that has the tag also carries its value in this header.
>
> > [accordion] More detail
> >
> > A request without the tag keeps the value that `inferenceCustomHeaders` gives the header. Code sessions that a launcher starts never send the tag in it.

***

#### `otlpDesktopLogLevel`

enumDefault: errorSince 1.9255.0

**Desktop telemetry export level.** Lowest level of the Claude Desktop application’s own events to export, separate from tasks and Code sessions. Unset: error.

One of: `off`, `error` (default), `warn`, `info`, `debug`

> [accordion] More detail
>
> Every level but `off` also sends `lam_vm_edr_extension_install_completed` each time the workspace VM reports that an endpoint security (EDR) package installed. Filter on the name to leave it out.
>
> At `off`, users also cannot rate Claude's responses.

***

#### `rateChatsEnabled`

booleanSince 20.10192.0

**Rate chats.** Let users rate Claude’s responses in the Claude tab and send that feedback to your collector.

> [accordion] More detail
>
> Each rating is sent as `custom3p_reply_rated` and names the user as other events do. What the user typed is sent whatever `otlpContentCapture` says.

***

#### `otlpContentCapture`

enum\[]Since 1.15962.0

**Content capture.** Content categories sent unredacted to your collector. `userPrompts` also sends Claude’s responses.

Any of: `userPrompts`, `assistantResponses`, `toolDetails`, `toolContent`, `rawApiBodies`

> [accordion] More detail
>
> * `userPrompts`: what users type, and Claude's responses
> * `assistantResponses`: Claude's responses
> * `toolDetails`: tool inputs, such as a web search query
> * `toolContent`: tool outputs, such as page text
> * `rawApiBodies`: request and response bodies
>
> To send prompts without responses, leave out `rawApiBodies`. Then set `OTEL_LOG_ASSISTANT_RESPONSES` to `0` in the `env` block of the highest-priority Claude Code managed settings, not a per-user Windows registry policy. Update all devices first: an older version still sends responses.
>
> Without `parentSettingsBehavior` set to `"merge"` in [those settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), Claude Code can drop Claude Desktop's restrictions.
>
> What users type in a rating is always sent.

***

#### `otlpTracesEnabled`

booleanSince 1.22209.0

**Export traces.** Also export OpenTelemetry traces to your collector.

> [accordion] More detail
>
> Has no effect without `otlpEndpoint`. With it set, this key alone decides whether tasks and Code sessions export traces. Unset or `false` keeps traces off even if a user's or a project's Claude Code settings, or managed settings, turn tracing on.

***

#### `otlpAttrMaxChars`

integerRange: 256–15,000,000Since 2.31226.0

**Telemetry attribute length limit.** Maximum length, in characters, of captured content such as a raw API body. Unset: 61,440 in tasks and Code sessions.

> [accordion] More detail
>
> In tasks and Code sessions it applies to model responses, tool content and raw API bodies, not to user prompts.
>
> A cut request body loses its newest messages. To capture whole bodies with `rawApiBodies`, set this just above your longest body, not at the maximum.
>
> Keep your collector's request size limit at a few times your longest body. A collector refuses an export over its limit, and every event in that export is lost.
>
> The Claude add-in for Microsoft 365 uses 4,000 when unset, and counts values above 32,000 as 32,000.

***

### Auto update

#### `disableAutoUpdates`

booleanDefault: falseSince 1.2581.0

**Block auto-updates.** Stop Claude Desktop from fetching updates entirely (no time limit). You’ll need to push new versions yourself.

> [accordion] More detail
>
> When you install a newer version while Claude is open, the app shows a restart notice in the sidebar. To have Claude restart by itself if nobody restarts it, use `installedUpdateEnforcementEnabled`.
>
> On Windows the notice covers installs from the MSIX package, not the Microsoft Store version or the .exe installer. The switch to the newer version may end the tasks of other users signed in on that device.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

#### `installedUpdateEnforcementEnabled`

booleanSince 3.6556.1

**Restart to apply installed updates.** With auto-updates blocked, Claude restarts itself to apply a newer version installed while it was open, and may stay closed.

> [accordion] More detail
>
> `installedUpdateEnforcementHours` sets the wait.
>
> * **Unset:** off in third-party deployments. Elsewhere it follows Anthropic's rollout, and `false` keeps it off.
> * **macOS:** outside third-party deployments, if the keychain is locked and the device is locked or idle, Claude closes instead of restarting.
> * **Windows:** Claude may not reopen, and other signed-in users' tasks may end.
> * If it stays closed, scheduled tasks and background work stop until a user opens it.

***

#### `installedUpdateEnforcementHours`

integerRange: 1–72Since 3.6556.1

**Installed-update enforcement window.** Hours before Claude restarts for a newer version installed while it was open. Unset: 72 hours, then when idle. A number skips the idle wait.

> [accordion] More detail
>
> Applies only while `disableAutoUpdates` is on and the restart is on (see `installedUpdateEnforcementEnabled`).
>
> * Only time with the app open and the device awake counts.
> * Idle means 10 minutes without input. Where the system reports no idle time (some Wayland sessions), an unset key never restarts: set a number.
> * The restart waits while Claude is mid-task on the device.
> * On macOS with no number set, it also waits up to 72 hours while the keychain is locked.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

#### `autoUpdaterEnforcementHours`

integerRange: 1–72Since 1.2581.0

**Auto-update enforcement window.** Hours before a downloaded update force-installs. Only applies when auto-updates are enabled. Blank = 72-hour default.

> [accordion] More detail
>
> * **Unset:** after 72 hours the app restarts once the device is idle for 10 minutes. On macOS it also waits up to 72 hours while the keychain is locked.
> * **Any number, even 72:** the app restarts when time is up, even if the user is active.
>
> Both wait while Claude is mid-task on the device or the update server doesn't answer. On macOS, outside third-party deployments, if the keychain is still locked and the device is locked or idle, Claude closes instead of restarting.
>
> An update usually installs sooner, after 10 minutes with no window in use or task running.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

#### `autoUpdaterIdleRestartHours`

integerRange: 1–72Since 18.57950.0

**Auto-update hold while Claude is in front.** Hours after download that a Claude window in front can hold back an update on an idle device. Unset: until the update force-installs.

> [accordion] More detail
>
> * Idle means 10 minutes without input, even if someone reads or presents.
> * A notification comes a minute before the restart. Input, device tasks, and unsaved work postpone it.
> * 1 means once idle, and 8 means after about 7 hours.
> * A number above `autoUpdaterEnforcementHours` has no effect.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

#### `updateViaUpdatesHost`

booleanDefault: falseSince 1.26832.0

**Check for updates on releases.claude.com.** Read the update feed from releases.claude.com so api.anthropic.com can stay blocked.

> [accordion] More detail
>
> The installer still downloads from `downloads.claude.ai`, so keep that host open.
>
> If an MDM profile sets `bootstrapUrl` to a `config.claude.com` URL and leaves `bootstrapEnabled` on, the app reads the feed from `releases.claude.com` whatever this key says. Turn this key on anyway: an older version reads the feed there only when the key is on.

***

#### `releaseChannel`

enumDefault: stableSince 3.1623.0

**Release channel.** On Stable, devices take each release as it rolls out. On Staggered, they update less often, usually a week or more behind. Unset: Stable.

One of: `stable` (default), `staggered`

> [accordion] More detail
>
> `staggered` usually updates on Thursdays and is typically 7 to 14 days behind `stable`.
>
> * Devices on `staggered` get features and fixes, security fixes included, later than devices on `stable`.
> * Write the value in lowercase. A value that cannot be read, such as `Stable`, is read as `staggered`.
> * Users who sign in to Claude.ai follow `stable`, unless their organization manages Claude Desktop from the Admin Console.
> * No effect on Linux or Microsoft Store installs.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

### Configuration updates

#### `relaunchEnforcementHours`

integerDefault: 24Range: 0–336Since 1.40609.0

**Configuration relaunch window.** Hours users can keep working after a configuration change that needs a restart. 0: restart required at once. Unset: 24 hours.

> [accordion] More detail
>
> When the time is up, a restart dialog blocks the app. The app then restarts by itself after 2 minutes with no activity and no running task.
>
> When an MDM profile that sets more than app-behavior keys first reaches a running app, the restart dialog can show with no countdown.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

#### `configRecheckIntervalMinutes`

integerDefault: 10Range: 2–30Since 1.46388.1

**Configuration re-check interval.** Minutes between the running app’s checks for a changed managed configuration. Blank = 10 minutes.

> [accordion] More detail
>
> A change that needs a restart starts the `relaunchEnforcementHours` countdown.
>
> In an MDM profile of only app-behavior keys, the app ignores user or server values that could undo this key. Set any you use in MDM. [See which](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

***

#### `disableLocalConfigCache`

booleanDefault: false

Admin Console only (Only the Enterprise Admin Console can set the key. Claude Desktop ignores it in an MDM profile, in the local configuration file and in a bootstrap server's response.)

Since 2.7032.0

**Keep only your organization ID and restrictions on disk.** Between launches, keep on disk only your organization ID and restrictions, not its name or anything you have allowed.

> [accordion] More detail
>
> While this is on, the app's crash reporting does not start on these devices. Error stack traces and performance timings still leave these devices unless `disableEssentialTelemetry` is on.
>
> An earlier copy is cut down at the next launch that reaches the Admin Console.
>
> Only the Admin Console can set this key. A value from an MDM profile or a bootstrap server is ignored.

***

## Limits

### Session retention

#### `chatSessionRetentionDays`

integerRange: 1–3,650Since 1.52386.0

**Chat retention period.** Delete chats, with their files, after this many days without activity. Unset: no deletion. Projects and memory stay.

> [accordion] More detail
>
> Applies only in third-party mode. Deletion can start soon after the app gets the period. Pinned sessions go too. Opening a session or a project counts as use, except in older versions of the app.
>
> It keeps, for example:
>
> * sessions running or on screen in the active window
> * chats and tasks of a project used in the period or with a scheduled task on
> * that task's runs too, but only while the project coordinator is on and can run
> * sessions under another computer login or organization ID
> * unlisted background tasks
> * a task's artifacts
>
> An unreadable value deletes nothing.
>
> To exempt people, set all three periods to 3650 days in their configuration.

***

#### `taskSessionRetentionDays`

integerRange: 1–3,650Since 1.52386.0

Before Claude Desktop 19.28495.0, this key's name is `coworkSessionRetentionDays`. Later versions read both names.

**Task retention period.** Delete tasks, with their uploads and outputs, after this many days without activity. Unset: no deletion. Projects and memory stay.

> [accordion] More detail
>
> Applies only in third-party mode. Deletion can start soon after the app gets the period. Pinned sessions go too. Opening a session or a project counts as use, except in older versions of the app.
>
> It keeps, for example:
>
> * sessions running or on screen in the active window
> * chats and tasks of a project used in the period or with a scheduled task on
> * that task's runs too, but only while the project coordinator is on and can run
> * sessions under another computer login or organization ID
> * unlisted background tasks
> * a task's artifacts
>
> An unreadable value deletes nothing.
>
> To exempt people, set all three periods to 3650 days in their configuration.

***

#### `codeSessionRetentionDays`

integerRange: 1–3,650Since 1.52386.0

**Code retention period.** Delete Code sessions and conversations after this many idle days. Unset: the app deletes none. Uncommitted work in a chosen folder is kept.

> [accordion] More detail
>
> Applies only in third-party mode. Deletion can start soon after the app gets the period. Pinned sessions go too. Opening a session counts as use.
>
> `cleanupPeriodDays` in Claude Code's managed settings, or under 2 in a user's own, can delete conversations sooner, even if this is unset. An unchanged worktree goes with its Git-ignored files.
>
> It keeps, for example:
>
> * sessions running or on screen
> * sessions under another computer login or organization ID
> * SSH and WSL sessions, unless a setting adds them
> * prompt history and shell snapshots
>
> An unreadable value deletes nothing.
>
> To exempt people, set all three periods to 3650 days in their configuration.

***

#### `codeSessionRetentionIncludeSshAndWsl`

booleanSince 18.19841.0

**Delete idle SSH and WSL Code sessions.** Permanently delete SSH and WSL Code sessions idle for the Code retention period plus 7 days. May end idle Claude Code on SSH hosts.

> [accordion] More detail
>
> Needs `codeSessionRetentionDays` set.
>
> * Expired sessions go at once. Host and WSL files stay, transcripts too. If the host has none, the conversation is gone.
> * On a connected host, the app first ends idle Claude Code, as far as it can tell, with work it cannot see.
> * Known work (background commands, queued messages) or being unable to end it delays this, usually to the period plus 37 days. Then it is stopped or lost. Claude Code may still run.

***

### Token limits

#### `inferenceMaxTokensPerWindow`

integerRange: 1 or moreSince 1.2581.0

**Max tokens per window.** Caps each user’s input and output tokens per window. Cached tokens do not count, so it does not cap your bill. Unset: no limit.

> [accordion] More detail
>
> Has no effect unless `inferenceTokenWindowHours` is also set. A user with two devices can have a separate count on each. With `otlpEndpoint` set and `otlpDesktopLogLevel` not `off`, a device on which the limit stops Claude sends `custom3p_token_limit_reached` to your collector, which can alert an admin.

***

#### `inferenceTokenWindowHours`

integerRange: 1–720Since 1.2581.0

**Token cap window.** Length of each token cap window, in hours. The count resets to zero when a window ends.

> [accordion] More detail
>
> Used with `inferenceMaxTokensPerWindow`. Each user's window starts the first time they use the app after their previous window ends. So 24 hours does not mean midnight to midnight.

***

#### `inferenceTokenWarningPercent`

integerRange: 1–100Since 4.29.0

**Token limit warning.** Warn users once they have used this percent of their token limit. Unset: 75. At 100, the only warning comes at the limit.

> [accordion] More detail
>
> Has no effect unless `inferenceMaxTokensPerWindow` and `inferenceTokenWindowHours` are both set.
>
> Usage is counted each time Claude finishes a reply. One long-running request can reach the limit before the warning appears.

***

## Appearance

### `endUserAttribution`

booleanSince 1.25927.0

**End-user attribution.** Show the signed-in user’s identity in the app, add it to Claude’s system prompt, and send it to your OpenTelemetry collector as enduser.id.

> [accordion] More detail
>
> The identity comes from the user's sign-in, or is the OS login name when sign-in gives none. A static `enduser.id` in `otlpResourceAttributes` takes priority in telemetry, and is sent even when this setting is off.
>
> The `process.owner` attribute (the OS login name) is always sent. To replace it, set a static `process.owner` in `otlpResourceAttributes`.

***

### `deploymentDisplayName`

stringSince 1.24012.0

**Deployment display name.** The name users see for your organization, for example in the sidebar and announcements. Unset: the inference provider’s name, or none.

[Admin Console](#the-works-with-column): Set automatically.

***

### `deploymentDisplaySubtitle`

stringSince 1.24012.0

**Deployment display subtitle.** Optional detail shown after the deployment display name in the account-menu header.

[Admin Console](#the-works-with-column): Not available.

***

### `deploymentLogo`

stringSince 5.11492.0

**Deployment logo.** A logo at the app’s bottom left, in place of the user’s initials, and in announcements. In Setup, choose an image. Unset: no logo.

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> * **Form:** `data:image/png;base64,` and then the file's base64 text. Line breaks are ignored. A web address is not read.
> * **Size:** up to 32,768 characters, a file of about 24 KB, and 1,024 pixels a side.
> * **Shape:** a picture that is not square is cropped.
> * **MDM:** alone in a profile, or with app-behavior keys only, it leaves settings from other sources in force. Such a profile has the costs listed under `organizationAnnouncement`: read them first.

***

### `disableConfigDeprecationWarnings`

booleanSince 1.40609.0

**Hide configuration deprecation warnings.** Hide the in-app warning that your configuration uses a deprecated field. A final reminder still shows in the 24 hours before the cut-off.

***

### `organizationAnnouncement`

objectSince 5.1231.0

**Organization announcement.** Shows everyone one message from your organization, which each person can close. Off unless set.

> [accordion] More detail
>
> It is signed “From” and your `deploymentDisplayName`, or “From your organization”.
>
> * **Shown again:** without an `id`, when `title` or `body` changes. With one, only when the `id` changes.
> * **Links:** write `[words](address)`, with an `http` or `https` address.
> * **Invalid or too long text:** nothing is shown, and the log says why.
> * **MDM:** alone in a profile, or with app-behavior keys only, it keeps other settings and wins over the console's message. Update all devices first. A first profile blocks WSL (see `disableWslSessions`). Over a Setup configuration it also takes Code's shell offline on macOS and Linux until Setup sets `allowedEgressHosts`.
> * **Admin Console:** a group's message keeps the organization's `id` and `placement` unless it sets its own.

> [accordion] Child attributes (4)
>
> **title** `string` *required*
>
> One line of plain text, up to 80 characters.
>
> **body** `string` *required*
>
> Markdown: paragraphs, bold, lists and links. Anything else shows as plain text or is left out. Up to 1,000 characters.
>
> **placement** `enum` (default: inline)
>
> A card on the start screens of Claude and Code, or a dialog over the whole window. Unset: the card.
>
> One of: `inline` (default), `modal`
>
> **id** `string`
>
> Optional. With an ID, people who closed the message see it again only when the ID changes.

***

### `banner`

objectSince 1.7196.0

**Organization banner.** A persistent banner across the top of the app window after sign-in.

> [accordion] Child attributes (5)
>
> **enabled** `boolean`
>
> Turns the banner on. When false or unset, the other banner fields are ignored.
>
> **text** `string`
>
> Single line, truncated on overflow. Maximum 200 characters.
>
> **backgroundColor** `string` (default: #F5F5F5)
>
> Six-digit hex (#RRGGBB). Applied exactly as configured; not theme-adapted.
>
> **textColor** `string` (default: #000000)
>
> Six-digit hex (#RRGGBB). Applied exactly as configured; not theme-adapted.
>
> **linkUrl** `string`
>
> Optional HTTPS URL. The banner text becomes a link when set.

***

### `sessionStatusLine`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 4.4212.0

**Status line.** Claude runs this program and shows the first line it prints above the message box. Off unless set.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/status-line.md)

> [accordion] More detail
>
> * **Runs:** on the user's device, as the signed-in user. When: a session opens, a turn ends or its result arrives, the app regains focus or the model changes.
> * **Input:** one JSON line on standard input: `{"session_id": "…", "model": {"id": "…", "display_name": "…"}, "cost": {"total_cost_usd": 1.24}}`. `cost` holds only the session's estimated cost in USD, while `inferenceModelPricingEnabled` is on, and is for display only. Fields with no value are left out, so no `cost` means no estimate, not 0. Do not build a file path from these values.
> * **Output:** Claude shows the first non-empty line, up to 200 characters. ANSI codes 31 to 36 and 91 to 96 set the color.
> * **Limits:** 10 seconds and 64 KiB of output. Past either, Claude stops the program.

> [accordion] Child attributes (2)
>
> **command** `string` *required*
>
> Full local path to the program or executable script.
>
> > [accordion] More detail
> >
> > Users must not be able to change the file.
> >
> > * **macOS and Linux:** a program, or an executable script that starts with `#!`. The file and every parent folder must be owned by root and not writable by group or others. It cannot be under `/home`, `/net` or `/Volumes`.
> > * **Windows:** an `.exe`, `.ps1`, `.cmd` or `.bat` file. It must be under a Program Files folder on the Windows drive.
> >
> > Otherwise it does not run, and the log says why.
> >
> > Claude does not check the interpreter on a `#!` line, so keep that out of users' reach too. An interpreter can also load code from the user's folders. Start Python isolated (for example `#!/usr/bin/python3 -I`) or use a compiled program.
>
> **platformOverrides** `object`
>
> Set a different program for Windows, macOS or Linux. Devices on a system you leave out run the setting’s own program.
>
> > [accordion] More detail
> >
> > Under `win32`, `darwin` or `linux`, give that operating system's `command`. Set the setting's own `command` too, even if all three systems have one.
> >
> > * A path under `win32` starts with a drive letter. A path under `darwin` or `linux` has no drive letter and no backslash.
> > * A path in the wrong form, or an unknown name such as `windows`, turns the status line off on every operating system.
> > * An older version rejects the whole setting if this is present, and shows no status line. Add it only after all devices are updated.
> > * In the Admin Console, a group that sets only `command` keeps the organization's programs here, and devices on those systems run them, not the group's. To change one, also set that system's `command` in the group.
>
> > [accordion] Child attributes (3)
> >
> > **platformOverrides.win32** `object: name → value`
> >
> > On Windows, Claude runs this program in place of the program above.
> >
> > **platformOverrides.darwin** `object: name → value`
> >
> > On macOS, Claude runs this program in place of the program above.
> >
> > **platformOverrides.linux** `object: name → value`
> >
> > On Linux, Claude runs this program in place of the program above.

***

### Feature discovery

#### `disableFeatureDiscovery`

booleanDefault: falseSince 1.21459.0

**Hide feature announcements.** Hide unprompted feature announcements: the “What’s new” nudge after an update and new-feature tips. Users can still open release notes.

> [accordion] More detail
>
> In Claude Desktop, this also skips the first-start question about a new user's role, and the guided setup of plugins and connectors that follows it. Users can still start the guided setup with `/setup-claude`.

***

## Plugins

### `allowedPluginMarketplaces`

object\[]Since 1.17377.1

**Plugin marketplaces.** Git repositories or hosted marketplace.json files shown as plugin marketplaces on Claude Desktop’s Plugins page.

> [accordion] Child attributes
>
> **expectedName** `string`
>
> Rejects the marketplace if its manifest name differs.
>
> > [accordion] More detail
> >
> > Also use it to move a marketplace. A change to an entry's `url`, `repo` or `path` (not `ref`) counts as removing the marketplace, which uninstalls the plugins that users installed from it.
> >
> > To avoid that, set the new entry's `expectedName` to the old marketplace's manifest name, in the same change that removes the old entry. Match the letter case and leave it set. Plugins that the new marketplace holds under the same names then normally stay installed. [Move a marketplace to a new source](https://claude.com/docs/third-party/claude-desktop/extensions.md#move-a-marketplace-to-a-new-source) lists the exceptions.
>
> **installationPreference** `enum`
>
> Whether users install plugins themselves or get them automatically.
>
> One of: `available`, `auto_install`, `required`, `by_plugin`
>
> > [accordion] More detail
> >
> > * **Available** (default): users add plugins.
> > * **Added by default** (`auto_install`): installs them, later ones too. A removed one stays removed.
> > * **Required**: reinstalls at every sync.
> > * **Set for each plugin** (`by_plugin`): in `plugins`.
> >
> > On a public host, `auto_install` and `required` need a pin: a full commit SHA in `ref`, or `manifestSha256` for `url`. Private repositories with a credential need none, nor do four that Anthropic curates, with no `ref`.
>
> **plugins** `object: name → value`
>
> Sets Installation for single plugins. Use \* as the name for all the others.
>
> > [accordion] More detail
> >
> > Works only with `installationPreference` at `by_plugin`. Otherwise the entry is dropped.
> >
> > Use the names in `marketplace.json`, capitals included. Values: `available`, `auto_install`, `required`, and `not_available`, which hides a plugin and stops it for users who have it. Plugins that no name or `*` covers are available, unless your own server marks them.
> >
> > Update all devices first: an older version adds no plugins and keeps those it has.
>
> **credentialHelper** `string`
>
> Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)
>
> Executable that prints the access token to send.
>
> > [accordion] More detail
> >
> > The helper script prints a token. It is sent as the Git password for user `x-access-token`, which GitHub, GitLab and Azure DevOps accept. For `url` sources it is sent as `Authorization: Bearer`.
> >
> > [Marketplace credentials](https://claude.com/docs/third-party/claude-desktop/extensions.md#marketplace-credentials) lists other forms, for hosts that need a username or for custom HTTP headers.
>
> > [tab] github
> >
> > Applies when `source` is `github`. The in-app configuration window calls it **GitHub**.
> >
> > **source** `string` *required*
> >
> > Where the marketplace comes from: a GitHub repository (set repo), a Git remote (set url) or a hosted marketplace.json file (set url).
> >
> > Must be: `github`
> >
> > **repo** `string` *required*
> >
> > GitHub repository in owner/repo form. Case-insensitive.
> >
> > **ref** `string`
> >
> > Commit SHA, branch, or tag. Leave empty to follow the default branch. Some automatic installs need a full SHA.
> >
> > **path** `string`
> >
> > Folder within the repository that contains the marketplace, when it isn’t at the root.
> >
> > **credentialKind** `enum`
> >
> > Sent with a fetch: nothing (unset), the user’s Git credential, a helper script’s output, or the gateway or bootstrap credential (url only).
> >
> > One of: `anonymous`, `userGit`, `credentialHelper`
>
> > [tab] git
> >
> > Applies when `source` is `git`. The in-app configuration window calls it **Git URL**.
> >
> > **source** `string` *required*
> >
> > Where the marketplace comes from: a GitHub repository (set repo), a Git remote (set url) or a hosted marketplace.json file (set url).
> >
> > Must be: `git`
> >
> > **url** `string` *required*
> >
> > HTTPS Git remote of the marketplace repository (git), or direct HTTPS URL of a hosted marketplace.json file (url).
> >
> > > [accordion] More detail
> > >
> > > For a `url` source, `marketplace.json` lists each plugin as an `archive`: a zip `url` plus its `sha256`. [Host the marketplace over HTTPS](https://claude.com/docs/third-party/claude-desktop/extensions.md#host-the-marketplace-over-https-instead-of-git) has an example.
> > >
> > > * Archives must be on the same origin as the manifest. Open that host on your firewall. A credential is sent only to it.
> > > * With `credentialKind` set to `inferenceCredential`, the manifest must be on your gateway's or bootstrap server's origin.
> >
> > **ref** `string`
> >
> > Commit SHA, branch, or tag. Leave empty to follow the default branch. Some automatic installs need a full SHA.
> >
> > **path** `string`
> >
> > Folder within the repository that contains the marketplace, when it isn’t at the root.
> >
> > **credentialKind** `enum`
> >
> > Sent with a fetch: nothing (unset), the user’s Git credential, a helper script’s output, or the gateway or bootstrap credential (url only).
> >
> > One of: `anonymous`, `userGit`, `credentialHelper`
>
> > [tab] url
> >
> > Applies when `source` is `url`. The in-app configuration window calls it **Marketplace URL**.
> >
> > **source** `string` *required*
> >
> > Where the marketplace comes from: a GitHub repository (set repo), a Git remote (set url) or a hosted marketplace.json file (set url).
> >
> > Must be: `url`
> >
> > **url** `string` *required*
> >
> > HTTPS Git remote of the marketplace repository (git), or direct HTTPS URL of a hosted marketplace.json file (url).
> >
> > > [accordion] More detail
> > >
> > > For a `url` source, `marketplace.json` lists each plugin as an `archive`: a zip `url` plus its `sha256`. [Host the marketplace over HTTPS](https://claude.com/docs/third-party/claude-desktop/extensions.md#host-the-marketplace-over-https-instead-of-git) has an example.
> > >
> > > * Archives must be on the same origin as the manifest. Open that host on your firewall. A credential is sent only to it.
> > > * With `credentialKind` set to `inferenceCredential`, the manifest must be on your gateway's or bootstrap server's origin.
> >
> > **manifestSha256** `string`
> >
> > SHA-256 of the marketplace.json to accept (url sources). Any other file is refused. Public hosts need it to install automatically.
> >
> > **credentialKind** `enum`
> >
> > Sent with a fetch: nothing (unset), the user’s Git credential, a helper script’s output, or the gateway or bootstrap credential (url only).
> >
> > One of: `anonymous`, `userGit`, `credentialHelper`, `inferenceCredential`

***

### `orgPluginSettings`

object\[]Since 1.8089.0

**Organization plugin settings.** Locks tool permissions on the MCP servers that plugins provide.

> [accordion] More detail
>
> * If a `managedMcpServers` entry is for the same server (same URL, otherwise same name), the entry here is ignored. Put the locks in that entry's `toolPolicy`. On an operating system where that local (`stdio`) entry has no `command`, the entry here applies.
> * Update all devices first: an older version ignores this list and enforces no locks.
> * Claude Code managed settings usually win without `parentSettingsBehavior: merge`.

> [accordion] Child attributes (2)
>
> **serverName** `string` *required*
>
> Name of the plugin-delivered MCP server this policy applies to, as the plugin declares it, capitals included.
>
> **tools** `object[]`
>
> Per-tool approval locks for this server. A plugin’s own code can call a tool with no lock here without approval.
>
> > [accordion] Child attributes (2)
> >
> > **tools.toolName** `string` *required*
> >
> > MCP tool name as the server reports it.
> >
> > **tools.permission** `enum` *required*
> >
> > Locks approval for this tool. Both “ask” and “blocked” stop plugins’ own calls, except to SSH hosts. Hooks differ: some need “allow”.
> >
> > One of: `allow`, `ask`, `blocked`
> >
> > > [accordion] More detail
> > >
> > > `blocked` stops an `mcp_tool` hook's call to a server that the app serves itself, such as most servers in the org-plugins folder. In SSH sessions, `ask` or no entry can stop it. In local sessions, neither stops it on any plugin server. No value stops a hook's call to an SSH host's server or a plugin server that Claude Code runs. What a stopped hook guards can still run.
> > >
> > > On a plugin server that Claude Code runs, `allow` removes the prompt only in the Claude tab, in Manual mode. It covers that name in every plugin from `allowedPluginMarketplaces`, at any address that `allowedPluginMcpServers` admits. A wildcard `ask` or `blocked` outranks it. Users are still asked in Code, and where a device's own Claude Code settings replace the plugin server lists.

***

## Source

### Bootstrap

#### `bootstrapEnabled`

booleanDefault: true

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.10628.0

**Use bootstrap config.** Fetch and apply settings from the bootstrap config URL at launch. Turn off to keep the URL saved but skip the fetch.

[Admin Console](#the-works-with-column): Not available.

***

#### `bootstrapUrl`

string

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.10628.0

**Bootstrap config URL.** HTTPS endpoint that returns a per-user JSON config overlay. Values from the response override local settings and become read-only.

[Admin Console](#the-works-with-column): Not available.

***

#### `bootstrapOidc`

object

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.10628.0

**Bootstrap OIDC parameters.** Your organization’s OpenID Connect identity provider. The user’s token from a browser sign-in is sent as Bearer to the bootstrap server.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> When unset, the bootstrap sign-in uses a device code on the bootstrap server's own origin.
>
> In an MDM profile, write this key as one JSON string. Separate values such as `bootstrapOidc.clientId` do not work: the app silently uses the device-code sign-in instead.

> [accordion] Child attributes (8)
>
> **clientId** `string` *required*
>
> OAuth client ID of the desktop app registration at your identity provider (public client, PKCE).
>
> **issuer** `string`
>
> HTTPS issuer with OIDC discovery. Set this, or set the authorization and token URLs instead.
>
> > [accordion] More detail
> >
> > Enter your identity provider's discovery URL without `/.well-known/openid-configuration`. End it with a slash if the `issuer` value in the discovery document ends with a slash.
>
> **authorizationUrl** `string`
>
> HTTPS authorization endpoint. Used with the token URL when no issuer is set.
>
> **tokenUrl** `string`
>
> HTTPS token endpoint. Used with the authorization URL when no issuer is set.
>
> **scopes** `string`
>
> Space-separated; the token’s audience must match what your bootstrap server validates.
>
> **redirectPort** `integer`
>
> Fixed loopback port for the sign-in redirect. Leave unset to use a free port each time.
>
> > [accordion] More detail
> >
> > Leave unset for Entra ID, which accepts any loopback port. Set it for an identity provider that requires an exact port match, such as Okta. Register `http://127.0.0.1:<port>/callback` there, or `http://localhost:<port>/callback` if `redirectHost` is `localhost`.
>
> **redirectHost** `enum`
>
> Use localhost only if your IdP’s registered redirect URI specifies it.
>
> One of: `127.0.0.1`, `localhost`
>
> **additionalRedirectReferrerHosts** `string`
>
> Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
>
> > [accordion] More detail
> >
> > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.

***

#### `bootstrapHeaders`

object: name → value

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.32885.1

**Bootstrap request headers.** HTTP headers sent on every bootstrap config fetch. Use this instead of embedding user:pass@ in the URL.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> If `bootstrapOidc` is unset, the app treats these headers as sufficient authentication and requires no per-user sign-in for the bootstrap fetch.
>
> These headers, and those of `bootstrapHeadersHelper`, also go to a plugin marketplace on this server's own origin, if its `allowedPluginMarketplaces` entry sets `credentialKind: "inferenceCredential"`.
>
> Header values are masked in diagnostics and telemetry.

***

#### `bootstrapHeadersHelper`

string

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.32885.1

**Bootstrap headers helper script.** Absolute path to an executable that prints a JSON object of bootstrap request headers. Merged over the static headers; the helper wins.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> Example output: `{"Authorization": "Bearer …"}`. The app runs the helper script with no arguments and reuses its output for a few minutes.
>
> If `bootstrapOidc` is unset, the app treats these headers as sufficient authentication and requires no per-user sign-in for the bootstrap fetch. If a per-user sign-in also runs, its token takes priority for the `Authorization` header.

***

#### `trustBootstrapDelivery`

boolean

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.26832.0

**Trust bootstrap-delivered settings.** Skip the consent prompt for what the bootstrap server delivers. Unset: skipped only if machine-wide device management set its URL.

[Guide for this setting](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent)

[Admin Console](#the-works-with-column): Not available.

> [accordion] More detail
>
> The prompt covers settings such as sign-in addresses, inference endpoints, helper scripts, and connectors.
>
> If a machine-wide device management profile sets `bootstrapUrl`, users are asked only if this key is `false`.

***

## Labels and badges

### Entry labels

The labels under a key start with its type and, where one is recorded, its default, and end with the Claude Desktop version that added the key. Between those, a label appears only where the key differs from most keys.

* **No MDM only or Admin Console only label**: You can set the key in an MDM profile or the local configuration file, or return it from a bootstrap server.
* **MDM only**: You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either. [Read more](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#response-schema).
* **Admin Console only**: Only the Enterprise Admin Console can set the key. Claude Desktop ignores it in an MDM profile, in the local configuration file and in a bootstrap server's response. [Read more](https://claude.com/docs/third-party/claude-desktop/admin-console.md).
* **Beta**: The feature that the key configures is in beta.
* **Deprecated**: On third-party deployments Claude Desktop no longer reads the key and ignores any value set for it. Remove it from your configuration.
* **Consent required**: A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval. [Read more](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent).
* **Origin-pinned**: A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console. [Read more](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#origin-pinning).
* **required**: The object or list entry that holds this field is not valid without it. Depending on the key, Claude Desktop then drops that entry alone, treats the key as unset, or applies a restrictive value in its place.

### The Works with column

Unless a label in its entry says otherwise, a key can be set in an MDM profile or the local configuration file, or returned from a bootstrap server. A badge marks another kind of deployment that the key also works with.

* **Admin Console**: The key takes effect where your organization manages Claude Desktop from the Enterprise Admin Console. [Read more](https://claude.com/docs/third-party/claude-desktop/admin-console.md).

  * **No hover text**: The hosted configuration can hold the key. Set it on the console's pages or, where no page has a field for it, by importing a configuration file or through the Admin API.
  * **Set automatically** on hover and in the key's entry: Anthropic fills the key in from your organization's own settings, such as its name or its built-in browser settings, each time an app downloads the configuration. A value written for the key in the hosted configuration has no effect.
  * **No badge**, and **Not available** in the key's entry: The hosted configuration can't hold the key, so you can't set it from the console.

  The hosted configuration refuses some values of keys that it can hold, for example an API key or token in a request header, and the Claude API as the inference provider. On a device that also has an MDM profile, the app still reads a few keys from the profile, for example the network proxy keys, which the console can't set. The Enterprise Admin Console guide lists them.

## Guides

* [Configuration implementation](https://claude.com/docs/third-party/claude-desktop/configuration-format.md): how configuration differs between a device's own configuration and the Enterprise Admin Console, and how to write each value type.
* [Configuration changelog](https://claude.com/docs/third-party/claude-desktop/configuration-changelog.md): the desktop release each key first appeared in.
* [Recommended security profiles](https://claude.com/docs/third-party/claude-desktop/security-profiles.md): the Standard, Restricted, and Locked down example configurations.
* [Models and effort levels](https://claude.com/docs/third-party/claude-desktop/models.md): how the keys under **Models** work together.
* [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#how-unified-claude-interacts-with-other-settings): how `desktopHome` overrides `chatTabEnabled`, `chatAdvancedFileAnalysisEnabled`, and `coworkTabEnabled`.
* [Automatic deletion of idle sessions](https://claude.com/docs/third-party/claude-desktop/data-storage.md#automatic-deletion-of-idle-sessions): which key under **Session retention** covers a conversation started from the home screen.
* [Skill scanning](https://claude.com/docs/third-party/claude-desktop/extensions.md#skill-scanning): what `skillScanningEnabled` turns on, which model runs a scan, and what users and your collector see.
* [Status line](https://claude.com/docs/third-party/claude-desktop/status-line.md): where to install the program that `sessionStatusLine` runs, what the program receives, and what it can print.

### Earlier names of six keys

Before Claude Desktop 19.28495.0, use the earlier names of these six keys. Later versions read both names, and the earlier names have no end date. The diagnostic report shows the earlier names.

| Key | Earlier name |
| - | - |
| `allowedEgressHosts` | `coworkEgressAllowedHosts` |
| `taskSessionRetentionDays` | `coworkSessionRetentionDays` |
| `workspaceVmDiskSizeGB` | `coworkVmDiskSizeGB` |
| `workspaceVmIpv6Enabled` | `coworkVmIpv6Enabled` |
| `workspaceVmEdrPackagePath` | `coworkEDRIntegration` |
| `workspaceVmEdrVendorId` | `coworkEDRIntegrationVendor` |

* **Devices on an earlier version**: update every device before you change to a newer name. An earlier version leaves the setting unset, and [can turn off other settings too](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize).
* **Both names in one source**: Claude Desktop uses the newer name's value, unless that value is blank. A macOS or Windows export from the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) can hold a setting under both names. If you edit the exported file, keep both values the same.
* **Claude apps gateway**: if a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) serves your Claude Desktop settings, use the earlier names there, because the gateway passes a newer name on without checking its value.

### Tool permissions for managed MCP servers

Each [`managedMcpServers`](#managedmcpservers) entry can carry a `toolPolicy` that sets the approval state per tool, by the tool's name as the server lists it. A `toolPolicy` takes these values:

* `"allow"`: in tasks, the tool runs without an approval prompt, except that some of a built-in server's [irreversible actions](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#approvals-for-built-in-tools) need an `"allow"` under the tool's exact name.
  * In Claude Desktop 19.39161.1 or later, when a task runs in Auto mode, GitHub's irreversible actions don't need that entry: the safety classifier decides on them, and the user sees no prompt, as [Write tools in Auto mode](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#write-tools-in-auto-mode) describes.
  * In local Code sessions and Code sessions on an SSH host, `"allow"` doesn't pre-approve the tool, so the user can see an approval prompt for it.
  * For a server that a plugin provides, see [Set tool permissions for a plugin server](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#set-tool-permissions-for-a-plugin-server).
* `"ask"`: every call that Claude makes needs approval; the prompt offers no approval that lasts for the session or longer. A plugin's [hook](https://claude.com/docs/third-party/claude-desktop/extensions.md#plugin-hooks) can answer the approval prompt in the user's place. To run only the hooks that your Claude Code managed settings provide, see [Turn off user hooks](https://claude.com/docs/third-party/claude-desktop/extensions.md#turn-off-user-hooks).
* `"blocked"`: the tool is removed from Claude's session; connector settings show it as blocked by your organization.

Managed policies take precedence over user grants, and enforcement happens in the desktop host process, not only in the prompt UI. See the [`managedMcpServers` reference](#managedmcpservers) for wildcard matching, precedence rules, and built-in connector defaults.

A deny-by-default posture, `"*": "blocked"` plus exact `"allow"` entries for approved tools, is supported, including in Code sessions. A deny-by-default posture doesn't work on a [marketplace plugin's own server](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#set-tool-permissions-for-a-plugin-server), where the wildcard `"blocked"` outranks an exact `"allow"`.

> [!WARNING]
>
> Approval prompts, and the safety classifier's review in **Auto mode**, cover calls that Claude makes. Claude Code gives neither to a call from a [mod](https://claude.com/docs/third-party/claude-desktop/code-mods.md#what-a-mod-can-do-without-approval), which is code that a plugin runs inside Claude Code. A mod's call to a tool with no policy entry, or to one set to `"allow"`, can run without the user's approval. To stop a mod's own calls to a tool, set it to `"ask"` or `"blocked"`.

#### Tool permissions in Auto mode

In [**Auto**](#automodeenabled) mode in the Claude tab, a safety classifier still reviews calls to a tool set to `"allow"`, and can block them. See [Run vetted connector tools without classifier review](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#run-vetted-connector-tools-without-classifier-review). In a task or scheduled run that Claude Desktop has switched to **Manual**, for example because the task's model doesn't support Auto mode, `"allow"` still applies with no classifier review.

In [**Auto**](#automodeenabled) mode in the Claude tab on macOS and Linux, the safety classifier, not a prompt, decides whether three of Claude's own actions go ahead. They are saving a skill, opening a folder by its path, and creating, changing, or deleting a scheduled task. A scheduled run still asks before it creates, changes, or deletes a scheduled task. In Claude Desktop 20.12914.0 or later, the classifier, not a prompt, also decides whether Claude can start one of the user's scheduled tasks right away, and whether a scheduled run can pause its own task. Your `"ask"` and `"blocked"` policies still apply.

#### Tools with no policy entry

Claude's calls to a tool with no policy entry stay under the user's control, though built-in connectors apply default policies to some tools, and the [built-in web search](https://claude.com/docs/third-party/claude-desktop/web-tools.md#built-in-web-search) and [some read-only tools](#read-only-tools-that-run-without-a-prompt) run without a prompt in the Claude tab. For other tools, outside [**Auto mode**](#automodeenabled) and bypass permissions mode, the user is prompted for the call and can approve once, approve for the rest of the task (offered for tools that can modify data), or grant a standing approval unless [`mcpPersistentAlwaysAllowEnabled`](#mcppersistentalwaysallowenabled) is `false`.

In Claude Desktop 20.12914.0 or later, where Auto mode is available, users can also set a tool to **Always ask** on the server's page. Claude then asks before each call to the tool, also in Auto mode and in bypass permissions mode. A scheduled run that calls the tool waits for the user, unless the user has allowed the tool for that task.

To end standing approvals only for tools that their server doesn't mark as read-only, in the Claude tab, set [`mcpWriteToolsAlwaysAllowEnabled`](#mcpwritetoolsalwaysallowenabled) to `false`, which requires Claude Desktop 19.9903.0 or later. The user can still approve such a tool for the rest of the task. The key doesn't cover the runs of scheduled tasks, local Code sessions, or a tool that your `toolPolicy` sets to `"allow"`. For Code sessions on an SSH host, see [Saved approvals for MCP tools](https://claude.com/docs/third-party/claude-desktop/code-keys.md#saved-approvals-for-mcp-tools). In Claude Desktop 20.12914.0 or later, the key also covers the [built-in Microsoft 365 connector's write tools](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-that-last-for-write-tools) in local Code sessions. In **Auto mode**, the key adds no prompt, and the safety classifier still decides.

#### Read-only tools that run without a prompt

In Claude Desktop 20.3155.0 or later, Claude uses some read-only tools without asking the user in tasks, chats, and scheduled tasks in the Claude tab. This applies to a tool with no policy entry that its server marks as read-only, on these servers:

* **Microsoft 365**: the [local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md), and the [remote connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md) at `microsoft365.mcp.claude.com`
* **A Microsoft 365 server that you host**: in Claude Desktop 20.12914.0 or later, a remote server at any address, if its entry's `transport` is `http` and its `name` is `Microsoft 365`, `microsoft-365`, `microsoft_365`, or `m365`, in any letter case. This applies to 21 of the read-only tools in Anthropic's Microsoft 365 server, such as `outlook_email_search`, `sharepoint_search`, `chat_message_search`, and `read_resource`. If the server uses one account for everyone, Claude can read whatever that account can read
* **Google**: Google's own servers for Gmail, Calendar, Docs, Drive, Sheets, and Slides
* **Other services**: the servers that Asana, Atlassian, Box, Canva, Figma, HubSpot, Intercom, Linear, monday.com, Notion, and Slack run themselves. On Descript's and Granola's servers, this applies only to some of the read-only tools.

In Claude Desktop 20.12914.0 or later, Claude also saves drafts in the user's own Slack without asking, also in scheduled runs, if Slack's own server has no policy entry for `slack_send_message_draft`. Sending a message follows the same approval rules as any other tool. To have Claude ask before every draft, in every mode and in scheduled runs, set that tool to `"ask"`. Setting [`mcpWriteToolsAlwaysAllowEnabled`](#mcpwritetoolsalwaysallowenabled) to `false` isn't enough, because that key adds no prompt in Auto mode.

Except for a Microsoft 365 server that you host, Claude Desktop recognizes a remote server by the exact `url` in its `managedMcpServers` entry, such as `https://mcp.linear.app/mcp`. For any other server, such as one at another path on the same host or your own gateway in front of one of these services, the read-only tools follow the same approval rules as the server's other tools.

If an entry's `headers` hold a key that your users share, Claude can read whatever that key lets these tools read, without asking the user. To have Claude ask before it uses these tools, do one of the following before devices update:

* **For single tools or one server**: set the tool, or `"*"` for every tool of the server, to `"ask"` in the entry's `toolPolicy`. Claude then asks in Auto mode too, and users can't approve the tool for later runs of a scheduled task, so [each run that calls the tool waits for the user](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md#approvals-that-last-across-runs).
* **For every server**: set [`mcpPersistentAlwaysAllowEnabled`](#mcppersistentalwaysallowenabled) to `false`. Claude then asks, except in Auto mode and bypass permissions mode. Claude also asks before built-in web searches, and stops using the standing approvals that users gave for other tools in the Claude tab. Scheduled tasks stop using them too, unless [`mcpScheduledTaskApprovalLifetimeDays`](#mcpscheduledtaskapprovallifetimedays) is `1` or more.

#### Tasks that skip all approvals

In Claude Desktop 20.3155.0 or later, you can let users run tasks in the **Skip all approvals** permission mode. In this mode, Claude uses connectors, edits files, runs shell commands, and opens web pages in a task without asking the user, and no safety classifier reviews what Claude does. This can put your organization's data at risk. Other pages call this mode bypass permissions mode.

The mode is off until you set [`skipApprovalsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skipapprovalsenabled) to `true`. Users can then choose the mode for tasks and scheduled tasks in the Claude tab. Chats and [project chats](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats) can't use the mode. Code sessions don't follow this key.

In this mode, tools that you set to `"blocked"` stay blocked, and Claude still asks the user before it does the following:

* **Use some tools**: a tool that you set to `"ask"` or the user set to **Always ask**, or a [built-in connector's write tool](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#approvals-for-built-in-tools) with no policy entry
* **Change something outside the task**: add another folder to the task, delete files in a folder, save a skill, or create, change, run, or delete a scheduled task
* **Use some websites**: [certain sites in the built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md#site-approvals-and-protections-in-the-built-in-browser), and, in Claude in Chrome, sites that Anthropic rates as high-risk. In some cases, Claude also [asks about other sites in Claude in Chrome](https://claude.com/docs/third-party/claude-desktop/browser.md#site-approvals-in-claude-in-chrome)

Each of the following turns the mode off, even where `skipApprovalsEnabled` is `true`:

* [`disableBypassPermissionsMode`](#disablebypasspermissionsmode) is `true`
* Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) on the device set `permissions.disableBypassPermissionsMode` to `"disable"`
* Your organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans), if you use the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)

If you turned the mode on and want to end it in tasks that are already open, set `skipApprovalsEnabled` to `false` instead of removing the key.

#### Check a tool policy for mistakes

* **Tool names**: in Claude Desktop 18.19841.0 or later, while a server is connected, the [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report) lists each name in the server's `toolPolicy` that matches none of the server's tools. The report doesn't check an entry whose `transport` is `policy-only`.
* **Values**: the app reads a `toolPolicy` value other than `"allow"`, `"ask"`, or `"blocked"`, such as `"ask-session"`, as `"blocked"` for that tool and reports a configuration error, so write `"ask"` in place of `"ask-session"`.

### Tool approvals on scheduled tasks

On a scheduled task, the approval prompt for an MCP tool that has no [`toolPolicy`](#tool-permissions-for-managed-mcp-servers) entry can offer a standing approval: **Allow for all scheduled runs** in the Claude tab, **Always allow** in the Code tab. Later runs of the task then use the tool without asking. For a built-in connector's write tools, see [Approvals that last across runs](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md#approvals-that-last-across-runs).

To make these approvals expire, set [`mcpScheduledTaskApprovalLifetimeDays`](#mcpscheduledtaskapprovallifetimedays) to a whole number of days from `1` to `3650`. With a value of `30`, the option reads **Allow for 30 days**, the approval lasts 30 days from the moment the user chooses it, and after that the task asks again. Set the value comfortably longer than the time between a task's runs. The key requires Claude Desktop 2.7032.0 or later. Add it after your devices run that release.

`mcpScheduledTaskApprovalLifetimeDays` takes these values:

* **Unset (default):** approvals never expire. The prompt offers the option, and stored approvals are used, only while [`mcpPersistentAlwaysAllowEnabled`](#mcppersistentalwaysallowenabled) is `true`.
* **`1` to `3650`:** each approval lasts that many days. The prompt offers the option even while `mcpPersistentAlwaysAllowEnabled` is `false`.
* **`0`:** the prompt doesn't offer the option, and stored approvals aren't used. A value that isn't a whole number from `0` to `3650` is treated as `0`. An empty value is treated as unset.

In Code sessions, an allow rule already in Claude Code's own settings files keeps allowing the tool even while `mcpPersistentAlwaysAllowEnabled` is `false`, until someone removes it. Only for the [built-in Microsoft 365 connector's write tools](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-that-last-for-write-tools) does Claude Desktop then ignore such a rule.

`mcpScheduledTaskApprovalLifetimeDays` also limits how long a scheduled task in the Claude tab keeps its [approval to delete files in a folder](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md#approvals-that-last-across-runs). That approval lasts the number of days you set, or 30 days while the key is unset. At `0`, or while the key is unset and `mcpPersistentAlwaysAllowEnabled` is `false`, the prompt doesn't offer that approval and stored approvals aren't used.

The time limit doesn't cover:

* **Folder access, browser, and other built-in tool approvals:** these approvals never expire.
* **Account-wide grants in the Claude tab:** the account-wide **Always allow** and **Allow for all tasks** grants never expire. Of `mcpScheduledTaskApprovalLifetimeDays` and `mcpPersistentAlwaysAllowEnabled`, the second affects these grants. While `mcpScheduledTaskApprovalLifetimeDays` is set, scheduled runs don't use an **Allow for all tasks** approval for a [plugin's own server](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#approvals-that-users-keep-for-a-plugin-server) or for a write tool of the built-in Microsoft 365 connector.
* **Claude Code allow rules in Code sessions:** an allow rule in Claude Code's own settings files, such as one saved when a user chose **Always allow** before the key was set, keeps allowing the tool, even with a value of `0`, until someone removes it. For a scheduled task, look in the project's `.claude/settings.local.json` file. In a scheduled task's run in the Code tab, a saved rule doesn't allow the built-in Microsoft 365 connector's write tools.
