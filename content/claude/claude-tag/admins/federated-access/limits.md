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

# Limits for federated agent access

> Counts, lengths, lifetimes, and unsupported configurations for Claude Tag's federated agent access: gateways, AWS roles, Google Cloud identities, and authorization servers.

This page collects the fixed limits of Federated agent access in one place.

## Where federated connections work

Federated connections are available to Claude in Slack channels, where it acts under your organization's [agent identity](https://claude.com/docs/claude-tag/concepts/agent-identity.md). They aren't available in one-to-one direct messages from members who have connected a Claude account, which run on the individual's own claude.ai account, and they need an Anthropic-hosted environment; Claude can't use them in a [self-hosted environment](https://claude.com/docs/claude-tag/concepts/security-and-data.md).

### Channels with guests and Slack Connect channels

The [**How should Claude work in channels with guests**](https://claude.com/docs/claude-tag/admins/restrict-access.md#restrict-guest-channels) setting decides whether Claude answers in a channel that includes a Slack guest, or in a [Slack Connect channel](https://claude.com/docs/claude-tag/admins/restrict-access.md#slack-connect-channels), one shared with another company. To let Claude use a federated connection there, attach the connection's [bundle](https://claude.com/docs/claude-tag/concepts/glossary.md#access-bundle) as follows, without limiting it to certain kinds of channel.

A channel created at the Enterprise Grid organization level counts as shared across workspaces, even if it appears in only one.

In a channel that isn't shared across workspaces in your Enterprise Grid:

* **With a guest under Channel only, or in Slack Connect**: [attach the bundle directly to the channel](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#attach-to-a-channel). A bundle inherited from the workspace or the **Slack** page isn't enough. Neither is a [channel rule](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#attach-a-bundle-to-channels-by-name), even one set for these channels. Tell Claude about the connection in the channel's own [custom instructions](https://claude.com/docs/claude-tag/admins/attach-to-scope.md#add-custom-instructions), because inherited instructions don't apply.
* **With a guest under Full access, outside Slack Connect**: attach the bundle to the channel, its workspace, or the **Slack** page. A channel rule isn't enough.

With a guest under **Channel only**, or in Slack Connect, a [routine](https://claude.com/docs/claude-tag/concepts/glossary.md#routine) can be refused an identity token even when the bundle is attached directly to the channel. Set up a routine that needs a federated connection in a channel that has no guests and isn't shared, and attach the bundle directly to that channel.

In a channel [shared across workspaces in your Enterprise Grid](https://claude.com/docs/claude-tag/admins/restrict-access.md#channels-shared-across-workspaces-in-your-enterprise-grid) but not with another company:

* **Under Channel only, with or without a guest**: Claude can't use federated connections, even from a bundle attached directly to the channel.
* **With a guest under Full access**: attach the bundle to the **Slack** page, which also applies it in other channels. Tell Claude about the connection in that page's custom instructions.

> [!WARNING]
>
> Where Claude can use a federated connection, it can use it for anyone it answers there, including guests and the other company's people. The [identity token](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md#claims) doesn't name the person who asked, so grant that channel's agent only the access you'd give everyone in the channel.
>
> * **Other items in the bundle**: the same people can have Claude use the bundle's other connectors and repositories, so attach a bundle that holds only what they may use.
> * **Instructions**: the same people can have Claude repeat the instructions it follows there, so include only what they may know.
> * **Public channels shared across workspaces**: [sessions in other channels can use the same agent ID](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md#subject), so grant that agent only the access you'd give everyone in those channels too.

## Identity token

| Limit | Value |
| :- | :- |
| Token lifetime | 10 minutes. Tokens can't be revoked before they expire. When you remove a gateway, Claude stops using it at once; when you remove a cloud role or authorization server, within about a minute (current behavior, may change). A token issued before the removal stays valid until it expires. |
| New tokens | Your organization's agents can request 300 tokens at once, then 60 a minute, counted across all connections (current behavior, may change). Past that, a request that needs a new token can fail with [HTTP 503](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#credential-injection-temporarily-unavailable-retry-the-request). |
| Signing algorithm | ES256 only. |
| Claims | See the [identity token reference](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md#claims); verifiers must ignore claims they don't recognize. |

## Gateways

| Limit | Value |
| :- | :- |
| Registered addresses per organization | 5, counting gateways and authorization-server audience addresses together. |
| Token reuse | Claude reuses a token for a session's requests to the same gateway for about five minutes, half the token's lifetime, or until the gateway answers 401 to it (current behavior, may change). A busy session can use many tokens at the same time, so a gateway sees both repeated and new `jti` values. |
| Gateway address | An HTTPS host name only, with no path, port, query, or trailing slash. The host name needs a domain, like `gateway.example.com`, uses only letters, numbers, hyphens, and dots, and has at most 253 characters (current behavior, may change). The console rejects an IP address, a private-network name, an Anthropic-owned host, or a host cloud providers use for token exchange, and names the reason. The connection check also refuses a host name that resolves to a private address. |
| [Allowed websites](https://claude.com/docs/claude-tag/admins/add-connections.md#set-allowed-websites) on the gateway's connection | Exactly the gateway's host, the only host Claude sends the token to. It can't be widened or given a wildcard. |
| Connection check | Runs only against an HTTPS host with no path. The console sends two `POST` requests to the address, each with an empty body and a test token, doesn't follow redirects, and can take up to a minute. [Connect a gateway](https://claude.com/docs/claude-tag/admins/federated-access/connect-a-gateway.md) lists the expected responses. The console refuses a check that runs many times in quick succession and says how long to wait. |
| Same address twice in one organization | Entering an address that is already registered runs the connection check again (unless you skip it) without changing the stored result, then moves to the bundle step. The run counts toward the check limit. |

## AWS roles

| Limit | Value |
| :- | :- |
| **Role ARN** | A commercial-partition IAM role, `arn:aws:iam::<account>:role/<name>`. AWS GovCloud and AWS China roles aren't supported. |
| **Allowed AWS hosts** | Hosts ending in `.amazonaws.com` only, for example `s3.us-east-1.amazonaws.com` or `*.amazonaws.com`. |
| Role session | 1 hour. The exchange doesn't ask for a longer session, so raising the role's maximum session duration has no effect. Claude can reuse a role session's credentials for the same agent until shortly before they expire. If AWS keeps answering requests with 403, Claude signs in again within about five minutes (current behavior, may change). An agent can have several role sessions at the same time. |
| Token audience | `sts.amazonaws.com`, the same for every organization. Condition the trust policy on the `sub` claim as well as the audience; see [Authorize on the subject](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md#authorize-on-the-subject). |
| One connection per role | A role can be connected once in your organization. |

## Google Cloud identities

| Limit | Value |
| :- | :- |
| **Workload identity provider** | The full resource name of a provider in a workload identity pool under a numeric project, `//iam.googleapis.com/projects/<number>/locations/global/workloadIdentityPools/<pool>/providers/<provider>`. Workforce identity pools aren't supported. |
| **Service account to act as** | Optional. A service account, `<name>@<project>.iam.gserviceaccount.com`. Default compute and App Engine service accounts aren't accepted. Leave it empty to call Google Cloud as the federated identity itself. |
| **Allowed Google hosts** | `googleapis.com`, a subdomain of it, or a subdomain of `clients6.google.com`. |
| OAuth scope | `https://www.googleapis.com/auth/cloud-platform`, always, with no setting to change it. On Google Cloud APIs, IAM decides what the credential can do. An API that needs an OAuth scope of its own answers 403 whatever IAM allows; see [The cloud API answers 403 after a successful exchange](https://claude.com/docs/claude-tag/admins/federated-access/troubleshooting.md#the-cloud-api-answers-403-after-a-successful-exchange). |
| **Block requests that mint new credentials** | On by default. When on, requests to Google's credential-minting and credential-delivering endpoints are refused, including over gRPC; see [What the credential-minting block refuses](#what-the-credential-minting-block-refuses). The block is best effort and doesn't replace least-privilege IAM. |
| Google Cloud connections in one bundle | No two Google Cloud connections in the same bundle can cover the same host under **Allowed hosts**, whatever their providers or service accounts. A wildcard such as `*.googleapis.com` covers every subdomain but not `googleapis.com` itself. The same provider can be connected again with different hosts, or in another bundle. |

### What the credential-minting block refuses

With **Block requests that mint new credentials** on, Agent Proxy refuses these requests before they reach Google, whatever IAM would allow (current behavior, may change):

* Every request to these services, whether the service is named in the host or in the path: Security Token Service, IAM, IAM Service Account Credentials, API Keys, Firebase Authentication (Identity Toolkit and Secure Token), Cloud Workstations, Cloud SQL Admin, AlloyDB, Connect Gateway, GKE Hub, Certificate Authority Service, Public Certificate Authority, Identity-Aware Proxy, Apigee, Secret Manager, Parameter Manager, OS Login, Cloud Shell, Cloud Identity, the Google Workspace Admin SDK, Android Enterprise (Google Play EMM), Android Management, Cloud KMS, Cloud Tasks, Cloud Scheduler, Eventarc, Workflows and Workflow Executions, API Gateway, Application Integration, Deployment Manager, Cloud Build, Cloud Composer, Dataform, AI Platform Training and Prediction, Google Kubernetes Engine, Backup for GKE, Backup and DR, Migrate to Virtual Machines, Dataproc, OS Config, Dialogflow, Storage Transfer Service, BigQuery Data Transfer Service, and Vertex AI Workbench.
* On every other Google service, methods whose response carries a credential or signature, matched by method name. For example `generate`, `refresh`, `exchange`, `fetch`, or `acquire` methods ending in `Token`, `Cert`, `Certificate`, `Credential`, `Credentials`, `Url`, `Secret`, `Password`, `Key`, `Wallet`, or `AuthCode`, and `exchangeAppAttestAssertion` and `exchangeAppAttestAttestation`.
* Signing methods: `sign`, `signJwt`, `signBlob`, `signSshPublicKey`, and their `asymmetric`, `mac`, and `raw` forms.
* `show`, `reset`, or `retrieve` methods ending in `Credential`, `Credentials`, `Password`, `Secret`, `SecretKey`, or `AuthorizationCode`, plus `add` or `import` methods ending in `PublicKey`, `addAuthToken`, `addTokenAuthUser`, and methods starting with `signUp` or `signIn`.
* `setIamPolicy` on any resource, and Compute Engine `setMetadata`, `setCommonInstanceMetadata`, `updatePerInstanceConfigs`, `patchPerInstanceConfigs`, `createInstances`, `setInstanceTemplate`, `adoptInstances`, instance updates, instance settings writes, managed instance group creation and updates, and resize request creation.
* Cloud Storage JSON API requests that create HMAC keys, or that use `POST`, `PUT`, or `PATCH` on IAM or ACL settings.
* Cloud Storage requests with a query parameter whose name contains `action`, including XML API requests for HMAC keys. To list, update, or delete HMAC keys, use the JSON API.
* `POST` requests whose whole path is `/`, `/upload`, `/download`, or `/resumable`, on a Google API host other than `BUCKET_NAME.storage.googleapis.com`. To delete several Cloud Storage objects at once, make sure that the connection's **Allowed hosts** cover the host you use:
  * **Through a regional endpoint**: put the bucket name in the path, as in `POST https://storage.us-central1.rep.googleapis.com/BUCKET_NAME?delete`.
  * **From a bucket named `upload`, `download`, or `resumable`**: use the bucket's own host, as in `POST https://upload.storage.googleapis.com/?delete`.
* IAM service account key creation and upload, and creating or listing Firestore user credentials (`userCreds`).
* Reads of API Keys `keyString`, Memorystore `authString`, and Memorystore for Redis Cluster auth tokens.
* Pub/Sub subscription creation, update, and `modifyPushConfig`, and Cloud Monitoring uptime check creation and changes.
* Requests to the `aiplatform` API for extensions, and requests to the `ces` API other than a `POST` that runs a session.
* Google's OAuth 2.0 token endpoint (`oauth2.googleapis.com/token`), HTTP batch requests (a path that starts with `/batch`; send each call separately instead), and any request framed as gRPC, gRPC-Web, or `$rpc`.
* Requests with a form body, such as a `POST` sent as `application/x-www-form-urlencoded` or `multipart/form-data`, and requests with a body on a method other than `POST`, `PUT`, or `PATCH`.
* Requests with a `$httpMethod`, `$req`, `$ct`, or `$httpHeaders` query parameter, a broken percent escape, or a `;` or double-encoded slash (`%252F`) in the path.

The block is best effort: it may not catch some calls that create or read keys, passwords, or tokens, or that change who has access.

On other services, reads such as `getIamPolicy`, `testIamPermissions`, and `tokeninfo` pass, and so does Bigtable's `generateConsistencyToken`, which returns no credential. If Claude needs one of the refused services, remove the identity in the **Cloud roles** table, connect it again with the **Block requests that mint new credentials** checkbox cleared, and rely on IAM alone.

## Shared cloud hosts

A host such as `s3.us-east-1.amazonaws.com` or `storage.googleapis.com` serves every customer of that cloud, so the allowed hosts limit which services Claude calls, not which accounts or projects it reaches.

* **AWS roles**: Claude can reach a resource in another AWS account when the role's permissions policy and that resource's policy both allow it. To keep the role inside your organization, name your own resources in the policy or add an `aws:ResourceOrgID` condition. For S3, you can also allow only your bucket's host, such as `example-reports.s3.us-west-2.amazonaws.com`.
* **Google Cloud identities**: Claude can reach a resource in any project that grants the identity access, including a project outside your organization. To limit that reach for the permissions Google lists, [bind a Principal Access Boundary policy](https://claude.com/docs/claude-tag/admins/federated-access/gcp.md#limit-access-outside-your-google-cloud-organization). Allow only the hosts of the services Claude needs.
* **Provider-wide wildcards**: `*.amazonaws.com` and `*.googleapis.com` allow every host under that domain, including hosts the channel's [environment](https://claude.com/docs/claude-tag/concepts/glossary.md#environment) doesn't allow. Check each connection in the **Allowed hosts** column of the **Cloud roles** table, and replace the wildcard in the [**Edit connection** dialog](https://claude.com/docs/claude-tag/admins/federated-access/overview#manage-federated-connections-on-the-connectors-tab).

## Authorization servers

| Limit | Value |
| :- | :- |
| **Token endpoint** | A full HTTPS URL of at most 256 characters (current behavior, may change), with an optional path and no port, query, fragment, user name, password, spaces, or special characters. The same host rules as a gateway address apply, and a trailing slash is dropped. |
| Token audience | Your authorization server's issuer identifier as you entered it (an HTTPS URL on the same host as the token endpoint, with the same address rules), or the token endpoint URL exactly when you left the issuer identifier empty. It can't be changed after the server is connected. |
| **Resource** | Optional. An absolute URI with no fragment, at most 256 characters with no spaces (current behavior, may change). |
| **Scope** | Optional. Space-separated scope words with no quotes or backslashes, at most 256 characters in total (current behavior, may change). |
| **Allowed API hosts** | Can include the token endpoint's host only when the endpoint's address has a folder of its own, like `/oauth2` in `https://auth.example.com/oauth2/token`, and you list **Allowed API paths**. |
| **Allowed API paths** | Needed only when an allowed host covers the token endpoint's host. 1 to 32 paths, each starting with `/`, not ending with `/`, at most 256 characters, and not overlapping the token endpoint's folder. A path can't contain spaces, non-English letters, `..`, `//`, a part ending with a dot, or any of `%`, `?`, `#`, `;`, `@`, `+`, or a backslash (current behavior, may change). `*` matches only a literal `*`. |
| **Path prefixes** in the **Edit connection** dialog | Limits the connection to paths that start with one of these prefixes. A prefix can't allow a path outside **Allowed API paths** when those are listed, and `*` matches only a literal `*`. |
| Token exchange | A form-encoded `POST` that doesn't follow redirects and must complete within about 10 seconds (current behavior, may change). |
| Access token reuse | Reused until about five minutes before it expires (for tokens shorter than 10 minutes, until half their lifetime has passed) when `expires_in` is between 5 minutes and 1 day. When `expires_in` is missing or shorter, the token is used for one request. When it is longer than a day, the token isn't cached either, so every request goes to the token endpoint. (Current behavior, may change.) |
| Subject check | Your authorization server performs it; the console has no connection check for token endpoints. The server must accept only your own agents' full subjects, or at minimum check that each token's subject starts with your organization's **Subject prefix**. |
| Endpoint reuse | A registered address can be connected as a gateway or as an authorization server, not both. An authorization server's audience address stays listed in the **Gateways** table after you remove the server, and frees its place among the 5 registered addresses only when you remove it there too. |

## Testing

The console's connection check is the only way to have Anthropic send a token to your gateway before Claude does. There is no way to request a test token for your own use. To test end to end, follow the Verify step on each connection page.

## Related resources

* [Identity token reference](https://claude.com/docs/claude-tag/admins/federated-access/token-reference.md): claims, issuer, keys, and rotation
* [Connect a gateway](https://claude.com/docs/claude-tag/admins/federated-access/connect-a-gateway.md)
* [Connect an AWS role](https://claude.com/docs/claude-tag/admins/federated-access/aws.md)
* [Connect a Google Cloud identity](https://claude.com/docs/claude-tag/admins/federated-access/gcp.md)
* [Connect an authorization server](https://claude.com/docs/claude-tag/admins/federated-access/authorization-server.md)
* [Network requirements](https://claude.com/docs/claude-tag/admins/network-requirements.md): Anthropic's egress range and internet reachability
