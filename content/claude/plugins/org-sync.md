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

# Sync your organization's plugins from a repository

> Distribute your organization's plugins from a GitHub or GitLab repository through organization settings, including repository requirements and GitLab setup.

You can distribute your organization's own plugins by syncing a Git repository that holds them to [**Plugins & skills** or **Plugins**](https://claude.ai/admin-settings/skills?tab=inventory) in **Organization settings**. Members then find those plugins, with the availability you set, under [**Customize > Plugins**](https://claude.ai/customize/plugins). Where a member's sidebar shows **Plugins** in place of **Customize**, they find them under **Plugins**.

This page is for the Owner who adds the repository and for the engineer who maintains it. It covers the requirements the repository and its plugin entries must meet for the sync to accept them.

> [!NOTE]
>
> * If you're choosing who gets each plugin once the repository syncs, see [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md#set-availability)
> * If you're writing the `marketplace.json` file, see [Create a marketplace](https://code.claude.com/docs/en/plugins/create-marketplace) in the Claude Code docs

To get started, check [how organization sync gets access to your repository](#give-organization-sync-access-to-your-repository) for your Git host, then check your `marketplace.json` against [the plugin sources that organization sync accepts](#plugin-sources-that-organization-sync-accepts).

## Give organization sync access to your repository

Members don't need access to the repository themselves, and their Git credentials aren't involved. Organization sync reads the marketplace repository's default branch through your organization's GitHub or GitLab connection on claude.ai, whichever matches the repository's host:

* **github.com**: the Claude GitHub App, which you install during [Sync a marketplace from github.com](#sync-a-marketplace-from-github-com)
* **Your GitHub Enterprise Server host**: your organization's [GitHub Enterprise App](https://code.claude.com/docs/en/github-enterprise-server#admin-setup)
* **gitlab.com or your self-managed GitLab instance**: the access token in your organization's [GitLab configuration](#sync-a-gitlab-hosted-marketplace) for that host

### Sync a marketplace from github.com

When you sync a marketplace from github.com, organization sync reads the repository through the Claude GitHub App, and you choose the availability its plugins start with as you add it. To sync a marketplace from a private or internal repository on github.com:

**1. Open Plugins & skills or Plugins**

Go to [**Plugins & skills** or **Plugins**](https://claude.ai/admin-settings/skills?tab=inventory) in **Organization settings**.

**2. Select Sync from GitHub**

* **On the Plugins & skills page**: select **Add**, then **Sync from GitHub**
* **On the Plugins page**: select **Add plugins**, then **Sync from GitHub**

**3. Connect to GitHub**

If the dialog shows **Connect to GitHub**, select it and authorize. GitHub returns you to the dialog.

**4. Choose the repository**

Search for the repository or enter it as `owner/repo`. The list shows private and internal repositories.

**5. Install the Claude GitHub App if needed**

If the repository isn't in the list, select the **Install the Claude GitHub App** link at the bottom of the list, or the install button there if the list has no repositories. Grant the app access to the repository on GitHub and return to the dialog.

**6. Turn on automatic sync**

Make sure **Sync automatically** is on, so that the marketplace syncs each time someone pushes to the default branch. Claude creates the webhook on the repository for you.

**7. Choose the default access**

Choose the **Default access** for the plugins in this marketplace.

**8. Create the marketplace**

Select **Create**.

The marketplace's page opens, and **Last synced** shows **Syncing...** until the first sync finishes. If the dialog says **The Claude GitHub App is not installed on** the repository, grant the Claude GitHub App access to the repository on GitHub and try again.

To turn on automatic sync later, open the marketplace from [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) in **Organization settings** and turn on **Sync automatically**. If it shows **No webhook yet**, select **Configure webhook**, then **Enable webhook**.

### Sync a GitLab-hosted marketplace

Syncing a marketplace from GitLab needs a GitLab configuration for the host first, which holds the access token that organization sync reads the repository with.

Before you add the configuration, create the access token in GitLab. A personal, group, or project access token works if it can read the marketplace project and any plugin source projects on the same host. Give it the permissions for what you want Claude to do:

* **Sync the marketplace**: the `read_api` scope on a legacy token, or **Project: Read**, **Branch: Read**, and **Repository: Read** on a fine-grained token, with at least the Reporter role for either
* **Create the webhook for automatic sync as well**: the `api` scope on a legacy token, or **Webhook: Create and Delete** added to a fine-grained token, with the Maintainer role for either

With a token that can't create webhooks, you can still use automatic sync. It starts after the marketplace's webhook is added in GitLab. For the steps, see [Finish the webhook in GitLab](#finish-the-webhook-in-gitlab).

To sync a marketplace from gitlab.com or a self-managed GitLab instance, follow these steps:

**1. Add a GitLab configuration**

As an [Owner](https://code.claude.com/docs/en/server-managed-settings#access-control), add a GitLab configuration for that host at [**Organization settings > Git providers**](https://claude.ai/admin-settings/source-control#gitlab). GitLab configurations are in public beta and apply only to plugin marketplace sync.

**2. Sync from GitLab**

Go to [**Plugins & skills** or **Plugins**](https://claude.ai/admin-settings/skills?tab=inventory) in **Organization settings**, then:

* **On the Plugins & skills page**: select **Add**, then **Sync from GitLab**
* **On the Plugins page**: select **Add plugins**, then **Sync from GitLab**

When you add it, enter the project's HTTPS URL, such as `https://gitlab.example.com/platform/claude-plugins`.

Organization sync reads the project's default branch. If you turn on **Sync automatically**, only pushes to the default branch start a sync.

#### Finish the webhook in GitLab

If the access token can't create the webhook, Claude shows **Finish webhook setup in GitLab** with a webhook URL and a token to add in your GitLab project under **Settings > Webhooks**.

> [!NOTE]
>
> Claude shows the token once. Copy it into GitLab before you close the dialog.

The dialog names the GitLab field the token goes in:

* **Secret token**: paste the token into **Secret token** in GitLab
* **Signing token**: select **Generate signing token** in GitLab, then replace the generated value with the token from Claude

Turn on **Push events** for the webhook and save it. The marketplace then syncs when someone pushes to the default branch.

If you lose the token, replace the webhook to get a new one. The old token stops working. To replace the webhook, follow these steps:

**1. Open the webhook settings**

Open the marketplace from [**Marketplaces**](https://claude.ai/admin-settings/skills?tab=marketplaces) in **Organization settings** and select **Configure webhook** beside **Sync automatically**.

**2. Remove the webhook**

Select **Remove webhook**. The dialog closes.

**3. Turn the webhook on again**

Select **Configure webhook** again, then **Enable webhook**. The dialog shows a new token.

**4. Replace the webhook in GitLab**

In your GitLab project, go to **Settings > Webhooks**, delete the old webhook, and add a new one with the URL and token from the dialog.

## Plugin sources that organization sync accepts

The repository you sync is a [plugin marketplace](https://code.claude.com/docs/en/plugins/create-marketplace): it has a `.claude-plugin/marketplace.json` file that lists your plugins and the location of each one. On a [Team or Enterprise plan](https://claude.com/pricing), organization sync applies these rules to the marketplace repository and to each plugin source the marketplace lists:

* **Marketplace repository**: on github.com and gitlab.com, the marketplace repository must be private or internal
* **Plugin source types**: each plugin source must be of type `github`, `url`, or `git-subdir`, or a [relative path](https://code.claude.com/docs/en/plugins/marketplace-reference#relative-path-plugin-source) that starts with `./`. If you list a plugin by bare name under `metadata.pluginRoot`, organization sync rejects it as an unsupported source. Write the path out instead, such as `./plugins/deploy-tools`
* **Private plugin sources**: a plugin source can be private when it's one of the following:
  * A github.com source that shares the marketplace repository's owner. If that owner is a personal GitHub account and you add the marketplace on or after December 10, 2026, the source must also be in the marketplace repository itself
  * A source on your organization's GitHub Enterprise host with the GitHub Enterprise App installed on the repository
  * A `url` or `git-subdir` source on the same GitLab host as the marketplace repository. On gitlab.com, the source must also be under the same top-level group or user namespace as the marketplace repository
* **Public plugin sources**: any other plugin source must be a public repository on github.com, gitlab.com, or bitbucket.org, which organization sync fetches without credentials. Organization sync rejects plugin sources on hosts these rules don't cover

To include private plugins, place the plugin folders inside the marketplace repository and reference them with a relative path. Organization sync packages each plugin during distribution, so members never need access to a separate source repository. For example, this `marketplace.json` plugin entry references a plugin you committed at `plugins/deploy-tools` in the marketplace repository:

```json theme={null}
{
  "name": "deploy-tools",
  "source": "./plugins/deploy-tools"
}
```

### Keep executables out of the top-level bin directory

Don't include a top-level `bin/` directory in any plugin you distribute through organization settings. By default, claude.ai rejects a plugin that has one, whether the plugin arrives by marketplace sync or by direct upload to [**Plugins & skills** or **Plugins**](https://claude.ai/admin-settings/skills?tab=inventory) in **Organization settings**. The error message starts with `Plugin contains a top-level bin/ directory`. On marketplace sync, organization sync rejects that plugin and syncs the rest of the marketplace.

Keep executables in another directory, such as `scripts/`, and reference them as `${CLAUDE_PLUGIN_ROOT}/scripts/<name>` from your [skills, hooks, or MCP server configs](https://code.claude.com/docs/en/plugins/manifest-reference#environment-variables).

## Next steps

* [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md#set-availability): set each synced plugin to available, installed by default, or required
* [Roll out a plugin to your whole organization](https://claude.com/docs/plugins/org-rollout.md): reach members in claude.ai and Cowork and developers in the Claude Code command line with one plugin
* [Create a marketplace](https://code.claude.com/docs/en/plugins/create-marketplace) in the Claude Code docs: write the `marketplace.json` file that lists your plugins
