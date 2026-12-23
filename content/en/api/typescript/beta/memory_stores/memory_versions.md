---
title: Memory Versions
url: https://platform.claude.com/docs/en/api/typescript/beta/memory_stores/memory_versions
---

# Memory Versions

See the [Amazon Bedrock version](/docs/en/api/typescript/beta/bedrock/memory_stores/memory_versions.md) of this page.

## List Memory Versions

- Signature: `client.beta.memoryStores.memoryVersions.list(memoryStoreID: string, params?: MemoryVersionListParams, options?: RequestOptions): PageCursor<BetaManagedAgentsMemoryVersion>`
- Endpoint: `GET /v1/memory_stores/{memory_store_id}/memory_versions`
- Beta header: `anthropic-beta: agent-memory-2026-07-22` or `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsMemoryVersion of client.beta.memoryStores.memoryVersions.list(
  "memory_store_id"
)) {
  console.log(betaManagedAgentsMemoryVersion.id);
}
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsMemoryVersion of client.beta.memoryStores.memoryVersions.list(
  "memory_store_id"
)) {
  console.log(betaManagedAgentsMemoryVersion.id);
}
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsMemoryVersion of client.beta.memoryStores.memoryVersions.list(
  "memory_store_id"
)) {
  console.log(betaManagedAgentsMemoryVersion.id);
}
```

### Example response (200)

```json
{
  "data": [
    {
      "id": "memver_011CZkZBJq5dWxk9fVLNcPht",
      "created_at": "2026-03-15T10:00:00Z",
      "memory_id": "mem_011CZkZ9X2dpNyB6YbtxvB6e",
      "memory_store_id": "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
      "operation": "created",
      "type": "memory_version",
      "content": null,
      "content_sha256": "ba7936d94c84d948a2232088f78228f175df6a8353b2d5bc9228eee5794a0024",
      "content_size_bytes": 28,
      "created_by": {
        "session_id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
        "type": "session_actor"
      },
      "path": "/preferences/formatting.md",
      "redacted_at": null,
      "redacted_by": {
        "session_id": "x",
        "type": "session_actor"
      }
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```

### Parameters

```ts
// This page declares each type one time, in the first method that uses it.

/** The ID of the memory store whose version history to list (`memstore_...`). */
memoryStoreID: string; // path parameter

interface MemoryVersionListParams {
  /** Return only versions written with the API key that has this ID. */
  api_key_id?: string; // query parameter
  /** Return versions created at or after this time (inclusive). */
  "created_at[gte]"?: string; // query parameter, format: date-time
  /** Return versions created at or before this time (inclusive). */
  "created_at[lte]"?: string; // query parameter, format: date-time
  /** The maximum number of versions to return per page, from 1 to 100. Defaults to 20. With `view=full`, a page holds at most 20 versions. */
  limit?: number; // query parameter, format: int32
  /** Return only versions of the memory with this ID (`mem_...`). The filter still works after the memory is deleted. While that memory's versions are retained, the results include the version whose `operation` is `deleted`. */
  memory_id?: string; // query parameter
  /** Return only versions that record this kind of change. */
  operation?: BetaManagedAgentsMemoryVersionOperation; // query parameter
  /** The `next_page` value from a previous response, to get the next page. Omit it to get the first page. */
  page?: string; // query parameter
  /** Return only versions written by the service account with this ID (`svac_...`). */
  service_account_id?: string; // query parameter
  /** Return only versions written by the session with this ID. */
  session_id?: string; // query parameter
  /** Whether a `memory` or `memory_version` in the response includes its `content`. Defaults to `full` on retrieve operations and to `basic` on list, create, and update operations. With `full`, list operations return at most 20 items per page. */
  view?: BetaManagedAgentsMemoryView; // query parameter
  /** This endpoint is in beta: requests must send `agent-memory-2026-07-22` or `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Returns

```ts
/** One entry in a memory's history, recording a single change and who made it. Every change to a memory adds one version. Only redaction can change a version after that. Versions belong to the memory store and stay after the memory is deleted. Each version is retained for at least the version retention period after it was written, unless the store itself is deleted. Retrieving a redacted version succeeds, with `content`, `path`, `content_size_bytes`, and `content_sha256` set to `null`. Check `redacted_at` to find out whether a version was redacted. See the [memory guide](https://platform.claude.com/docs/en/managed-agents/memory?sdk_languages=typescript#audit-memory-changes) to learn more about memory versions. */
interface BetaManagedAgentsMemoryVersion {
  type: "memory_version";
  /** Unique identifier for this version (a `memver_...` value). */
  id: string;
  /** When this version was written, in RFC 3339 format. */
  created_at: string; // format: date-time
  /** The ID of the memory that this version belongs to (`mem_...`). The ID stays valid after the memory is deleted. Pass it as `memory_id` to [List Memory Versions](https://platform.claude.com/docs/en/api/beta/memory_stores/memory_versions/list?sdk_languages=typescript) to get the memory's retained versions, including its `deleted` version while the lineage is retained. */
  memory_id: string;
  /** ID of the memory store this version belongs to (a `memstore_...` value). */
  memory_store_id: string;
  /** The kind of mutation this version records: `created`, `modified`, or `deleted`. */
  operation: BetaManagedAgentsMemoryVersionOperation;
  /** The memory's UTF-8 text content as of this version. `null` when `view=basic`, when `operation` is `deleted`, or when `redacted_at` is set. */
  content?: string | null;
  /** Lowercase hex SHA-256 digest of `content` as of this version (64 characters). `null` when `redacted_at` is set or `operation` is `deleted`. Populated regardless of `view` otherwise. */
  content_sha256?: string | null;
  /** Size of `content` in bytes as of this version. `null` when `redacted_at` is set or `operation` is `deleted`. Populated regardless of `view` otherwise. */
  content_size_bytes?: number | null; // format: int32
  /** Who made this change to the memory, or `null` if the author wasn't recorded. Redacting the version doesn't change this field. A `session_actor` here is an agent that wrote through the store's mounted filesystem at `/mnt/memory/`. The version doesn't record the API key that created that session. So the author in `created_by` is who made the change, not who is ultimately responsible for it. You can [retrieve the session](https://platform.claude.com/docs/en/api/beta/sessions/retrieve?sdk_languages=typescript) to learn more about where the change came from. */
  created_by?: BetaManagedAgentsActor;
  /** The memory's path at the time of this write. `null` if and only if `redacted_at` is set. */
  path?: string | null;
  /** When the version was redacted, in RFC 3339, or `null` if it hasn't been. When set, `content`, `path`, `content_size_bytes`, and `content_sha256` are `null`. See the [memory guide](https://platform.claude.com/docs/en/managed-agents/memory?sdk_languages=typescript#redact-a-version) to learn more about redaction. */
  redacted_at?: string | null; // format: date-time
  /** Who redacted this version, or `null` if it has not been redacted. In practice always an `api_actor`, `user_actor`, or `service_account_actor` (agents do not have a redact capability). */
  redacted_by?: BetaManagedAgentsActor;
}
```

### Types

```ts
/** The kind of change that a memory version records. Every change to a memory adds one version. If you update a memory and nothing changes, the memory doesn't get a new version. */
type BetaManagedAgentsMemoryVersionOperation =
  /** The memory was created. The first version in any memory's lineage. */
  | "created"
  /** The memory's `content`, `path`, or both were changed via update. Writes the agent makes through the filesystem mount also appear as `modified`. */
  | "modified"
  /** The memory was deleted. The `content`, `content_size_bytes`, and `content_sha256` fields are `null` on this version. The preceding version, while it is retained, records the deleted content's size and hash. */
  | "deleted";

type BetaManagedAgentsMemoryView =
  /** Return the object with `content` set to `null`. The `content_size_bytes` and `content_sha256` fields remain populated, so sync clients can diff without fetching content. */
  | "basic"
  /** Return the object with `content` populated. On list endpoints, `view=full` caps `limit` at 20. */
  | "full";

type AnthropicBeta = (string & {}) | "computer-use-2024-10-22" | "computer-use-2025-01-24" | "output-128k-2025-02-19" | "mcp-client-2025-04-04" | "mcp-client-2025-11-20" | "dev-full-thinking-2025-05-14" | "interleaved-thinking-2025-05-14" | "code-execution-2025-05-22" | "context-1m-2025-08-07" | "context-management-2025-06-27" | "model-context-window-exceeded-2025-08-26" | "fast-mode-2026-02-01" | "output-300k-2026-03-24" | "user-profiles-2026-03-24" | "user-profiles-2026-08-18" | "user-profiles-2026-09-04" | "advisor-tool-2026-03-01" | "managed-agents-2026-04-01" | "dreaming-2026-04-21" | "thinking-token-count-2026-05-13" | "server-side-fallback-2026-06-01" | "server-side-fallback-2026-07-01" | "fallback-credit-2026-06-01" | "fallback-credit-2026-07-01" | "agent-memory-2026-07-22" | "mid-conversation-tool-changes-2026-07-01" | "compact-2026-01-12" | "computer-use-2025-11-24" | "mcp-tunnels-2026-06-22" | "structured-outputs-2025-11-13" | "task-budgets-2026-03-13" | "thinking-display-updates-2026-08-18" | "mid-conversation-output-config-2026-07-01" | "thinking-binding-controls-2026-08-01" | "mid-conversation-system-clear-at-2026-08-21" | "compact-2026-09-04" | "inline-tools-2026-09-15" | "mcp-client-2026-09-15" | "ce-plugins-2026-09-01" | "spend-limit-reads-2026-09-26" | "telemetry-destinations-2026-08-11" | "webhooks-2026-10-07" | "admin-user-sign-out-2026-10-08" | "message-threads-2026-08-12" | "analytics-usage-cost-2026-08-24" | "experimental-claude-tag-2026-10-21" | "admin-ip-allowlist-2026-10-22" | "ce-claude-code-managed-settings-2026-10-06" | "ce-connectors-2026-09-16" | "ce-project-tags-2026-10-09" | "efs-2026-10-01" | "google-managed-data-controls-2026-09-01" | "mcp-client-2026-11-21" | "platform-efs-attestation-2026-11-05" | "resumption-2026-10-08" | "thinking-display-titles-2026-12-01" | "user-profiles-billing-2026-10-01";

/** Identifies who performed an operation. Recorded when the operation happens and not updated afterwards, so the ID may refer to a user, service account, API key, or session that has since been deleted. */
type BetaManagedAgentsActor = BetaManagedAgentsSessionActor | BetaManagedAgentsAPIActor | BetaManagedAgentsUserActor | BetaManagedAgentsServiceAccountActor;

/** An agent acting during a session, for example through the session's mounted filesystem. It names the session itself, not the user or API key that started the session. */
interface BetaManagedAgentsSessionActor {
  type: "session_actor";
  /** ID of the session (a `sesn_...` value). Look up the session via [Retrieve a session](https://platform.claude.com/docs/en/api/beta/sessions/retrieve?sdk_languages=typescript) for further provenance. */
  session_id: string; // minLength: 1
}

/** A direct caller of the public API, identified by the API key that authenticated the request. */
interface BetaManagedAgentsAPIActor {
  type: "api_actor";
  /** ID of the API key (an `apikey_...` value). This identifies the key, not the secret. */
  api_key_id: string; // minLength: 1
}

/** A human user, for example acting through the Anthropic Console. */
interface BetaManagedAgentsUserActor {
  type: "user_actor";
  /** ID of the user (a `user_...` value). */
  user_id: string; // minLength: 1
}

/** A workload authenticated as a service account, for example via Workload Identity Federation. */
interface BetaManagedAgentsServiceAccountActor {
  type: "service_account_actor";
  /** ID of the service account (a `svac_...` value). */
  service_account_id: string; // minLength: 1
}
```

## Retrieve a Memory Version

- Signature: `client.beta.memoryStores.memoryVersions.retrieve(memoryVersionID: string, params: MemoryVersionRetrieveParams, options?: RequestOptions): BetaManagedAgentsMemoryVersion`
- Endpoint: `GET /v1/memory_stores/{memory_store_id}/memory_versions/{memory_version_id}`
- Beta header: `anthropic-beta: agent-memory-2026-07-22` or `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsMemoryVersion = await client.beta.memoryStores.memoryVersions.retrieve(
  "memory_version_id",
  { memory_store_id: "memory_store_id" }
);

console.log(betaManagedAgentsMemoryVersion.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsMemoryVersion = await client.beta.memoryStores.memoryVersions.retrieve(
  "memory_version_id",
  { memory_store_id: "memory_store_id" }
);

console.log(betaManagedAgentsMemoryVersion.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsMemoryVersion = await client.beta.memoryStores.memoryVersions.retrieve(
  "memory_version_id",
  { memory_store_id: "memory_store_id" }
);

console.log(betaManagedAgentsMemoryVersion.id);
```

### Example response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "memory_id": "memory_id",
  "memory_store_id": "memory_store_id",
  "operation": "created",
  "type": "memory_version",
  "content": "content",
  "content_sha256": "content_sha256",
  "content_size_bytes": 0,
  "created_by": {
    "session_id": "x",
    "type": "session_actor"
  },
  "path": "path",
  "redacted_at": "2019-12-27T18:11:19.117Z",
  "redacted_by": {
    "session_id": "x",
    "type": "session_actor"
  }
}
```

### Parameters

```ts
/** The ID of the memory version to retrieve (`memver_...`). */
memoryVersionID: string; // path parameter

interface MemoryVersionRetrieveParams {
  /** The ID of the memory store that holds the version (`memstore_...`). */
  memory_store_id: string; // path parameter
  /** Whether a `memory` or `memory_version` in the response includes its `content`. Defaults to `full` on retrieve operations and to `basic` on list, create, and update operations. With `full`, list operations return at most 20 items per page. */
  view?: BetaManagedAgentsMemoryView; // query parameter
  /** This endpoint is in beta: requests must send `agent-memory-2026-07-22` or `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Redact a Memory Version

- Signature: `client.beta.memoryStores.memoryVersions.redact(memoryVersionID: string, params: MemoryVersionRedactParams, options?: RequestOptions): BetaManagedAgentsMemoryVersion`
- Endpoint: `POST /v1/memory_stores/{memory_store_id}/memory_versions/{memory_version_id}/redact`
- Beta header: `anthropic-beta: agent-memory-2026-07-22` or `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsMemoryVersion = await client.beta.memoryStores.memoryVersions.redact(
  "memory_version_id",
  { memory_store_id: "memory_store_id" }
);

console.log(betaManagedAgentsMemoryVersion.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsMemoryVersion = await client.beta.memoryStores.memoryVersions.redact(
  "memory_version_id",
  { memory_store_id: "memory_store_id" }
);

console.log(betaManagedAgentsMemoryVersion.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsMemoryVersion = await client.beta.memoryStores.memoryVersions.redact(
  "memory_version_id",
  { memory_store_id: "memory_store_id" }
);

console.log(betaManagedAgentsMemoryVersion.id);
```

### Example response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "memory_id": "memory_id",
  "memory_store_id": "memory_store_id",
  "operation": "created",
  "type": "memory_version",
  "content": "content",
  "content_sha256": "content_sha256",
  "content_size_bytes": 0,
  "created_by": {
    "session_id": "x",
    "type": "session_actor"
  },
  "path": "path",
  "redacted_at": "2019-12-27T18:11:19.117Z",
  "redacted_by": {
    "session_id": "x",
    "type": "session_actor"
  }
}
```

### Parameters

```ts
/** The ID of the memory version to redact (`memver_...`). */
memoryVersionID: string; // path parameter

interface MemoryVersionRedactParams {
  /** The ID of the memory store that holds the version (`memstore_...`). */
  memory_store_id: string; // path parameter
  /** This endpoint is in beta: requests must send `agent-memory-2026-07-22` or `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```
