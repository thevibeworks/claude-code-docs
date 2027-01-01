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

# Set up a plugin marketplace

> Distribute plugins to Claude Desktop on 3P from a git repository or an HTTPS host, install them automatically, and roll out updates.

A plugin marketplace is a catalog file (`marketplace.json`) that lists Claude plugins, and it's the recommended way to distribute your organization's plugins. You host the marketplace [in a git repository](#create-the-marketplace-repository) or [over HTTPS](#host-the-marketplace-over-https-instead-of-git), then [add it to your configuration](#configure-the-marketplace). Claude Desktop keeps each device in sync, in both the Claude and Code tabs.

> [!NOTE]
>
> If devices can't reach a git server or an HTTPS file host, [deploy plugins from a directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md) instead.

## Create the marketplace repository

**1. Install git on each device**

Install Git for Windows on Windows, the Xcode Command Line Tools on macOS, and the `git` package on Linux. In Claude Desktop 20.12914.0 or later, you can skip this step unless an entry sets `credentialKind` to `"userGit"`, or your plugins keep files in Git LFS. Marketplaces that users add in **Code** also still need Git.

**2. Add your plugins to a repository**

Put each plugin in its own folder, such as `plugins/expense-policy`. Commit the plugin's files, because Claude Desktop doesn't fetch git submodules.

**3. List the plugins**

Create this file at the repository's root, in [Claude Code's marketplace format](https://code.claude.com/docs/en/plugin-marketplaces):

```json .claude-plugin/marketplace.json theme={null}
{
  "name": "acme-internal",
  "owner": { "name": "Acme IT" },
  "plugins": [
    {
      "name": "expense-policy",
      "source": "./plugins/expense-policy",
      "description": "Answers questions about Acme travel and expense policy"
    }
  ]
}
```

The marketplace `name` can have up to 128 ASCII letters, digits, periods, underscores, and hyphens. It must start with a letter or digit and can't end with a period. The names `unknown`, `org`, and `org-provisioned` are reserved.

> [accordion] List a plugin from another repository
>
> A plugin's `source` can point at another git repository on your marketplace's git host, `github.com`, `gitlab.com`, or `bitbucket.org`. Give the `source` a full commit SHA in `sha` if your organization doesn't control that repository.
>
> * **Credential**: Claude Desktop uses your [marketplace credential](#marketplace-credentials) for the clone only if the plugin's repository is on the same git host as your marketplace. On a host that many organizations share, such as `github.com`, both repositories must also have the same owner.
> * **Automatic installation**: if your marketplace has a credential and no [pin](#pin-the-marketplace), a plugin without `sha` installs at its newest commit. In other marketplaces, including Anthropic's, the plugin installs automatically only with a full commit SHA in `sha`. Users can still install it themselves.
> * **Updates**: when you push a change to a plugin's own repository, devices don't get it until the marketplace changes, or until a user refreshes the marketplace or updates the plugin

## Host the marketplace over HTTPS instead of git

You can serve a marketplace as static files from a web server, artifact repository, or object store, so devices don't need git. The fetch goes through the same proxy and TLS path as the rest of the app.

1. Package each plugin as a zip archive, with the plugin and its `.claude-plugin/plugin.json` at the root. Put the files themselves in the archive, not symbolic links. Claude Desktop 20.10192.0 or later replaces a symbolic link with a copy of the file that the link points to, if that file is in the same archive. Earlier versions replace the link with a text file that holds only the path of the other file.
2. List each archive's `url` and `sha256` in `marketplace.json`.
3. Serve the archives and `marketplace.json` from the same HTTPS origin. Claude Desktop sends the [marketplace credential](#marketplace-credentials) only to that origin.

```json marketplace.json theme={null}
{
  "name": "acme-internal",
  "owner": { "name": "Acme IT" },
  "plugins": [
    {
      "name": "expense-policy",
      "description": "Answers questions about Acme travel and expense policy",
      "source": {
        "source": "archive",
        "url": "https://plugins.acme.example.com/claude/expense-policy-1.3.0.zip",
        "sha256": "9f2c04d1...b8e7 (64-character hex SHA-256 of the zip)"
      }
    }
  ]
}
```

Claude Desktop verifies each archive's `sha256` before unpacking it. If an archive fails to download or fails its digest check, Claude Desktop doesn't install that archive, and the marketplace's other plugins stay available. A device that already has the plugin keeps the earlier version. Before Claude Desktop 19.39161.0, one failed archive makes the app install nothing from that fetch and retry on the next sync.

A plugin's `source` can also point at a git repository. Claude Desktop clones that repository without a credential, so your perimeter firewall must allow the repository's host. Before Claude Desktop 20.12914.0, the device also needs Git. The plugin installs automatically only when its `source` has a full commit SHA in `sha`.

## Configure the marketplace

Add the marketplace where you manage your configuration:

> [tab] MDM or bootstrap server
>
> Add an entry to [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces). This example has one GitHub marketplace and one HTTPS marketplace:
>
> ```json theme={null}
> [
>   {
>     "source": "github",
>     "repo": "acme-corp/claude-plugins",
>     "ref": "a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0",
>     "credentialKind": "userGit",
>     "installationPreference": "auto_install"
>   },
>   {
>     "source": "url",
>     "url": "https://plugins.acme.example.com/claude/marketplace.json",
>     "credentialKind": "inferenceCredential",
>     "installationPreference": "available"
>   }
> ]
> ```
>
> In a macOS profile or the Windows registry, [encode the array as a string](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types). On Windows, use the [same registry hive](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) as the rest of your configuration, because the app ignores user policy when machine policy is present.

> [tab] Enterprise Admin Console
>
> In **Organization settings**, go to the [**Plugins** page under **Desktop 3P**](https://claude.com/docs/third-party/claude-desktop/admin-console.md#plugin-marketplaces). Under **Plugin marketplaces**, click **Add**, fill in the entry, and click **Save changes**.

> [tab] In-app configuration
>
> In the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), go to **Plugins**, click **Add marketplace**, and choose **Blank**, **GitHub repo**, **Git URL**, or **Marketplace URL**. The form validates the entry and exports the encoded JSON for you.
>
> In Claude Desktop 20.3155.0 or later, click **Validate** in the entry to check the marketplace itself. Claude Desktop fetches the marketplace without installing anything, and tells you why it can't load, which of its plugins Claude Desktop would leave out, and which [plugin levels](#set-a-level-for-each-plugin) have no effect.
>
> ![In-app configuration window Plugins section showing the plugin marketplaces card with an open Add marketplace menu offering Blank, GitHub repo, and Git URL, above the organization plugins folder path with two loaded plugins.](https://mintcdn.com/claude-ai/JnLDSb03Rtghdgpj/images/third-party/config-window-plugin-marketplaces.png?fit=max\&auto=format\&n=JnLDSb03Rtghdgpj\&q=85\&s=a9bdd6d5bdbf22716340aedf1cc2d16b)
>
> The Plugins section of the in-app configuration window, with the Add marketplace menu and the organization plugins folder.

The marketplace appears as its own section of the **Plugins** page in Claude Desktop, labeled **Managed by your organization**. It replaces a user-added marketplace that has the same `repo`, `url`, or `name`.

Each entry takes these fields:

| Field | Description |
| - | - |
| `source` | Required. `"github"`, `"git"` for another git host, or `"url"` for a marketplace hosted over HTTPS. |
| `repo` | For `github` sources, the repository as `owner/name` |
| `url` | The HTTPS clone URL, or the address of `marketplace.json`. Leave out credentials, any query string, and any `user@` before the host name. |
| `ref` | For git sources, a branch, a tag, or a full 40-character commit SHA |
| `path` | For git sources, the subdirectory that holds `.claude-plugin`, if it isn't the root |
| `manifestSha256` | For `url` sources, the hex SHA-256 of `marketplace.json`. Claude Desktop refuses a file with any other digest. |
| `expectedName` | Claude Desktop rejects the fetch unless the `name` in `marketplace.json` matches exactly, so a renamed marketplace can't silently replace another |
| `credentialKind` | [How Claude Desktop authenticates](#marketplace-credentials) |
| `credentialHelper` | The path of your [helper](#how-a-marketplace-credential-helper-runs). Required, and only valid, when `credentialKind` is `"credentialHelper"`. |
| `installationPreference` | [Whether plugins install automatically](#marketplace-installation-preferences) |
| `plugins` | [A level for each plugin](#set-a-level-for-each-plugin). Valid only when `installationPreference` is `"by_plugin"`. |

## Marketplace installation preferences

Set `installationPreference` to choose how the marketplace's plugins reach users:

| Value | Behavior |
| - | - |
| `"available"` (default) | Users install the plugins that they want |
| `"auto_install"` | Every plugin installs automatically, including plugins that you add later. A plugin that a user uninstalls stays uninstalled. |
| `"required"` | Every plugin installs automatically, and users can't uninstall or disable it |
| `"by_plugin"` | Each plugin has [a level of its own](#set-a-level-for-each-plugin). Requires Claude Desktop 20.3155.0 or later |

With `"auto_install"` or `"required"`, Claude Desktop leaves out any plugin whose archive has no `sha256`.

### Set a level for each plugin

In Claude Desktop 20.3155.0 or later, you can give the plugins of one marketplace different levels. Set the entry's `installationPreference` to `"by_plugin"`, and list the plugins under `plugins`, by their names in `marketplace.json` and in the same letter case:

```json theme={null}
{
  "source": "github",
  "repo": "acme-corp/claude-plugins",
  "ref": "a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0",
  "credentialKind": "userGit",
  "installationPreference": "by_plugin",
  "plugins": {
    "deploy-guard": "required",
    "expense-policy": "auto_install",
    "old-reports": "not_available",
    "*": "available"
  }
}
```

* **`"available"`, `"auto_install"`, and `"required"`**: these levels do for one plugin what they do for a whole marketplace. `"auto_install"` and `"required"` need the same [pin](#pin-the-marketplace).
* **`"not_available"`**: Claude Desktop hides the plugin, and stops loading it for users who already have it. Claude Desktop also hides a plugin if it can't read the level, for example because the level is misspelled. If you misspell the plugin's name instead, the level has no effect, and the plugin gets the level of `"*"`. To find such names, click **Validate** in the in-app configuration window.
* **`"*"`**: sets the level of every plugin that you don't name. If you leave `"*"` out, users can install those plugins themselves, unless [`marketplace.json` on a trusted origin](#per-plugin-auto-install-from-a-trusted-origin) sets another level.

> [!WARNING]
>
> Update every device before you set `"by_plugin"`. An earlier version of Claude Desktop ignores the whole entry. The earlier version adds no plugins from the marketplace, and a device that already has the marketplace keeps its plugins, including the ones that you set to `"not_available"`. A [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) doesn't start with `"by_plugin"` in its configuration, so don't use the value there.

### Pin the marketplace

A pin sets exactly which version devices get. To pin a git marketplace, set `ref` to a full commit SHA. To pin a `url` marketplace, set `manifestSha256`. An unpinned git marketplace follows the branch or tag in `ref`, or the default branch if you leave `ref` out.

> [!WARNING]
>
> The plugins of an `"auto_install"` or `"required"` marketplace reach every device without a question to the user, and the plugins' hooks and programs run there. Without a pin, whoever can change the marketplace, or runs its server, decides what runs on every device. To approve each version before devices get it, set a pin.

Some marketplaces need a pin to install automatically, and behave as `"available"` without one:

| Marketplace | Pin |
| - | - |
| Git repository on a [public host](#public-hosts), if the repository is public or the entry has no credential | Required |
| `url` marketplace on a public host | Required |
| Private git repository with a `"userGit"` or `"credentialHelper"` credential | Optional |
| Git repository or `url` marketplace on any other host | Optional |
| [Some of Anthropic's marketplaces](#anthropic-marketplaces), although they're public | Optional |

Claude Desktop treats a public host that isn't [on its list](#public-hosts) as your organization's own server, so pin an entry on any host where people outside your organization can publish.

> [accordion] Public hosts
>
> Claude Desktop treats these hosts and their subdomains as public:
>
> * **Code hosts**: `github.com`, `gitlab.com`, `bitbucket.org`, `dev.azure.com`, `visualstudio.com`, `codeberg.org`, `sr.ht`, `gitea.com`, `gitee.com`, `huggingface.co`
> * **File hosts**: `githubusercontent.com`, `github.io`, `gitlab.io`, `bitbucket.io`, `codeberg.page`, `jsdelivr.net`, `unpkg.com`, `pages.dev`, `workers.dev`, `r2.dev`, `netlify.app`, `vercel.app`, `web.app`, `firebaseapp.com`, `cloudfront.net`, `digitaloceanspaces.com`, `amazonaws.com`, `amazonaws.com.cn`, `googleapis.com`, `core.windows.net`
>
> On the code hosts, Claude Desktop checks at each fetch that an unpinned repository with a credential is private before it installs plugins automatically. [Anthropic's marketplaces that need no pin](#anthropic-marketplaces) skip this check. On any other host, such as your own GitLab or GitHub Enterprise server, Claude Desktop doesn't check, so the plugins install and update even if anyone can read the repository.

> [accordion] Anthropic's marketplaces that need no pin
>
> The pin is optional for a `github` entry whose `repo` is `anthropics/knowledge-work-plugins`, `anthropics/financial-services`, `anthropics/claude-for-legal`, or `anthropics/life-sciences`, if the entry has no `ref`. Every device then follows the newest version that Anthropic publishes. With a branch or tag in `ref`, the entry needs a full commit SHA instead. `anthropics/claude-plugins-official` always needs a full commit SHA.

> [accordion] Unpinned plugins that start to install after an update to 19.9903.0
>
> Before Claude Desktop 19.9903.0, these `"auto_install"` or `"required"` entries behaved as `"available"` until they had a pin: a Git entry with no credential or a `url` entry on your organization's own server, and a `github` entry with no `ref` for one of Anthropic's four marketplaces.
>
> If your configuration holds one of these entries with no pin, its plugins start to install when a device updates. This includes a `url` entry on your inference gateway's or bootstrap server's origin, if that origin isn't on a public host: every plugin in the marketplace installs, not only the plugins that `marketplace.json` marks. To keep the plugins optional, set the entry's `installationPreference` to `"available"` before devices update. To install one version only, set the pin.

### Per-plugin auto-install from a trusted origin

If you serve a `url` marketplace from the origin of your [inference gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md) or [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), you can install individual plugins automatically, without a pin. On any other origin, Claude Desktop ignores the preferences that `marketplace.json` sets for its plugins.

1. Leave the configuration entry's `installationPreference` at `"available"`. With `"auto_install"` or `"required"`, the entry's value applies to every plugin instead. With `"by_plugin"`, a level that [the entry sets for a plugin](#set-a-level-for-each-plugin) replaces the one in `marketplace.json`.
2. In `marketplace.json`, set `installationPreference` beside the plugin's `name` to `"auto_install"` or `"required"`, and give the plugin's archive a `sha256`.

Claude Desktop picks up a newly published version without a configuration change or an app relaunch. A plugin marked `"auto_install"` that the user removes stays removed. Users can't remove or turn off a plugin marked `"required"`, and Claude Desktop installs it again for a user who removed it under an earlier version.

## Marketplace credentials

Claude Desktop fetches the marketplaces in `allowedPluginMarketplaces` on the host operating system, outside the sandbox VM. The credential is used only for this fetch and is never passed into the VM or exposed to the model. Devices must be able to reach the marketplace's host, but the host needs no entry in [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts).

Set `credentialKind` to match your host:

| Value | When to use it | What Claude Desktop sends |
| - | - | - |
| `"anonymous"` (default) | The host needs no sign-in | No credential |
| `"userGit"` | Each user has read access through their own account | The credential from the user's git credential helper, as HTTP Basic for a `url` source |
| `"credentialHelper"` | You supply a token from a script | [What your helper prints](#how-a-marketplace-credential-helper-runs) |
| `"inferenceCredential"` | Your gateway or bootstrap server hosts a `url` marketplace | That server's existing credential |

With `"inferenceCredential"`, a marketplace on your gateway or bootstrap server is private to signed-in members without a separate credential. With this value, Claude Desktop sends a credential only when the marketplace is on one of these origins:

* **Your gateway**: Claude Desktop sends the same `Authorization` bearer as for inference. An API key sent as `x-api-key` doesn't work.
* **Your bootstrap server**: Claude Desktop sends the bootstrap sign-in token or your `bootstrapHeaders` and `bootstrapHeadersHelper` headers

With no credential to send, Claude Desktop makes no request, and the diagnostic report says why.

### How a marketplace credential helper runs

Claude Desktop runs the executable at `credentialHelper` as the signed-in OS user, at each fetch and update check. The helper must exit with code `0` within 30 seconds, without prompting. A new session waits only 5 seconds for an update check. If a run fails, users keep the version that they have.

Have the helper print one of these forms to stdout:

* **A bare token**: sent as the git password for `x-access-token`, which GitHub, GitLab, and Azure DevOps accept. A `url` source gets `Authorization: Bearer <token>`.
* **`username=<user>` and `password=<token>` lines**: for a host that needs a particular username, such as `x-token-auth` for Bitbucket Data Center or `gitlab+deploy-token-N` for a GitLab deploy token. A `url` source gets HTTP Basic.
* **`authtype=Bearer` and `credential=<token>` lines**: sent as a bearer header
* **A flat JSON object of HTTP headers**: for `url` sources only, such as `{"Authorization": "Bearer …", "X-Tenant": "acme"}`. Claude Desktop sends every header in it on each request to that marketplace. An inference credential helper's `{"token": …}` object doesn't work here.

The helper runs with these limits:

* **Arguments**: the helper gets no arguments and isn't told which marketplace it runs for, so use a separate helper for each credential
* **Path**: each entry takes one `credentialHelper` path. Where device management delivers the configuration, put each operating system's path in that system's profile or registry policy. In the Enterprise Admin Console, give each group of users its own marketplace list with [per-group permission policies](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies). Install the helper in a folder that only administrators can change, such as a folder under `C:\Program Files` on Windows.
* **Proxy**: the executable gets `HTTPS_PROXY` and `HTTP_PROXY` for the marketplace's host. If the server that issues your token needs a different proxy, set it inside the executable.

## Roll out marketplace updates

Publish a new version in the way that matches your marketplace:

* **Git marketplace**: push the change to the branch, or move the tag. If the marketplace is pinned, set `ref` to the new commit SHA and deploy the configuration.
* **`url` marketplace**: publish the new archive, then update its `url` and `sha256` in `marketplace.json`. If the marketplace is pinned, update `manifestSha256` and deploy the configuration. In Claude Desktop 19.39161.0 or later, users can't add plugins from the marketplace while their `manifestSha256` doesn't match the file.

A pinned marketplace syncs when the device receives the new pin. An unpinned marketplace syncs at launch, about every 10 minutes, and when a user opens a new session, **Plugins**, or **Settings**.

An update can replace the folders of all the marketplace's plugins on the device. Changes that a user made to the files there are then lost, and so are files that a plugin saved in its own folder. Have your plugins save their data somewhere else, such as in the user's home folder.

To remove a marketplace, delete its entry; Claude Desktop unregisters it and uninstalls its plugins on the next sync.

In Claude Desktop 19.28495.1 or later, you can also withdraw one plugin by taking it out of `marketplace.json`. Once a device fetches the new file, sessions in the Claude tab stop loading the plugin, and load it again when you list it again. A plugin that you took out earlier stops loading when the device updates to that version.

> [accordion] Server load and update delays for unpinned marketplaces
>
> * **What counts as a change**: a new commit, or any changed byte in a hosted `marketplace.json`, so keep timestamps out of that file. A new zip at the same URL goes unseen until `marketplace.json` changes.
> * **What your server gets**: each device asks a git server for the latest commit, or requests `marketplace.json`, at most once every 10 seconds per marketplace. After any change, each device clones the repository again, or downloads the archives that it needs for the plugins that it uses. Before Claude Desktop 19.39161.0, each device downloads every archive that `marketplace.json` lists
> * **When a user opens a plugin's page**: in Claude Desktop 20.10192.0 or later, if the user hasn't added the plugin, and the plugin's files are in an archive or another repository, the device fetches the marketplace again and downloads that plugin to show what it contains. Claude Desktop doesn't install the plugin, and deletes the download afterward.
> * **If the server is slow or an update fails**: a session waits up to 5 seconds for the marketplace's answer and up to 30 seconds in all, then starts with the copy it has. After a check that fails or gets no answer, or a new version that doesn't install, new sessions don't ask that marketplace again for five minutes. In Claude Desktop 19.28495.1 or later, once a marketplace's checks have failed for a day, the **Plugins** page shows "Couldn’t update this marketplace for over a day" under it, with the reason.
> * **With `userGit` or `credentialHelper`**: when a user opens or returns to a new session, or opens Plugins or Settings, Claude Desktop checks at most once every five minutes. A new skill can be missing from the `/` list until the user sends the first message

## Move a marketplace to a new source

If you change an entry's `repo`, `url`, or `path`, Claude Desktop treats the entry as a new marketplace and uninstalls the old marketplace's plugins. When the new source contains the same marketplace, follow these steps to keep users' plugins:

1. Update every device to Claude Desktop 3.6556.1 or later.
2. In the new source's `marketplace.json`, keep the marketplace `name` and the plugin names the same as in the old source.
3. In one configuration change, delete the old entry and add the new entry with `expectedName` set to that `name`, in the same letter case.
4. Leave `expectedName` set. Without `expectedName`, a device that hasn't yet loaded the new source removes the old marketplace and uninstalls its plugins.

On the next sync, users' plugins stay installed and run whatever the new source lists under the same names. The new entry's `installationPreference` applies.

* **If a device can't fetch the new source or rejects it**: the plugins from that marketplace stop loading on that device, and the **Plugins** page shows the reason in a banner. They load again once the device fetches the new source. Users may have to reinstall a plugin that a version before 1.44121.0 installed.
* **If Claude Desktop drops an entry in `allowedPluginMarketplaces` as invalid**: the move waits, and the plugins already installed from the old source keep loading, until you fix the entry.

## Troubleshoot a git marketplace that fails to load

When a marketplace fails to load, Claude Desktop shows the reason in a banner on the **Plugins** page. After you fix the cause on the device, click **Retry** in the banner. The marketplace's plugins then appear on the **Plugins** page without an app restart.

> [accordion] Git works in a terminal but fails in Claude Desktop
>
> The clone reads git's system-level configuration and skips settings made with `git config --global`. The separate lookup of a `"userGit"` credential reads both.
>
> Put the settings the clone needs, such as `http.sslBackend`, in the system-level file on each device. On Windows, write each setting with `git config --system <key> <value>` in a terminal opened as an administrator.
>
> * **More than one git on a Windows device**: Claude Desktop runs the first `git` on the user's `PATH`, and each git installation reads its own system-level file. In the user's terminal on the device, `git config --system --show-origin --list` lists the system-level settings of that first `git`, each with the path of the file that holds the setting.
> * **Certificate verification**: setting `http.sslVerify` to `false`, for every address or for the marketplace's address, doesn't turn off certificate verification for the clone.

> [accordion] CRYPT\_E\_NO\_REVOCATION\_CHECK (0x80092012)
>
> On Windows, git couldn't check whether a certificate has been revoked, for example because a TLS-inspecting proxy issued the server's certificate without a certificate revocation list (CRL) address. Either have the proxy issue certificates with a CRL address that devices can reach, or run these commands on each device in a terminal opened as an administrator:
>
> ```powershell theme={null}
> git config --system http.https://github.com/.sslBackend schannel
> git config --system http.https://github.com/.schannelCheckRevoke best-effort
> ```
>
> For a `"source": "git"` entry, replace `https://github.com/` in both commands with `https://`, the host name and any port from the entry's `url`, and a closing slash, such as `https://git.example.com:8443/`. If the error stays after **Retry**, check the address, because git gives no warning when it doesn't match.
>
> With these settings, git clones from that server instead of stopping at this error, and still refuses a certificate that Windows finds revoked. Git's connections to other servers don't change.

> [accordion] host git credential helper returned no credential
>
> The entry uses `"userGit"`, and the user's git credential helper returned no credential for the repository's host. Have the user run `git ls-remote <repository URL>` in their own terminal and complete the sign-in, so that their credential helper stores the credential. Then have the user click **Retry** in the banner.

> [accordion] The host's certificate authority is distrusted
>
> Where the system-level configuration names a certificate file in `http.sslCAInfo`, Claude Desktop gives git a copy of that file without the certificate authorities that Claude Desktop distrusts. With Apple's git on macOS, Claude Desktop does the same with git's default certificate file, and git still accepts a certificate that macOS itself trusts. In other cases, such as where git uses the certificate store of Windows or Linux, Claude Desktop doesn't change what git trusts.
>
> Where git uses the copy, a marketplace can stop syncing if its host's certificate leads only to one of these authorities, and the plugins that are already installed stay. To fix the sync, give the host a certificate from another authority. To keep the host's certificate, set `http.<url>.sslCAInfo` in the system-level configuration to a certificate file that lists the authority.

## Troubleshoot missing plugins

If a marketplace loads but a plugin is missing or doesn't install, find the symptom:

> [accordion] Plugins don't install or update automatically
>
> Check that the entry has a valid [pin](#pin-the-marketplace) if it needs one. A shortened commit SHA, `manifestSha256` on a git source, or `ref` on a `url` source can make an entry behave as `"available"`.
>
> Claude Desktop also installs and updates nothing automatically from an unpinned git marketplace when `main.log` has one of these messages:
>
> * **"anyone can read its repository"**: the entry has a credential, but the repository is public
> * **"couldn't check its repository"**: the host gave no clear answer on whether the repository is private
> * **"its address leads to a public host"**: the entry has no credential, and its server redirects git to a public host
>
> An unpinned entry with no credential also installs and updates nothing automatically if its server gives no answer.
>
> With either message about the repository, users keep the plugins that they have, and can still install and update plugins themselves.

> [accordion] A plugin is missing from the Plugins page
>
> * **The plugin's folder is a git submodule**: the **Plugins** page shows "Some plugin files couldn’t load", and can also show "1 configured marketplace couldn’t load". Replace the submodule with the plugin's files, and update `ref` if it pins a commit.
> * **`main.log` says `archive has no sha256`**: add the archive's digest to `marketplace.json`
> * **The plugin's archive is on another origin**: serve the archive from the same origin as `marketplace.json`
> * **`marketplace.json` sets `metadata.pluginRoot`**: Claude Desktop doesn't add `pluginRoot` to a plugin's path. Write each `source` as `./` followed by the full path from the repository's root, with forward slashes.
