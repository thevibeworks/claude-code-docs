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

# Set up Claude Tag for on-call

> Put Claude on call for incident response in Slack: run setup at claude.ai/oncall, pick or auto-join incident channels, and cap spend.

Claude Tag on-call puts Claude on call with your team for incident response in Slack. Claude watches your monitoring tools and posts what it finds, or joins your incident channels and investigates alongside your team. Your team keeps its own on-call rotation, and Claude works alongside whoever is on call. You set up on-call for your whole organization at [`claude.ai/oncall`](https://claude.ai/oncall).

On-call is available on the Team and Enterprise plans. Who can open [`claude.ai/oncall`](https://claude.ai/oncall) and run setup depends on your plan.

* **Team plan:** any member of your organization. A change that affects the whole organization saves only if your account has permission to make it.
* **Enterprise plan:** an Owner or a [Claude Tag admin](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-claude-tag-administration), meaning a member whose custom role sets **Claude Tag Admin** to **Can manage**. Other members, including those with the built-in **Admin** role and [channel managers](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-channel-setup-to-channel-managers), don't see **On-call** in the **Code** sidebar and can't open setup.

## What an on-call is

Your organization's on-call is an [Access bundle](https://claude.com/docs/claude-tag/concepts/glossary.md#access-bundle) carrying the connections, repositories, and skills Claude uses for incident work. The bundle attaches to the channels you pick during setup, and any [routines](https://claude.com/docs/claude-tag/concepts/glossary.md#routine) you schedule in those channels, like a morning incident digest, run alongside it. Setup builds the bundle, and afterward you edit it in [Give Claude access](https://claude.com/docs/claude-tag/admins/add-connections.md).

Setup offers two ways for Claude to work, and you can use either or both.

* **Watch your alerts.** Claude watches your monitoring tools and posts what it finds in a channel you choose.
* **Join incident channels.** Claude joins the incident channels you pick and investigates alongside your team, without waiting to be tagged. A channel-name prefix, like `incident-`, has Claude join public channels that match.

On-call work is billed to your organization as usage. You can cap it with a monthly spend limit. [Set a spend limit](https://claude.com/docs/claude-tag/admins/set-spend-limit.md) covers what counts toward the limit and what happens when it's reached.

## Run setup

Go to [`claude.ai/oncall`](https://claude.ai/oncall), or open [**Code**](https://claude.ai/code) in claude.ai and click **On-call** in its sidebar. The page shows one on-call for your whole organization, so anyone else who can open it sees the same settings.

The page opens on setup cards for your organization's shared on-call. The cards cover what Claude needs for incident work, such as connecting monitoring and alerting tools, granting repositories, and picking the Slack channels Claude works in. Adding a Slack channel or a channel-name prefix is the one required step. After that, click the **Done** button at the top of the page to leave setup.

If you'd rather be interviewed than work through the cards yourself, click the **Chat to set up on-call** button. Claude asks how your team runs incidents and sets up the on-call from your answers.

## Channels Claude joins

During setup you pick the Slack channels where Claude does its on-call work. You can name channels directly, set a channel-name prefix, or both.

* **Pick channels.** Choose the channels Claude should work in. To add a private channel, type `/invite @Claude` in that channel in Slack.
* **Set a channel-name prefix.** A prefix, like `incident-`, has Claude join matching channels automatically, so a channel opened mid-incident gets Claude without anyone adding it.

With a prefix set, Claude joins a public channel when it's created with a matching name or renamed to one. When an Owner adds the prefix at [`claude.ai/oncall`](https://claude.ai/oncall), Claude also joins up to 20 matching public channels that already exist. A prefix never adds Claude to a private channel or to a channel shared with another organization.

By default, a matching channel gets the on-call's connections, repositories, and skills once Claude is in it, as long as the channel has no guests and isn't shared with another workspace or organization. To add Claude to a matching channel it didn't join, type `/invite @Claude` in that channel in Slack. Claude doesn't work in channels that your organization has [turned off or blocked by name](https://claude.com/docs/claude-tag/admins/restrict-access.md#block-or-auto-join-channels-by-name).

A prefix matches channel names literally, so wildcards aren't accepted. It takes lowercase letters, numbers, hyphens, periods, and underscores, runs 3 to 79 characters, and starts with a letter or number.

## Manage the on-call after setup

Claude is on call in the channels you chose and in the channels it joins through a [channel-name prefix](#channels-claude-joins). The on-call's connections, repositories, and skills make up its [Access bundle](https://claude.com/docs/claude-tag/concepts/glossary.md#access-bundle). To change the on-call later, go to [`claude.ai/oncall`](https://claude.ai/oncall). Outside setup, these roles manage the on-call's Access bundle:

* **Owner:** edit the bundle in [Give Claude access](https://claude.com/docs/claude-tag/admins/add-connections.md), [set per-channel access](https://claude.com/docs/claude-tag/admins/attach-to-scope.md), and [change the monthly spend limit](https://claude.com/docs/claude-tag/admins/set-spend-limit.md)
* **[Claude Tag admin](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-claude-tag-administration), on the Enterprise plan:** edit the bundle and set per-channel access

## Related resources

* [Set up Claude Tag](https://claude.com/docs/claude-tag/admins/setup-overview): the standard setup steps, and how to verify your setup afterward
* [How agent identity works](https://claude.com/docs/claude-tag/concepts/agent-identity.md): why Claude gets its own accounts in your tools
* [Watch monitors and alerts](https://claude.com/docs/claude-tag/users/use-cases/watch-monitors.md): what Claude's monitoring work looks like in a channel
