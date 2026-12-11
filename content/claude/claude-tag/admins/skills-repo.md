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

# Set up a skills repository Claude can update

> Put your org's Claude Tag skills in a git repository with auto-sync, grant Claude write access, and Claude can open pull requests to improve its own skills from what it learns in channels.

A **skill** is a set of instructions that teaches Claude how to use a specific tool or follow a specific process (for example, which Datadog endpoints answer which questions, or your org's incident-response runbook). Claude Tag uses the same [skills format as Claude Code](https://code.claude.com/docs/en/skills). A **plugin** bundles one or more skills together.

You can upload skills one at a time in the console, but putting them in a git repository means Claude can open pull requests to improve them from what it learns working in your channels. You review the PR; once merged, every channel picks up the update.

## Set up the skills repository

**1. Create the repository**

A private or internal GitHub repository, laid out as a [Claude Code plugin marketplace](https://code.claude.com/docs/en/plugin-marketplaces): a `.claude-plugin/marketplace.json` file at the root that lists each plugin, and one folder per plugin. Each plugin bundles one or more skills. A public repository can't be selected in the next step; fork it into a private one first.

**2. Register the repository as a plugin marketplace**

For a github.com repository, the GitHub connector must be enabled for your organization. In [**Organization settings > Plugins & skills**](https://claude.ai/admin-settings/skills?tab=inventory), click **Add** and choose **Sync from GitHub**. If your organization settings list **Policy** as its own page, open **Plugins** instead, click **Add plugins**, and choose **Sync from GitHub**. Select the repository, make sure **Sync automatically** is on, and click **Create**.

When you click **Create**, and on every sync after that, the whole repository downloads as one archive by default. The archive can't be larger than 512 MiB. A repository whose archive is over that size, such as a large monorepo, is rejected even when the plugins in it are small.

If the archive is too large when you click **Create**, the dialog says the repository can't be used as a plugin marketplace, and the message below that starts with `Download too large`. Put the plugins in a smaller dedicated repository, or [upload the plugin as a zip file](#upload-a-plugin-as-a-zip-file) instead.

**3. Grant Claude write access to the repository**

At [`claude.ai/admin-settings/claude-tag`](https://claude.ai/admin-settings/claude-tag), open a [bundle](https://claude.com/docs/claude-tag/admins/add-connections.md) on the **Bundles** tab under **Claude's access**. In its **What's in it** section, select **Add**, then **Repository**, and pick the repository. The Claude GitHub App must already be linked to your GitHub organization; see [Configure GitHub access](https://claude.com/docs/claude-tag/admins/configure-github.md).

**4. Add the plugins to the bundle**

On the same bundle's page, select **Add**, then **Plugin**, and pick each plugin from your new marketplace. A plugin isn't in the bundle until you add it, and the bundle's plugins apply wherever the bundle applies; see [Choose where a bundle applies](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#attach-the-bundle) and [Attach plugins](https://claude.com/docs/claude-tag/admins/add-connections.md#attach-plugins).

**You'll see:** the repository and the plugins appear in the bundle's **What's in it** table, with **Repository** or **Plugin** as each row's type.

## How updates propagate

Once the repository is set up, Claude can propose changes and they reach channels automatically after you merge:

| Stage | What happens |
| :- | :- |
| Claude works in a channel | Using the skills currently attached to that scope |
| Claude proposes an update | Opens a pull request against the skills repository, under the Claude GitHub App identity, linked back to the thread that prompted it |
| You review and merge | The PR is yours to approve, edit, or close, like any contributor's |
| The marketplace syncs | On push to the default branch, the updated plugin syncs to your organization automatically |
| New threads pick it up | The next thread in any covered channel uses the updated skill |

Claude opens the PR, and you merge it. To require a person's approval before a change reaches the default branch, see [Require a second approval on Claude's pull requests](https://claude.com/docs/claude-tag/admins/configure-github.md#require-a-second-approval-on-claude%E2%80%99s-pull-requests).

## Prompt Claude to propose updates

Claude won't open skill PRs unprompted. Ask in the channel when something it learned should stick:

```text wrap theme={null}
@Claude that worked. Open a PR to the skills repo so the Datadog skill includes that query pattern.
```

Or set a routine that sweeps a channel's corrections into proposed updates:

```text wrap theme={null}
@Claude every Friday, review what you got wrong in this channel this week and open one PR to the skills repo with the fixes.
```

## Why a repository instead of uploading skills

You can also upload individual skills in the console without a repository. The repository pattern is worth the setup because Claude can propose changes to it, every change goes through version control and code review, and you can attach the same skills to multiple bundles without uploading them again.

## Upload a plugin as a zip file

To upload instead, in [**Organization settings > Plugins & skills**](https://claude.ai/admin-settings/skills?tab=inventory), click **Add** and choose **Upload a plugin**. If your organization settings list **Policy** as its own page, open **Plugins** instead, click **Add plugins**, and choose **Upload a file**. Upload a `.zip` or `.plugin` archive of up to 200 MB. The archive has to be a [Claude Code plugin](https://code.claude.com/docs/en/plugins), laid out in one of these ways:

* A `.claude-plugin/plugin.json` manifest at the archive root, with each skill in its own folder at `skills/<name>/SKILL.md`
* The same layout inside a single top-level folder
* For a single skill, a `SKILL.md` at the top level whose frontmatter declares the plugin's components

An archive is rejected at upload if it has more than one `.claude-plugin/plugin.json`, or if its `.claude-plugin/plugin.json` isn't at the archive root or inside a single top-level folder. After upload, the plugin is in your organization's catalog but not attached anywhere. To make it available in channels, add it to a bundle with **Add**, then **Plugin**, on the bundle's page, or add it for all of Slack from the **Skills and plugins** tab under **Claude's access**; see [Attach plugins](https://claude.com/docs/claude-tag/admins/add-connections.md#attach-plugins).

## Repository context files and MCP servers

A granted repository's `CLAUDE.md` and `.claude/rules/*.md` load when Claude clones it, in the same format as Claude Code; see [What loads from a repository](https://claude.com/docs/claude-tag/admins/configure-github.md#what-loads-from-a-repository) and the [Claude Code memory docs](https://code.claude.com/docs/en/memory). A repository's `.mcp.json` is not loaded. To give Claude an MCP server, [add it as a connector](https://claude.com/docs/claude-tag/admins/connections/custom.md#add-a-custom-mcp-server), or put the `.mcp.json` in a plugin, next to its `.claude-plugin/plugin.json`, and attach the plugin, then [add the credential the server needs](https://claude.com/docs/claude-tag/admins/connections/custom.md#connect-an-mcp-server-with-a-plugin-and-a-credential). The [Claude Code plugin docs](https://code.claude.com/docs/en/plugins) cover the `.mcp.json` format.

## What belongs in the repository

| Put in the skills repo | Put in channel memory instead |
| :- | :- |
| How to call a specific API correctly | This channel's preferred output format |
| A runbook that any team would reuse | A one-off decision this channel made |
| Tool-specific gotchas (auth headers, pagination, rate limits) | Who owns what in this team |

Skills in the repository reach every channel under the scope.

## Related resources

* [Attach plugins](https://claude.com/docs/claude-tag/admins/add-connections.md#attach-plugins): how plugins and skills load into a scope
* [Configure GitHub access](https://claude.com/docs/claude-tag/admins/configure-github.md): granting Claude write access to a repository
* [What Claude Tag remembers](https://claude.com/docs/claude-tag/users/memory.md): when channel memory is the right place instead
