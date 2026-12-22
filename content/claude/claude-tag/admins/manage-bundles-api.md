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

# Manage bundles with the API

> Create a Claude Tag bundle from your own systems, add credentials, allow or block domains, and attach the bundle to a Slack channel.

With the Claude Tag API, your own systems can create a [bundle](https://claude.com/docs/claude-tag/concepts/glossary.md#bundle), add what Claude needs to it, and attach it to a Slack channel. For example, an approval workflow can give a team's channel its tools, and a secrets manager can rotate a credential.

The API is in beta and available to organizations on a Claude Enterprise plan. For channel and workspace settings, see [Manage channels with the API](https://claude.com/docs/claude-tag/admins/manage-channels-api.md). For a bundle's repositories and plugins, see the [Claude Tag API guide](https://platform.claude.com/docs/en/manage-claude/claude-tag-api).

## Get an API key

Only your organization's primary owner can create the key, in [**Organization settings > API**](https://claude.ai/admin-settings/api-access). Give it the `read:claude_tag` and `write:claude_tag` scopes, and save it in the `ANTHROPIC_API_KEY` environment variable, which the examples on this page read.

> [!WARNING]
>
> A key with the `write:claude_tag` scope can change credentials and network access that people added in claude.ai. Limit who holds one.

## Create a bundle

Send a name. You can also send a `description` and `instructions` for Claude:

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/bundles" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d '{
    "display_name": "Support tools",
    "description": "Billing and status lookups for the support team"
  }'
```

The response holds the bundle's `id`. Save it as `BUNDLE_ID` for the other examples:

```json theme={null}
{
  "type": "bundle",
  "id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "display_name": "Support tools",
  "description": "Billing and status lookups for the support team",
  "instructions": null,
  "created_at": "2026-12-20T17:04:11Z",
  "updated_at": "2026-12-20T17:04:11Z"
}
```

The new bundle is empty and applies nowhere. Two bundles can have the same name, so if the request times out or returns a `5xx` error, wait a minute and [list your bundles](#endpoints) before you send it again.

### Rename a bundle

Send the new name to the bundle's URL. You can change `description` and `instructions` the same way, and fields that you leave out keep their values:

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d '{"display_name": "Support and billing tools"}'
```

## Add a credential

A credential lets Claude call a service without seeing the secret. [Agent Proxy](https://claude.com/docs/claude-tag/concepts/agent-identity.md#agent-proxy) adds it to Claude's requests to the hosts that you list. This example sends an API key from the `BILLING_API_KEY` environment variable:

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d @- <<EOF
{
  "display_name": "Billing API",
  "allowed_hosts": ["billing.example.com"],
  "auth": {
    "type": "bearer",
    "headers": [
      {"name": "Authorization", "value": "Bearer $BILLING_API_KEY"}
    ]
  }
}
EOF
```

The response holds the credential's `id`, which you need to change it later, and never the secret. To limit the credential to some paths, also send `path_prefixes`, such as `["/v1/invoices/"]`.

> [!WARNING]
>
> Anyone who can work with Claude where the bundle applies can have Claude use the credential. Give the secret only the access that Claude needs.

### Credential types

Set `auth.type` to one of these types, and put its fields beside it in `auth`:

| Type | Use it for | Fields |
| :- | :- | :- |
| `bearer` | An API key or token in an HTTP header | `headers`, a list of objects with a `name` and a `value` |
| `basic` | A username and password | `username`, `password` |
| `gcp_service_account_key` | A Google Cloud service account | `key` (the JSON key file's text), `scope`, and optionally `subject` |
| `oauth2_jwt_bearer` | A private key for the OAuth 2.0 JWT bearer flow | `private_key`, `token_endpoint`, `issuer`, `audience`, and optionally `subject`, `scope`, and `jwt_lifetime_seconds` |

Send `key` and `private_key` as JSON strings. In a request like the one above, `"key": $(jq -Rs . key.json)` converts the file.

Other types, such as OAuth sign-ins, are read-only in the API. You can list them, but you [add, change, and delete them in claude.ai](https://claude.com/docs/claude-tag/admins/add-connections.md#create-a-bundle).

### Rotate a secret

Before you rotate a secret, read the credential and check its hosts and settings, because someone might have changed them. Then send the new secret with the credential's `id` as `CREDENTIAL_ID`. For a `bearer` credential, send every header that it needs, because the new list replaces the old one:

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials/$CREDENTIAL_ID" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d @- <<EOF
{
  "auth": {
    "type": "bearer",
    "headers": [
      {"name": "Authorization", "value": "Bearer $NEW_BILLING_API_KEY"}
    ]
  }
}
EOF
```

Claude starts using the new secret within about a minute. Wait a few minutes before you revoke the old one at the service.

## Allow or block a domain

A domain entry lets Claude reach a service that needs no credential, or blocks requests to a host. This example allows a status page:

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d '{
    "match": {"hosts": ["status.example.com"]},
    "action": {"type": "allow"}
  }'
```

To block the host instead, set `action.type` to `block`. These fields in `match` narrow or widen an entry:

| Field | What it lists | Default for allow | Default for block |
| :- | :- | :- | :- |
| `hosts` | Hosts, such as `example.com`, or `*.example.com` for its subdomains | Required | Required |
| `methods` | HTTP methods | `GET`, `HEAD`, `OPTIONS` | Every method |
| `ports` | Port numbers | `443` | Every port |
| `path_patterns` | Regular expressions for the path, such as `^/docs/` | Every path | Every path |

> [!WARNING]
>
> * **An allow entry can take access away.** If the channel's environment already allows the host, the entry limits Claude to the entry's methods and paths. By default, that stops `POST` requests.
> * **A block entry doesn't cover every request.** Claude's fetch tool and plain HTTP requests follow the [environment's network access](https://claude.com/docs/claude-tag/admins/add-connections.md#broad-web-access-through-the-environment) instead.

## Attach the bundle to a channel

Find the channel's `id` with the workspace and channel IDs that Slack shows:

```bash theme={null}
curl \
  "https://api.anthropic.com/v1/organizations/claude_tag/slack_channels?slack_workspace_id=T01ABCD2EFG&slack_channel_id=C05HJKL6MNP" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21"
```

If `data` is empty in the response, [set up the channel](https://claude.com/docs/claude-tag/admins/manage-channels-api.md#set-up-a-channel) first. Then attach the bundle with the `id` from `data`:

```bash theme={null}
curl -X POST \
  "https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/targets" \
  -H "content-type: application/json" \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
  -d '{
    "type": "slack_channel",
    "slack_channel_id": "slch_011CZkZmRt4vNq8sHbYw2KdX"
  }'
```

To check the result, ask `@Claude what can you access from this channel?` in a new thread there.

## Endpoints

Each path starts with `https://api.anthropic.com/v1/organizations/claude_tag`. Lists return 20 items by default. To get the next page, send the response's `next_page` value as the `page` parameter.

| Request | What it does |
| :- | :- |
| `GET /bundles` | Lists your bundles |
| `POST /bundles` | Creates a bundle |
| `GET /bundles/{bundle_id}` | Reads a bundle's name, description, and instructions |
| `POST /bundles/{bundle_id}` | Changes a bundle's name, description, or instructions |
| `GET /bundles/{bundle_id}/credentials` | Lists a bundle's credentials |
| `POST /bundles/{bundle_id}/credentials` | Adds a credential |
| `GET /bundles/{bundle_id}/credentials/{id}` | Reads a credential, without its secret |
| `POST /bundles/{bundle_id}/credentials/{id}` | Updates a credential |
| `DELETE /bundles/{bundle_id}/credentials/{id}` | Deletes a credential and its secret, which you can't undo |
| `GET /bundles/{bundle_id}/domains` | Lists a bundle's domain entries |
| `POST /bundles/{bundle_id}/domains` | Adds a domain entry |
| `GET /bundles/{bundle_id}/domains/{id}` | Reads a domain entry |
| `POST /bundles/{bundle_id}/domains/{id}` | Updates a domain entry |
| `DELETE /bundles/{bundle_id}/domains/{id}` | Deletes a domain entry |
| `GET /bundles/{bundle_id}/targets` | Lists the channels and workspaces that a bundle is attached to |
| `POST /bundles/{bundle_id}/targets` | Attaches a bundle to a channel or workspace |
| `DELETE /bundles/{bundle_id}/targets/{id}` | Detaches a bundle. The `id` is the one that attaching it returned. |

You delete a bundle in claude.ai.

## Errors

Some errors have a code in `error.details.error_code`, and this table lists the common ones:

| Error | What to do |
| :- | :- |
| `404` with no code | Check the IDs and the `anthropic-beta` header. Without that header, every endpoint returns `404`. |
| `api_key_scope_missing` | Use a key with the scope that the request needs: `read:claude_tag` for `GET`, and `write:claude_tag` for `POST` and `DELETE`. |
| `credential_auth_required` | Send the secret too. An update needs it when it adds a host or changes a setting in `auth`. |
| `credential_host_restricted` | One of your bundles blocks the host. Leave the host out, or check why it's blocked before you change that entry. Some entries can be changed only in claude.ai. |
| `credential_read_only`, `domain_read_only` | Make the change in claude.ai. |
| `bundle_on_call`, `bundle_attachment_not_supported` | Change this bundle in claude.ai. |
| `bundle_limit_exceeded` | Your organization has 400 or more bundles. Delete one in claude.ai. |

Some organizations can't make all of these changes, such as ones that use customer-managed encryption keys or store their data outside the US. Ask your Anthropic account team what yours can change.

## Related resources

* [Claude Tag API guide](https://platform.claude.com/docs/en/manage-claude/claude-tag-api): repositories, plugins, rate limits, and Terraform
* [Manage channels with the API](https://claude.com/docs/claude-tag/admins/manage-channels-api.md): turn Claude on or off in a channel, and change its settings
* [Give Claude access](https://claude.com/docs/claude-tag/admins/add-connections.md): the same setup in claude.ai
* [Attach bundles to workspaces and channels](https://claude.com/docs/claude-tag/admins/attach-to-scope.md): how bundles combine
