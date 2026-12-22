---
title: Add Session Resource
url: https://platform.claude.com/docs/en/api/typescript/beta/sessions/resources/add
---

# Add Session Resource

- Signature: `client.beta.sessions.resources.add(sessionID: string, params: ResourceAddParams, options?: RequestOptions): BetaManagedAgentsFileResource`
- Endpoint: `POST /v1/sessions/{session_id}/resources`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

## Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsFileResource = await client.beta.sessions.resources.add(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  { file_id: "file_011CNha8iCJcU1wXNR6q4V8w", type: "file" }
);

console.log(betaManagedAgentsFileResource.id);
```

## Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsFileResource = await client.beta.sessions.resources.add(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  { file_id: "file_011CNha8iCJcU1wXNR6q4V8w", type: "file" }
);

console.log(betaManagedAgentsFileResource.id);
```

## Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsFileResource = await client.beta.sessions.resources.add(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  { file_id: "file_011CNha8iCJcU1wXNR6q4V8w", type: "file" }
);

console.log(betaManagedAgentsFileResource.id);
```

## Example response (200)

```json
{
  "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  "created_at": "2026-03-15T10:00:00Z",
  "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
  "mount_path": "/uploads/receipt.pdf",
  "type": "file",
  "updated_at": "2026-03-15T10:00:00Z"
}
```

## Parameters

```ts
sessionID: string; // path parameter

interface ResourceAddParams {
  type: "file";
  /** ID of a previously uploaded file. */
  file_id: string; // minLength: 1, maxLength: 128
  /** Mount path in the container. Defaults to `/mnt/session/uploads/<file_id>`. */
  mount_path?: string | null; // minLength: 1, maxLength: 4096
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Returns

```ts
interface BetaManagedAgentsFileResource {
  type: "file";
  id: string;
  /** A timestamp in RFC 3339 format */
  created_at: string; // format: date-time
  file_id: string;
  mount_path: string;
  /** A timestamp in RFC 3339 format */
  updated_at: string; // format: date-time
}
```

## Types

```ts
type AnthropicBeta = (string & {}) | "computer-use-2024-10-22" | "computer-use-2025-01-24" | "output-128k-2025-02-19" | "mcp-client-2025-04-04" | "mcp-client-2025-11-20" | "dev-full-thinking-2025-05-14" | "interleaved-thinking-2025-05-14" | "code-execution-2025-05-22" | "context-1m-2025-08-07" | "context-management-2025-06-27" | "model-context-window-exceeded-2025-08-26" | "fast-mode-2026-02-01" | "output-300k-2026-03-24" | "user-profiles-2026-03-24" | "user-profiles-2026-08-18" | "user-profiles-2026-09-04" | "advisor-tool-2026-03-01" | "managed-agents-2026-04-01" | "dreaming-2026-04-21" | "thinking-token-count-2026-05-13" | "server-side-fallback-2026-06-01" | "server-side-fallback-2026-07-01" | "fallback-credit-2026-06-01" | "fallback-credit-2026-07-01" | "agent-memory-2026-07-22" | "mid-conversation-tool-changes-2026-07-01" | "compact-2026-01-12" | "computer-use-2025-11-24" | "mcp-tunnels-2026-06-22" | "structured-outputs-2025-11-13" | "task-budgets-2026-03-13" | "thinking-display-updates-2026-08-18" | "mid-conversation-output-config-2026-07-01" | "thinking-binding-controls-2026-08-01" | "mid-conversation-system-clear-at-2026-08-21" | "compact-2026-09-04" | "inline-tools-2026-09-15" | "mcp-client-2026-09-15" | "ce-plugins-2026-09-01" | "spend-limit-reads-2026-09-26" | "telemetry-destinations-2026-08-11" | "webhooks-2026-10-07" | "admin-user-sign-out-2026-10-08" | "message-threads-2026-08-12" | "analytics-usage-cost-2026-08-24" | "experimental-claude-tag-2026-10-21" | "admin-ip-allowlist-2026-10-22" | "ce-claude-code-managed-settings-2026-10-06" | "ce-connectors-2026-09-16" | "ce-project-tags-2026-10-09" | "efs-2026-10-01" | "google-managed-data-controls-2026-09-01" | "mcp-client-2026-11-21" | "platform-efs-attestation-2026-11-05" | "thinking-display-titles-2026-12-01" | "user-profiles-billing-2026-10-01" | "resumption-2026-10-08";
```
