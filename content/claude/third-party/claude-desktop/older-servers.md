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

# Notice about older servers

> Dismiss the Claude Desktop notice about older servers (Some servers may need an update), and check whether your HTTPS and SSH servers need a change.

The Claude Desktop notice "Claude may stop connecting to some older servers" is an advance warning of a security change. Nothing is broken, and the notice appears even when none of your servers is affected. The notice's **Details** window is titled **Some servers may need an update** or **An upcoming change for some servers**.

The steps apply to Claude for Government and [Claude Desktop on third-party (3P)](https://claude.com/docs/third-party/claude-desktop/overview.md).

> [!NOTE]
>
> Hosts for [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) have a separate notice, with different requirements and dates. See the [changelog](https://claude.com/docs/cowork/changelog.md#v19-39161-1).

## Affected connections and dates

In chats and tasks, Claude runs commands such as `curl`, `git`, and `ssh`. When Claude runs them there, these commands will stop connecting to HTTPS and SSH servers that support only older encryption methods, such as finite field Diffie-Hellman key exchange or DSA keys.

Have your servers ready by January 4, 2027. That date replaces any other one in the notice or the changelog. The change also applies to 3P with the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), where users don't see the notice.

## Dismiss the notice

If the **Details** window is open, click **Done**. Then click the **X** on the notice at the top of the app. The notice can return, for example after an app update.

In Claude for Government, each user dismisses the notice, because the admin portal has no setting that hides it. On 3P, an administrator can hide the notice and the app's other deprecation warnings until their last 24 hours. Set [`disableConfigDeprecationWarnings`](https://claude.com/docs/third-party/claude-desktop/configuration#disableconfigdeprecationwarnings) to `true` in the [configuration source that your devices use](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device).

## Check your servers

Run the checks from your users' network. Check the servers that your plugins' command-line tools connect to, and the servers on your list of allowed hosts. To find that list, follow the steps for your deployment:

* **Claude for Government**: in the admin portal, go to **Settings > Config > Sessions and access > Allowed network hosts**. [**Allowed network hosts**](https://claude.com/docs/government/config/settings.md#allowed-network-hosts) can differ by organization and directory group.
* **3P**: find [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts), or its earlier name `coworkEgressAllowedHosts`, in your configuration. In the Enterprise Admin Console, go to **Organization settings > Desktop 3P > Capabilities > Allowed egress hosts**.

For a wildcard entry, such as `*` or `*.example.com`, check the servers that your users have Claude connect to.

### Check an HTTPS server

You need a Bash terminal in which the output of `openssl version` starts with `OpenSSL` and shows version 3 or later:

* **Windows**: use Git Bash or Windows Subsystem for Linux (WSL).
* **macOS**: install OpenSSL first, because the built-in `openssl` is LibreSSL, which can give wrong results.

In that terminal, run this command with your server's name and port. If your users reach the server through a proxy, add the proxy after `s_client`, as in `-proxy proxy.example.com:8080`.

```bash theme={null}
openssl s_client -connect git.example.com:443 \
  -cipher ECDHE+AESGCM -groups P-256:P-384:P-521 \
  </dev/null 2>&1 | grep -E 'Cipher is|sigalg'
```

Find the first result in this list that matches your output, and follow its instructions. After each change, run the command again.

* **No output**: the check didn't run or didn't reach the server. Run the command without the `| grep` part to see the error.
* **`Cipher is (NONE)`**: confirm that the port is right and that no firewall or proxy blocks the connection. Then turn on ECDHE cipher suites that use AES-GCM, and turn on the P-384 curve. Keep the server's current cipher suites turned on too. If the server's certificate has a DSA key, replace it with an ECDSA or RSA certificate.
* **A `sigalg` value that starts with `dsa` or `DSA`**: get a certificate from a certificate authority that signs with ECDSA or RSA
* **`Cipher is` followed by a cipher name**: the server needs no change

### Check an SSH or SFTP server

In a terminal, run this command with your server's name and port:

```bash theme={null}
ssh -o "KexAlgorithms=-diffie-hellman-*,mlkem*,sntrup*" -o "HostKeyAlgorithms=-ssh-dss*,ssh-rsa*" -p 22 git.example.com
```

Find the first result in this list that matches your output, and follow its instructions. After each change, run the command again.

* **`no matching key exchange method found`**: add `ecdh-sha2-nistp521` alongside the server's current key exchange methods
* **`no matching host key type found`**: add a 384-bit ECDSA host key alongside the server's current keys, and update any client that pins the server's fingerprint. If the server's `HostKeyAlgorithms` setting doesn't allow ECDSA, also add the new key's type to that setting, such as `ecdsa-sha2-nistp384`.
* **`REMOTE HOST IDENTIFICATION HAS CHANGED`**: you can get this warning after a host key is added to the server, but it can also mean that someone is intercepting the connection. If nobody recently added a host key to the server, don't remove or trust any keys, and contact your security team. Otherwise, follow these steps:
  1. On the server itself, not over this connection, get the fingerprint of the host key of the type that the warning names. For example, for an ECDSA key on a Linux or macOS server, run `ssh-keygen -lf /etc/ssh/ssh_host_ecdsa_key.pub`.
  2. Confirm that it matches the fingerprint in the warning. If it doesn't, stop and contact your security team.
  3. On your computer, run `ssh-keygen -R git.example.com` to remove the saved key, using the host name that the warning shows. For a port other than 22, include the port, as in `ssh-keygen -R "[git.example.com]:2222"`.
  4. Run the check again, and trust the server only if the prompt shows the same fingerprint.
* **A prompt to trust the server or enter a password, a successful sign-in, or `Permission denied` followed by sign-in methods such as `(publickey)`**: the server needs no change for chats and tasks

## Switch Azure DevOps and AWS CodeCommit to HTTPS

In chats and tasks, Git over SSH will stop working with Azure DevOps and AWS CodeCommit. If your users work with either service, have them set up HTTPS credentials for the service and change each clone's remote to the repository's `https://` URL.

If your [list of allowed hosts](#check-your-servers) allows the SSH host for Azure DevOps, also allow the host in the repository's `https://` URL, such as `dev.azure.com` or `your-org.visualstudio.com`. On 3P, if an entry for either service ends in `:22`, allow the HTTPS host on port 443.
