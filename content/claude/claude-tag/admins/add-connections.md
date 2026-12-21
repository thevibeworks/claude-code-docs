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

# Give Claude access to your tools

> Add connectors so Claude Tag acts in your tools with its own credentials. Covers service accounts, bundles, allowed websites, domain entries, and plugins.

> [!TIP]
>
> Claude starts delivering work before you connect anything. On Slack content alone, it can [catch a team up on a channel or thread](https://claude.com/docs/claude-tag/users/use-cases/catch-up.md), [triage a request channel](https://claude.com/docs/claude-tag/users/use-cases/triage-requests.md), [turn a discussion into a doc](https://claude.com/docs/claude-tag/users/use-cases/create-artifacts.md), and [track a project from channel history](https://claude.com/docs/claude-tag/users/use-cases/track-projects.md).

A connector gives Claude its own credential for one of your tools, like a Datadog API key or a warehouse service account, so Claude can act in that tool from Slack channels. This page is for the admins who add connectors and decide where they apply. To let Claude act as a member with that member's own claude.ai connectors, see [Personal connectors](https://claude.com/docs/claude-tag/concepts/personal-connectors.md) instead.

Adding connectors and bundles requires the **Owner** role or the [**Claude Tag Admin** permission](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-claude-tag-administration) in your Claude organization. You manage both in [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag), under **Claude's access**, which appears once the **Enable Claude Tag in Slack** switch is on.

Connectors belong to the [agent identity](https://claude.com/docs/claude-tag/concepts/agent-identity.md), not to any person. Personal claude.ai connectors apply in one-to-one DMs. Claude can also [use a member's own connectors in a channel](https://claude.com/docs/claude-tag/concepts/personal-connectors.md) for that member's own tasks, after the member allows it.

## Decide what to connect

Six categories cover most of the work teams give Claude. Any service with an HTTP API can be added; start with the categories that match what your teams already do.

Read-only connectors are most useful in combination: an answer that joins the ticket, the deploy, and the error rate needs all three systems connected.

| Connect | Examples | Recommended access | What it adds |
| :- | :- | :- | :- |
| Knowledge and docs | Google Drive, [Notion](https://claude.com/docs/claude-tag/admins/connections/notion.md), [Confluence](https://claude.com/docs/claude-tag/admins/connections/atlassian.md) | Read | Answers grounded in design docs, runbooks, and prior decisions |
| Code | GitHub, [GitLab](https://claude.com/docs/claude-tag/admins/connections/gitlab.md) | Read and write | On GitHub, branches, pull requests, review, and CI follow-up through the [Claude GitHub App](https://claude.com/docs/claude-tag/admins/configure-github.md). On GitLab, issues, merge request comments, and pipeline checks through its API |
| Data warehouse | BigQuery, [Snowflake](https://claude.com/docs/claude-tag/admins/connections/snowflake.md), Redshift | Read | Data questions answered with charts in the thread; recurring reports |
| Monitoring | [Sentry](https://claude.com/docs/claude-tag/admins/connections/sentry.md), [Datadog](https://claude.com/docs/claude-tag/admins/connections/datadog.md), [PagerDuty](https://claude.com/docs/claude-tag/admins/connections/pagerduty.md) | Read | Logs, metrics, and errors for debugging and incident work |
| Issue tracking | [Linear](https://claude.com/docs/claude-tag/admins/connections/linear.md), [Asana](https://claude.com/docs/claude-tag/admins/connections/asana.md), [Jira](https://claude.com/docs/claude-tag/admins/connections/atlassian.md) | Read and write | File tickets and post status updates where work lives |
| Go-to-market | [HubSpot](https://claude.com/docs/claude-tag/admins/connections/hubspot.md), [Gong](https://claude.com/docs/claude-tag/admins/connections/gong.md), [Salesforce](https://claude.com/docs/claude-tag/admins/connections/salesforce.md) | Read | Pipeline and customer state for account questions |

Per-service instructions, with the credential fields and allowed-websites values, are in the [connection guides](https://claude.com/docs/claude-tag/admins/connections/overview).

### Create a dedicated account per service

> [!WARNING]
>
> The credential you connect is Claude's account in that tool, not yours. Anyone in a channel where the connector applies can use it through Claude, so connect a dedicated identity you control rather than your personal login.

For each tool, create that identity specifically for the agent rather than reusing a shared bot key. The pattern depends on the service.

| Service type | Recommended pattern |
| :- | :- |
| Google Workspace (Drive, Calendar, Docs) | Create a virtual user like `claude@yourcompany.example.com` and share the folders and calendars it needs. If using a GCP service-account key with domain-wide delegation, restrict the delegation to that single subject and the minimum OAuth scopes; DWD can otherwise impersonate any user in your domain. |
| SaaS with native service accounts (Datadog, Snowflake, Sentry) | Create a service account in that tool's admin, scope it to the project or read-only role, and use its API key |
| SaaS without service accounts (Linear, Asana) | Create a dedicated user seat for the agent and use a personal access token from that seat |
| Cloud APIs (AWS, GCP) | Create a dedicated IAM principal with the narrowest policy that covers the work |

A dedicated account keeps the agent's activity separately auditable in each tool's logs and lets you revoke its access without touching anyone else's. Grant read-only wherever the categories above say read; Claude can never exceed what the key allows.

If the person who administers a service isn't you, [send them a setup link](#send-a-setup-link-to-another-admin), or send them this:

```text wrap theme={null}
Please create a service account in [service] for our Claude agent, scoped to [read-only / the specific project], and send me the credential through [your secrets channel]. It will be used by an org-managed agent, with the credential injected at a network proxy outside the agent's sandbox. Details: https://claude.com/docs/claude-tag/admins/add-connections
```

### Limit access to specific resources

A connector has no setting for which pages, folders, or projects Claude can reach inside a tool. The connector's reach is whatever the connected account can access in that tool. To narrow Claude to a subset, narrow the account:

* **Confluence or another wiki:** give the service account read access to only the spaces or pages Claude should see
* **Google Drive:** share only the relevant folders with the dedicated Google account; see [Google Workspace](https://claude.com/docs/claude-tag/admins/connections/google.md)
* **Project or ticket trackers:** add the service account to only the projects it needs

The host, path, and method restrictions on a credential control which API endpoints Claude can call, not which records those endpoints return. Use them alongside account-level scoping, not instead of it.

For a shared or external channel, put the narrowed credential in its own [bundle](#create-a-bundle) and add only that channel under the bundle's **Where it applies**, so the credential is unavailable elsewhere.

## Add a connector

The first credential you add for a service from the **Claude's connectors** tab is on in every workspace and channel as soon as you save it. You can give it narrower reach:

* **One workspace or channel from the start**: [connect it from that place's page](#connect-a-service-for-one-workspace-or-channel) instead.
* **Some channels**: add it from the **Claude's connectors** tab, then [restrict it on its page](#restrict-a-connector-to-some-channels).
* **Off everywhere until you choose where it applies**: add it to a new [bundle](#create-a-bundle) instead.

If the service, or a custom connector's host, is already on the **Claude's connectors** tab, the new credential starts off everywhere until you choose where it applies.

**1. Open Claude's connectors**

Go to [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag). Under **Claude's access**, select the **Claude's connectors** tab and click **Add**.

**2. Pick the service**

In the **Add a connector** dialog, search for the service and select it. A service Claude already holds a credential for shows **Connected**. For GitHub, see [Configure GitHub access](https://claude.com/docs/claude-tag/admins/configure-github.md). For a service that isn't listed, select **Custom connector** at the bottom of the list; see [Connect a service that isn't in the list](#connect-a-service-that-isn%E2%80%99t-in-the-list).

For a service that offers a sign-in as well as a key, such as Amplitude, the dialog then shows **How Claude authenticates**. Leave **Paste an API key** selected, or select the sign-in option, such as **Sign in to Amplitude as Claude**, and click **Continue to** *service*.

**3. Enter the credential**

In the connect form, enter the credential from the service's [dedicated account](#create-a-dedicated-account-per-service). On the form's **Advanced** tab, check the hosts under **Allowed websites** (see [Set allowed websites](#set-allowed-websites)), then click **Connect**.

If you chose the sign-in option, click the form's sign-in button, such as **Sign in with Amplitude**, and sign in with an account made for Claude.

After you click **Connect**, the connector's page opens. The line under the new credential's name in the **Access from** table reads **On for all of Slack.** when the credential applies everywhere, or **Not assigned yet. Choose where Claude can use it.** when it waits for you to pick its places under **Assign access**.

### Connect a service for one workspace or channel

To connect a service that applies in one workspace or channel only, start from that place's page instead of the **Claude's connectors** tab.

**1. Open the place's page**

Go to [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag). Under **Claude's access**, select the **Channels** tab and open the workspace's or channel's page.

**2. Pick the service**

On that page, click **Add** under **Claude's access** and select **Connector**. On the dialog's **Connectors** tab, select the service under **Connect new**, or select **Custom connector** there for a service that isn't listed, and click **Continue**.

**3. Enter the credential**

In the connect form, enter the credential from the service's [dedicated account](#create-a-dedicated-account-per-service) and click **Connect**.

The credential applies only in that workspace or channel, and a workspace's credential reaches every channel in it. To use it in more places, pick it in each place's row under **Assign access** on the connector's page, selecting **Add place** for a place that isn't listed.

### Set allowed websites

List the hosts a credential may be sent to under **Allowed websites** in the connect form. A wildcard works only as the leftmost label, like `*.example.com`. It covers subdomains at any depth but not `example.com` itself. You can't enter `*` alone here. A credential is always limited to specific hosts. To let Claude reach any host through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) without a credential, see [Allow all hosts](#allow-all-hosts).

> [!NOTE]
>
> You can't save a connector whose **Allowed websites** include an `anthropic.com`, `claude.ai`, or `claude.com` host, such as `api.anthropic.com`.

Check the host against your account's region before saving. Some services fill a default host that may not match your account's region; a Datadog key, for example, only works against your account's Datadog site, like `api.datadoghq.com` or `api.datadoghq.eu`.

Where the connect form has a **Test connection** button, the test can check the service's default host rather than the one you entered, so a key for a regional or self-hosted instance can fail the test and still work. Replace the prefilled host with your service's API host rather than adding yours alongside it. You can save the connector even if the test fails, and the credential is sent only to the hosts you listed.

To change a credential's name or hosts after saving, open the **⋮** menu on its row in the connector page's **Access from** table and select **Edit**. Where the **Edit connection** dialog lets you change the hosts, the field is labeled **Allowed hosts**.

### Send a setup link to another admin

When someone else holds a service's secret, send them a setup link instead of collecting the secret yourself. In the service's connect form, click **Copy setup link for another admin**. Whoever opens the link signs in to your Claude organization and submits the credential there. They don't need an admin role.

> [!NOTE]
>
> Setup links work for the Bearer and Basic credential types and can't carry path prefixes. For other types, or when the credential has path prefixes, the button is unavailable. To limit a credential a teammate submits through a setup link to specific paths, [restrict it by path](#restrict-by-path-or-method) after you approve it.

After the teammate submits the credential, it waits for your approval. Go to the [**Requests** tab](https://claude.ai/admin-settings/notifications?tab=requests) in admin settings on claude.ai, under **Notifications** or the bell at the top. In Enterprise organizations that have **Home**, the tab is under **Home**. Click **Review** on the **Approval needed** row, then click **Approve** or **Reject**. The credential becomes active only after you approve it.

A link that hasn't been used yet is listed in one of two places:

* **If the service already has a connector page**: the link shows there as a row in **Access from** that reads **Setup link waiting for a teammate**, or **Setup link expired** once it lapses
* **If no connector covers the service yet**: the link is listed on the **Claude's connectors** tab, under **Setup links waiting for a teammate**

In both places, the row's **⋮** menu has **Revoke link**, and **Copy link for another admin** until the link expires.

### Claude Tag connectors vs personal claude.ai connectors

The **Add a connector** dialog lists services Claude can hold its own credential for, not the connectors your organization or its members have set up on claude.ai. A Claude Tag connector authenticates the agent, not a person; a connector on someone's personal claude.ai account doesn't appear there. For Google services, use a service-account key or sign in with an account made for Claude, both of which give the agent one credential with access to the data the channel needs. Personal connectors keep working in [DMs](https://claude.com/docs/claude-tag/concepts/agent-identity.md#direct-message-channels).

## Change an existing connector

You change where a connector applies, and which credentials it holds, on the connector's page. To open it, go to [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag), select the **Claude's connectors** tab under **Claude's access**, and select the connector. On that page, **Assign access** lists where Claude can use the connector, and the **Access from** table lists each credential Claude holds for the service.

### Restrict a connector to some channels

For a connector you added from the **Claude's connectors** tab, the **Slack** row under **Assign access** holds its first credential in the **Access** column, so every workspace and channel has it.

When a bundle holds the connector's credential along with other access, such as other connectors, **Assign access** can't add that credential to a place or take it off one. If **Assign access** refuses a credential with "This credential was added for one place only", that credential stays where it is. To use the service in another place, connect it again there, as [Use a different credential in one workspace or channel](#use-a-different-credential-in-one-workspace-or-channel) describes.

**1. Open the connector's page**

Go to [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag). Under **Claude's access**, select the **Claude's connectors** tab, then select the connector to open its page.

**2. Take the credential off the Slack row**

Under **Assign access**, open the picker in the **Access** column of the **Slack** row and clear the credential's checkbox.

**3. Add each place that keeps the connector**

Click **Add place** and choose the workspace or channel under **Where**. The dialog fills in one of the connector's credentials under **Credential**, which you can change if the connector holds more than one. Click **Add**, and repeat for each place that should keep the connector. A workspace you add also covers every channel in it.

**4. Save**

Click **Save changes**.

Each row's **Access** picker lists the connector's own credentials first, then each bundle on the **Bundles** tab that holds one of its credentials. Selecting a bundle there attaches that bundle at the place, along with everything else the bundle holds.

### Manage a connector's credentials

A connector's credentials are listed in the **Access from** table on its page, which you open by selecting the connector on the **Claude's connectors** tab.

* **Edit, rotate, or remove a credential**: open the row's **⋮** menu and select **Edit**, **Rotate secret** where the credential type supports it, or **Remove credential**
* **Add a second credential for the same service**: open the **⋮** menu at the top of the connector's page and select **Add credential**. A second credential is off everywhere until you choose where Claude may use it under **Assign access**.
* **Remove the connector and all its credentials**: select **Remove connector** from the menu at the top of its page. If a bundle holds one of its credentials, delete that credential on the bundle's page first.

The table's **Set by** column reads **Here** for a credential added directly, or names the bundle for a credential that a bundle on the **Bundles** tab holds. A credential whose **Set by** column names a bundle has no **Remove credential**; remove it on that bundle's page instead.

### Use a different credential in one workspace or channel

To give one workspace or channel its own credential for a service Claude already holds a credential for, start from that place's page and follow [Connect a service for one workspace or channel](#connect-a-service-for-one-workspace-or-channel). Under **Connect new**, the service shows **Connect a different** *service* **credential** under its name.

* **If the place has its own credential for that service**: the new one replaces it
* **If the place inherits the service**: Claude uses the new credential there instead of the one it inherits from its workspace or from **Slack**

Where the credential can't be changed at that place, such as when a channel rule brings the service there, the row is unavailable and says why.

If you send a [setup link](#send-a-setup-link-to-another-admin) from the connect form for a custom connector or for a credential that replaces one, the place doesn't switch on its own. Once the link is used, pick the new credential for the place under **Assign access** on the connector's page.

### Restrict by path or method

After you save a credential, you can narrow it further than its allowed websites. Select **Edit** from the **⋮** menu on its row in the connector page's **Access from** table. Where the credential has an allow rule, the **Edit connection** dialog lets you restrict it by HTTP method and path, for example to allow `GET` but not `DELETE`.

To narrow a credential before any channel can use it, add the connector to a new [bundle](#create-a-bundle), select **Edit** from the menu on its row under **What's in it**, and add the bundle's places last.

Agent Proxy starts applying an edit to a credential or a domain entry within about a minute after you save it, in existing threads as well as new ones. It checks the channel's credentials and domain entries first, then the workspace's, then the organization's, and within each by priority. A request that matches no credential, no domain entry, and nothing in the environment's network access is blocked, apart from [GitHub API requests and git operations](https://claude.com/docs/claude-tag/concepts/security-and-data.md#network-egress), which a separate GitHub proxy handles. In an Anthropic-hosted environment, private IP ranges and cloud metadata endpoints stay blocked regardless.

## Create a bundle

A [bundle](https://claude.com/docs/claude-tag/concepts/glossary.md#access-bundle) is a named set of connectors, repositories, domain entries, plugins, and instructions that Claude takes on wherever the bundle applies. Use one to give a group of channels the same access, and to add a connector to only some channels from the start.

**1. Create the bundle**

Go to [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag). Under **Claude's access**, select the **Bundles** tab and click **Add**. In the **Create a bundle** dialog, enter a **Name** and an optional **Description**, pick a **Color** and **Icon**, and click **Create**. The bundle's page opens.

**2. Add what's in it**

Under **What's in it**, click **Add** and choose **Connector**, **Repository**, **Domain**, or **Plugin**. Each item saves as soon as you add it. A connector added here applies only where the bundle applies.

**3. Choose where it applies**

Under **Where it applies**, turn on the switch in the **Slack** row to apply the bundle in every workspace and channel, or in a workspace's row to apply it in that workspace. For a channel, click **Add place**, choose the channel under **Where**, and click **Add**. Then click **Save changes**. A bundle applies nowhere until you turn on a row or add a place.

To add an existing bundle from a workspace or channel instead, open that place's page from the **Channels** tab, click **Add** under **Claude's access**, and select **Bundle**. [Attach bundles to workspaces and channels](https://claude.com/docs/claude-tag/admins/attach-to-scope.md) covers channel rules and how bundles combine.

Name a bundle after what it grants, since the name is what you'll read when deciding which bundles to add to a channel: `data-readonly`, `github-write`, `monitoring`, `gtm-tools`. A capability name stays meaningful when the same bundle serves several teams; a team name (`devprod-team`) works when one team's full access is the unit you'll reuse.

Use the bundle's **Instructions** section for guidance that should travel with its connectors; use [workspace or channel instructions](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#add-custom-instructions) for guidance tied to a place.

### Why create more than one bundle

Multiple bundles let you grant access by capability and compose it per channel. For example, with separate `data-readonly`, `github-write`, and `monitoring` bundles, `#platform-eng` gets all three, `#gtm-analytics` gets only `data-readonly`, and `#incidents` gets `monitoring` plus `github-write`. Each credential is defined once, so rotating a Datadog key means editing one bundle without touching the others.

A connector you add under a bundle's **What's in it** gets a new credential that belongs to that bundle. You can't pick a credential you already added on the **Claude's connectors** tab or in another bundle. To use one credential in several places, set it up in one of these ways:

* **In a bundle of its own**: add the connector to a bundle that holds nothing else, then add each place that needs the service under that bundle's **Where it applies**.
* **On the Claude's connectors tab**: [add the connector](#add-a-connector) there. A service's first credential is on in every workspace and channel as soon as you save it, so [choose its places under **Assign access**](#restrict-a-connector-to-some-channels) on the connector's page right after you save.

## Connect a service that isn't in the list

The **Add a connector** list covers common services, not the full set Claude can connect to. Any app with an API can be connected. In the **Add a connector** dialog, select **Custom connector** at the bottom of the list. See the [custom connector guide](https://claude.com/docs/claude-tag/admins/connections/custom.md) for the form fields, credential types, and how to add a custom MCP server.

For a custom connector, choose the **Credential type** that matches how the service authenticates:

| Credential type | Use for |
| :- | :- |
| Bearer | API keys and OAuth bearer tokens. Most SaaS REST APIs. |
| Basic | HTTP Basic authentication. |
| Body parameter | A token the API expects in the request body or query string instead of a header. |
| AWS SigV4 | Signed requests to AWS service endpoints with an access key pair. |
| GCP access token (with Service Account Key) | Google Cloud APIs via a service-account JSON key. Google Workspace services like Drive and Calendar also use this; see [the Google guide](https://claude.com/docs/claude-tag/admins/connections/google.md). |
| GCP IAP (with Service Account Key) | Google Cloud services behind Identity-Aware Proxy. |
| OAuth 2.0 JWT bearer | Server-to-server OAuth. |
| OAuth 2.0 client credentials | Server-to-server OAuth. Salesforce uses this. |
| MCP Connector | Sign in once as an admin; the agent acts as that account. The picker offers a fixed set of providers plus the [remote MCP connectors](https://claude.com/docs/connectors/custom/add-unlisted.md) your organization has added on claude.ai, which can use [fixed headers](https://claude.com/docs/claude-tag/admins/connections/custom.md#connect-an-mcp-server-with-a-sign-in-or-fixed-headers) instead of a sign-in. The **MCP Connector** type can't connect other OAuth APIs. |

For GitHub repositories, use the Claude GitHub App at [Configure GitHub access](https://claude.com/docs/claude-tag/admins/configure-github.md) rather than a credential from this table.

Credentials are injected at the network boundary by Agent Proxy, outside the sandbox. A request to a host you haven't allowed is blocked, not sent. See [how Agent Proxy works](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy).

You can also add connectors from a channel's [Configure page](https://claude.com/docs/claude-tag/users/good-habits.md#configure-claude-for-a-channel). The option to add one appears there only for people who can manage Claude's setup for that channel or for the whole organization. [Channel managers](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-channel-setup-to-channel-managers) can manage setup for their assigned channels. Other channel members see the channel's connectors on the Configure page but can't add one.

## Allow a host without a credential

Claude does channel work in an isolated [sandbox](https://claude.com/docs/claude-tag/concepts/agent-identity.md#channel-sessions). A network request is traffic that sandbox sends to a host, such as an API call, a `curl` fetch, or a package install. Before Claude can make one from a channel, the destination host has to be allowed by one of three settings, the allow layers:

* **A domain entry**: a hostname added to a bundle that applies to the channel. Requests to it pass with no credential attached; see [Add a domain](#add-a-domain).
* **A [connector](#add-a-connector)**: a credential that applies to the channel. Requests matching its [allowed websites](#set-allowed-websites) pass with that credential attached, unless a domain entry takes priority, [as one can over a federated connection](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#requests-from-claude-arrive-with-no-token).
* **The channel's [environment](https://claude.com/docs/claude-tag/concepts/glossary.md#environment)**: the compute configuration the channel's sessions run in, which carries its own network access setting, starting at the **Limited access** level that covers common package registries. Requests to hosts it allows pass with no credential; see [Broad web access through the environment](#broad-web-access-through-the-environment).

In an Anthropic-hosted environment, a host that none of these allows stays unreachable. Apart from [a few cases](https://code.claude.com/docs/en/self-hosted-agent-proxy#path-of-a-session%E2%80%99s-request-through-the-agent-proxy), such as the [Anthropic hosts allowed by default](https://code.claude.com/docs/en/self-hosted-agent-proxy-reference#anthropic-hosts-allowed-by-default), a [self-hosted Agent Proxy](https://claude.com/docs/claude-tag/concepts/security-and-data.md#what-a-self-hosted-agent-proxy-sends-to-anthropic) refuses a request to a host that no domain entry or connector allows.

When more than one bundle applies to a channel, the entries of all of them apply. Web search is governed by none of these settings, because searching happens on Anthropic's servers rather than in the sandbox. See [Web search vs. network requests](#web-search-vs-network-requests).

In an Anthropic-hosted environment, these requests follow other rules:

* **GitHub API requests and git operations**: they go through a separate GitHub proxy, so none of these settings govern them. That proxy limits them to the repositories you [granted to the channel](https://claude.com/docs/claude-tag/admins/configure-github.md#grant-repository-access), except that git may still be able to clone public repositories you didn't grant. For sessions behind a self-hosted Agent Proxy, check the [git and GitHub limits](https://code.claude.com/docs/en/self-hosted-agent-proxy-deploy#git-and-github-limits-behind-a-self-hosted-agent-proxy).
* **Pages Claude opens with its built-in [fetch tool](https://claude.com/docs/claude-tag/concepts/agent-identity.md#web-search-vs-network-requests)**: they follow the [environment's network access setting](#broad-web-access-through-the-environment). Domain entries and connectors apply to requests that go through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy), not to these pages.

### Add a domain

A domain entry allowlists one hostname for every channel a bundle applies to. After you add it, [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) forwards the requests it receives that the entry allows, and the entry attaches no credential to them.

Open the bundle's page from the **Bundles** tab under **Claude's access** in [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag). Under **What's in it**, click **Add** and choose **Domain**. To add the domain for one workspace or channel instead, open that place's page from the **Channels** tab, click **Add** under **Claude's access**, and select **Domain**. Fill in the **Add a domain** dialog and click **Add**:

* **Domain**: the hostname to allow; a wildcard is allowed as the leftmost label, like `*.example.com`, and covers subdomains at any depth but not `example.com` itself
* **Ports**: `443` unless the service listens on another port
* **Advanced**: the HTTP methods the entry allows, **Read-only** (`GET`, `HEAD`, and `OPTIONS`) unless you change it. Select **All methods** or **Custom** for a host that needs other methods, such as the `POST` requests an MCP server or `git clone` sends. To allow only some paths, enter regular expressions such as `^/api/` under **Path patterns (optional)**

For example, to let Claude check a vendor's status API at `status.example.org`, enter `status.example.org` in the **Domain** field and leave the other fields as they are.

Typical entries are hosts the work calls without a key, such as a public API. In an Anthropic-hosted environment, common package registries are usually already reachable through the [environment's **Limited access** default](#broad-web-access-through-the-environment). A host that needs a credential belongs in a [connector](#add-a-connector) instead. Leave out hosts that a [federated connection](https://claude.com/docs/claude-tag/admins/federated-access/overview) covers, because the entry can make Claude's requests [go out with no token](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#requests-from-claude-arrive-with-no-token). Entries appear under **What's in it** with the type **Domain**, and each entry's menu has **Edit** and **Remove**.

#### Allow a host that Claude reports as blocked

You don't have to predict the full list of hosts up front. When [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) blocks a request because nothing allows the host, Claude says so in the thread and names the host. [Add that host as a domain](#add-a-domain) and retry.

In an Anthropic-hosted environment, the message "blocked by the network egress proxy" comes from Claude's built-in [fetch tool](https://claude.com/docs/claude-tag/concepts/agent-identity.md#web-search-vs-network-requests), and a domain entry doesn't clear it. For that message, give the channel an [environment that allows the host](#broad-web-access-through-the-environment).

#### Check a domain entry when the host stays blocked

If a host has a domain entry and Claude still reports it blocked, check these conditions in order:

* **The request didn't come from Claude's fetch tool.** Ask Claude in the thread how it tried to reach the host. In an Anthropic-hosted environment, pages Claude opens with its built-in [fetch tool](https://claude.com/docs/claude-tag/concepts/agent-identity.md#web-search-vs-network-requests) follow the [environment's network access setting](#broad-web-access-through-the-environment).
* **The bundle applies to the channel.** The bundle's **Where it applies** list must include the channel, its workspace, a channel group that matches it, or **Slack**; see [Attach bundles to workspaces and channels](https://claude.com/docs/claude-tag/admins/attach-to-scope.md).
* **The entry matches the exact host.** A wildcard like `*.example.com` doesn't cover `example.com` itself, and `www.example.com` and `example.com` are different hosts.
* **The request didn't move to another host.** If the page redirects, or loads from a CDN or a sign-in host, allow that host too; Claude names the host it was blocked on.
* **The port is listed.** Needed only when the service listens on something other than 443.
* **No blocked domain covers the request.** Look for entries with a **Blocked** badge in the bundles that apply to the channel. See [Allowed and blocked domains](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#allowed-and-blocked-domains) for when a block wins.
* **The method is allowed.** A **Read-only** entry doesn't allow `POST`, `PUT`, `PATCH`, or `DELETE` requests to the host.
* **A minute has passed since you saved the entry.** Agent Proxy picks up a new entry within about a minute, in existing threads as well as new ones, so retry in the same thread after a short wait.
* **The bundle applied before the thread started.** A bundle added to a channel after a thread started isn't guaranteed to reach that thread, so start a fresh thread to use its entries.
* **The request came from a channel, not a DM.** A bundle added to a channel doesn't apply in DMs.

> [!NOTE]
>
> [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) carries only HTTP and HTTPS. A protocol that isn't HTTP, such as SSH, can't cross the proxy, so a domain entry doesn't make a host reachable over SSH.

### Block a domain

Block a domain to stop requests that a channel's sandbox sends through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) to a host that the channel could otherwise reach. For example, you can allow `*.example.com` and block `uploads.example.com` in the same bundle. In an Anthropic-hosted environment, GitHub API requests and git operations aren't affected, because they go through a separate GitHub proxy. For sessions behind a [self-hosted Agent Proxy](https://claude.com/docs/claude-tag/concepts/security-and-data.md#what-a-self-hosted-agent-proxy-sends-to-anthropic), check the [limits of blocking GitHub hosts](https://code.claude.com/docs/en/self-hosted-agent-proxy-deploy#limits-of-blocking-github-hosts-at-the-agent-proxy).

> [!NOTE]
>
> In an Anthropic-hosted environment, pages Claude opens with its [fetch tool](https://claude.com/docs/claude-tag/concepts/agent-identity.md#web-search-vs-network-requests) follow the [environment's network access setting](#broad-web-access-through-the-environment), and a block doesn't apply to them. To keep that tool from opening a blocked host in new sessions, give the [environment the channel's sessions use](https://claude.com/docs/claude-tag/admins/customize.md#which-environment-a-channel%E2%80%99s-sessions-use) a network access level below **Full access** that leaves the host out.

Open the bundle's page from the **Bundles** tab under **Claude's access** in [**Organization settings > Claude Tag**](https://claude.ai/admin-settings/claude-tag). Under **What's in it**, click **Add** and choose **Domain**. Select **Block**, fill in the fields, and click **Block domain**:

* **Domain**: the hostname to block. A wildcard such as `*.example.com` covers subdomains but not `example.com` itself
* **Ports (optional)**: the ports to block. Leave the field empty to block every port
* **Advanced**: the HTTP methods and paths to block. A new block covers all of them. To block only some paths, enter regular expressions such as `^/api/npm/` under **Path patterns (optional)**. Blocking the whole host is more dependable than matching paths, so leave the **Path patterns (optional)** field empty when you can

The entry appears under **What's in it** with a **Blocked** badge.

To block a domain for one workspace or channel, add the block to a bundle that applies only there. If another bundle allows the same host, see [Allowed and blocked domains](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#allowed-and-blocked-domains) for which entry wins.

#### Requests a blocked domain covers

In an Anthropic-hosted environment, a block applies when Claude runs a command such as `curl` in the sandbox and that command sends a request through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy). It covers those requests in the [channels the bundle applies to](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#choose-where-a-bundle-applies) while Claude works under [its own identity](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-access). A block doesn't cover every request. For example, blocks don't govern [web search](#web-search-vs-network-requests). For stronger control over a host, also leave it out of the [environment's network access setting](#broad-web-access-through-the-environment).

### Broad web access through the environment

Domain entries allow hosts one at a time. For a channel whose work needs more of the web, the environment setting grants broader access. An [environment](https://claude.com/docs/claude-tag/concepts/glossary.md#environment) is the sandboxed compute configuration the channel's sessions run in, and it carries its own network access setting. In an Anthropic-hosted environment, pages Claude opens with its built-in [fetch tool](https://claude.com/docs/claude-tag/concepts/agent-identity.md#web-search-vs-network-requests) follow that setting.

A new environment's network access level is **Limited access**, which allows a [documented set of package registries and developer hosts](https://code.claude.com/docs/en/cloud-environments#default-allowed-domains). A channel can already reach hosts like `pypi.org` and `registry.npmjs.org` with no domain entry.

> [!NOTE]
>
> Where Claude runs with [channel-only access](https://claude.com/docs/claude-tag/admins/restrict-access.md#how-channel-only-works), such as in a [Slack Connect channel](https://claude.com/docs/claude-tag/admins/restrict-access.md#what-access-claude-has-in-a-slack-connect-channel), the environment you set on a scope doesn't apply.

To give a workspace or channel broader access, create an organization-shared environment with a more permissive level. A session runs on one environment, so copy what the work still needs, such as the setup script and environment variables, from the current environment into the new one. Then set the new environment on that place's page, under **Advanced > Sessions > Environment**, as described in [Configure the environment for a scope](https://claude.com/docs/claude-tag/admins/customize.md#configure-the-environment-for-a-scope). Choose the new environment's network access by what the work needs to reach:

* **Any domain**: select **Full**, which the environment list shows as **Full access**. See [Network access in the Claude Code docs](https://code.claude.com/docs/en/cloud-environments#network-access) for the other levels.
* **Specific hosts**: [list the hosts](https://code.claude.com/docs/en/cloud-environments#allow-specific-domains) in the new environment's network access setting.

Environment changes reach new threads, and a change to an existing environment reaches [every channel that runs on it](https://claude.com/docs/claude-tag/admins/customize.md#which-environment-a-channel%E2%80%99s-sessions-use).

### Allow all hosts

To allow every host for requests that go through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy), enter `*` alone as the **Domain** in the **Add a domain** dialog. A `*` entry needs ports assigned. It admits requests to any host on those ports that use a method the entry allows, with no credential attached. A new entry is **Read-only** until you select **All methods** or **Custom** under **Advanced**, as [Add a domain](#add-a-domain) describes.

With `*` active:

* Requests the entry allows, to hosts that no connector covers, go through with no credential attached.
* Requests to a federated connection's hosts [can also go through with no credential](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#requests-from-claude-arrive-with-no-token).
* A `*` entry never carries a credential, and a connector's credential still travels only to its [allowed websites](#set-allowed-websites).
* Private and internal network addresses and cloud metadata endpoints remain blocked in an Anthropic-hosted environment.
* A [self-hosted Agent Proxy](https://code.claude.com/docs/en/self-hosted-agent-proxy-reference#cloud-services-and-refused-address-ranges) refuses session requests to link-local and known cloud metadata addresses, and connects to private address ranges. Before you add `*` for sessions behind that proxy, see [Hosts that sessions reach through the self-hosted Agent Proxy](https://code.claude.com/docs/en/self-hosted-agent-proxy-setup#hosts-that-sessions-reach-through-the-agent-proxy).

### Web search vs. network requests

Web search needs no domain entry, connector, or environment setting. It's [Anthropic's built-in web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool), and the searching happens on Anthropic's servers rather than in the channel's sandbox, so no allow layer applies.

Opening a page isn't part of the search. A search returns content from the pages it matches, which Claude reads and cites. Fetching a URL from the sandbox is a network request, and the host has to be allowed. Claude can answer from a page that search surfaced yet report that it can't open the same link.

If the work needs Claude to open and read pages rather than answer from search results, allow the hosts that serve those pages. In an Anthropic-hosted environment, give the channel an [environment that allows the hosts](#broad-web-access-through-the-environment). You can also check [which settings apply to pages Claude opens with its built-in fetch tool](https://claude.com/docs/claude-tag/concepts/agent-identity.md#web-search-vs-network-requests).

## Attach plugins

A plugin is a packaged set of skills: reusable instructions for working with a specific tool or following a specific process. Add a plugin wherever its connector applies, so the credential arrives with directions for using it.

A Datadog API key, for example, makes the API reachable, and a Datadog plugin tells Claude which endpoints answer which questions. Sessions in the channels where you add a plugin pick it up automatically.

Where you add a plugin decides where it applies:

* **All of Slack**: under **Claude's access**, select the **Skills and plugins** tab, click **Add**, pick the plugin or skill, and click **Add**. To limit it afterward, open its page from the same tab and use **Assign access**.
* **Wherever a bundle applies**: on the bundle's page, under **What's in it**, click **Add** and choose **Plugin**.
* **One workspace or channel**: on that place's page, under **Claude's access**, click **Add** and select **Plugin** or **Skill**, then pick the plugin or skill in the dialog and click **Add**. The dialog lists the plugins and skills already on the **Skills and plugins** tab. An Owner can also search the rest of your organization's library from the dialog, and so can a [Claude Tag admin](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-claude-tag-administration) whose [custom role](https://claude.ai/admin-settings/roles) sets **Libraries** to **Can view** or **Can manage**. Enter the plugin's or skill's name in the search box and look under **More from your organization's library**.
* **Along with a connector**: when a connect form shows a checkbox to include the service's plugin, leave it selected to add that plugin with the credential.
* **By a channel member**: a member can ask Claude to add a plugin available to your organization, in the channel or from the channel's [Configure page](https://claude.com/docs/claude-tag/users/good-habits.md#configure-claude-for-a-channel), unless **Channel member edits** is set to **Block**; see [Restrict who can set channel instructions](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#restrict-who-can-set-channel-instructions). Claude proposes the change and adds the plugin only after someone in that channel selects **Confirm**.

Anthropic provides plugins for common tools and processes, and you can add your own from a [skills repository](https://claude.com/docs/claude-tag/admins/skills-repo.md). To give Claude organization-wide skills, package them as a plugin. Adding a plugin to your organization's library on claude.ai makes it available to Claude, not active; it takes effect only where you add it in one of the ways above.

Adding or removing plugins and skills applies to new threads only. A thread already running keeps the set it began with; start a fresh thread to pick up changes. See [What survives between replies](https://claude.com/docs/claude-tag/concepts/how-it-works.md#what-survives-between-replies).

Claude can't publish a new skill version from inside a thread; that update happens in admin settings.

### Code review with the Security Guidance plugin

Anthropic's **Security Guidance** [plugin](https://code.claude.com/docs/en/plugins) has Claude review the code it writes. With the plugin on in a channel, Claude is warned about risky patterns as it edits files, and the plugin reviews the code changes in the session's repository when Claude commits, pushes, or finishes a reply, checking for vulnerabilities such as injection, cross-site scripting, and hardcoded secrets. Claude addresses the findings or reports them in the thread.

**Security Guidance** is off by default. Add it on the **Skills and plugins** tab or a bundle's page, and new threads in the channels it covers pick it up. The plugin flags problems and suggests fixes; it doesn't block a commit or a push. To require review before code merges, use your repository's branch protection and required checks.

## Verify the connector saved

* The connector appears on the **Claude's connectors** tab, under **Services** or **Custom hosts**.
* On the connector's page, the **Access from** table lists each credential with the hosts it's sent to, and its **Used at** column shows where it applies.
* A credential marked **Not enabled** is stored, but no allow rule sends it yet, so Claude can't use it. To let Claude reach its hosts with the credential, click **Enable** beside it and confirm.
* A credential a teammate submitted through a setup link waits on the **Requests** tab of [**Notifications** or **Home**](https://claude.ai/admin-settings/notifications?tab=requests) in admin settings as **Approval needed** until you review and approve it.
* New threads pick up new connectors on their own, and a connector that uses a key or token works in a thread that started before you added it.

## Related resources

* [Set a spend limit](https://claude.com/docs/claude-tag/admins/set-spend-limit.md): fund usage so the connectors you just added can run
* [Configure GitHub access](https://claude.com/docs/claude-tag/admins/configure-github.md): repository access, managed through the Claude GitHub App
* [How agent identity works](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy): how Agent Proxy attaches the credentials you just added
