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

# Add a key to Claude Code managed settings

> Deploy a Claude Code setting to devices or SSH hosts, keep your Claude Desktop policy in effect, and check the side effects before you deploy.

Claude Code managed settings are an administrator policy for Claude Code, separate from your Claude Desktop configuration. Follow these steps when a guide for Claude Desktop on third-party (3P) has you put a key or an environment variable in those settings.

## Deploy the key

Deploy the key to the device, SSH host, or Windows Subsystem for Linux (WSL) distribution that the guide names.

**1. Look for existing managed settings**

Check [Claude Code's policy locations](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy), which differ from [Claude Desktop's](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device):

* **macOS**: `/Library/Application Support/ClaudeCode/managed-settings.json`, or a configuration profile for Claude Code
* **Windows**: `C:\Program Files\ClaudeCode\managed-settings.json`, or the `Settings` registry value under `HKLM\SOFTWARE\Policies\ClaudeCode`
* **Linux and WSL**: `/etc/claude-code/managed-settings.json`

Files in a `managed-settings.d` folder in the same directory also count. If the machine also has the profile or the registry value, Claude Code by default [ignores most keys](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources) in the files. In that case, use the profile or the registry value, unless the guide rules those out.

**2. Add the key**

* **If the machine had managed settings before this change**: add the key to them. Leave `parentSettingsBehavior` as it is (set or unset). Changing it changes [how the two policies combine](https://claude.com/docs/third-party/claude-desktop/code.md#merge-the-two-policies).
* **If these are the machine's first managed settings**: put your key in them, and also set `parentSettingsBehavior` to `"merge"`

For a machine's first settings, start from this example. Put your variable in place of the `HTTPS_PROXY` line, or your key in place of the `env` block:

```json managed-settings.json theme={null}
{
  "parentSettingsBehavior": "merge",
  "env": {
    "HTTPS_PROXY": "http://proxy.example.com:8080"
  }
}
```

> [!WARNING]
>
> If you create managed settings without `"merge"`, Claude Code by default ignores the [managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy) values that Claude Desktop supplies, such as the sandbox limits and the allowed MCP servers. This happens even if the settings hold only one unrelated key.

**3. Check the side effects**

Before you deploy new managed settings, check for these cases:

* **Developers sign in to the Enterprise Admin Console from Claude Code**: also [name your organization in the managed settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console), or Claude Code in the terminal and in VS Code ignores your console settings
* **You create `managed-settings.json` on a Windows device where users run WSL sessions**: the file blocks those sessions until you [allow them](https://code.claude.com/docs/en/admin-setup#wsl-sessions-in-claude-code-desktop) by setting Claude Desktop's [`disableWslSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disablewslsessions), an [app-behavior key](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), to `false` in machine policy (`HKLM`). By default, the Windows file doesn't apply inside WSL, so your key doesn't apply to the sessions that you allow.
* **You deploy a per-user policy under `HKCU\SOFTWARE\Policies\ClaudeCode` on Windows**: copy the keys that you still need into the new settings, which take the place of that policy
* **Users applied their Claude Desktop configuration locally**: new settings on the device can [limit file downloads from SSH and WSL sessions](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#downloads-when-remotefiledownloads-is-unset)

**4. Deploy the settings and check your policy**

Deploy the settings to a test machine first, and start a new Code session there. If the session shows a message that begins `Your organization's policy isn't fully applied`, see [Policy status on the device](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md) or [Policy status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#policy-status-on-the-remote-host). Even with no message, Claude Code can still leave out part of your policy.

## Server-managed and gateway settings

By default, a Code session that gets server-managed settings or a Claude apps gateway's `code` settings ignores most keys in the device's managed settings. Add your key to the server-managed or gateway settings too, unless the guide rules those out. Those settings also apply to Claude Code outside Claude Desktop, such as in the terminal.

Where you set `parentSettingsBehavior` also differs for these sessions:

* **The Claude API is your provider**: see [Server-managed settings with the Claude API](https://claude.com/docs/third-party/claude-desktop/code.md#server-managed-settings-with-the-claude-api)
* **A Claude apps gateway sends `code` settings**: see [Code settings from a Claude apps gateway](https://claude.com/docs/third-party/claude-desktop/code.md#code-settings-from-a-claude-apps-gateway)
