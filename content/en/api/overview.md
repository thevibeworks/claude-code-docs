---
title: API overview
url: https://platform.claude.com/docs/en/api/overview
description: Understand the Claude API's available endpoints, authentication headers, client SDKs, pagination, rate limits, and cloud platform access options.
---

The Claude API is a RESTful API at `https://api.anthropic.com` that lets your own code use Claude models and Claude Managed Agents. For example, your code can send messages to Claude or run agent sessions in managed cloud sandboxes.

<Note>
  **New to Claude?** For direct model access, start with [Get started with Claude](https://platform.claude.com/docs/en/get-started) and [Using the Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages). For managed agent infrastructure, see [Get started with Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/quickstart).
</Note>

## Prerequisites

To use the Claude API, you need:

* A [Claude Console account](https://platform.claude.com/)
* A way to authenticate (see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication))

For step-by-step setup instructions, see [Get started with Claude](https://platform.claude.com/docs/en/get-started). To try the API in your browser first, use [playground in the Claude Console](https://platform.claude.com/playground) (`platform.claude.com/playground`).

## Available APIs

The Claude API includes the following APIs:

* **[Messages API](https://platform.claude.com/docs/en/api/messages/create):** Send messages to Claude for conversational interactions (`POST /v1/messages`)
* **[Message Batches API](https://platform.claude.com/docs/en/api/messages/batches/create):** Process large volumes of Messages requests asynchronously with a 50 percent cost reduction (`POST /v1/messages/batches`)
* **[Token Counting API](https://platform.claude.com/docs/en/api/messages/count_tokens):** Count tokens in a message before sending to manage costs and rate limits (`POST /v1/messages/count_tokens`)
* **[Models API](https://platform.claude.com/docs/en/api/models/list):** List available Claude models and their details (`GET /v1/models`)
* **[Files API](https://platform.claude.com/docs/en/api/files/upload):** Upload and manage files for use across multiple API calls (`POST /v1/files`, `GET /v1/files`)
* **[Skills API](https://platform.claude.com/docs/en/api/skills/create):** Create and manage custom agent skills (`POST /v1/skills`, `GET /v1/skills`)

The following APIs are in beta:

* **[Agents API](https://platform.claude.com/docs/en/managed-agents/agent-setup):** Define reusable, versioned agent configurations for Claude Managed Agents (`POST /v1/agents`, `GET /v1/agents`)
* **[Sessions API](https://platform.claude.com/docs/en/managed-agents/sessions):** Run stateful agent sessions in managed cloud sandboxes (`POST /v1/sessions`, `GET /v1/sessions/{id}/events/stream`)
* **[Environments API](https://platform.claude.com/docs/en/managed-agents/environments):** Configure sandbox templates for agent sessions (`POST /v1/environments`, `GET /v1/environments`)

For the complete API reference with all endpoints, parameters, and response schemas, explore the API reference pages listed in the navigation. To access beta features, see [Beta headers](https://platform.claude.com/docs/en/api/beta-headers).

## Authentication

Choose how to authenticate by where your code runs:

* **On your own computer:** [Sign in with the CLI](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli) by running `ant auth login`. For a direct HTTP request, that section of the Authentication page shows how to get an access token and send it.
* **In CI or on a server with an identity provider:** Use [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation). For a direct HTTP request, that page’s [Construct the SDK client](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#construct-the-sdk-client) section shows how to get an access token and send it.
* **Anywhere else:** For other methods, such as App Attest for an iOS or macOS app or a Developer API key, see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication). To create a key, see [Get your Claude API key](https://platform.claude.com/docs/en/get-api-key).

To manage an organization through the Admin API or the Compliance API, see [Admin API keys and tokens](https://platform.claude.com/docs/en/manage-claude/admin-api-keys).

For direct HTTP requests that call Claude, send these headers:

| Header | Value | Required |
| ----- | ----- | ----- |
| `Authorization` | `Bearer <token>`, where `<token>` is an access token or a Developer API key | Yes, unless `x-api-key` is set |
| `x-api-key` | A Developer API key. Legacy fallback for `Authorization`. Access tokens don’t go in this header. | No |
| `anthropic-workspace-id` | ID of the workspace the request runs in (for example, `wrkspc_01AbCdEfGhJkLmNpQrStUvWx`). See [Select a workspace](https://platform.claude.com/docs/en/manage-claude/api-keys#select-a-workspace) on the Developer API keys page. | With a Developer API key scoped to the organization |
| `anthropic-version` | API version (for example, `2026-10-21`) | Yes |
| `content-type` | `application/json` | Yes |

If you use the [client SDK](https://platform.claude.com/docs/en/api/overview#client-sdks), it sends the authentication, version, and content-type headers for you. With a Developer API key scoped to the organization, pass `anthropic-workspace-id` yourself.

For API versioning details, see [API versions](https://platform.claude.com/docs/en/api/versioning).

On a [cloud platform](https://platform.claude.com/docs/en/api/overview#claude-api-vs-cloud-platforms), use that platform’s own credentials.

## Client SDKs

Anthropic provides official SDKs that simplify API integration by handling authentication, request formatting, error handling, and more.

**Benefits:**

* Automatic header management (authentication, `anthropic-version`, `content-type`)
* Type-safe request and response handling
* Built-in retry logic and error handling
* Streaming support
* Request timeouts and connection management

For a list of client SDKs, see [SDKs, CLI, and libraries](https://platform.claude.com/docs/en/cli-sdks-libraries/overview).

## Claude API versus cloud platforms

Claude is available through the first-party Claude API and through cloud platforms. Choose based on your infrastructure, feature availability, compliance requirements, and pricing preferences.

### Claude API

* **Direct access** to the latest models and features
* **Anthropic billing and support**
* **Best for:** New integrations, full feature access, direct relationship with Anthropic

### Cloud platform APIs

Access Claude through AWS, Google Cloud, or Microsoft Azure:

* **Integrated** with cloud provider billing and IAM
* **Feature availability varies by platform:** Anthropic-operated platforms include [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), and [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry); partner-operated platforms include Claude Models on Google Cloud (Google managed) and Amazon Bedrock. See each platform’s page for feature availability and timing.
* **Best for:** Existing cloud commitments, specific compliance requirements, consolidated cloud billing

| Platform | Provider | Documentation |
| ----- | ----- | ----- |
| Claude Models on Google Cloud (Google managed) | Google Cloud | [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed) |
| Amazon Bedrock | AWS | [Claude in Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock) and [Claude on Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy) |
| Claude Platform on AWS | AWS (Anthropic-operated) | [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws) |
| Claude Models on Google Cloud (Anthropic managed) | Google Cloud (Anthropic-operated) | [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed) |
| Microsoft Foundry | Microsoft Azure (Anthropic-operated) | [Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry) |

<Note>
  Claude Managed Agents is available through the first-party Claude API, [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#claude-managed-agents), [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), and [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed). For feature availability across platforms, see the [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview).
</Note>

## Request and response format

### Request size limits

The first-party Claude API enforces these request size limits:

| Endpoint | Maximum request size |
| ----- | ----- |
| Messages, Token Counting | 128 MB |
| Message Batches API (see [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing)) | 256 MB |
| [Files API](https://platform.claude.com/docs/en/build-with-claude/files) | 500 MB |
| Sessions, Agents, Environments | 32 MB |

If you exceed these limits, you’ll receive a 413 `request_too_large` error.

<Note>
  Partner-operated platforms have their own request size limits: Bedrock limits requests to 20 MB, and Claude Models on Google Cloud (Google managed) limits requests to 30 MB. Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), and Microsoft Foundry support Messages and Token Counting requests of up to 32 MB. Consult your platform’s documentation for current values.
</Note>

### Response headers

The Claude API includes the following headers in its responses:

| Header | Description |
| ----- | ----- |
| `request-id` | A globally unique identifier for the request, such as `req_018EeWyXxfu5pfWkrYcMdjWG`. Include it when you contact support about a specific request. See [Request ID](https://platform.claude.com/docs/en/api/errors#request-id). |
| `anthropic-organization-id` | The ID of the organization that the request’s credential belongs to. |
| `anthropic-workspace-id` | The ID of the workspace that the request’s credential resolved to, such as `wrkspc_01AbCdEfGhJkLmNpQrStUvWx`. |

The `anthropic-workspace-id` header is present even when the workspace is your organization’s default workspace.

For the rate limit headers, see [Response headers](https://platform.claude.com/docs/en/api/rate-limits#response-headers) in Rate limits. For examples that read a response header by name with each SDK, see [Identify the workspace behind an API response](https://platform.claude.com/docs/en/manage-claude/workspaces#identify-the-workspace-behind-an-api-response) on the Workspaces page.

<Note>
  Claude Platform on AWS adds an AWS request ID (`x-amzn-requestid`) alongside the standard `request-id` header. See [Request IDs](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#request-ids) for the dual-ID handling pattern.
</Note>

## Pagination

List endpoints return results in pages. Each response holds one page of results in a `data` array. Many list endpoints use the `page` and `next_page` cursors described in the following table.

| Name | Location | Description |
| ----- | ----- | ----- |
| `limit` | Query parameter | Maximum number of items to return per page. |
| `page` | Query parameter | Opaque cursor from a previous response. Pass a `next_page` or `prev_page` value here to fetch the adjacent page. |
| `order` | Query parameter | Sort direction for the results (`asc` or `desc`), on list endpoints that support sorting. A `page` cursor is only valid with the `order` it was created with. |
| `next_page` | Response field | Cursor for the next page or `null` if there are no more results. |
| `prev_page` | Response field | Cursor for the previous page or `null` on the first page. Only `GET /v1/sessions` returns this field. |

For an example that pages forward and back through `GET /v1/sessions`, see [Listing sessions](https://platform.claude.com/docs/en/managed-agents/session-operations#listing-sessions).

The SDK provides an auto-paginating iterator that follows `next_page` for you. For example, `for session in client.beta.sessions.list()` (typescript: `for await (const session of client.beta.sessions.list())`; go: `client.Beta.Sessions.ListAutoPaging()`; java: `client.beta().sessions().list().autoPager()`; csharp: `(await client.Beta.Sessions.List()).Paginate()`; php: `$client->beta->sessions->list()->pagingEachItem()`; ruby: `client.beta.sessions.list.auto_paging_each`) walks through every session. SDK auto-pagination is forward-only; to go back a page, read `prev_page` from the response and pass it back as the `page` parameter yourself. See [SDKs, CLI, and libraries](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) for details.

<Note>
  Some list endpoints use a different cursor scheme. The Message Batches API (see [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing)), the [Models API](https://platform.claude.com/docs/en/api/models/list), and several [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api) endpoints take `after_id` and `before_id` query parameters instead of `page`. Their responses return `has_more`, `first_id`, and `last_id` instead of `next_page`. See the reference page for each endpoint for its exact pagination fields.
</Note>

## Rate limits and availability

### Rate limits

The API enforces rate limits and spend limits to prevent misuse and manage capacity. Limits are organized into usage tiers; your organization is placed on a tier automatically and can move to a higher tier over time. Each tier has:

* **Spend limits:** Maximum monthly cost for API usage
* **Rate limits:** Maximum number of requests per minute (RPM) and tokens per minute (TPM)

To check or raise your limits:

* **View rate limits:** Go to [Rate limits in the Claude Console](https://platform.claude.com/usage/limits).
* **View spend limits:** Go to [Spend limits in the Claude Console](https://platform.claude.com/settings/spend-limits).
* **Request higher limits:** See [Requesting higher limits](https://platform.claude.com/docs/en/api/rate-limits#requesting-higher-limits).

For detailed information about limits, tiers, and the token bucket algorithm used for rate limiting, see [Rate limits](https://platform.claude.com/docs/en/api/rate-limits).

### Availability

The Claude API is available in [many countries and regions](https://platform.claude.com/docs/en/api/supported-regions) worldwide. Check the supported regions page to confirm availability in your location.

## Next steps

<CardGroup cols={2}>
  <Card title="Messages API reference" icon="book" href="https://platform.claude.com/docs/en/api/messages/create">
    Complete API specification for direct model interactions
  </Card>

  <Card title="Claude Managed Agents reference" icon="brain" href="https://platform.claude.com/docs/en/managed-agents/sessions">
    Agents, Sessions, and Environments endpoints
  </Card>

  <Card title="Client SDKs" icon="code" href="https://platform.claude.com/docs/en/cli-sdks-libraries/overview">
    Python, TypeScript, C#, Go, Java, PHP, and Ruby
  </Card>

  <Card title="Rate limits" icon="gauge" href="https://platform.claude.com/docs/en/api/rate-limits">
    Usage tiers, requesting higher limits, and the token bucket algorithm
  </Card>
</CardGroup>
