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

# Network proxy

> How Claude Desktop on 3P and the Claude Code engine it runs use your network proxy: the default behavior, pinning a proxy from managed configuration, what is and is not routed through it, and how to troubleshoot.

Claude Desktop on 3P works behind a corporate HTTP proxy without extra configuration in most environments. Check whether your network needs any of this setup:

* **To use a different proxy from the one in the OS settings**: [pin a proxy from managed configuration](#pin-a-proxy-from-managed-configuration)
* **If your proxy inspects TLS traffic**: [have devices trust its certificate](#tls-intercepting-proxies)
* **If your proxy asks for a username and password**: [run a local forwarding proxy](#proxy-limits-for-the-agent)

Three parts of the product make most of its network connections, and they do not all resolve the proxy the same way:

* **The app**: the Claude Desktop window itself, including sign-in, the connection test, Web Fetch in the Claude tab, remote managed MCP servers, and sync of the plugin marketplaces you configure.
* **The agent**: the Claude Code engine the app runs for every session in the Claude and Code tabs. It sends inference requests and makes its own remote MCP connections, for example to [a server that a marketplace plugin or a user-added plugin bundles](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md). In Code sessions, it also makes its own web fetches and plugin installs.
* **The sandboxed shell**: the isolated environment where commands the agent runs in a task (`curl`, `pip`, `npm`, and so on) execute.

With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) on, a task started from the home screen runs its commands in the sandboxed shell.

## Default behavior

With no proxy-related configuration, the app follows the operating system's proxy settings, including a PAC (proxy auto-configuration) script or automatic proxy detection if the OS is set up that way. PAC rules are evaluated per request, so different hosts can go to different proxies or connect directly, exactly as the script says.

The agent does not read the OS settings itself. When a session starts, the app asks the OS which proxy applies to your inference endpoint (your gateway URL, or the provider endpoint for Google Cloud's Agent Platform, Amazon Bedrock, and Microsoft Foundry):

* **The OS answers with a proxy**: the app hands that one proxy to the agent as `HTTPS_PROXY` and `HTTP_PROXY`, with `NO_PROXY` set to `localhost,127.0.0.1,::1,.local`. The agent then [uses that proxy for its own traffic](#the-agent-uses-one-proxy).
* **The OS answers with a direct connection**: the agent gets no proxy variables and connects directly, unless the OS has [named an `http://` or `https://` proxy for that endpoint since Claude Desktop started](#new-sessions-keep-using-a-proxy-after-the-device-leaves-its-network)

On macOS and Windows, the sandboxed shell also follows the OS proxy settings, including a PAC script, which the sandbox evaluates per request itself. On Linux, no proxy settings reach the sandboxed shell and its commands connect directly.

### Proxy limits for the agent

A few limits apply to the agent regardless of how the proxy is chosen:

* **SOCKS**: only `http://` and `https://` proxies are handed to the agent. If the OS or PAC answer is a SOCKS proxy, the app skips it, and the agent connects directly or through the last `http://` or `https://` proxy named for the inference endpoint since Claude Desktop started.
* **A local Code session can run with no proxy**: if a PAC script answers with one proxy and `DIRECT` for both the inference endpoint and an ordinary website, that proxy accepts no connection, and the inference endpoint accepts a direct one, the session connects directly to every host. That includes hosts that the script sends only through the proxy. To keep Code sessions behind the proxy, leave `DIRECT` out of the script's answer for the inference endpoint.
* **No interactive proxy sign-in**: if your proxy requires a username and password, neither the app, the agent, nor the built-in GitHub connector's server can prompt for them and requests fail. The connector's server gets the proxy's address and no credential, so a proxy that signs devices in with NTLM or Kerberos refuses it too. On the device, run a local forwarding proxy that authenticates to your proxy (for example, Cntlm or Px), and point the OS proxy settings or the `egressProxyUrl` key at that local proxy.
* **TLS interception**: see [TLS-intercepting proxies](#tls-intercepting-proxies)

### PAC script for the sandboxed shell

On macOS and Windows, the sandboxed shell works from its own copy of the PAC script, which the app downloads from the address in the OS proxy settings when the sandbox starts. Without a copy, the shell's commands connect directly, or through a proxy server that the OS proxy settings also name.

* **PAC script address on macOS.** macOS refuses the download of the sandboxed shell's copy from a plain `http://` address such as `http://pac.example.com/proxy.pac`. The app and the agent are then still proxied as the script directs, and the sandboxed shell gets no copy. macOS accepts plain `http://` only when the host is a name with no dot in it, a `.local` name, a loopback address, or a private-network IPv4 address such as `10.0.0.5`. Serve the script over `https://`.
* **Failed downloads.** The download can fail when the sandbox starts, for example right after a VPN change. A response that isn't a PAC script, such as a sign-in page, counts as a failed download. For the address in the OS proxy settings, the app retries for about a minute and then again when new commands start in the sandbox. When a retry succeeds, commands that start afterward use the script without an app restart. A failed download leaves in place a script the shell already has from the same address.
* **Host names with no dot.** Inside the sandbox, a host name with no dot in it is looked up under the device's DNS search domains when the name alone doesn't resolve. One example is a proxy that the PAC script names as `proxy-server`. A name with a dot in it is looked up as written.
* **Rules that test the device's address.** Inside the sandbox, in the OS's PAC script or a [pinned one](#pin-a-proxy-from-managed-configuration), `myIpAddress()` returns the sandbox's internal address, not the device's, so a script that chooses a proxy by client subnet can give the shell a different answer than it gives the device.

## Pin a proxy from managed configuration

> [!NOTE]
>
> Pinning requires Claude Desktop 1.44121.1 or later. Earlier releases ignore the `egressProxyUrl` and `egressProxyPacUrl` keys and keep following the OS proxy settings.

If you want the app, the agent, and (on macOS and Windows) the sandboxed shell to use a specific proxy regardless of what the device's OS settings say, set one of two managed configuration keys:

| Key | Value | Effect |
| - | - | - |
| `egressProxyUrl` | An `http://` or `https://` proxy URL, for example `http://proxy.example.com:8080` | The app sends its traffic through this proxy, and the agent receives it as `HTTPS_PROXY` and `HTTP_PROXY` in every session on the device. On macOS and Windows, commands in the sandboxed shell receive the same variables. Loopback and `.local` hosts still connect directly. |
| `egressProxyPacUrl` | An `http://` or `https://` URL to a PAC script, for example `http://wpad.example.com/proxy.pac` | The app evaluates the script per request. The agent receives the single proxy the script returns for your inference endpoint. On macOS and Windows, the sandboxed shell is handed a copy of the script when the sandbox starts and evaluates it per request itself. If both keys are set, this one wins. |

Add the key to the configuration that you [deploy with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md), then quit and reopen Claude Desktop, which reads both keys once at launch:

> [tab] macOS
>
> Add the key to the `com.anthropic.claudefordesktop` payload of your configuration profile:
>
> ```xml theme={null}
> <key>egressProxyUrl</key>
> <string>http://proxy.example.com:8080</string>
> ```

> [tab] Windows
>
> Add a `REG_SZ` value named `egressProxyUrl` under `HKLM\SOFTWARE\Policies\Claude`, or under `HKCU\SOFTWARE\Policies\Claude` if the rest of your registry policy is there. The app [ignores `HKCU` policy when machine policy is present](https://claude.com/docs/third-party/claude-desktop/mdm#4-deploy-the-configuration).

> [tab] Linux
>
> Add the key alongside your other settings. A local configuration file on any platform takes the same JSON:
>
> ```json /etc/claude-desktop/managed-settings.json theme={null}
> {
>   "egressProxyUrl": "http://proxy.example.com:8080"
> }
> ```

Then [confirm which proxy is in effect](#confirm-which-proxy-is-in-effect).

### Requirements for a pinned proxy

Neither key accepts a SOCKS URL or a URL with embedded credentials (`user:password@`).

If you point `egressProxyUrl` at a local forwarding proxy on the device, write the proxy's address as `http://127.0.0.1:<port>`. An `https://` loopback proxy cannot pass TLS verification from inside the sandboxed shell, so the shell's commands fail to connect. The app logs a warning at sandbox start when it sees that combination.

The app reads `egressProxyUrl` and `egressProxyPacUrl` only from an MDM profile, registry policy, or local configuration file, and ignores them in a bootstrap server's response. When an MDM profile or registry policy sets either key, the app ignores both keys in a local configuration file. Some other keys in the profile, such as `disableAutoUpdates`, do the same, as listed under [Update keys and managed precedence](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence).

### When a pinned proxy fails

Plan for these behaviors:

* Start the address in `egressProxyUrl` with `http://` or `https://`, and leave out any user name and password. Otherwise, the app ignores the key and follows the OS proxy settings.
* If the proxy in `egressProxyUrl` is unreachable, requests fail. The app does not fall back to a direct connection.
* If a pinned PAC script cannot be downloaded, the app connects directly and the agent gets no proxy. The sandboxed shell gets its own copy of the script through a separate download when the sandbox starts. If that download fails or returns something other than a PAC script, such as a sign-in page, the shell connects directly. The download isn't tried again until the sandbox next starts, so quit and reopen Claude Desktop on the affected device once the script is reachable. Combine the key with network-layer egress rules if a silent fallback to direct is not acceptable.

## What is and is not routed

"The pinned key" means `egressProxyUrl` or `egressProxyPacUrl`, described under [Pin a proxy from managed configuration](#pin-a-proxy-from-managed-configuration). "App proxy" means the proxy from the pinned key if one is set, and otherwise the proxy from the OS proxy settings, with PAC rules applied per request.

| Traffic | Proxy it follows |
| - | - |
| App window, in-app sign-in, connection test, model list | App proxy |
| Inference requests from sessions in the Claude and Code tabs | The single proxy resolved for the inference endpoint (from the pinned key or the OS), or Claude Code managed settings if deployed |
| Agent web fetch, plugin installs, and the agent's own remote MCP connections in Code sessions | Same single proxy as inference |
| The agent's remote MCP connections in the Claude tab, to servers that a marketplace plugin or a user-added plugin bundles | Same single proxy as inference |
| Web Fetch in the Claude tab, and remote managed MCP servers | App proxy (the app makes these connections) |
| Local (`stdio`) servers in [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) | The app gives the server no proxy variables. Set `HTTPS_PROXY` in the entry's `env`, or have its `envHelper` script print it. In the admin console, use the **Environment helper script** field. |
| Sync of the plugin marketplaces you configure, and `aws` CLI calls the app makes for Bedrock sign-in | App proxy, resolved for the specific host |
| The built-in [GitHub connector](https://claude.com/docs/third-party/claude-desktop/connectors-github.md#local-connector)'s calls to GitHub | App proxy, resolved for the host that serves the GitHub API (`api.github.com`, `api.<tenant>.ghe.com` for a tenant on `ghe.com`, or your GitHub Enterprise Server instance's own host) when the app starts the connector's server, such as at launch or after a sign-in. If the answer names only SOCKS proxies, the server connects directly. |
| Sandbox download from `downloads.claude.ai` | App proxy |
| Telemetry and crash reports to Anthropic, if enabled | App proxy |
| OpenTelemetry export to your collector | App proxy for the app's own events; the same single proxy as inference for Claude Code metrics and logs |
| Commands in the sandboxed shell of tasks on macOS and Windows | The pinned key if one is set (a pinned PAC script is evaluated per request inside the sandbox), otherwise the OS proxy settings |
| Commands in the sandboxed shell of tasks on Linux | None; commands connect directly |
| The sandbox virtual machine's [own update checks](https://claude.com/docs/third-party/claude-desktop/firewall.md#updates-inside-the-virtual-machine) | None; the checks connect directly, and `coworkEgressAllowedHosts` doesn't limit them |
| An [EDR sensor in Claude's virtual machine](https://support.claude.com/en/articles/17828685-run-your-endpoint-detection-and-response-edr-sensor-in-claude-cowork) | None; the app gives the sensor no proxy settings |
| The agent in an [SSH remote Code session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) | None from the device: not the pinned key, the OS proxy settings, or proxy variables from Claude Code managed settings on the device. The host's own network route applies, with any Claude Code managed settings on the host. See [Inference credentials on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host). |
| App update check and download | On macOS and Windows, both the app proxy and the OS proxy settings: the app contacts the update hosts through the app proxy, and the platform's updater follows the OS proxy settings. Allow the [update hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#required-egress-paths) on both. To keep updates off a direct path, set the OS proxy on the device, or distribute updates yourself with [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates). On Linux, your package manager's own proxy configuration. |
| `credentialHelper` scripts for [plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#how-a-marketplace-credential-helper-runs) | App proxy, resolved for the marketplace's host and passed to the script as `HTTPS_PROXY` and `HTTP_PROXY` |
| `inferenceCredentialHelper`, `bootstrapHeadersHelper`, and helper scripts in `managedMcpServers` entries | None injected; the script runs with the app's environment. If it needs a proxy, set one inside the script. |
| [Brokered Microsoft Entra sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md) (Company Portal on macOS, Web Account Manager on Windows) | The OS proxy settings, which Company Portal and Web Account Manager follow. Set them through the MDM that manages the device. |
| Pages opened in the system browser, as in some sign-in flows | The browser's own settings, which normally track the OS. To pin them, use the browser's own policy (for example, the Chrome or Edge `ProxySettings` policy) or the device's network profile. |

## Traffic that bypasses the app proxy

Some traffic doesn't follow the pinned key or the proxy the app resolved. [What is and is not routed](#what-is-and-is-not-routed) says what each kind of traffic follows instead. These kinds follow the proxy only in some cases:

* **Commands in the sandboxed shell of tasks.** On Linux, these commands (`curl`, `pip`, `npm`, `git`, and the like) connect directly. On macOS and Windows, they follow a PAC script only while the sandbox has [its copy of the script](#pac-script-for-the-sandboxed-shell). On every platform, [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/web-tools) still applies inside the sandbox and sits in front of any proxy.
* **SOCKS proxies in the sandboxed shell.** On macOS and Windows, the sandboxed shell skips SOCKS proxies. Its commands connect directly to a host for which a PAC script returns only SOCKS proxies, and to every host when the OS proxy settings name only a SOCKS proxy. Have the script return a `PROXY` or `HTTPS` entry for each host that must go through a proxy, or [pin a proxy from managed configuration](#pin-a-proxy-from-managed-configuration).
* **The sandboxed shell when every host is allowed.** With a list of hosts in [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/web-tools), the shell's commands reach the network only through a filter inside the sandbox, and a program that ignores proxy variables has no route around it. When the list contains `*`, that filter is off and commands make their own connections. On macOS and Windows they get the proxy setting only as `HTTPS_PROXY`, `HTTP_PROXY`, and `NO_PROXY`, so a program that ignores those variables connects directly.
* **Marketplace credential helpers.** Unless the environment that starts Claude Desktop already sets proxy variables, a plugin marketplace's [`credentialHelper`](https://claude.com/docs/third-party/claude-desktop/extensions#how-a-marketplace-credential-helper-runs) script gets `HTTPS_PROXY` and `HTTP_PROXY` for the marketplace's host. They're empty for a direct connection. When a proxy is set, `NO_PROXY` lists `localhost`, `127.0.0.1`, and `::1`. If that host's proxies are all SOCKS proxies, or Claude Desktop can't resolve a proxy, the script gets no proxy variables. The same variables apply to every host the script calls, so if the server that issues your token needs a different proxy, set it inside the script.
* **Programs that ignore proxy variables.** The agent passes `HTTPS_PROXY`, `HTTP_PROXY`, and `NO_PROXY` to programs it launches on the device, such as hooks, but a program that does not honor those variables connects directly if the network allows it.

> [!WARNING]
>
> A proxy setting is routing, not enforcement. Nothing on this page prevents a process on the device from connecting directly if the network permits it. If you need a guarantee that traffic leaves only through your proxy, block direct egress at the firewall or secure web gateway and allow only the proxy. On an open network, a misconfigured or unreachable PAC script can quietly result in direct connections.

### The agent uses one proxy

The agent sends its own traffic (inference, its remote MCP connections, and in Code sessions its web fetches and plugin installs) through the one proxy resolved for your inference endpoint. Per-host PAC rules are not re-evaluated inside the agent. For a local Code session, the app does ask the PAC script about GitHub's hosts. The app then adds to `NO_PROXY` GitHub hosts that the script sends direct, by the rule in the [`egressProxyPacUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#egressproxypacurl) entry.

This needs attention only when that one proxy is not right for everything the agent reaches: typically some hosts (an internal MCP server, a private package registry, a self-hosted plugin marketplace) must be reached directly while the proxy only carries public traffic, or the reverse. Choose from these options, in order of preference:

1. Let the proxy these devices use carry both kinds of traffic. Nothing else needs configuring.
2. Otherwise, list the domains that must connect directly in `NO_PROXY` through Claude Code managed settings (see the next section), using leading-dot suffixes such as `.example.corp`, and accept that everything not listed goes to the proxy.

In the inverse case, your PAC script returns `DIRECT` for the inference endpoint (common when the gateway is on your internal network). The agent then gets no proxy at all, even for hosts the script would proxy. If the agent's other traffic must go through a proxy in that layout, set `HTTPS_PROXY` and a `NO_PROXY` entry for the gateway's domain through Claude Code managed settings.

## Interaction with Claude Code managed settings

> [!NOTE]
>
> The precedence described here requires Claude Desktop 1.44121.1 or later, the same release as the pinned-proxy keys above.

In Claude Code [managed settings](https://code.claude.com/docs/en/settings#settings-files) on the device (a `managed-settings.json` file or an OS-level Claude Code policy), you can set `HTTPS_PROXY`, `HTTP_PROXY`, or `NO_PROXY` in the `env` block. Those values apply to the agent in the Claude and Code tabs and take precedence over what the app would have supplied. Precedence is per variable:

* A managed `HTTPS_PROXY` replaces the app's proxy, and the app's loopback `NO_PROXY` entries stay in place.
* A managed `NO_PROXY` replaces the app's list. When the app is also supplying the proxy, the app appends its loopback entries to the managed value.

See Claude Code's [network configuration](https://code.claude.com/docs/en/network-config) page for the variables themselves.

```json managed-settings.json theme={null}
{
  "env": {
    "HTTPS_PROXY": "http://proxy.example.com:8080",
    "NO_PROXY": "localhost,127.0.0.1,::1,.example.corp"
  },
  "parentSettingsBehavior": "merge"
}
```

The example also sets `parentSettingsBehavior` to `"merge"`. Without `"merge"`, Claude Code managed settings make Claude Code ignore Claude Desktop's policy (network and filesystem sandbox, allowed MCP servers), except in a Code session that gets [`code` settings from a Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab). [Claude Code in Claude Desktop on 3P](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) explains the exception and the merge behavior. Find the case that fits the device:

* **No Claude Code managed settings on the device yet**: set `parentSettingsBehavior` to `"merge"` in the settings that you create, as the example does, even if they only set proxy variables.
* **Claude Code managed settings already on the device**: add the variables to those settings and leave `parentSettingsBehavior` as it is, set or unset. Changing it changes how those settings combine with the policy that Claude Desktop supplies.

`NO_PROXY` matching in the agent follows these rules:

* A bare hostname matches that host exactly. To cover a domain and its subdomains, use a leading dot: `.example.corp` matches `example.corp` and `api.example.corp`.
* IP addresses match literally. CIDR ranges such as `10.0.0.0/8` are not supported.
* `host:port` entries match that host on that port only.
* `*` disables the proxy entirely, but only when `*` is the whole value. Inside a list, `*` is not a wildcard.

The proxy variables in Claude Code managed settings reach the agent process only. They don't affect the app itself, the sandboxed shell, or the other [traffic that bypasses the app proxy](#traffic-that-bypasses-the-app-proxy).

## TLS-intercepting proxies

If your proxy performs TLS interception, it presents its own certificate authority. The app trusts the operating system's certificate store. On Windows, install that authority's root certificate in the computer's (Local Machine) **Trusted Root Certification Authorities** store, not in a user's own store. Then exit Claude from the system tray and open it again.

On macOS, the app also configures the agent to trust the System keychain in addition to the bundled CA roots, so a corporate CA installed there normally works without extra setup.

To clone a [git plugin marketplace](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md), the app runs the device's `git`, which reads git's system-level configuration, not the user's own.

### Check private root and intermediate certificates

In Claude Desktop 19.28495.1 or later, the agent can refuse a private root or intermediate certificate that isn't marked as a certificate authority, or whose extended key usage leaves out server authentication. Sessions then fail with `Unable to connect to API (INVALID_PURPOSE)`, even if **Test connection** passes.

Before devices update, check each private root and intermediate certificate in the chain. Save one certificate by itself in PEM format as `corp-ca.pem`, and run this command in a terminal:

```bash theme={null}
openssl x509 -in corp-ca.pem -noout -text
```

* **The output shows `CA:TRUE`, and any extended key usage includes `TLS Web Server Authentication`**: the certificate keeps working
* **Any other output**: update one device first. If sessions there fail with `INVALID_PURPOSE`, install a reissued certificate everywhere that the old one is, on devices and on your proxy or gateway, and then remove the old copies.

### Give the agent a certificate file on macOS

On macOS, if the agent's inference requests or remote MCP connections fail certificate verification even with your CA in the System keychain, give the agent your private CA certificates as a file. Requires Claude Desktop 4.16336.0 or later.

1. Create one PEM file with the root certificate of every private CA that sessions need. You can include intermediate certificates with their roots. In sessions in the Claude tab, the agent uses this file in place of the CA list that the app gives it. A private CA that you leave out can stop working in those sessions.

2. Put the file at a path that every user of the device can read and only administrators can change.

3. Set `NODE_EXTRA_CA_CERTS` to that path in the `env` block of Claude Code [managed settings](#interaction-with-claude-code-managed-settings). If the device already has Claude Code managed settings, add the entry to them.

   ```json /Library/Application Support/ClaudeCode/managed-settings.json theme={null}
   {
     "env": {
       "NODE_EXTRA_CA_CERTS": "/Library/Application Support/ClaudeCode/corp-ca.pem"
     },
     "parentSettingsBehavior": "merge"
   }
   ```

4. Quit and reopen Claude Desktop.

In the Claude tab and in local Code sessions, the agent then trusts the CA certificates in that file. A `NODE_EXTRA_CA_CERTS` value set with `launchctl setenv` has no effect on Claude Desktop.

On macOS, `curl` and `git` commands in a local Code session don't read `NODE_EXTRA_CA_CERTS`. If those commands fail certificate verification, give them a separate PEM file:

1. Create a file that holds the contents of `/etc/ssl/cert.pem` followed by every private CA certificate that `curl`, `git`, `pip`, and Python's `requests` library need. After step 3, those tools use this file in place of a CA file named in git's `http.sslCAInfo` setting, in pip's own settings, or on a `requests` session.
2. Store the file under `/Library/Application Support/ClaudeCode/`, where every user of the device can read it and only administrators can change it.
3. In the `env` block of Claude Code [managed settings](#interaction-with-claude-code-managed-settings), set both `CURL_CA_BUNDLE` and `GIT_SSL_CAINFO` to the file's path. If the device has no such settings yet, also set `parentSettingsBehavior` to `"merge"` in the settings that you create, as in the example above. Without it, Claude Code ignores Claude Desktop's sandbox limits and list of allowed MCP servers. If the settings exist already, leave `parentSettingsBehavior` as it is.
4. Quit and reopen Claude Desktop.

## Troubleshoot

For certificate errors, see [TLS-intercepting proxies](#tls-intercepting-proxies).

### "Can't reach" banner

The app could not get a response from the host the banner names. Behind a proxy this usually means the proxy resolved for that host is unreachable, requires a sign-in the app cannot perform, or does not allow the host.

Use **Copy report for IT** on the banner to capture the details, confirm the device's OS proxy settings (or the pinned key) point at a reachable HTTP proxy, and confirm the proxy allows the inference host listed in [Inference provider hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider-hosts).

### Confirm which proxy is in effect

Open `main.log` in the app's [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md) and look for these lines:

* **Key pinned**: at startup, `[egress-proxy] pinned to fixed proxy at proxy.example.com:8080; OS proxy settings ignored` (or `pinned to PAC script at …`)
* **Proxy handed to the agent**: logged the first time and whenever it changes, for example `Resolved system proxy for Code sessions: http://proxy.example.com:8080`
* **Last proxy reused**: a `Keeping system proxy` line, when the OS answer was direct, SOCKS, or missing
* **Proxy not handed to a local Code session**: a line that contains `handing out no proxy`
* **SOCKS answer from the OS**: a `Skipping SOCKS proxy entry` line
* **Proxy variables from Claude Code managed settings**: a line that names the variables set or replaced, and the settings file they came from
* **Proxy handed to the built-in GitHub connector**: a `[github-mcp] bundled server connected` line that lists `HTTPS_PROXY` under `envKeys`

For the sandboxed shell, open `cowork_vm_node.log` in the same directory and look for these lines:

* **Key pinned when the sandbox starts**: `[VM:start] guest egress pinned to fixed proxy at …` (or `PAC script at …`)
* **Sandbox's copy of the script not downloaded**: `[VM:start] PAC fetch from … failed (…); guest connects directly`

### Agent connects directly while the app is proxied

The OS or PAC answer for the inference endpoint was `DIRECT` or SOCKS-only, or it allowed `DIRECT` beside a proxy that accepted no connection when a local Code session started. Adjust the PAC rule for the inference host, or pin `egressProxyUrl`.

### New sessions keep using a proxy after the device leaves its network

Once the app has been given a proxy for the inference endpoint, it keeps handing that proxy to new sessions while the OS or PAC answer is a direct connection, a SOCKS proxy, or no answer. To clear the proxy, quit and reopen Claude Desktop.

Local Code sessions are an exception: before one starts while the OS or PAC answer is a direct connection, the app skips that proxy if the inference endpoint accepts a connection and the proxy doesn't. A session that a [corporate launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts doesn't get this check.

### Built-in GitHub connector tools fail after the device changes networks

The connector's server keeps the proxy that the app resolved when the server started. Quit and reopen Claude Desktop.

### The sandboxed shell has no proxy on macOS while the app is proxied

macOS can refuse the download of the shell's [copy of the PAC script](#pac-script-for-the-sandboxed-shell) from a plain `http://` address. The app's [logs](https://claude.com/docs/third-party/claude-desktop/data-storage.md) then record `PAC fetch from … refused: macOS requires https for this address (App Transport Security)`. Serve the script over `https://`.

### Web fetches or MCP connections fail in Code sessions but inference works

Either the proxy resolved for the inference endpoint does not carry that traffic, or the answer for the inference endpoint was `DIRECT` and the agent has no proxy. See [The agent uses one proxy](#the-agent-uses-one-proxy).
