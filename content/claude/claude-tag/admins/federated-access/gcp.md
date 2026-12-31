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

# Connect a Google Cloud identity

> Let Claude call Google Cloud through workload identity federation with a short-lived identity token instead of a service account key. Covers the pool, provider, and IAM grants to create, with or without a service account, and how to connect the identity in the console.

> [!NOTE]
>
> Google Cloud identities are connected on the [**Federated agent access**](https://claude.ai/admin-settings/claude-tag/federated-cloud-access) page, under **Claude Tag** in the admin settings sidebar. Use its **Cloud roles** section. Connecting an identity needs an organization Owner, or an admin with full Claude Tag management permission.

With a Google Cloud identity connection, Claude exchanges a short-lived identity token at a workload identity pool you create and calls Google Cloud APIs with the result. No service account key is stored in Claude. The token names your organization and the [agent](https://claude.com/docs/claude-tag/concepts/agent-identity.md) making the request (Claude's identity in one Slack channel), and your pool's attribute condition decides which tokens to accept. If someone else manages your Google Cloud project, give them the values from Claude's admin settings and the settings below; the console steps need an organization Owner or a [Claude Tag admin](https://claude.com/docs/claude-tag/admins/restrict-access.md#delegate-claude-tag-administration).

Before you start, decide whether Claude acts as the federated identity itself, with roles granted to it directly, or as a service account you create. Both forms are covered below.

## Before you begin

* You're an organization Owner, or an admin with full Claude Tag management permission.
* You can create a workload identity pool and provider in a Google Cloud project (any project; it doesn't have to own the resources) and grant IAM roles on the resources Claude will use. Use a workload identity pool; workforce identity pools aren't supported.
* If an organization policy restricts which issuers your workload identity pools may trust, allow `https://identity.anthropic.com/agents` first.
* You know which Google API hosts Claude will call, for example `storage.googleapis.com`.

## Copy the values from the console

In **Cloud roles**, click **Connect a Google Cloud identity** and copy the **Issuer** and **Subject prefix** rows from the **Set the workload identity provider to accept these values** card (the **JWKS URL** row isn't needed, because Google reads the keys from the issuer). The card also has a **Tenant ID for tokens** row with your organization ID, and an **Attribute condition** row holding the prefix form of the condition in [Create the pool and provider in Google Cloud](#create-the-pool-and-provider-in-google-cloud). Then click **Cancel**; you connect the identity after setting up Google Cloud.

| Value | What it is |
| :- | :- |
| Issuer | `https://identity.anthropic.com/agents`. The issuer URL of the provider you create in the pool. |
| Subject prefix | `wimse://identity.anthropic.com/org/<your organization ID>/agent/`. Every token's subject starts with this prefix and ends with one agent's ID. The organization ID between `/org/` and `/agent/` is also the value of the token's `tenant` claim. |

## Create the pool and provider in Google Cloud

Create a workload identity pool and an OpenID Connect (OIDC) provider in it with these settings. Replace `<your organization ID>` with the ID from your **Subject prefix**.

| Setting | Value |
| :- | :- |
| Issuer URL | `https://identity.anthropic.com/agents` |
| Allowed audiences | Leave at Google's default, the provider's own resource name, which Google accepts with or without a leading `https:`. Claude sends the name exactly as you enter it in Claude's admin settings, so if you pin allowed audiences instead, pin that same spelling. |
| Attribute mapping | `google.subject` = `assertion.sub`. You can also map `attribute.org` = `assertion.tenant`, which lets you grant roles to all of your organization's agents as one principal set in [Grant access](#grant-access). |
| Attribute condition | `assertion.sub == "<full subject>"` for one agent. To allow several agents, join one comparison per agent with CEL's or operator. To admit every agent in your organization instead, `assertion.sub.startsWith("wimse://identity.anthropic.com/org/<your organization ID>/agent/")`. |

Google doesn't require an attribute condition, and nothing checks it for you. Without one, agents of every other Claude Tag organization can authenticate to your pool, because every organization's tokens come from the same issuer; see [Authorize on the subject](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md#authorize-on-the-subject). The condition on `assertion.sub` is the subject check every connection type needs. The exact form accepts only the agents you list, and the prefix form accepts every agent in your organization, because every subject carries your organization ID between `/org/` and `/agent/`.

Listing exact subjects is the strongest form. The prefix form is the minimum, and it admits every agent in your organization to the pool. With the prefix form, you can still grant IAM roles only to individual agents' `principal://` members, as shown under [Grant access](#grant-access). Claude's admin settings don't show agent IDs, so you learn a subject from Cloud Audit Logs after a first exchange. When a Slack channel is deleted and recreated, the new channel's agent has a new ID. A channel's agent ID can also change when it's [shared with another workspace in your Enterprise Grid](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md#subject) or stops being shared. In either case, update the condition, the grants, and the [VPC Service Controls rules](#allow-the-connection-through-a-vpc-service-controls-perimeter) that name the agent. Before you add a subject to any of them, check that it starts with your **Subject prefix**.

A condition that lists exact subjects [refuses each new agent](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#a-connection-works-in-one-channel-but-not-in-a-new-one) until you add its subject. If your [IAM grants](#grant-access) or [VPC Service Controls rules](#allow-the-connection-through-a-vpc-service-controls-perimeter) name individual agents, add the new agent to those too, whichever form the condition uses. A new channel gets its own agent, except in cases such as a public channel shared across workspaces in your Enterprise Grid. Each group DM also gets its own agent, and so does each [direct message from a member without a Claude account](https://claude.com/docs/claude-tag/admins/restrict-access.md#direct-messages-from-members-without-a-claude-account).

After a public channel is shared inside your Enterprise Grid, [other sessions can use its agent ID](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md#subject), such as sessions in other public channels shared the same way. A rule pinned to that agent's subject accepts tokens from all of them.

Mapping `attribute.org` from `assertion.tenant` is optional. The `tenant` claim carries the same organization ID as the subject, so the condition `attribute.org == "<your organization ID>"` is the prefix check in claim form. The mapping is standard Google attribute mapping.

## Grant access

Choose one of the two forms. The console step "Name the service account, or leave the field empty" depends on your choice.

> [!WARNING]
>
> In either form, don't grant the federated identity or the service account any permission that lets Claude run its own code as a service account, for example on a virtual machine. That code could obtain a Google credential that works outside Claude. Check the roles you grant for permissions such as these:
>
> * **`iam.serviceAccounts.actAs`**: lets Claude attach a service account to a workload it can create. The **Service Account User** role (`roles/iam.serviceAccountUser`) includes this permission. The [form with a service account](#with-a-service-account) works without it.
> * **`aiplatform.customJobs.create`**: lets Claude run a custom training job, even without `iam.serviceAccounts.actAs`. The **Agent Platform User** role (`roles/aiplatform.user`) includes this permission and others that run code. To let Claude call models, grant a custom role with `aiplatform.endpoints.predict` instead.
>
> Google Cloud's basic roles **Owner**, **Editor**, **Admin**, and **Writer** include both permissions.

### Without a service account

Grant IAM roles on each resource directly to the federated identity. To grant a role to one agent, use the agent's full subject, unescaped, for example `principal://iam.googleapis.com/projects/123456789/locations/global/workloadIdentityPools/claude/subject/wimse://identity.anthropic.com/org/<your organization ID>/agent/<agent ID>`.

To grant a role to all of your organization's agents at once, map `attribute.org` from `assertion.tenant` as described under [Create the pool and provider in Google Cloud](#create-the-pool-and-provider-in-google-cloud), and use the principal set

```text wrap theme={null}
principalSet://iam.googleapis.com/projects/123456789/locations/global/workloadIdentityPools/claude/attribute.org/<your organization ID>
```

with your project number, pool ID, and organization ID.

Grant only what Claude needs, and grant nothing to the pool-wide principal set (`principalSet://…/workloadIdentityPools/claude/*`). In this form, don't grant the federated identity any permission that mints credentials, such as `iam.serviceAccounts.getAccessToken`, `iam.serviceAccounts.signJwt`, or service account key creation, because Claude could then obtain a Google credential that works outside Claude. (The form with a service account grants one such permission on purpose, on one service account.)

### With a service account

Create a dedicated service account in any project and grant it the roles Claude needs. The console accepts only addresses of the form `<name>@<project>.iam.gserviceaccount.com`, so the default Compute Engine and App Engine service accounts can't be used. Enable the IAM Service Account Credentials API in the service account's project. Then grant the **Workload Identity User** role (`roles/iam.workloadIdentityUser`) to the same `principalSet://` or `principal://` member as in [Without a service account](#without-a-service-account), on the service account's own IAM policy rather than on the project. Don't grant the service account any permission to mint further credentials or create keys.

## Limit access outside your Google Cloud organization

By default, Claude can reach a resource in any project that grants the identity access, including a project outside your Google Cloud organization. To limit that reach, create a [Principal Access Boundary policy](https://docs.cloud.google.com/iam/docs/principal-access-boundary-policies) that lists your organization, folders, or projects. The policy is optional, so skip it if Claude should reach other organizations.

Check these limits before you create the policy:

* **Covered permissions**: Google Cloud blocks only [the permissions it lists](https://docs.cloud.google.com/iam/docs/pab-blocked-permissions) for the policy's enforcement version. The identity can still use an unlisted permission outside your organization.
* **Public resources**: the identity loses access to Google-owned public resources, such as BigQuery public datasets, unless you make it eligible for resources in the Google-owned organization.

You need `roles/iam.principalAccessBoundaryAdmin` on the organization to create the policy. To bind the policy, you need `roles/iam.principalAccessBoundaryUser` on the organization, plus a role for the principal set. [Bind the policy](https://docs.cloud.google.com/iam/docs/principal-access-boundary-policies-create) to the principal set that holds the identity Claude acts as:

* **Without a service account**: bind the policy to the workload identity pool's principal set, which holds all identities in the pool.
* **With a service account**: bind the policy to the principal set of the service account's project, and list that project in the policy, because Google's list covers permissions on service accounts. The set holds all service accounts, workload identity pools, and Google Cloud agent identities in the project, so use a dedicated project or a binding condition on `principal.type` or `principal.subject`.

After you bind the policy, Google Cloud blocks covered permissions on resources that none of the identity's policies include, whatever roles those resources grant.

## Connect the identity in the console

**1. Open the Connect a Google Cloud identity dialog**

In **Cloud roles**, click **Connect a Google Cloud identity**.

**2. Enter the provider resource name**

In the **Workload identity provider** field, enter `//iam.googleapis.com/` followed by the provider's full name as Google reports it, for example `//iam.googleapis.com/projects/123456789/locations/global/workloadIdentityPools/claude/providers/agents`. Use the project number, not the project ID (find it on the project's dashboard in the Google Cloud console). The value is stored as you type it and is the token's audience.

**3. Name the service account, or leave the field empty**

In the **Service account to act as (optional)** field, enter the service account's email, for example `claude@my-project.iam.gserviceaccount.com`, if you chose the form with a service account. Leave the field empty to have Claude act as the federated identity itself. The connection is named after the service account, or after the provider's ID (the last part of its resource name) when there is none.

**4. Decide whether to block credential minting**

The **Block requests that mint new credentials** checkbox is selected by default. With it selected:

* [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) refuses calls Claude makes with this identity to Google endpoints it recognizes as creating keys, tokens, or other credentials, even if IAM would allow the call. The block is best effort and doesn't replace least-privilege IAM. It may not catch some calls that create or read keys, passwords, or tokens.
* Requests to a list of services that deal in credentials are refused entirely. See [what the credential-minting block refuses](https://claude.com/docs/claude-tag/admins/federated-access/limits.md#what-the-credential-minting-block-refuses) on the limits page.
* gRPC calls are refused, so tell Claude in the custom instructions to use the REST transport of client libraries such as Spanner, Bigtable, Firestore, and Pub/Sub.

If Claude needs one of the refused services, clear the checkbox and rely on your IAM grants alone. The token exchange itself, including acting as the service account, happens inside Agent Proxy and isn't affected by this checkbox or by the allowed hosts.

**5. Add the allowed Google hosts**

In the **Allowed Google hosts** field, enter the hosts Claude needs, for example `storage.googleapis.com`. Google API hosts serve every Google Cloud project, so read [Shared cloud hosts](https://claude.com/docs/claude-tag/admins/federated-access/limits.md#shared-cloud-hosts) before you choose them. A wildcard as the leftmost label, such as `*.storage.googleapis.com`, matches any subdomain but not the name itself. Every host must be `googleapis.com`, a subdomain of it, or a subdomain of `clients6.google.com`. You can change the list later from the connection's [**Edit connection** dialog](https://claude.com/docs/claude-tag/admins/add-connections.md#set-allowed-websites), which you open from the connection's row on the **Claude's connectors** tab; see [Manage federated connections on the Connectors tab](https://claude.com/docs/claude-tag/admins/federated-access/overview#manage-federated-connections-on-the-connectors-tab).

**6. Confirm the attribute condition**

Select the checkbox labeled **The provider's attribute condition requires the subject prefix shown above**. The **Connect identity** button stays disabled until you do. Select the checkbox only if the provider's attribute condition pins `assertion.sub` to one or more full subjects under your **Subject prefix**, or at minimum pins `assertion.sub` to your **Subject prefix** (or, if you mapped it, `attribute.org` to your organization ID), as described under [Create the pool and provider in Google Cloud](#create-the-pool-and-provider-in-google-cloud).

**7. Choose a bundle and connect**

Choose a bundle from the **Access bundle** list, or create one: click **New bundle** if the dialog shows it, enter a **Bundle name**, and click **Create bundle**. Then click **Connect identity**. This creates a [connection](https://claude.com/docs/claude-tag/admins/add-connections.md) in that bundle, with the hosts you entered under **Allowed hosts**. The same provider can be connected more than once, for example once with a service account and once without, as long as no two Google Cloud connections in one bundle share a host under **Allowed hosts**. Each connection applies wherever its bundle applies.

The **Cloud roles** table has **Role**, **Access bundle**, **Allowed hosts**, **Added**, and **Actions** columns. Each connection's name appears under **Role** with the provider and a **Google Cloud** chip beneath it, which also names the service account when the connection acts as one, and **Remove** is under **Actions**.

## Let agents use the identity

Claude uses the identity in the channels where its bundle applies, within the [limits for channels with guests and Slack Connect channels](https://claude.com/docs/claude-tag/admins/federated-access/limits.md#channels-with-guests-and-slack-connect-channels). A bundle you created in the connect dialog applies nowhere until you choose places; see [Manage federated connections on the Connectors tab](https://claude.com/docs/claude-tag/admins/federated-access/overview#manage-federated-connections-on-the-connectors-tab).

Claude also needs to know what the identity is for. Add a line like this to the scope's [custom instructions](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#add-custom-instructions):

```text wrap theme={null}
Use the Cloud Storage JSON API at storage.googleapis.com to read the bucket example-reports. Google Cloud access is already set up.
```

[Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) exchanges the token and attaches the resulting Google credential to each request at the network boundary, outside the sandbox.

New threads pick up the connection on their own. In a thread already running, ask Claude to use Google Cloud. If Claude still can't, send [`@Claude !restart`](https://claude.com/docs/claude-tag/users/commands#restart-a-stuck-or-wrong-context-session) in that thread. Claude then continues from a fresh session with your organization's current configuration.

## Verify the connection

[Federated connections](https://claude.com/docs/claude-tag/admins/federated-access/limits.md#where-federated-connections-work) work only in agent sessions, such as a Slack channel. A test from a personal session, such as a direct message with `@Claude`, won't work.

In a channel where the identity's connection applies, start a new thread and ask Claude to run a connectivity check. The check reads a bucket's metadata, so the identity needs the `storage.buckets.get` permission on the bucket, and `storage.googleapis.com` must be under the connection's **Allowed hosts**. Send Claude this prompt, replacing `example-reports` with a bucket the identity can read:

```text wrap theme={null}
@Claude Connectivity check for this channel's Google Cloud connection. Please run exactly:

curl -sS -o /tmp/resp.txt -w '%{http_code}' https://storage.googleapis.com/storage/v1/b/example-reports

and tell me the HTTP status code it prints, then paste the contents of /tmp/resp.txt.
```

A status of 200 with a JSON body whose `kind` is `storage#bucket` means the token exchange and the API call both worked. For log evidence, enable Data Access audit logs beforehand for the Security Token Service API, for Cloud Storage, and, with a service account, for the IAM Service Account Credentials API, because Google keeps them off by default. The Security Token Service entry records the token exchange. If Google refuses the exchange, the entry can show the reason, which Claude's own error doesn't show. Google [doesn't log every refused exchange](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#google-cloud-refuses-the-token-exchange), so a missing entry doesn't mean that no token was sent. The Cloud Storage entry shows the caller as the service account, or as the federated identity with the agent's full subject.

If Claude reports that the request was refused, check these causes first:

* A token refused by your provider usually means the attribute condition didn't accept it. Check the organization ID in the condition, then the issuer URL and the allowed audience.
* A permission error on the API call means the role grant is missing or too narrow, or a [VPC Service Controls perimeter](#allow-the-connection-through-a-vpc-service-controls-perimeter) refused the call.

See [Troubleshoot federated agent access](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md) for the errors Claude shows and the other causes.

To disconnect an identity, click **Remove** in the identity's row of the **Cloud roles** table, then **Remove role** in the confirmation. Claude stops using the identity within about a minute, in existing threads as well as new ones, and the connection is removed from its bundle. A Google credential from an earlier exchange stays valid with Google until it expires. To end the trust on the Google side as well, delete the provider or remove the IAM bindings. If you added [VPC Service Controls rules](#allow-the-connection-through-a-vpc-service-controls-perimeter) for the identity, remove the ones that nothing else uses.

## Allow the connection through a VPC Service Controls perimeter

If a project that the connection uses is inside a [VPC Service Controls](https://docs.cloud.google.com/vpc-service-controls/docs/overview) perimeter, the perimeter can refuse Claude's requests. For each request in the table, check whether its project is inside a perimeter that restricts the API. If it is, add an [ingress rule](https://docs.cloud.google.com/vpc-service-controls/docs/ingress-egress-rules) to that perimeter.

| Request | API | Project | Identity to allow |
| :- | :- | :- | :- |
| Exchange Claude's token | `sts.googleapis.com` | The workload identity pool's project | Any identity (`ANY_IDENTITY`) |
| Act as the service account, if the connection names one | `iamcredentials.googleapis.com` | The service account's project | The federated identity |
| Call a Google API | The API Claude calls, such as `storage.googleapis.com` | The project that holds the resource | The service account, or the federated identity if the connection doesn't name a service account |

Use these settings in the ingress rules:

* **Federated identity**: enter the same `principal://` or `principalSet://` member that you [granted access to](#grant-access). If a rule names individual agents, update it when you add an agent or [an agent's ID changes](#create-the-pool-and-provider-in-google-cloud).
* **Source**: allow any source (an access level of `*`). An access level for [Anthropic's published IP addresses](https://claude.com/docs/claude-tag/admins/network-requirements.md) doesn't admit Claude's requests, because they reach your perimeter from inside Google Cloud. They come from more than one Google Cloud project that Anthropic owns. The projects can change without notice, so don't admit them by number.

If one request uses resources both inside and outside the perimeter, such as a BigQuery job outside it that reads a dataset inside it, also add an [egress rule](https://docs.cloud.google.com/vpc-service-controls/docs/ingress-egress-rules). Allow only the identity that calls the Google API, and only the API and the outside project that the request uses. The rule lets that identity move data out of the perimeter to that project, within its IAM roles.

A perimeter change can take up to 30 minutes to take effect. To confirm the rules work, ask Claude to run the request that failed.

### What each VPC Service Controls ingress rule allows

* **Exchange Claude's token**: anyone can send a token to any workload identity pool in the project, because Google [requires this rule to allow any identity](https://docs.cloud.google.com/iam/docs/secure-iam-vpc-sc). Each pool's provider still decides which tokens to accept. Before you add the rule, check that Claude's provider has its [attribute condition](#create-the-pool-and-provider-in-google-cloud) and that every other provider in the project accepts only tokens you trust. To keep other pools out of the rule, put Claude's pool in a project of its own.
* **Act as the service account**: the federated identity can ask for credentials for service accounts in the project. IAM still decides which service accounts it can act as.
* **Call a Google API**: the identity can call that API in the project. Its IAM roles still decide what it can read or change. To allow less, limit the rule to [specific methods](https://docs.cloud.google.com/vpc-service-controls/docs/supported-method-restrictions) where Google supports it.

The last two rules admit the identity from any network, so the perimeter doesn't stop someone who steals its credentials. If you use a service account, don't create keys for it.

## Common errors

Two messages come up while connecting:

* **A message that a connection "already covers" a host "in this bundle"**: another Google Cloud connection in the bundle you chose already has that host under **Allowed hosts**, so Claude would never use the new connection for it. Remove the shared host or choose another bundle.
* **A rejected Workload identity provider or Service account to act as value**: the value doesn't match the form the field describes, usually because the resource name carries the project ID instead of the project number, or the service account is a default one.

For other dialog messages, see [Troubleshoot federated agent access](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md).

If Claude reports HTTP 403 with a reason that starts with [`request blocked: federated connections work only in agent sessions`](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting#request-blocked-federated-connections-work-only-in-agent-sessions), the request came from a personal session, such as a direct message with `@Claude`. A personal session runs under a person's own account. [Federated connections](https://claude.com/docs/claude-tag/admins/federated-access/limits.md#where-federated-connections-work) work only in agent sessions, so test again from a new thread in a Slack channel where the connection [applies](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#how-scopes-inherit).

## Related resources

* [Give Claude access](https://claude.com/docs/claude-tag/admins/add-connections.md): the bundle and connection model
* [Attach a bundle to a scope](https://claude.com/docs/claude-tag/admins/attach-to-scope.md): where an identity connection applies
* [Identity token reference](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md): every claim in the token, lifetimes, and key rotation
* [Limits](https://claude.com/docs/claude-tag/admins/federated-access/limits.md): what the credential-minting block refuses, and the other limits for Google Cloud identities
* [Troubleshoot federated agent access](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md): console and runtime errors for every connection type
* [BigQuery](https://claude.com/docs/claude-tag/admins/connections/bigquery.md): the stored-key alternative for one Google service
