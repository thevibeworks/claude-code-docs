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

# Network access for shell commands

> Which hosts the shell commands in a Cowork task can reach, and what works on package registries and GitHub.

When a Cowork task runs on your computer, Claude runs its shell commands in a virtual machine (VM). Your network settings decide which hosts those commands can reach. Some of those hosts are download-only in a task.

Some computers can't run a VM. If your organization deploys Claude Desktop with its own model provider, Claude still runs tasks on such a computer, without shell commands.

## What a task can reach

On individual plans, you'll find the settings in **Settings > Capabilities**. When **Use the internet while making files** is on, click **Manage** next to **Allowed websites** to set **Which sites to allow**. On the Free plan, **Use the internet while making files** appears without **Allowed websites**. On Team and Enterprise plans, your admin sets these settings for the whole organization in **Organization settings > Capabilities**, under the names in the table's second column.

| In Settings | In Organization settings | Shell commands can reach |
| - | - | - |
| **Use the internet while making files** is off | **Allow network egress** is off | `anthropic.com` and `claude.com` hosts |
| **Which sites to allow** is **None** | **Domain allowlist** is **None** | Those hosts, plus the domains under **Add a website** or **Additional allowed domains** |
| **Which sites to allow** is **Standard download sites only** | **Domain allowlist** is **Package managers only** | The same, plus common package registries and `github.com` |
| **Which sites to allow** is **Any website** | **Domain allowlist** is **All domains** | Any host, unless your organization applied the [HIPAA configuration](https://claude.com/docs/cowork/hipaa-setup.md#limit-network-access-for-cowork-shell-commands) |

## Connectors and MCP servers

The network settings on this page don't apply to connectors, desktop extensions, or local Model Context Protocol (MCP) servers. Entering a service's domain in **Add a website** or **Additional allowed domains** doesn't change what any of them can reach. Claude Desktop handles connector requests outside the VM and usually sends them through Anthropic's servers, which contact the service. Desktop extensions and local MCP servers run on your computer, outside the VM, and use your computer's network connection.

MCP servers that a plugin adds, including its connectors, might be an exception. They're usually outside the VM too. In some setups, such as when your organization turns on the `requireCoworkFullVmSandbox` managed setting, Claude might start them in the VM or contact them from the VM. The network settings then apply to that traffic, and a host that isn't allowed is blocked.

On Team and Enterprise plans, your admin manages connectors and desktop extensions in **Organization settings > Connectors**.

If your organization deploys Claude Desktop with its own model provider, Claude Desktop contacts each connector's service directly from your computer and ignores `requireCoworkFullVmSandbox`. For the controls in that case, see [MCP, plugins, skills, and hooks](https://claude.com/docs/third-party/claude-desktop/extensions.md).

## Download-only hosts

If a task can reach these hosts, it can download from them, but uploads to them are blocked. This doesn't apply when **Which sites to allow** is **Any website**, or when your organization's **Domain allowlist** is **All domains**. To publish or push, [use a terminal on your own computer](#push-or-publish-from-your-own-computer).

| Host | Works | Blocked |
| - | - | - |
| `registry.npmjs.org`, `registry.yarnpkg.com`, `crates.io` | Package installs and `npm audit` | Publishing, unpublishing, and account changes |
| `github.com` | `git clone`, `git fetch`, and `git pull` over HTTPS | `git push`, other uploads, Git LFS, and SSH remotes (`git@github.com:`) |

If your organization deploys Claude Desktop with its own model provider, your admin's [list of allowed hosts](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) replaces these settings. In that case, Claude Desktop doesn't block uploads to these hosts.

These limits aren't a security boundary. Don't rely on them alone to keep data inside the VM.

## What a blocked command shows

The command fails, and its output usually says why. A `git push` prints this line:

```text theme={null}
remote: Cowork blocked this request: only git clone, git fetch and plain downloads from GitHub work here, not git push, other uploads or Git LFS. To push or upload, use a terminal on your own computer.
```

A publish command gets the message below. npm shows only its short form, `403 Package registry is download-only`.

```text theme={null}
Package registries are download-only inside Cowork: publishing, unpublishing and account changes are blocked. Run those commands in a terminal on your own computer.
```

Two errors don't say why. With an SSH remote, `git` reports a closed connection, for both fetch and push. Git LFS reports an `Authorization error`. To clone or fetch from an SSH remote, use its `https://github.com/` URL instead.

## Servers with outdated encryption

Starting January 4, 2027, shell commands might not connect to servers that support only finite field Diffie-Hellman key exchange or DSA keys. PostgreSQL clients, such as `psql`, might connect to those servers without encryption instead. To prevent that, set `sslmode=require` or a stricter value.

For repositories on Azure DevOps or AWS CodeCommit, use `https://` URLs in tasks instead of SSH remotes. For other servers, see how to check and update [SSH and SFTP servers](https://claude.com/docs/third-party/claude-desktop/older-servers.md#check-an-ssh-or-sftp-server) and [HTTPS servers](https://claude.com/docs/third-party/claude-desktop/older-servers.md#check-an-https-server). Before restarting an SSH server, run `sshd -t`, because the server won't start with settings that it doesn't support.

## Push or publish from your own computer

Ask Claude to make the changes in a folder you connected to the task. Then open a terminal on your own computer and go to that folder. Review the changes, then commit and push them or run the publish command yourself.

## Related

These pages cover related topics.

* [Organize work with projects](https://claude.com/docs/cowork/guide/projects.md) for the folders a task can read and write
* [Install plugins](https://claude.com/docs/cowork/guide/plugins.md) for what a plugin can add to Cowork
* [Cowork overview](https://claude.com/docs/cowork/overview.md) for an introduction to Cowork
