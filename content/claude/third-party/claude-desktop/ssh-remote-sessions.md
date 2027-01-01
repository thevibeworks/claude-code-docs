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

# SSH remote sessions in Claude Desktop on 3P

> Turn on SSH remote sessions, choose the hosts that users can reach, and check that your credential works there

An SSH remote session is a [Code](https://claude.com/docs/third-party/claude-desktop/code.md) session whose Claude Code engine runs on another machine that the user reaches over SSH, while the session's interface stays in Claude Desktop on the user's device. Users can work on code that lives on a development server, a build box, or a cloud workstation without copying it to their device.

![Diagram of an SSH remote session. Claude Desktop on the user's device shows the session and connects to the host over SSH. On the host, the Claude Code engine edits files, runs commands, and sends model requests to your inference endpoint.](https://mintcdn.com/claude-ai/lrRelWSjnYHc8Xfh/images/third-party/diagrams/ssh-remote-session.svg?fit=max\&auto=format\&n=lrRelWSjnYHc8Xfh\&q=85\&s=5065ecf7eac01edb9ce72862ec7cecb8)

> [!NOTE]
>
> SSH remote sessions in Claude Desktop on 3P require Claude Desktop 1.40609.0 or later.

## Enable SSH remote sessions

In Claude Desktop on third-party (3P), SSH remote sessions are off until you allow hosts, because enabling them sends your inference credential to the hosts users connect to, unless the credential is one that stays on the device.

**1. Check your inference credential**

Confirm that your credential kind [works on a remote host](#inference-credentials-on-the-remote-host), and review who on the host can get the credential.

**2. Prepare hosts and devices**

Check each host against the [host requirements](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#host-requirements), which include its own network route to your inference endpoint. Devices need the [OpenSSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md), and Windows devices have [further requirements](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md).

**3. Allow the hosts**

Set [`sshHostAllowlist`](https://claude.com/docs/third-party/claude-desktop/configuration#sshhostallowlist) in your managed configuration, and list only hosts that you trust (see [Allowlist values](#allowlist-values)). The key appears in the **Code surface** section of the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) while Code is enabled.

For example, this key in [Claude Desktop's Linux configuration file](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#the-linux-configuration-file), alongside your other settings, turns the feature on for one domain:

```json /etc/claude-desktop/managed-settings.json theme={null}
{
  "sshHostAllowlist": ["*.dev.example.com"]
}
```

In a `.mobileconfig` or registry policy, write the array as a JSON string as described under [Value types](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types). In a [bootstrap](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) response, the key sits inside the `codeSurface` object.

**4. Start a session**

Quit and reopen Claude Desktop on a device that has the new configuration. In Code, open the environment picker and pick an SSH host, or add one by entering its address, port, and an identity file. If the session doesn't start, see [Troubleshoot SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md).

### Allowlist values

The value of `sshHostAllowlist` decides which hosts users can connect to.

| Value | Behavior |
| - | - |
| Unset | Off, unless a Claude Code managed-settings `sshHostAllowlist` on the device allows hosts (see [Interaction with Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#interaction-with-claude-code-managed-settings-on-the-device)) |
| `[]` | Off. Delivered by an administrator, `[]` also overrides a Claude Code managed-settings allowlist on the device |
| `["*"]` | Users can connect to any host |
| `["build01.corp.example.com", "*.dev.example.com"]` | Users can connect only to hosts that match an entry |

While SSH remote sessions are off, the environment picker offers no SSH host, and any attempt to connect to a saved host is refused.

Each entry is an exact hostname, an IP address, or a `*.` wildcard.

* `*.dev.example.com` matches `dev.example.com` and any subdomain of it at any depth.
* Matching is case-insensitive and ignores a `user@` prefix.
* Entries do not restrict the port.
* A value that is not an array of strings counts as `[]`.

Claude Desktop matches entries against the `HostName` that the device's `~/.ssh/config` gives for the entered host, or against the entered host itself when the configuration has no entry for it or can't be evaluated. In the allowlist, enter the hostnames that aliases resolve to.

A session's [jump hosts](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#jump-hosts-and-the-allowlist) must match an entry too. The allowlist limits which hosts Claude Desktop connects to. It doesn't limit what the device can reach over SSH from a terminal. To limit that, or wherever you need a hard boundary, use network controls.

Before you remove or replace an entry, see [Change the allowlist](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#change-the-allowlist).

## Inference credentials on the remote host

> [!WARNING]
>
> In `sshHostAllowlist`, list only hosts that you trust. Where Claude Desktop passes a credential, a remote session runs Claude Code on the SSH host with your organization's inference credential, for as long as that process runs, including while Claude Desktop is closed.
>
> The same user account on the host, or a root user, can get the credential, so prefer one that expires (single sign-on, or a credential helper that issues short-lived tokens) over a long-lived key. Where users [sign in on the host with AWS or Google](#sign-in-on-the-host-with-aws-or-google), the engine uses credentials that are kept on the host, also while Claude Desktop is closed, and the same accounts can get those.

Which credential kinds work on a remote host depends on the provider:

| Provider | Works on a remote host | Refused at session start |
| - | - | - |
| [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md) | Static API key, single sign-on, credential helper | |
| [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) | Static API key, Sign in with Claude Console, credential helper | |
| [Microsoft Foundry](https://claude.com/docs/third-party/claude-desktop/foundry.md) | API key, in-app Entra ID sign-in, credential helper | |
| [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md) | Bearer token, identity provider sign-in, credential helper. On a Linux or macOS host, [with a sign-in on the host](#sign-in-on-the-host-with-aws-or-google): in-app AWS sign-in (IAM Identity Center), [named profile](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#amazon-bedrock-with-a-named-profile) | In-app AWS sign-in or named profile on a Windows host; named profile with `inferenceBedrockAwsDir` not below the user's home directory, or with no `inferenceBedrockProfile` where the folder is `~/.aws` |
| [Amazon Bedrock Mantle](https://claude.com/docs/third-party/claude-desktop/mantle.md) | Bearer token, credential helper | |
| [Claude Platform on AWS](https://claude.com/docs/third-party/claude-desktop/claude-platform-on-aws.md) | API key, credential helper. On a Linux or macOS host, [with a sign-in on the host](#sign-in-on-the-host-with-aws-or-google): AWS sign-in (IAM Identity Center), AWS profile | The same as for Amazon Bedrock |
| [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md) | In-app Workforce Identity sign-in, credential helper. On a Linux or macOS host, [with a sign-in on the host](#sign-in-on-the-host-with-aws-or-google): in-app Google sign-in, credentials file, gcloud sign-in | In-app Google sign-in, credentials file, or gcloud sign-in on a Windows host; credentials file that isn't below the user's home directory on the device |
| [Claude Models on Google Cloud (Anthropic managed)](https://claude.com/docs/third-party/claude-desktop/google-cloud-anthropic-managed.md) | Credential helper, in-app Google sign-in with **Google OAuth scopes** empty or no wider than the default. On a Linux or macOS host, [with a sign-in on the host](#sign-in-on-the-host-with-aws-or-google): in-app Google sign-in with wider scopes, credentials file, gcloud sign-in | In-app Google sign-in with wider scopes, credentials file, or gcloud sign-in on a Windows host; credentials file that isn't below the user's home directory on the device |

Before Claude Desktop 20.12914.0, the only sign-in on the host that works is an Amazon Bedrock named profile, and in-app Google sign-in is refused.

When the configured credential is a refused kind, the session fails at session start unless a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts Claude Code. See [SSH sessions can't use your model provider settings](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#ssh-sessions-can%E2%80%99t-use-your-model-provider-settings).

The host needs its own network route to the inference endpoint and must trust the endpoint's certificate. Claude Desktop passes the endpoint address to the remote engine but not the device's proxy settings, CA certificates, or the `AWS_*` and `GOOGLE_*` variables in the user's shell. A gateway at `localhost` on the device is refused for remote sessions.

If a Linux host reaches the endpoint only through a proxy, name the proxy in one of these places:

* **Claude Code's settings on the host**: set `HTTPS_PROXY` under `env` in the SSH user's `~/.claude/settings.json` or in the host's managed settings, not in a project's settings, as described under [Network configuration](https://code.claude.com/docs/en/network-config). If you create the host's first managed settings for this, also set `parentSettingsBehavior` to `"merge"` in them. Otherwise, they [replace the policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host) for sessions on the host
* **The SSH user's login shell**, for example in `/etc/profile.d`: in Claude Desktop 20.3155.0 or later, Claude Desktop uses the login shell's proxy and certificate variables, but only after a first failure. When a message fails because Claude Code on the host can't connect, the user sends another message, and Claude Code then starts with these variables. To avoid the failed message, use Claude Code's settings instead. Claude Desktop doesn't use these variables if Claude Code managed settings, on the device or on the host, set a proxy or certificate variable.

### Sign in on the host with AWS or Google

In Claude Desktop 20.12914.0 or later, Claude Code on a Linux or macOS host can sign in with AWS or Google credentials that are kept on the host. Claude Desktop then passes no credential. Each user prepares each host once, in a terminal there:

| Credential kind in your configuration | What the host needs |
| - | - |
| AWS sign-in (IAM Identity Center) | A profile in `~/.aws/config`, under any name, for the AWS account and role in your configuration. The user runs `aws configure sso --use-device-code` with AWS CLI 2.22 or later, and enters your start URL and SSO region. |
| AWS profile | [A profile of the same name](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#set-up-the-profile-on-each-host) |
| In-app Google sign-in that isn't passed to the host, or gcloud sign-in | The user's gcloud sign-in. The user runs `gcloud auth application-default login --no-launch-browser`. |
| Google credentials file | A credentials file at the same place below the user's home directory as on the device |

* **When the sign-in on the host expires**: messages fail until the user signs in on the host again. Claude Desktop can't renew it.
* **Network**: the host must also reach the [hosts that the sign-in uses](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider-hosts).
* **The host's own instance role or service account**: Claude Code doesn't use it if the host has no AWS profile or Google credentials file that fits.
* **Permissions**: commands that Claude runs on the host can use the same credentials. A gcloud sign-in carries all of the user's Google Cloud permissions. An IAM Identity Center sign-in gives access to every AWS account and role that is assigned to the user, not only to the role in the profile.
* **Credentials that are on a host before you update**: new sessions use them as they are. To prevent this, keep the host off `sshHostAllowlist`, or have a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) start Claude Code there.
* **Hosts where your launcher is missing**: if Claude Desktop finds no launcher on a host, a new session uses the user's sign-in on that host. Earlier versions refuse the session, except with an Amazon Bedrock named profile. Before you update, check that every host in `sshHostAllowlist` names your launcher, or take the host off the list. Also check that `claudeCodeProcessWrapperEnabled` is `true` on every device, and in your bootstrap response if you use a bootstrap server, because a device without that setting skips your launcher.

### Credentials that are already on the host

Unless the host's [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts Claude Code or your configuration uses a credential kind that [needs a sign-in on the host](#sign-in-on-the-host-with-aws-or-google), Claude Desktop passes the session's credential to the remote engine. For model requests, the engine then doesn't use these on the host: an AWS profile, SSO cache, or instance or container role; an Azure CLI sign-in or managed identity; or Google application default credentials.

Commands, hooks, and local MCP servers that run on the host run as the SSH user, and may be able to use those credentials. Claude Desktop copies no AWS, Azure, or Google credential files to the host.

Where the host's [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts Claude Code, Claude Desktop passes no inference credential and refuses no credential kind. Claude Code uses the credential that the launcher or the SSH account's own environment sets, or, on Google Cloud's Agent Platform, the account's application default credentials.

## How a remote session works

1. **Connect.** Claude Desktop connects to the host that the user picks, through the device's OpenSSH client or [its built-in SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client). It applies the host's entry from the device's [`~/.ssh/config`](https://claude.com/docs/third-party/claude-desktop/ssh-clients#ssh-configuration-on-the-device), and prompts in the app if the host asks for a password or a one-time code.
2. **Deploy.** Claude Desktop places a remote server and the Claude Code engine under `~/.claude/remote/` in the SSH user's home directory on the host ([Files on the host](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#files-on-the-host) lists the paths).
3. **Run.** The remote server starts the engine on the host with the policy from your managed configuration and the inference credential that Claude Desktop passes, if it passes one. Every file read, edit, shell command, and git operation runs on the host, in the working directory the user chose there.
4. **Stream.** Permission prompts appear in Claude Desktop, and the engine waits on the host until the user answers.

The engine can [keep running while Claude Desktop is disconnected](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md).

### Account that a remote session runs under

On a Linux or macOS host, the remote server and the engine run as the SSH user. Installing and starting them needs no `sudo`. The shell commands and [MCP servers](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#where-mcp-servers-run-in-a-remote-session) that the engine starts there also start as the SSH user. Review the SSH user's rights on the host, `sudo` rules included.

## Next steps

* **Hosts**: check the [host requirements](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#host-requirements), or [preinstall the remote server and Claude Code on SSH hosts](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#preinstall-the-remote-server-and-claude-code-on-ssh-hosts) and [keep them up to date](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#install-new-versions-before-devices-update)
* **Devices**: [choose the SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client) (`sshTransport`, `sshClientPath`), review the [SSH configuration](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#ssh-configuration-on-the-device), and [prepare Windows devices](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#prepare-windows-devices-for-the-openssh-client)
* **Connections and downloads**: [pre-configure connections](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#pre-configure-ssh-connections-for-users) (`sshConfigs`), [turn off local Code sessions](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#turn-off-local-code-sessions) (`disableDesktopLocalSessions`), [allow jump hosts](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#jump-hosts-and-the-allowlist), [see which allowlist applies](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#interaction-with-claude-code-managed-settings-on-the-device), or [limit file downloads](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#file-downloads-from-the-remote-host) (`remoteFileDownloads`)
* **Policy and sandbox**: see [which settings apply on the host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host), check the [sandbox status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host), or [refuse sessions on a host without a working sandbox](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#refuse-sessions-on-a-host-without-a-working-sandbox)
* **MCP servers, skills, and hooks**: see [where MCP servers run](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#where-mcp-servers-run-in-a-remote-session), and control [plugin hooks on the host](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#plugin-hooks-on-the-remote-host)
* **Disconnects and time limits**: [keep a long turn running](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#keep-a-long-turn-running-while-claude-desktop-is-disconnected), [alert the user](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#alert-the-user-with-hooks-on-the-host), or [limit how long engines run with no connection](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#limit-how-long-engines-run-with-no-connection)
* **Amazon Bedrock**: use [Amazon Bedrock with a named profile](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#amazon-bedrock-with-a-named-profile), or [resume a session that is saved on the host](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#resume-a-session-that-is-saved-on-the-host)
* **Errors**: find the message in [Troubleshoot SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md)

## Related

* [Code in Claude Desktop on 3P](https://claude.com/docs/third-party/claude-desktop/code.md)
* [`sshHostAllowlist` in the configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration#sshhostallowlist)
* [Desktop and filesystem access](https://claude.com/docs/third-party/claude-desktop/local-access.md)
