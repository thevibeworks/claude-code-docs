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

# Enterprise Managed Auth for connectors

> Let organizations connect their users to your connector automatically. Accept identity assertions from their identity provider or Claude to skip OAuth consent.

> [!NOTE]
>
> Enterprise Managed Auth is available on Claude Team and Enterprise plans. Anthropic marks only [Verified](https://claude.com/docs/connectors/verification.md#verified) directory listings as supporting it.

Enterprise Managed Auth (EMA) lets organizations connect their users to your MCP server without sending each user through an OAuth consent screen. After an administrator sets it up, Claude connects the organization's users to your connector automatically. Claude calls this feature auto-connect, and the connector directory labels listings marked as supporting it **Auto-connect**.

To support auto-connect:

1. [Accept and validate identity assertions](#authorization-server-requirements) at your authorization server
2. [Let customer administrators register a trusted issuer](#support-customer-administrators)
3. [Add express admin setup](#support-express-admin-setup) (recommended)
4. [Test your implementation](#test-your-implementation)
5. [Declare support on your listing](#launch-checklist)

## Understand how Enterprise Managed Auth works

Claude presents your authorization server with a signed JSON Web Token (JWT) called an identity assertion. Your authorization server validates it and returns an access token. Your MCP server receives the same kind of bearer token it would after the interactive OAuth flow.

![Sequence diagram with three participants: Claude, your authorization server, and your MCP server. The user is already signed in to Claude. 1, Claude sends POST /token to your authorization server with the jwt-bearer grant and the signed JWT assertion. 2, your authorization server checks that iss is an issuer registered for the workspace, fetches that issuer's keys, and verifies the signature. 3, it validates typ, aud, client\_id, exp, and jti. 4, it returns an access\_token to Claude. 5, Claude sends the tool call to your MCP server with the Bearer access\_token. 6, your MCP server returns the tool result to Claude. Requests are solid arrows and responses are dashed arrows.](https://mintcdn.com/claude-ai/hjDGaIW4eX8P8HJ_/images/connectors/enterprise-managed-auth-exchange.svg?fit=max\&auto=format\&n=hjDGaIW4eX8P8HJ_\&q=85\&s=2e78c849cdf08f683293ace1eaa9ba61)

The flow is defined by the [MCP enterprise managed authorization extension](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization), and the identity assertion is based on the [Identity Assertion JWT Authorization Grant (ID-JAG)](https://datatracker.ietf.org/doc/draft-ietf-oauth-identity-assertion-authz-grant/).

### Who issues the identity assertion

Each customer workspace, meaning the customer's tenant in your product, trusts one or more issuers of identity assertions. Each issuer is one of these kinds:

* **Identity provider-issued**: the customer's identity provider issues and signs the assertion under its own issuer URL, for a user who signed in to Claude through the organization's single sign-on (SSO).
* **Claude-issued**: Claude issues and signs the assertion under an issuer URL that belongs to the customer's Claude organization. The URL has the form `https://identity.anthropic.com/issuers/<issuer-id>`, where `<issuer-id>` differs for each Claude organization and isn't the organization's ID.

The token format and the exchange at your token endpoint are the same for both kinds.

Identity provider-issued assertions work with Okta today. If you accept them, build for any identity provider:

* Let each workspace's administrators register their own issuer URL, and don't limit it to Okta domains. Issuer URLs can include a path.
* Get the signing keys through the issuer's discovery document, and run the [same validation checks](#validate-the-identity-assertion) for every issuer.
* Keep provider names out of your setting names and error messages. In your [setup documentation](#provide-setup-documentation), put the general steps first, then a short section for each provider.

## Prerequisites

Before you add Enterprise Managed Auth, make sure that:

* Your MCP server implements [MCP authorization](https://modelcontextprotocol.io/specification/draft/basic/authorization), including Protected Resource Metadata discovery, and meets Claude's [authentication requirements](https://claude.com/docs/connectors/building/authentication.md).
* Your authorization server registers Claude through a [Client ID Metadata Document](https://claude.com/docs/connectors/building/authentication.md#dcr-and-cimd-details) or a [client that Anthropic set up for your server's URL](https://claude.com/docs/connectors/building/authentication.md#which-credentials-claude-uses-when-several-are-set). Dynamic Client Registration (DCR) isn't supported.

Enterprise Managed Auth sign-ins don't use a client ID and secret that you entered in the developer portal. If Claude is registered with you that way, email `mcp-review@anthropic.com` with your listing's name and its exact server URLs, and don't put the secret in the email.

Enterprise Managed Auth works with [lazy authentication](https://claude.com/docs/connectors/building/lazy-authentication.md). It doesn't apply to authless servers, and isn't available for servers behind an [MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/overview).

## Authorization server requirements

If you use a hosted identity platform, confirm that it supports the JWT bearer grant ([RFC 7523](https://datatracker.ietf.org/doc/html/rfc7523)), runs every check in [Validate the identity assertion](#validate-the-identity-assertion), and can trust an issuer URL that doesn't belong to the customer's identity provider.

**1. Advertise the JWT bearer grant**

Accept `urn:ietf:params:oauth:grant-type:jwt-bearer` at your token endpoint, and list it in `grant_types_supported` in your [authorization server metadata (RFC 8414)](https://datatracker.ietf.org/doc/html/rfc8414):

```json {7} theme={null}
{
  "issuer": "https://auth.example.com",
  "token_endpoint": "https://auth.example.com/token",
  "grant_types_supported": [
    "authorization_code",
    "refresh_token",
    "urn:ietf:params:oauth:grant-type:jwt-bearer"
  ]
}
```

Your metadata must also meet these conditions:

* `issuer` matches the URL Claude fetched the metadata from ([RFC 8414 section 3.3](https://datatracker.ietf.org/doc/html/rfc8414#section-3.3))
* `token_endpoint` is on the same registrable domain as `issuer`, such as `https://api.example.com/token` for the issuer `https://www.example.com`

Don't change `issuer` later, even by a trailing slash. A change stops Claude-issued sign-ins for customers who are already set up.

**2. Accept the token request**

Claude sends a form-encoded `POST` to your token endpoint and doesn't follow redirects. This example leaves out client authentication:

```http {5-7} theme={null}
POST /token HTTP/1.1
Host: auth.example.com
Content-Type: application/x-www-form-urlencoded

grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer
&assertion=eyJhbGciOi...
&client_id=your-registered-client-id
&scope=read%20write
&resource=https://mcp.example.com
```

The `client_id` is the client Claude is registered under, which for a Client ID Metadata Document is the document's URL. If that client has a secret or key, require it on this request:

* **Client secret**: accept `client_secret_post`, because Claude sends the secret in the request body.
* **Signed client assertion**: if you use Claude's Client ID Metadata Document and list `private_key_jwt` in `token_endpoint_auth_methods_supported`, Claude uses the client ID `https://claude.ai/oauth/mcp-oauth-client-metadata/confidential_client`. Accept it as well as the public document's URL, and verify the client assertion with the keys at the `jwks_uri` in the `confidential_client` document.

**3. Return an access token**

[Validate the assertion](#validate-the-identity-assertion), [find the user](#find-the-user), and return a standard OAuth token response. Include `expires_in`, and don't issue a refresh token for this grant. Keep issuing refresh tokens in the interactive OAuth flow, which relies on them.

When the access token expires, Claude exchanges a new assertion without any user interaction, so a short lifetime such as one hour works.

When a user is removed from the customer's Claude organization, Claude stops signing Claude-issued assertions for them. Tokens you already issued stay valid, so the lifetime bounds how long that user keeps access.

### Identity assertion claims

This example shows the decoded payload of a Claude-issued assertion:

```json theme={null}
{
  "iss": "https://identity.anthropic.com/issuers/<issuer-id>",
  "sub": "abcdefghijklmnopqrstuvwxyz",
  "email": "alex@example.com",
  "aud": ["https://auth.example.com"],
  "client_id": "your-registered-client-id",
  "resource": "https://mcp.example.com",
  "scope": "read write",
  "aud_tenant": "your-tenant-id",
  "iat": 1790000000,
  "exp": 1790000045,
  "jti": "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
}
```

An identity provider can leave out `email` and `resource`, and set a different lifetime. Either kind of assertion can leave out `scope` and `aud_tenant`. These claims need extra handling:

* **`aud_tenant`**: your ID for the customer's workspace, for when `iss` alone doesn't identify one. Administrators enter it in Claude for Claude-issued assertions, and otherwise in their identity provider if it has the field. Claude doesn't check the value, so use it only to choose the workspace.
* **`client_id`**: for identity provider-issued assertions, the customer's identity provider sets this claim, and it must match the client ID that Claude presents to you. Name that client ID in your [setup documentation](#provide-setup-documentation). Adding or removing `private_key_jwt` can change that client ID and stop these sign-ins until administrators update it, so tell them first.
* **`resource`**: the MCP server the access token is for. In Claude-issued assertions, it's the `resource` from that server's Protected Resource Metadata. If Claude can't fetch that metadata, or the value has a query or names another server, Claude sends the origin of the server's URL. An origin that you don't publish fails the **Resource** check. An identity provider can send an array or a value that the administrator entered. Name your `resource` in your [setup documentation](#provide-setup-documentation), and tell administrators before you start checking the claim.
* **`auth_time`, `amr`, and `acr`**: optional in Claude-issued assertions. `auth_time` is when the identity provider authenticated the user, or otherwise when they signed in to Claude. Claude passes on `amr` and `acr` unchanged from the identity provider, and a missing `amr` doesn't mean the user skipped multi-factor authentication.

### Validate the identity assertion

> [!WARNING]
>
> Use the JWT validation built into your authorization server product, or its vendor's library, rather than writing your own signature verification.

First, find the one workspace the assertion is for. If you use tenant IDs and the assertion carries `aud_tenant`, take the workspace it names. Otherwise, take the workspace that registered `iss`, and reject the assertion if no workspace or more than one did.

Then run these checks in order on every token request. Reject a failed `resource` parameter with `invalid_target` and any other failure with `invalid_grant`:

1. **Issuer**: `iss` is an exact string match for a trusted issuer of that workspace. **Match the entire issuer URL, including its path, not just the host.** Claude issuer URLs differ only in the path, so a prefix or host match admits other customers' users. Check this before you fetch any keys.
2. **Keys**: fetch `<iss>/.well-known/openid-configuration`, confirm that its `issuer` equals `iss`, and fetch the key set from its `jwks_uri`. A Claude issuer's document isn't a full OpenID Connect configuration, so read `issuer` and `jwks_uri` from it yourself. Ignore any key or key URL in the assertion's header, and don't pin a key. Cache keys as the response headers allow, and fetch them again when you see an unknown `kid`.
3. **Signature**: the signature verifies against a key from that key set. Accept ES256 and RS256, and reject every other `alg`, including `none` and HMAC algorithms such as HS256.
4. **Type**: the `typ` header is `oauth-id-jag+jwt`. Check it yourself if your library doesn't.
5. **Audience**: `aud` is your authorization server's `issuer`, exactly as published, as a string or as an array with one element.
6. **Client**: the `client_id` claim equals the `client_id` of this request.
7. **Subject**: a `sub` claim is present.
8. **Time**: `exp` hasn't passed and `iat` isn't in the future. Allow at most 60 seconds of clock skew.
9. **Replay**: accept each `jti` from an issuer once, and remember it until `exp` plus your clock skew. Reject the request if `jti` is missing or you can't check it.
10. **Resource**: each value in the `resource` claim fully matches the `resource` that one of your MCP servers publishes, staging included. The request's `resource` parameter ([RFC 8707](https://www.rfc-editor.org/rfc/rfc8707)) fully matches a server the claim names, or any of your servers if there's no claim. Ignore a trailing slash, host letter case, and a default port. Issue the token only for the parameter's server, or for a server the claim names if there's no parameter. A request with neither passes this check.

### Find the user

Look the user up among the members of the workspace the assertion resolved to, and issue the access token for that workspace only. Choose the lookup by `iss`, where a Claude issuer URL has the exact host `identity.anthropic.com`:

* **Identity provider-issued**: find the user by `iss` and `sub` together. The ID-JAG format requires `sub` to match the subject your product receives when that user signs in through SSO.
* **Claude-issued**: find the user by `email`, not by `sub`, which is opaque and optional to store. Compare the whole address, ignore letter case, and keep dots and plus tags.

A Claude-issued assertion names a current member of the issuer's Claude organization by the address of their Claude account. If no workspace member has that address, reject the request, or create the user only when the workspace has verified the address's domain with your service.

When you reject a valid assertion of either kind because the user isn't a member of the workspace or has no seat in it, return `access_denied` ([ID-JAG section 4.4.3](https://www.ietf.org/archive/id/draft-ietf-oauth-identity-assertion-authz-grant-06.html#section-4.4.3)). Name the cause in `error_description`, which administrators see when they test the connection.

> [!WARNING]
>
> Sign a user in by `email` only when your service has verified that user's email address, or when the address is on an email domain the workspace has verified. An issuer URL isn't a secret, and whoever runs an identity provider can put any address in `email`, so someone can register another customer's issuer URL, or an identity provider of their own, in a workspace they control.

## Support customer administrators

A customer's administrator registers trusted issuers in your admin settings, or from Claude through [express admin setup](#support-express-admin-setup), which is recommended.

### Admin settings in your product

Give each workspace's administrators, and only them, these settings:

* **On or off**: a control that turns Enterprise Managed Auth on or off for the workspace.
* **Trusted issuer URLs**: a field to set and remove them. Require `https`, and allow Claude issuer URLs. Each Claude organization has its own issuer, so allowing more than one helps customers with several organizations.
* **Tenant ID**: your ID for the workspace, if you use one, for them to copy.

### Provide setup documentation

Publish a guide that walks administrators through your [admin settings](#admin-settings-in-your-product), including how to enter a Claude issuer URL. Add its URL to [your directory listing](https://claude.com/docs/connectors/building/managing-your-listing.md), and Claude shows the link during auto-connect setup.

### Okta Integration Network apps

If your product has an app in the Okta Integration Network, work with Okta to enable Cross App Access (XAA) for it. Without it, customers need to create a custom Okta app for your product.

## Support express admin setup

Express admin setup is optional but recommended. The administrator clicks **Connect** in Claude's auto-connect setup and approves one consent screen. Claude then sends you the issuer URL, and you return your tenant ID if you use one. It works for both kinds of assertion.

### What to build for express admin setup

After your server meets the [authorization server requirements](#authorization-server-requirements), add these:

1. **A new scope**: support `ema_issuer:manage`, which allows turning on Enterprise Managed Auth and setting the trusted issuer for one workspace. List it in `scopes_supported` in your authorization server metadata so that Claude shows the **Connect** button. If you prefer not to advertise it, email `mcp-review@anthropic.com` to have your listing marked instead.
2. **A grant for Claude only**: issue the scope only to the client you registered for Claude or to `https://claude.ai/oauth/mcp-oauth-client-metadata`, plus its `/confidential_client` form if you list `private_key_jwt`. Match the client ID and redirect URI in full. Never grant the scope unasked. To ask that Claude use the `/confidential_client` form for the setup, email `mcp-review@anthropic.com` with your issuer URL. Until Anthropic confirms the change, keep granting the scope to the client Claude uses today.
3. **A consent screen**: name the workspace, say what approval turns on, and let only the workspace's administrators approve.
4. **Your issuer in the redirect**: include `iss` ([RFC 9207](https://www.rfc-editor.org/rfc/rfc9207)), set to your metadata's `issuer`, in every redirect back to Claude. Set `authorization_response_iss_parameter_supported` to `true` in your metadata.
5. **One extra token response field**: return `ema_setup_endpoint`, an `https` URL on the same origin as your issuer, token endpoint, or MCP server. Return no refresh token.
6. **A setup endpoint**: accept a `PUT` with `ema_issuer`, store it as the only trusted issuer of the token's workspace, turn on Enterprise Managed Auth, and return your tenant ID as `aud_tenant` if you use one. Say on the consent screen that approval replaces any current issuers. If you allow several issuers, administrators add the others in your [admin settings](#admin-settings-in-your-product).
7. **Checks on every call**: the token carries the scope, the approver administers the workspace, no other customer's workspace has registered the issuer, and the issuer passes your admin settings checks. Accept Claude issuer URLs, which are `https` URLs with the exact host `identity.anthropic.com` and the path `/issuers/<issuer-id>`. If the workspace has single sign-on set up, also accept the issuer URL of the identity provider account that it signs in through. Refuse any other issuer, even when an administrator approved the request.

### Express admin setup requests

Claude starts with an authorization request for the setup scope:

```http theme={null}
GET /authorize?response_type=code
  &client_id=your-registered-client-id
  &redirect_uri=https://claude.ai/api/mcp/auth_callback
  &scope=ema_issuer:manage
  &resource=https://mcp.example.com
  &state=opaque-value
  &code_challenge=pkce-challenge&code_challenge_method=S256
```

Claude exchanges the code at your token endpoint, and your response names the setup endpoint:

```json {6} theme={null}
{
  "access_token": "setup-access-token",
  "token_type": "Bearer",
  "expires_in": 300,
  "scope": "ema_issuer:manage",
  "ema_setup_endpoint": "https://auth.example.com/ema/trusted-issuer"
}
```

Claude sends the issuer once, without following redirects:

```http theme={null}
PUT /ema/trusted-issuer HTTP/1.1
Host: auth.example.com
Authorization: Bearer setup-access-token
Content-Type: application/json

{"ema_issuer": "https://identity.anthropic.com/issuers/<issuer-id>"}

HTTP/1.1 200 OK
Content-Type: application/json

{"aud_tenant": "your-tenant-id"}
```

To refuse, change nothing and return a `4xx` status with `error` and `error_description`, which Claude shows to the administrator. Use `access_denied` when the user doesn't administer the workspace and `issuer_in_use` when another customer's workspace has registered the issuer.

Claude uses the access token once and doesn't store it. It fills in your tenant ID for Claude-issued assertions. For identity provider-issued assertions, the administrator enters it in their identity provider.

## Test your implementation

While you develop, point Okta's [Cross App Access sandbox](https://xaa.dev) at your authorization server. It tests the JWT bearer grant and metadata discovery without a Claude organization.

Then test end to end from a Claude organization on a Team or Enterprise plan, signed in as an Owner or Primary Owner. Use your company's organization or [create a Team organization](https://support.claude.com/en/articles/9267247-get-started-with-the-team-plan) for testing.

### Choose a test organization

Pick the organization by the kind of assertion you're testing:

* **Claude-issued**: test this first. The organization needs no SSO, verified domain, or identity provider.
* **Identity provider-issued**: use an organization that signs in to Claude through Okta, where you can test both kinds. To create one, get an Okta org from the [Integrator Free Plan](https://developer.okta.com/signup/), then [verify a domain and set up SSO](https://support.claude.com/en/articles/13132885-set-up-single-sign-on-sso) for your Team organization. Give each test user an address on that domain, and sign in to Claude through SSO before you test.

### Add your connector and run the connection test

**1. Add your MCP server as a custom connector**

[Add the connector for the organization](https://claude.com/docs/connectors/custom/add-unlisted.md#add-the-connector-for-the-organization). If your server is already in the [Connectors Directory](https://claude.com/docs/connectors/directory.md), use a different URL from your listing's, such as a staging deployment. A connector at your listing's URL shows the **Auto-connect** row only after Anthropic marks your listing as supporting Enterprise Managed Auth or enables it for your organization.

To test at the URL of a published listing before it's marked, add the connector to the organization that owns the listing. Then open the listing in the [developer portal](https://claude.ai/directory/manage). On the **Auto-connect** card, click **Set up auto-connect** next to **Test in your organization** to open the setup.

To test there from another organization, add the custom connector at that URL in an organization that doesn't have your connector from the directory. Then email `mcp-review@anthropic.com` to have Enterprise Managed Auth enabled for it. Include your listing's name, whether you need a tenant ID, and the **Organization ID** from [**Organization settings > Organization and access**](https://claude.ai/admin-settings/organization).

**2. Open the auto-connect setup**

Open the connector, and click **Set up** on the **Auto-connect** row. If the connector has tabs, the row is on the **Configuration** tab. Under **Identity source**, choose **IdP-managed** (identity provider-issued) or **Claude-issued**.

For **IdP-managed**, follow the first step under **Setup guide** to register Claude and your connector in Okta. See Okta's [Cross App Access guide for AI agents](https://developer.okta.com/docs/guides/xaa-agent-to-app/main/) for the Okta Admin Console steps.

**3. Register the issuer in your test workspace**

If you support express admin setup, click **Connect**. If the button doesn't show, check that your metadata lists the `ema_issuer:manage` scope and, if you use Claude's Client ID Metadata Document, lists `none` in `token_endpoint_auth_methods_supported`.

Otherwise, register the issuer URL in your test workspace. For **Claude-issued**, copy the **Issuer URL** that the setup shows, and enter your workspace's ID in **Tenant ID** if you use one.

**4. Run the connection test**

Click **Test connection** under **Connection status**. The test shows which step failed, what Claude sent and received, and the assertion's decoded claims.

### Cases to check before launch

Check that an assertion from a registered issuer signs the right user in, both with `resource` and without it. Then check that your server refuses:

* An `iss` that no workspace registered, including one that differs from a registered issuer only in its path
* An `iss` that a workspace removed or replaced
* An `iss` that several workspaces registered, when no `aud_tenant` picks one
* An `aud_tenant` that names a workspace that hasn't registered the `iss`
* An assertion presented a second time
* An `aud` that isn't your authorization server's issuer
* A `resource` claim or parameter that isn't one of your servers, even when the other one is
* A Claude-issued assertion for an address your service hasn't verified, on a domain the workspace hasn't verified

For express admin setup, check that an administrator gets a passing connection test with each kind of issuer, and that every redirect back to Claude carries `iss` as your metadata advertises. Check that a run with a different issuer replaces the current ones. Then check that your server refuses:

* The scope, when the approver isn't a workspace administrator
* The scope, for another client or a redirect URI that doesn't match in full
* The scope in an ordinary sign-in, and that sign-in's token at the setup endpoint
* An issuer registered to another customer's workspace
* An issuer that is neither a Claude issuer URL nor the workspace's own single sign-on issuer

## Launch checklist

Anthropic marks only Verified listings as supporting Enterprise Managed Auth, and [Connector verification](https://claude.com/docs/connectors/verification.md#list-your-own-connector) explains how a listing becomes Verified. Before you declare support, confirm that:

* Every [case to check before launch](#cases-to-check-before-launch) passes for each kind of assertion your server accepts
* Your admin settings let a customer's administrator set trusted issuers
* Your listing and your setup documentation are published

Then declare support in the [developer portal](https://claude.ai/directory/manage):

1. Open your listing, and click **Declare support** on the **Auto-connect** card
2. Select **My server accepts ID-JAG tokens (jwt-bearer grant)**, which checks your server's metadata
3. Under **Identity sources your server accepts**, select **IdP-managed**, **Claude-issued**, or both
4. Enter your setup documentation's URL in **Setup guide for admins**, and save

Anthropic reviews the declaration before marking your listing. If your server requires a tenant ID (`aud_tenant`), also email `mcp-review@anthropic.com` so that administrators see the **Tenant ID** field.

## Related resources

* [Authentication for connectors](https://claude.com/docs/connectors/building/authentication.md): baseline OAuth requirements your server must already meet
* [Lazy authentication](https://claude.com/docs/connectors/building/lazy-authentication.md): ask users to sign in only when Claude reaches a tool that needs their account
* [Test your connector](https://claude.com/docs/connectors/building/testing.md): verify your connector works end to end in Claude
* [Troubleshoot your connector](https://claude.com/docs/connectors/building/troubleshooting.md): diagnose common authentication and connection issues
