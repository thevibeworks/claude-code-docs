---
title: Sessions
url: https://platform.claude.com/docs/en/api/typescript/beta/sessions
---

# Sessions

See the [Amazon Bedrock version](/docs/en/api/typescript/beta/bedrock/sessions.md) of this page.

## Create Session

- Signature: `client.beta.sessions.create(params: SessionCreateParams, options?: RequestOptions): BetaManagedAgentsSession`
- Endpoint: `POST /v1/sessions`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsSession = await client.beta.sessions.create({
  agent: "agent_011CZkYpogX7uDKUyvBTophP",
  environment_id: "env_011CZkZ9X2dpNyB7HsEFoRfW",
  initial_events: [
    { type: "user.message", content: [{ type: "text", text: "Where is my order #1234?" }] }
  ]
});

console.log(betaManagedAgentsSession.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsSession = await client.beta.sessions.create({
  agent: "agent_011CZkYpogX7uDKUyvBTophP",
  environment_id: "env_011CZkZ9X2dpNyB7HsEFoRfW",
  initial_events: [
    { type: "user.message", content: [{ type: "text", text: "Where is my order #1234?" }] }
  ]
});

console.log(betaManagedAgentsSession.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsSession = await client.beta.sessions.create({
  agent: "agent_011CZkYpogX7uDKUyvBTophP",
  environment_id: "env_011CZkZ9X2dpNyB7HsEFoRfW",
  initial_events: [
    { type: "user.message", content: [{ type: "text", text: "Where is my order #1234?" }] }
  ]
});

console.log(betaManagedAgentsSession.id);
```

### Example response (200)

```json
{
  "id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
  "agent": {
    "id": "agent_011CZkYpogX7uDKUyvBTophP",
    "description": "A general-purpose starter agent.",
    "execution_identity": {
      "type": "service_account"
    },
    "mcp_servers": [
      {
        "name": "example-mcp",
        "type": "url",
        "url": "https://example-server.modelcontextprotocol.io/sse"
      }
    ],
    "model": {
      "id": "claude-opus-5-5",
      "effort": {
        "type": "low"
      },
      "inference_geo": "inference_geo",
      "speed": "standard"
    },
    "multiagent": null,
    "name": "My First Agent",
    "skills": [
      {
        "skill_id": "xlsx",
        "type": "anthropic",
        "version": "1"
      },
      {
        "skill_id": "skill_011CZkZFNu9hAbo3jZPRgTmx",
        "type": "custom",
        "version": "2"
      }
    ],
    "system": "You are a general-purpose agent that can research, write code, run commands, and use connected tools to complete the user's task end to end.",
    "tools": [
      {
        "configs": [],
        "default_config": {
          "enabled": true,
          "permission_policy": {
            "type": "always_ask"
          }
        },
        "type": "agent_toolset_20260401"
      }
    ],
    "type": "agent",
    "version": 1
  },
  "archived_at": null,
  "async_tools": {
    "type": "disabled"
  },
  "budget": null,
  "created_at": "2026-03-15T10:00:00Z",
  "environment_id": "env_011CZkZ9X2dpNyB7HsEFoRfW",
  "metadata": {},
  "outcome_evaluations": [
    {
      "completed_at": "2026-03-15T10:02:31Z",
      "description": "Produce a 2-page summary as summary.md",
      "explanation": "All five sections present with inline citations.",
      "iteration": 0,
      "outcome_id": "outc_011CZkZRSw2kEfs6ncTVmjxP",
      "result": "satisfied",
      "type": "outcome_evaluation"
    }
  ],
  "resources": [
    {
      "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
      "created_at": "2026-03-15T10:00:00Z",
      "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
      "mount_path": "/uploads/receipt.pdf",
      "type": "file",
      "updated_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
      "created_at": "2026-03-15T10:00:00Z",
      "mount_path": "/workspace/example-repo",
      "type": "github_repository",
      "updated_at": "2026-03-15T10:00:00Z",
      "url": "https://github.com/example-org/example-repo",
      "checkout": {
        "name": "main",
        "type": "branch"
      }
    }
  ],
  "stats": {
    "active_seconds": 0,
    "duration_seconds": 0
  },
  "status": "idle",
  "title": "Order #1234 inquiry",
  "type": "session",
  "updated_at": "2026-03-15T10:00:00Z",
  "usage": {
    "active_seconds": 0,
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_read_input_tokens": 0,
    "input_tokens": 0,
    "list_cost": {
      "amount": "2500",
      "currency": "USD"
    },
    "output_tokens": 0,
    "server_tool_use": {
      "web_fetch_requests": 0,
      "web_search_requests": 3
    }
  },
  "vault_ids": [
    "vlt_011CZkZDLs7fYzm1hXNPeRjv"
  ],
  "deployment_id": "deployment_id"
}
```

### Parameters

```ts
// This page declares each type one time, in the first method that uses it.
// Two or more types on this page have the same name. A name refers to the nearest declaration above it. If there is none above, it refers to the first one below it. A name in a Signature line refers to the declaration in the same method.

interface SessionCreateParams {
  /** Agent identifier. Accepts the `agent` ID string, which pins the latest version for the session, or an `agent` object with both id and version specified. */
  agent: string | BetaManagedAgentsAgentParams | BetaManagedAgentsAgentWithOverridesParams;
  /** ID of the `environment` defining the container configuration for this session. */
  environment_id: string; // minLength: 1, maxLength: 128
  /** Whether the agent can keep working and respond to messages while its tool calls run. Defaults to disabled. Supported on select models; with `enabled`, session creation fails with an error if the model does not support async tools. */
  async_tools?: BetaManagedAgentsSessionAsyncToolsParams;
  /** Enforced spend ceiling for the session. Omit to create an uncapped session. Every model the session can run — the agent's model and each callable agent's model — must have a public list price, or the request is rejected with reason `model_not_budgetable`. */
  budget?: BetaManagedAgentsBudgetLimit;
  /** Initial events to send to the `session` at creation, processed in order. Supports `user.message` and `user.define_outcome` events. Maximum 50 events. */
  initial_events?: Array<BetaManagedAgentsUserMessageEventParams | BetaManagedAgentsUserDefineOutcomeEventParams>;
  /** Arbitrary key-value metadata attached to the session. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars. */
  metadata?: Record<string, string>;
  /** Resources (e.g. repositories, files) to mount into the session's container. */
  resources?: Array<BetaManagedAgentsGitHubRepositoryResourceParams | BetaManagedAgentsFileResourceParams | BetaManagedAgentsMemoryStoreResourceParam>;
  /** Human-readable session title. */
  title?: string | null; // maxLength: 500
  /** Vault IDs for stored credentials the agent can use during the session. */
  vault_ids?: Array<string>;
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Returns

```ts
/** A Managed Agents `session`. */
interface BetaManagedAgentsSession {
  type: "session";
  id: string;
  /** Resolved `agent` definition for a `session`. Snapshot of the `agent` at `session` creation time. */
  agent: BetaManagedAgentsSessionAgent;
  /** When the session was archived. Null if not archived. */
  archived_at: string | null; // format: date-time
  /** Whether the agent can keep working and respond to messages while its tool calls run. */
  async_tools: BetaManagedAgentsSessionAsyncTools;
  /** The session's enforced spend ceiling, or null when no budget is set. */
  budget: BetaManagedAgentsBudgetLimit | null;
  /** A timestamp in RFC 3339 format */
  created_at: string; // format: date-time
  environment_id: string;
  metadata: Record<string, string>;
  /** Per-outcome evaluation state. One entry per `define_outcome` event sent to the session. */
  outcome_evaluations: Array<BetaManagedAgentsOutcomeEvaluationResource>;
  resources: Array<BetaManagedAgentsSessionResource>;
  /** Timing statistics for the session. */
  stats: BetaManagedAgentsSessionStats;
  /**
   * - `"rescheduling"`: Transient error occurred, retrying automatically.
   * - `"running"`: Agent is actively executing.
   * - `"idle"`: Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.
   * - `"terminated"`: Session has ended, either due to an error or completion.
   */
  status: "rescheduling" | "running" | "idle" | "terminated";
  title: string | null;
  /** A timestamp in RFC 3339 format */
  updated_at: string; // format: date-time
  /** Cumulative token usage for the session. */
  usage: BetaManagedAgentsSessionUsage;
  /** Vault IDs attached to the session at creation. Empty when no vaults were supplied. */
  vault_ids: Array<string>;
  /** Deployment ID when the session was created from a deployment reference. Null otherwise. */
  deployment_id?: string | null;
}
```

### Types

```ts
/** Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version */
interface BetaManagedAgentsAgentParams {
  type: "agent";
  /** The `agent` ID. */
  id: string; // minLength: 1, maxLength: 128
  /** The specific `agent` version to use. Omit to use the latest version. Must be at least 1 if specified. */
  version?: number; // format: int32
}

/** Reference to an `agent` plus optional configuration overrides. Each provided field replaces the agent's value for the caller's use; the agent resource is unchanged. */
interface BetaManagedAgentsAgentWithOverridesParams {
  type: "agent_with_overrides";
  /** The `agent` ID. */
  id: string; // minLength: 1, maxLength: 128
  /** Replacement MCP server list. Full replacement: the provided array becomes the MCP servers. Send an empty array to clear; omit to preserve the agent's servers. */
  mcp_servers?: Array<BetaManagedAgentsURLMCPServerParams>;
  /** Replacement model. Accepts the model string, e.g. `claude-opus-5-5`, or a `model_config` object. Omit to use the agent's model. */
  model?: BetaManagedAgentsModel | BetaManagedAgentsModelConfigParams;
  /** Replacement skill list. Full replacement: the provided array becomes the skills. Send an empty array to clear; omit to preserve the agent's skills. */
  skills?: Array<BetaManagedAgentsSkillParams>;
  /** Replacement system prompt. Up to 100,000 characters. Set to null to clear the agent's system prompt; omit to preserve it. */
  system?: string | null; // maxLength: 100000
  /** Replacement tool list. Full replacement: the provided array becomes the tool configuration. Send an empty array to clear; omit to preserve the agent's tools. */
  tools?: Array<BetaManagedAgentsAgentToolset20260401Params | BetaManagedAgentsMCPToolsetParams | BetaManagedAgentsCustomToolParams>;
  /** The specific `agent` version to use. Omit to use the latest version. */
  version?: number; // format: int32
}

/** Whether the agent can keep working and respond to messages while its tool calls run. */
type BetaManagedAgentsSessionAsyncToolsParams = BetaManagedAgentsSessionAsyncToolsEnabledParams | BetaManagedAgentsSessionAsyncToolsDisabledParams;

/** A hard spend ceiling. The session stops issuing new model requests once the tracked list cost reaches `max_list_cost`. */
interface BetaManagedAgentsBudgetLimit {
  type: "limit";
  /** Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge. */
  max_list_cost: BetaMonetaryAmount;
}

/** Parameters for sending a user message to the session. */
interface BetaManagedAgentsUserMessageEventParams {
  type: "user.message";
  /** Array of content blocks for the user message. */
  content: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock>;
}

/** Parameters for defining an outcome the agent should work toward. The agent begins work on receipt. */
interface BetaManagedAgentsUserDefineOutcomeEventParams {
  type: "user.define_outcome";
  /** What the agent should produce. This is the task specification. */
  description: string;
  /** How to grade the outcome. Text or file reference. */
  rubric: BetaManagedAgentsFileRubricParams | BetaManagedAgentsTextRubricParams;
  /** Eval→revision cycles before giving up. Default 3, max 20. */
  max_iterations?: number | null; // format: int32
}

/** Mount a GitHub repository into the session's container. */
interface BetaManagedAgentsGitHubRepositoryResourceParams {
  type: "github_repository";
  /** Github URL of the repository */
  url: string; // minLength: 1, maxLength: 2048
  /** GitHub authorization token used to clone the repository. Required for private repositories; optional for public ones. */
  authorization_token?: string; // minLength: 1, maxLength: 4096
  /** Branch or commit to check out. Defaults to the repository's default branch. */
  checkout?: BetaManagedAgentsBranchCheckout | BetaManagedAgentsCommitCheckout | null;
  /** Mount path in the container. Defaults to `/workspace/<repo-name>`. */
  mount_path?: string | null; // minLength: 1, maxLength: 4096
}

/** Mount a file uploaded via the Files API into the session. */
interface BetaManagedAgentsFileResourceParams {
  type: "file";
  /** ID of a previously uploaded file. */
  file_id: string; // minLength: 1, maxLength: 128
  /** Mount path in the container. Defaults to `/mnt/session/uploads/<file_id>`. */
  mount_path?: string | null; // minLength: 1, maxLength: 4096
}

/** Parameters for attaching a memory store to an agent session. */
interface BetaManagedAgentsMemoryStoreResourceParam {
  type: "memory_store";
  /** The memory store ID (memstore_...). Must belong to the caller's organization and workspace. */
  memory_store_id: string; // pattern: ^memstore_[a-zA-Z0-9_]+$
  /** Access mode for the mounted store. Defaults to read_write. read_only mounts the store as a read-only filesystem. */
  access?: "read_write" | "read_only" | null;
  /** Per-attachment guidance for the agent on how to use this store. Rendered into the memory section of the system prompt. Max 4096 chars. */
  instructions?: string | null; // maxLength: 4096
}

type AnthropicBeta = (string & {}) | "computer-use-2024-10-22" | "computer-use-2025-01-24" | "output-128k-2025-02-19" | "mcp-client-2025-04-04" | "mcp-client-2025-11-20" | "dev-full-thinking-2025-05-14" | "interleaved-thinking-2025-05-14" | "code-execution-2025-05-22" | "context-1m-2025-08-07" | "context-management-2025-06-27" | "model-context-window-exceeded-2025-08-26" | "fast-mode-2026-02-01" | "output-300k-2026-03-24" | "user-profiles-2026-03-24" | "user-profiles-2026-08-18" | "user-profiles-2026-09-04" | "advisor-tool-2026-03-01" | "managed-agents-2026-04-01" | "dreaming-2026-04-21" | "thinking-token-count-2026-05-13" | "server-side-fallback-2026-06-01" | "server-side-fallback-2026-07-01" | "fallback-credit-2026-06-01" | "fallback-credit-2026-07-01" | "agent-memory-2026-07-22" | "mid-conversation-tool-changes-2026-07-01" | "compact-2026-01-12" | "computer-use-2025-11-24" | "mcp-tunnels-2026-06-22" | "structured-outputs-2025-11-13" | "task-budgets-2026-03-13" | "thinking-display-updates-2026-08-18" | "mid-conversation-output-config-2026-07-01" | "thinking-binding-controls-2026-08-01" | "mid-conversation-system-clear-at-2026-08-21" | "compact-2026-09-04" | "inline-tools-2026-09-15" | "mcp-client-2026-09-15" | "ce-plugins-2026-09-01" | "spend-limit-reads-2026-09-26" | "telemetry-destinations-2026-08-11" | "webhooks-2026-10-07" | "admin-user-sign-out-2026-10-08" | "message-threads-2026-08-12" | "analytics-usage-cost-2026-08-24" | "experimental-claude-tag-2026-10-21" | "admin-ip-allowlist-2026-10-22" | "ce-claude-code-managed-settings-2026-10-06" | "ce-connectors-2026-09-16" | "ce-project-tags-2026-10-09" | "efs-2026-10-01" | "google-managed-data-controls-2026-09-01" | "mcp-client-2026-11-21" | "platform-efs-attestation-2026-11-05" | "resumption-2026-10-08" | "thinking-display-titles-2026-12-01" | "user-profiles-billing-2026-10-01";

/** Resolved `agent` definition for a `session`. Snapshot of the `agent` at `session` creation time. */
interface BetaManagedAgentsSessionAgent {
  type: "agent";
  id: string;
  description: string | null;
  /** Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal. */
  execution_identity: BetaManagedAgentsExecutionIdentity;
  mcp_servers: Array<BetaManagedAgentsMCPServerURLDefinition>;
  /** Model identifier and configuration. */
  model: BetaManagedAgentsModelConfig;
  /** Resolved multiagent orchestration configuration. Null when the agent is single-threaded. */
  multiagent: BetaManagedAgentsSessionMultiagent | null;
  name: string;
  skills: Array<BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill>;
  system: string | null;
  tools: Array<BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool>;
  version: number; // format: int32
}

/** Whether the agent can keep working and respond to messages while its tool calls run. Open union: clients must tolerate unknown variants. */
type BetaManagedAgentsSessionAsyncTools = BetaManagedAgentsSessionAsyncToolsEnabled | BetaManagedAgentsSessionAsyncToolsDisabled;

/** Evaluation state for a single outcome defined via a `define_outcome` event. */
interface BetaManagedAgentsOutcomeEvaluationResource {
  type: "outcome_evaluation";
  /** When the outcome reached a terminal result. Null while `pending`/`running`/`evaluating`. */
  completed_at: string | null; // format: date-time
  /** What the agent should produce. */
  description: string;
  /** Grader's verdict text from the most recent evaluation. For `satisfied`, explains why criteria are met; for `needs_revision` (intermediate), what's missing; for `failed`, why unrecoverable. */
  explanation: string | null;
  /** 0-indexed revision cycle the outcome is currently on. */
  iteration: number; // format: int32
  /** Server-generated outc_ ID for this outcome. */
  outcome_id: string;
  /** Current evaluation state. `pending` before the agent begins work; `running` while producing or revising; `evaluating` while the grader scores; `satisfied`/`max_iterations_reached`/`failed`/`interrupted` are terminal. */
  result: string;
}

type BetaManagedAgentsSessionResource = BetaManagedAgentsGitHubRepositoryResource | BetaManagedAgentsFileResource | BetaManagedAgentsMemoryStoreResource;

/** Timing statistics for a session. */
interface BetaManagedAgentsSessionStats {
  /** Cumulative time in seconds the session spent in `running` status. Excludes idle time. */
  active_seconds?: number; // format: double
  /** Elapsed time since session creation in seconds. For terminated sessions, frozen at the final update. */
  duration_seconds?: number; // format: double
}

/** Cumulative token usage for a session across all turns. */
interface BetaManagedAgentsSessionUsage {
  /** Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once, unlike `stats.active_seconds`, which sums each thread's own active time. This is the duration the session's runtime cost is priced on. */
  active_seconds?: number; // format: double
  /** Tokens used to create prompt cache entries, broken down by cache TTL. */
  cache_creation?: BetaManagedAgentsCacheCreationUsage;
  /** Total tokens read from prompt cache. */
  cache_read_input_tokens?: number; // format: int64
  /** Total input tokens consumed across all turns. */
  input_tokens?: number; // format: int64
  /** Cumulative list cost of the session across all turns, priced at public list rates. Absent until cost tracking is available for the session. */
  list_cost?: BetaMonetaryAmount | null;
  /** Total output tokens generated across all turns. */
  output_tokens?: number; // format: int64
  /** Cumulative server-executed tool usage across all turns. Absent until server-tool tracking is available for the session. */
  server_tool_use?: BetaManagedAgentsServerToolUsage | null;
}

interface BetaManagedAgentsURLMCPServerParams {
  type: "url";
  /** Unique name for this server, referenced by mcp_toolset configurations. 1-255 characters. */
  name: string; // minLength: 1, maxLength: 255
  /** Endpoint URL for the MCP server. */
  url: string; // maxLength: 2048
}

/** The model that will power your agent. See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options. */
type BetaManagedAgentsModel =
  /** Powerful intelligence for coding, knowledge work, and long-running agents */
  | "claude-opus-5-6"
  /** Efficient model for coding and agents */
  | "claude-sonnet-5-6"
  /** Built for the most ambitious work in coding, enterprise workflows, and the sciences */
  | "claude-fable-5-2"
  /** Fastest model for high-volume, real-time tasks */
  | "claude-haiku-5-5"
  /** Efficient model for coding and agents */
  | "claude-sonnet-5-5"
  /** Powerful intelligence for coding, knowledge work, and long-running agents */
  | "claude-opus-5-5"
  /** Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows */
  | "claude-fable-5-1"
  /** Efficient model for coding and agents */
  | "claude-sonnet-5"
  /** Next generation of intelligence for the hardest knowledge work and coding problems */
  | "claude-fable-5"
  /** Powerful intelligence for long-running agents and coding */
  | "claude-opus-5"
  /** Powerful intelligence for long-running agents and coding */
  | "claude-opus-4-8"
  /** Powerful intelligence for long-running agents and coding */
  | "claude-opus-4-7"
  /** Powerful intelligence for long-running agents and coding */
  | "claude-opus-4-6"
  /** Best combination of speed and intelligence */
  | "claude-sonnet-4-6"
  | "claude-haiku-4-5"
  | "claude-haiku-4-5-20251001"
  /**
   * Powerful intelligence for long-running agents and coding
   * @deprecated Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.
   */
  | "claude-opus-4-5"
  /**
   * Powerful intelligence for long-running agents and coding
   * @deprecated Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.
   */
  | "claude-opus-4-5-20251101"
  | (string & {});

/** An object that defines additional configuration control over model use */
interface BetaManagedAgentsModelConfigParams {
  /** The model that will power your agent. See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options. */
  id: BetaManagedAgentsModel;
  /**
   * How hard Claude works on each inference call. Accepts a bare level string (`"high"`) or `{"type": "high"}`. On create, omitting it resolves the per-model default; on update, omitting it leaves the stored value unchanged.
   * - `"low"`: Low effort. Favors latency over reasoning depth.
   * - `"medium"`: Medium effort. Balances latency and reasoning depth.
   * - `"high"`: High effort. Favors reasoning depth.
   * - `"xhigh"`: Extra-high effort. Not all models accept this level.
   * - `"max"`: Maximum effort. Favors reasoning depth over latency.
   */
  effort?: "low" | "medium" | "high" | "xhigh" | "max" | BetaManagedAgentsEffortLow | BetaManagedAgentsEffortMedium | BetaManagedAgentsEffortHigh | BetaManagedAgentsEffortXhigh | BetaManagedAgentsEffortMax | null;
  /** Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo. On update, `model` is whole-object replacement — omitting inference_geo clears it. */
  inference_geo?: string | null;
  /** Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time. */
  speed?: "standard" | "fast" | null;
}

type BetaManagedAgentsSkillParams = BetaManagedAgentsAnthropicSkillParams | BetaManagedAgentsCustomSkillParams;

/** Configuration for built-in agent tools. Use this to enable or disable groups of tools available to the agent. */
interface BetaManagedAgentsAgentToolset20260401Params {
  type: "agent_toolset_20260401";
  /** Per-tool configuration overrides. */
  configs?: Array<BetaManagedAgentsAgentToolConfigParams>;
  /** Default configuration applied to all tools in this set. */
  default_config?: BetaManagedAgentsAgentToolsetDefaultConfigParams | null;
}

/** Configuration for tools from an MCP server defined in `mcp_servers`. */
interface BetaManagedAgentsMCPToolsetParams {
  type: "mcp_toolset";
  /** Name of the MCP server. Must match a server name from the mcp_servers array. 1-255 characters. */
  mcp_server_name: string; // minLength: 1, maxLength: 255
  /** Per-tool configuration overrides. */
  configs?: Array<BetaManagedAgentsMCPToolConfigParams>;
  /** Default configuration for all tools from this server. */
  default_config?: BetaManagedAgentsMCPToolsetDefaultConfigParams | null;
}

/** A custom tool that the API client runs rather than the agent. Calls reach the client as `agent.custom_tool_use` events, and each event says what the client does next. The tool's `permission_policy` sets how the server decides each call: it allows the call (`always_allow`), asks for a `user.tool_confirmation` first (`always_ask`), or judges each call and can allow it, ask or refuse it (`auto`). */
interface BetaManagedAgentsCustomToolParams {
  type: "custom";
  /** Description of what the tool does, shown to the agent to help it decide when to use the tool. */
  description: string; // minLength: 1
  /** JSON Schema defining the expected input parameters for the tool. */
  input_schema: BetaManagedAgentsCustomToolInputSchema | Record<string, unknown>;
  /** Unique name for the tool. 1-128 characters; letters, digits, underscores, and hyphens. */
  name: string; // minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$
  /** Permission policy for this tool, evaluated by the server for each call. The decision is in `evaluated_permission` on the call's `agent.custom_tool_use` event. On allow the client runs the tool and sends `user.custom_tool_result`. On ask the client first answers with `user.tool_confirmation` naming the event id and, if it allowed the call, runs the tool and sends `user.custom_tool_result` for the same id. On deny the client does not run the tool: the server closes the call with an error result itself, any result the client sends for that id has no effect, and the agent continues. Defaults to always_allow. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Low effort. Favors latency over reasoning depth. */
interface BetaManagedAgentsEffortLow {
  type: "low";
}

/** Medium effort. Balances latency and reasoning depth. */
interface BetaManagedAgentsEffortMedium {
  type: "medium";
}

/** High effort. Favors reasoning depth. */
interface BetaManagedAgentsEffortHigh {
  type: "high";
}

/** Extra-high effort. Not all models accept this level. */
interface BetaManagedAgentsEffortXhigh {
  type: "xhigh";
}

/** Maximum effort. Favors reasoning depth over latency. */
interface BetaManagedAgentsEffortMax {
  type: "max";
}

/** An Anthropic-managed skill. */
interface BetaManagedAgentsAnthropicSkillParams {
  type: "anthropic";
  /** Identifier of the Anthropic skill (e.g., "xlsx"). */
  skill_id: string; // minLength: 1, maxLength: 64
  /** Version to pin. Defaults to latest if omitted. */
  version?: string | null; // minLength: 1, maxLength: 64
}

/** A user-created custom skill. */
interface BetaManagedAgentsCustomSkillParams {
  type: "custom";
  /** Tagged ID of the custom skill (e.g., "skill_01XJ5..."). */
  skill_id: string; // minLength: 1, maxLength: 64
  /** Version to pin. Defaults to latest if omitted. */
  version?: string | null; // minLength: 1, maxLength: 64
}

interface BetaManagedAgentsMCPToolConfigParams {
  /** Name of the MCP tool to configure. 1-128 characters. */
  name: string; // minLength: 1, maxLength: 128
  /** Whether this tool is enabled. Overrides the `default_config` setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Overrides the `default_config` setting. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

interface BetaManagedAgentsMCPToolsetDefaultConfigParams {
  /** Whether tools are enabled by default. Defaults to true if not specified. */
  enabled?: boolean | null;
  /** Default permission policy for tools from this server. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** JSON Schema for custom tool input parameters. */
interface BetaManagedAgentsCustomToolInputSchema {
  type: "object";
  properties?: Record<string, unknown> | null;
  required?: Array<string> | null;
}

type BetaManagedAgentsAgentToolConfigParams = BetaManagedAgentsBashToolConfigParams | BetaManagedAgentsEditToolConfigParams | BetaManagedAgentsReadToolConfigParams | BetaManagedAgentsWriteToolConfigParams | BetaManagedAgentsGlobToolConfigParams | BetaManagedAgentsGrepToolConfigParams | BetaManagedAgentsWebFetchToolConfigParams | BetaManagedAgentsWebSearchToolConfigParams;

interface BetaManagedAgentsAgentToolsetDefaultConfigParams {
  /** Whether tools are enabled and available to Claude by default. Defaults to true if not specified. */
  enabled?: boolean | null;
  /** Default permission policy for tools. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Configuration override for the bash tool. */
interface BetaManagedAgentsBashToolConfigParams {
  type?: "bash";
  /** Must be "bash". */
  name: "bash";
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Configuration override for the edit tool. */
interface BetaManagedAgentsEditToolConfigParams {
  type?: "edit";
  /** Must be "edit". */
  name: "edit";
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Configuration override for the read tool. */
interface BetaManagedAgentsReadToolConfigParams {
  type?: "read";
  /** Must be "read". */
  name: "read";
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Configuration override for the write tool. */
interface BetaManagedAgentsWriteToolConfigParams {
  type?: "write";
  /** Must be "write". */
  name: "write";
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Configuration override for the glob tool. */
interface BetaManagedAgentsGlobToolConfigParams {
  type?: "glob";
  /** Must be "glob". */
  name: "glob";
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Configuration override for the grep tool. */
interface BetaManagedAgentsGrepToolConfigParams {
  type?: "grep";
  /** Must be "grep". */
  name: "grep";
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
}

/** Configuration override for the web_fetch tool. */
interface BetaManagedAgentsWebFetchToolConfigParams {
  type?: "web_fetch";
  /** Must be "web_fetch". */
  name: "web_fetch";
  /** Only fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains. */
  allowed_domains?: Array<string>;
  /** Never fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains. */
  blocked_domains?: Array<string>;
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Maximum number of tokens of fetched text content to include in context per call. Does not apply to binary content such as PDFs. */
  max_content_tokens?: number | null; // format: int32
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
  /** Which sources contribute URLs the tool may fetch. Omit to allow every source. */
  url_sources?: BetaManagedAgentsWebFetchURLSourcesParams | null;
}

/** Configuration override for the web_search tool. */
interface BetaManagedAgentsWebSearchToolConfigParams {
  type?: "web_search";
  /** Must be "web_search". */
  name: "web_search";
  /** Only return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains. */
  allowed_domains?: Array<string>;
  /** Never return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains. */
  blocked_domains?: Array<string>;
  /** Whether this tool is enabled and available to Claude. Overrides the default_config setting. */
  enabled?: boolean | null;
  /** Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy | null;
  /** Approximate user location for search result localization. */
  user_location?: BetaManagedAgentsUserLocation | null;
}

/** Tool calls are automatically approved without user confirmation. */
interface BetaManagedAgentsAlwaysAllowPolicy {
  type: "always_allow";
}

/** Tool calls require user confirmation before execution. */
interface BetaManagedAgentsAlwaysAskPolicy {
  type: "always_ask";
}

/** The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit. */
interface BetaManagedAgentsAutoPolicy {
  type: "auto";
}

interface BetaManagedAgentsUserLocation {
  /** Location precision. Only "approximate" is supported. */
  type: "approximate";
  /** City name. */
  city?: string | null; // minLength: 1, maxLength: 255
  /** Two-letter ISO 3166-1 country code, uppercase. */
  country?: string | null; // pattern: ^[A-Z]{2}$
  /** Region or state name. */
  region?: string | null; // minLength: 1, maxLength: 255
  /** IANA timezone identifier, e.g. "America/Los_Angeles". */
  timezone?: string | null; // minLength: 1, maxLength: 255
}

interface BetaManagedAgentsWebFetchURLSourcesParams {
  /** Which custom tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be a custom tool in the same tools array. */
  client_tool_results?: BetaManagedAgentsWebFetchURLSourceToolFilterParams | null;
  /** Which of the web_search and web_fetch tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be "web_search" or "web_fetch". */
  server_tool_results?: BetaManagedAgentsWebFetchURLSourceToolFilterParams | null;
  /** Whether URLs in the text of user messages may be fetched: "all" (the default) or "none". */
  user_input?: BetaManagedAgentsWebFetchURLSourceUserInputParams | null;
}

type BetaManagedAgentsWebFetchURLSourceToolFilterParams = BetaManagedAgentsWebFetchURLSourceShorthand | BetaManagedAgentsWebFetchURLSourceToolFilter;

type BetaManagedAgentsWebFetchURLSourceUserInputParams = BetaManagedAgentsWebFetchURLSourceShorthand | BetaManagedAgentsWebFetchURLSourceUserInput;

/** Whether URLs in the text of user messages may be fetched. */
type BetaManagedAgentsWebFetchURLSourceUserInput = BetaManagedAgentsWebFetchURLSourceAll | BetaManagedAgentsWebFetchURLSourceNone;

/** String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}. */
type BetaManagedAgentsWebFetchURLSourceShorthand = "all" | "none";

/** Which tools' results contribute URLs that may be fetched. */
type BetaManagedAgentsWebFetchURLSourceToolFilter = BetaManagedAgentsWebFetchURLSourceAll | BetaManagedAgentsWebFetchURLSourceNone | BetaManagedAgentsWebFetchURLSourceOnly | BetaManagedAgentsWebFetchURLSourceExcept;

/** Every URL from this source may be fetched. This is the default. */
interface BetaManagedAgentsWebFetchURLSourceAll {
  type: "all";
}

/** This source contributes no URLs that may be fetched. */
interface BetaManagedAgentsWebFetchURLSourceNone {
  type: "none";
}

/** Only the named tools' results contribute URLs that may be fetched. */
interface BetaManagedAgentsWebFetchURLSourceOnly {
  type: "only";
  /** The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results. */
  tools: Array<BetaManagedAgentsWebFetchURLSourceToolReference>;
}

/** Every tool's results contribute URLs that may be fetched, except the named tools' results. */
interface BetaManagedAgentsWebFetchURLSourceExcept {
  type: "except";
  /** The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results. */
  tools: Array<BetaManagedAgentsWebFetchURLSourceToolReference>;
}

interface BetaManagedAgentsWebFetchURLSourceToolReference {
  /** Must be "tool_reference". */
  type: "tool_reference";
  /** Name of the tool. Compared exactly, so upper and lower case letters are different. */
  name: string; // minLength: 1, maxLength: 128
}

/** The agent can keep working while its tool calls run. */
interface BetaManagedAgentsSessionAsyncToolsEnabledParams {
  type: "enabled";
}

/** The agent waits for the results of its tool calls before resuming work. */
interface BetaManagedAgentsSessionAsyncToolsDisabledParams {
  type: "disabled";
}

interface BetaMonetaryAmount {
  /** Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied. */
  amount: string; // maxLength: 19, pattern: ^(0|[1-9]\d*)$
  /** Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced. */
  currency: BetaCurrency;
}

type BetaCurrency = "USD";

/** Rubric referenced by a file uploaded via the Files API. */
interface BetaManagedAgentsFileRubricParams {
  type: "file";
  /** ID of the rubric file. */
  file_id: string;
}

/** Rubric content provided inline as text. */
interface BetaManagedAgentsTextRubricParams {
  type: "text";
  /** Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters. */
  content: string; // maxLength: 262144
}

/** Regular text content. */
interface BetaManagedAgentsTextBlock {
  type: "text";
  /** The text content. */
  text: string; // minLength: 1
}

/** Image content specified directly as base64 data or as a reference via a URL. */
interface BetaManagedAgentsImageBlock {
  type: "image";
  /** The source of the image data. */
  source: BetaManagedAgentsBase64ImageSource | BetaManagedAgentsURLImageSource | BetaManagedAgentsFileImageSource;
}

/** Document content, either specified directly as base64 data, as text, or as a reference via a URL. */
interface BetaManagedAgentsDocumentBlock {
  type: "document";
  /** The source of the document data. */
  source: BetaManagedAgentsBase64DocumentSource | BetaManagedAgentsPlainTextDocumentSource | BetaManagedAgentsURLDocumentSource | BetaManagedAgentsFileDocumentSource;
  /** Additional context about the document for the model. */
  context?: string | null;
  /** The title of the document. */
  title?: string | null;
}

/** Placeholder for content withheld by Anthropic model policy. */
interface BetaManagedAgentsRedactedBlock {
  type: "redacted";
}

/** Base64-encoded image data. */
interface BetaManagedAgentsBase64ImageSource {
  type: "base64";
  /** Base64-encoded image data. */
  data: string; // minLength: 1
  /** MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp"). */
  media_type: string; // minLength: 1
}

/** Image referenced by URL. */
interface BetaManagedAgentsURLImageSource {
  type: "url";
  /** URL of the image to fetch. */
  url: string; // minLength: 1
}

/** Image referenced by file ID. */
interface BetaManagedAgentsFileImageSource {
  type: "file";
  /** ID of a previously uploaded file. */
  file_id: string; // minLength: 1
}

/** Base64-encoded document data. */
interface BetaManagedAgentsBase64DocumentSource {
  type: "base64";
  /** Base64-encoded document data. */
  data: string; // minLength: 1
  /** MIME type of the document (e.g., "application/pdf"). */
  media_type: string; // minLength: 1
}

/** Plain text document content. */
interface BetaManagedAgentsPlainTextDocumentSource {
  type: "text";
  /** The plain text content. */
  data: string; // minLength: 1
  /** MIME type of the text content. Must be "text/plain". */
  media_type: "text/plain";
}

/** Document referenced by URL. */
interface BetaManagedAgentsURLDocumentSource {
  type: "url";
  /** URL of the document to fetch. */
  url: string; // minLength: 1
}

/** Document referenced by file ID. */
interface BetaManagedAgentsFileDocumentSource {
  type: "file";
  /** ID of a previously uploaded file. */
  file_id: string; // minLength: 1
}

interface BetaManagedAgentsBranchCheckout {
  type: "branch";
  /** Branch name to check out. */
  name: string; // minLength: 1, maxLength: 255
}

interface BetaManagedAgentsCommitCheckout {
  type: "commit";
  /** Full commit SHA to check out. */
  sha: string; // minLength: 7, maxLength: 64, pattern: ^[0-9a-fA-F]+$
}

/** The agent can keep working while its tool calls run. */
interface BetaManagedAgentsSessionAsyncToolsEnabled {
  type: "enabled";
}

/** The agent waits for the results of its tool calls before resuming work. */
interface BetaManagedAgentsSessionAsyncToolsDisabled {
  type: "disabled";
}

interface BetaManagedAgentsGitHubRepositoryResource {
  type: "github_repository";
  id: string;
  /** A timestamp in RFC 3339 format */
  created_at: string; // format: date-time
  mount_path: string;
  /** A timestamp in RFC 3339 format */
  updated_at: string; // format: date-time
  url: string;
  checkout?: BetaManagedAgentsBranchCheckout | BetaManagedAgentsCommitCheckout | null;
}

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

/** A memory store attached to an agent session. */
interface BetaManagedAgentsMemoryStoreResource {
  type: "memory_store";
  /** The memory store ID (memstore_...). Must belong to the caller's organization and workspace. */
  memory_store_id: string; // pattern: ^memstore_[a-zA-Z0-9_]+$
  /** Access mode for the mounted store. Defaults to `read_write`. `read_only` mounts the store as a read-only filesystem. */
  access?: "read_write" | "read_only" | null;
  /** Description of the memory store, snapshotted at attach time. Rendered into the agent's system prompt. Empty string when the store has no description. */
  description?: string;
  /** Per-attachment guidance for the agent on how to use this store. Rendered into the memory section of the system prompt. Max 4096 chars. */
  instructions?: string | null; // maxLength: 4096
  /** Filesystem path where the store is mounted in the session container, e.g. /mnt/memory/user-preferences. Derived from the store's name. Output-only. */
  mount_path?: string | null;
  /** Display name of the memory store, snapshotted at attach time. Later edits to the store's name do not propagate to this resource. */
  name?: string | null;
}

/** Prompt-cache creation token usage broken down by cache lifetime. */
interface BetaManagedAgentsCacheCreationUsage {
  /** Tokens used to create 1-hour ephemeral cache entries. */
  ephemeral_1h_input_tokens?: number; // format: int64
  /** Tokens used to create 5-minute ephemeral cache entries. */
  ephemeral_5m_input_tokens?: number; // format: int64
}

/** Cumulative count of server-executed tool invocations, broken down by tool. */
interface BetaManagedAgentsServerToolUsage {
  /** Number of server-executed web fetch requests. */
  web_fetch_requests?: number; // format: int32
  /** Number of server-executed web search requests. */
  web_search_requests?: number; // format: int32
}

type BetaManagedAgentsExecutionIdentity = BetaManagedAgentsAWSRoleExecutionIdentity | BetaManagedAgentsServiceAccountExecutionIdentity;

/** URL-based MCP server connection as returned in API responses. */
interface BetaManagedAgentsMCPServerURLDefinition {
  type: "url";
  name: string;
  url: string;
}

interface BetaManagedAgentsModelConfig {
  /** The model that will power your agent. See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options. */
  id: BetaManagedAgentsModel;
  /** How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied. */
  effort?: BetaManagedAgentsEffortLow | BetaManagedAgentsEffortMedium | BetaManagedAgentsEffortHigh | BetaManagedAgentsEffortXhigh | BetaManagedAgentsEffortMax;
  /** Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo. */
  inference_geo?: string;
  /** Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time. */
  speed?: "standard" | "fast";
}

/** Resolved multiagent orchestration configuration as returned on a `session`. */
type BetaManagedAgentsSessionMultiagent = BetaManagedAgentsSessionMultiagentCoordinator | BetaManagedAgentsSessionMultiagent20261001;

/** A resolved Anthropic-managed skill. */
interface BetaManagedAgentsAnthropicSkill {
  type: "anthropic";
  skill_id: string;
  version: string;
}

/** A resolved user-created custom skill. */
interface BetaManagedAgentsCustomSkill {
  type: "custom";
  skill_id: string;
  version: string;
}

interface BetaManagedAgentsAgentToolset20260401 {
  type: "agent_toolset_20260401";
  configs: Array<BetaManagedAgentsAgentToolConfig>;
  /** Resolved default configuration for agent tools. */
  default_config: BetaManagedAgentsAgentToolsetDefaultConfig;
}

interface BetaManagedAgentsMCPToolset {
  type: "mcp_toolset";
  configs: Array<BetaManagedAgentsMCPToolConfig>;
  /** Resolved default configuration for all tools from an MCP server. */
  default_config: BetaManagedAgentsMCPToolsetDefaultConfig;
  mcp_server_name: string;
}

/** A custom tool as returned in API responses. */
interface BetaManagedAgentsCustomTool {
  type: "custom";
  description: string;
  /** JSON Schema for custom tool input parameters. */
  input_schema: BetaManagedAgentsCustomToolInputSchema;
  name: string;
  /** Permission policy for this tool. Can be absent when none was set, which means always_allow. */
  permission_policy?: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** An AWS IAM role principal as returned in API responses. */
interface BetaManagedAgentsAWSRoleExecutionIdentity {
  type: "aws_role";
  /** The IAM role's ARN. */
  role_arn: string;
}

/** The Anthropic-managed service account as returned in API responses. */
interface BetaManagedAgentsServiceAccountExecutionIdentity {
  type: "service_account";
}

/** Resolved coordinator topology with full agent definitions for each roster member. */
interface BetaManagedAgentsSessionMultiagentCoordinator {
  type: "coordinator";
  /** Full `agent` definitions the coordinator may spawn as session threads. */
  agents: Array<BetaManagedAgentsSessionThreadAgent | BetaManagedAgentsAdvisor>;
}

/** Resolved multiagent configuration with three members, as copied to the `session` at creation. */
interface BetaManagedAgentsSessionMultiagent20261001 {
  type: "multiagent_20261001";
  /** Whether the session's primary thread can consult an advisor model. */
  advisor: BetaManagedAgentsMultiagentAdvisor;
  /** Whether the agent can spawn session threads. */
  subagents: BetaManagedAgentsSessionMultiagentSubagents;
  /** Whether the agent can start workflow runs. */
  workflows: BetaManagedAgentsSessionMultiagentWorkflows;
}

/** Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`. */
interface BetaManagedAgentsSessionThreadAgent {
  type: "agent";
  id: string;
  description: string | null;
  /** Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal. */
  execution_identity: BetaManagedAgentsExecutionIdentity;
  mcp_servers: Array<BetaManagedAgentsMCPServerURLDefinition>;
  /** Model identifier and configuration. */
  model: BetaManagedAgentsModelConfig;
  name: string;
  skills: Array<BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill>;
  system: string | null;
  tools: Array<BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool>;
  version: number; // format: int32
}

/** Platform advisor roster entry: a model the session's primary thread may consult mid-turn. */
interface BetaManagedAgentsAdvisor {
  type: "advisor";
  /** The advisor model id. */
  model: string;
}

type BetaManagedAgentsMultiagentAdvisor = BetaManagedAgentsMultiagentAdvisorEnabled | BetaManagedAgentsMultiagentAdvisorDisabled;

/** Whether the agent can spawn session threads. */
type BetaManagedAgentsSessionMultiagentSubagents = BetaManagedAgentsSessionMultiagentSubagentsEnabled | BetaManagedAgentsMultiagentSubagentsDisabled;

/** Whether the agent can start workflow runs. */
type BetaManagedAgentsSessionMultiagentWorkflows = BetaManagedAgentsSessionMultiagentWorkflowsEnabled | BetaManagedAgentsMultiagentWorkflowsDisabled;

/** The session's primary thread can consult `model` mid-turn. */
interface BetaManagedAgentsMultiagentAdvisorEnabled {
  type: "enabled";
  /** The advisor model id. */
  model: string;
}

/** The agent has no advisor. */
interface BetaManagedAgentsMultiagentAdvisorDisabled {
  type: "disabled";
}

/** The agent can start workflow runs. */
interface BetaManagedAgentsSessionMultiagentWorkflowsEnabled {
  type: "enabled";
  /** Whether a run's plan can define inline agents, which are not saved. */
  inline_agents: BetaManagedAgentsMultiagentInlineAgents;
  /** Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use. */
  predefined_agents: Array<BetaManagedAgentsSessionThreadAgent>;
}

/** The agent cannot start workflow runs. */
interface BetaManagedAgentsMultiagentWorkflowsDisabled {
  type: "disabled";
}

/** The agent can spawn session threads. */
interface BetaManagedAgentsSessionMultiagentSubagentsEnabled {
  type: "enabled";
  /** Whether the agent can define inline agents, which are not saved, when it spawns session threads. */
  inline_agents: BetaManagedAgentsMultiagentInlineAgents;
  /** Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads. */
  predefined_agents: Array<BetaManagedAgentsSessionThreadAgent>;
}

/** The agent cannot spawn session threads. */
interface BetaManagedAgentsMultiagentSubagentsDisabled {
  type: "disabled";
}

type BetaManagedAgentsMultiagentInlineAgents = BetaManagedAgentsMultiagentInlineAgentsEnabled | BetaManagedAgentsMultiagentInlineAgentsDisabled;

/** The agent can define inline agents. */
interface BetaManagedAgentsMultiagentInlineAgentsEnabled {
  type: "enabled";
}

/** The agent cannot define inline agents. */
interface BetaManagedAgentsMultiagentInlineAgentsDisabled {
  type: "disabled";
}

/** Resolved configuration for a specific MCP tool. */
interface BetaManagedAgentsMCPToolConfig {
  enabled: boolean;
  name: string;
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

interface BetaManagedAgentsMCPToolsetDefaultConfig {
  enabled: boolean;
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for a specific agent tool. */
type BetaManagedAgentsAgentToolConfig = BetaManagedAgentsBashToolConfig | BetaManagedAgentsEditToolConfig | BetaManagedAgentsReadToolConfig | BetaManagedAgentsWriteToolConfig | BetaManagedAgentsGlobToolConfig | BetaManagedAgentsGrepToolConfig | BetaManagedAgentsWebFetchToolConfig | BetaManagedAgentsWebSearchToolConfig;

interface BetaManagedAgentsAgentToolsetDefaultConfig {
  enabled: boolean;
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for the bash tool. */
interface BetaManagedAgentsBashToolConfig {
  type: "bash";
  enabled: boolean;
  name: "bash";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for the edit tool. */
interface BetaManagedAgentsEditToolConfig {
  type: "edit";
  enabled: boolean;
  name: "edit";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for the read tool. */
interface BetaManagedAgentsReadToolConfig {
  type: "read";
  enabled: boolean;
  name: "read";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for the write tool. */
interface BetaManagedAgentsWriteToolConfig {
  type: "write";
  enabled: boolean;
  name: "write";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for the glob tool. */
interface BetaManagedAgentsGlobToolConfig {
  type: "glob";
  enabled: boolean;
  name: "glob";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for the grep tool. */
interface BetaManagedAgentsGrepToolConfig {
  type: "grep";
  enabled: boolean;
  name: "grep";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
}

/** Configuration for the web_fetch tool. */
interface BetaManagedAgentsWebFetchToolConfig {
  type: "web_fetch";
  enabled: boolean;
  name: "web_fetch";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
  /** Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source. */
  url_sources: BetaManagedAgentsWebFetchURLSources | null;
  allowed_domains?: Array<string>;
  blocked_domains?: Array<string>;
  max_content_tokens?: number | null; // format: int32
}

/** Configuration for the web_search tool. */
interface BetaManagedAgentsWebSearchToolConfig {
  type: "web_search";
  enabled: boolean;
  name: "web_search";
  /** Permission policy for tool execution. */
  permission_policy: BetaManagedAgentsAlwaysAllowPolicy | BetaManagedAgentsAlwaysAskPolicy | BetaManagedAgentsAutoPolicy;
  allowed_domains?: Array<string>;
  blocked_domains?: Array<string>;
  /** Approximate user location for search result localization. */
  user_location?: BetaManagedAgentsUserLocation | null;
}

interface BetaManagedAgentsWebFetchURLSources {
  /** Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results. */
  client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | null;
  /** Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both. */
  server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter | null;
  /** Whether URLs in the text of user messages may be fetched. Null when not set, which allows them. */
  user_input: BetaManagedAgentsWebFetchURLSourceUserInput | null;
}
```

## List Sessions

- Signature: `client.beta.sessions.list(params?: SessionListParams, options?: RequestOptions): BidirectionalPageCursor<BetaManagedAgentsSession>`
- Endpoint: `GET /v1/sessions`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSession of client.beta.sessions.list()) {
  console.log(betaManagedAgentsSession.id);
}
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSession of client.beta.sessions.list()) {
  console.log(betaManagedAgentsSession.id);
}
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSession of client.beta.sessions.list()) {
  console.log(betaManagedAgentsSession.id);
}
```

### Example response (200)

```json
{
  "data": [
    {
      "id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
      "agent": {
        "id": "agent_011CZkYpogX7uDKUyvBTophP",
        "description": "A general-purpose starter agent.",
        "execution_identity": {
          "type": "service_account"
        },
        "mcp_servers": [
          {
            "name": "example-mcp",
            "type": "url",
            "url": "https://example-server.modelcontextprotocol.io/sse"
          }
        ],
        "model": {
          "id": "claude-opus-5-5",
          "effort": {
            "type": "low"
          },
          "inference_geo": "inference_geo",
          "speed": "standard"
        },
        "multiagent": null,
        "name": "My First Agent",
        "skills": [
          {
            "skill_id": "xlsx",
            "type": "anthropic",
            "version": "1"
          },
          {
            "skill_id": "skill_011CZkZFNu9hAbo3jZPRgTmx",
            "type": "custom",
            "version": "2"
          }
        ],
        "system": "You are a general-purpose agent that can research, write code, run commands, and use connected tools to complete the user's task end to end.",
        "tools": [
          {
            "configs": [],
            "default_config": {
              "enabled": true,
              "permission_policy": {
                "type": "always_ask"
              }
            },
            "type": "agent_toolset_20260401"
          }
        ],
        "type": "agent",
        "version": 1
      },
      "archived_at": null,
      "async_tools": {
        "type": "disabled"
      },
      "budget": null,
      "created_at": "2026-03-15T10:00:00Z",
      "environment_id": "env_011CZkZ9X2dpNyB7HsEFoRfW",
      "metadata": {},
      "outcome_evaluations": [
        {
          "completed_at": "2026-03-15T10:02:31Z",
          "description": "Produce a 2-page summary as summary.md",
          "explanation": "All five sections present with inline citations.",
          "iteration": 0,
          "outcome_id": "outc_011CZkZRSw2kEfs6ncTVmjxP",
          "result": "satisfied",
          "type": "outcome_evaluation"
        }
      ],
      "resources": [
        {
          "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
          "created_at": "2026-03-15T10:00:00Z",
          "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
          "mount_path": "/uploads/receipt.pdf",
          "type": "file",
          "updated_at": "2026-03-15T10:00:00Z"
        },
        {
          "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
          "created_at": "2026-03-15T10:00:00Z",
          "mount_path": "/workspace/example-repo",
          "type": "github_repository",
          "updated_at": "2026-03-15T10:00:00Z",
          "url": "https://github.com/example-org/example-repo",
          "checkout": {
            "name": "main",
            "type": "branch"
          }
        }
      ],
      "stats": {
        "active_seconds": 0,
        "duration_seconds": 0
      },
      "status": "idle",
      "title": "Order #1234 inquiry",
      "type": "session",
      "updated_at": "2026-03-15T10:00:00Z",
      "usage": {
        "active_seconds": 0,
        "cache_creation": {
          "ephemeral_1h_input_tokens": 0,
          "ephemeral_5m_input_tokens": 0
        },
        "cache_read_input_tokens": 0,
        "input_tokens": 0,
        "list_cost": {
          "amount": "2500",
          "currency": "USD"
        },
        "output_tokens": 0,
        "server_tool_use": {
          "web_fetch_requests": 0,
          "web_search_requests": 3
        }
      },
      "vault_ids": [
        "vlt_011CZkZDLs7fYzm1hXNPeRjv"
      ],
      "deployment_id": "deployment_id"
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo=",
  "prev_page": "page_MjAyNS0wNS0xM1QwMDowMDowMFo="
}
```

### Parameters

```ts
interface SessionListParams {
  /** Filter sessions created with this agent ID. */
  agent_id?: string; // query parameter
  /** Filter by agent version. Only applies when `agent_id` is also set. */
  agent_version?: number; // query parameter, format: int32
  /** Return sessions created after this time (exclusive). */
  "created_at[gt]"?: string; // query parameter, format: date-time
  /** Return sessions created at or after this time (inclusive). */
  "created_at[gte]"?: string; // query parameter, format: date-time
  /** Return sessions created before this time (exclusive). */
  "created_at[lt]"?: string; // query parameter, format: date-time
  /** Return sessions created at or before this time (inclusive). */
  "created_at[lte]"?: string; // query parameter, format: date-time
  /** Filter sessions created by this deployment ID. */
  deployment_id?: string; // query parameter
  /** When true, includes archived sessions. Default: false (exclude archived). */
  include_archived?: boolean; // query parameter
  /** Maximum number of results to return. */
  limit?: number; // query parameter, format: int32
  /** Filter sessions whose resources contain a `memory_store` with this memory store ID. */
  memory_store_id?: string; // query parameter
  /** Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest first). */
  order?: "asc" | "desc"; // query parameter
  /** Opaque pagination cursor from a previous response. */
  page?: string; // query parameter
  /**
   * Filter by session status. Repeat the parameter to match any of multiple statuses.
   * - `"rescheduling"`: Transient error occurred, retrying automatically.
   * - `"running"`: Agent is actively executing.
   * - `"idle"`: Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.
   * - `"terminated"`: Session has ended, either due to an error or completion.
   */
  statuses?: Array<"rescheduling" | "running" | "idle" | "terminated">; // query parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Get Session

- Signature: `client.beta.sessions.retrieve(sessionID: string, params?: SessionRetrieveParams, options?: RequestOptions): BetaManagedAgentsSession`
- Endpoint: `GET /v1/sessions/{session_id}`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsSession = await client.beta.sessions.retrieve(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsSession.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsSession = await client.beta.sessions.retrieve(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsSession.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsSession = await client.beta.sessions.retrieve(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsSession.id);
```

### Example response (200)

```json
{
  "id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
  "agent": {
    "id": "agent_011CZkYpogX7uDKUyvBTophP",
    "description": "A general-purpose starter agent.",
    "execution_identity": {
      "type": "service_account"
    },
    "mcp_servers": [
      {
        "name": "example-mcp",
        "type": "url",
        "url": "https://example-server.modelcontextprotocol.io/sse"
      }
    ],
    "model": {
      "id": "claude-opus-5-5",
      "effort": {
        "type": "low"
      },
      "inference_geo": "inference_geo",
      "speed": "standard"
    },
    "multiagent": null,
    "name": "My First Agent",
    "skills": [
      {
        "skill_id": "xlsx",
        "type": "anthropic",
        "version": "1"
      },
      {
        "skill_id": "skill_011CZkZFNu9hAbo3jZPRgTmx",
        "type": "custom",
        "version": "2"
      }
    ],
    "system": "You are a general-purpose agent that can research, write code, run commands, and use connected tools to complete the user's task end to end.",
    "tools": [
      {
        "configs": [],
        "default_config": {
          "enabled": true,
          "permission_policy": {
            "type": "always_ask"
          }
        },
        "type": "agent_toolset_20260401"
      }
    ],
    "type": "agent",
    "version": 1
  },
  "archived_at": null,
  "async_tools": {
    "type": "disabled"
  },
  "budget": null,
  "created_at": "2026-03-15T10:00:00Z",
  "environment_id": "env_011CZkZ9X2dpNyB7HsEFoRfW",
  "metadata": {},
  "outcome_evaluations": [
    {
      "completed_at": "2026-03-15T10:02:31Z",
      "description": "Produce a 2-page summary as summary.md",
      "explanation": "All five sections present with inline citations.",
      "iteration": 0,
      "outcome_id": "outc_011CZkZRSw2kEfs6ncTVmjxP",
      "result": "satisfied",
      "type": "outcome_evaluation"
    }
  ],
  "resources": [
    {
      "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
      "created_at": "2026-03-15T10:00:00Z",
      "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
      "mount_path": "/uploads/receipt.pdf",
      "type": "file",
      "updated_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
      "created_at": "2026-03-15T10:00:00Z",
      "mount_path": "/workspace/example-repo",
      "type": "github_repository",
      "updated_at": "2026-03-15T10:00:00Z",
      "url": "https://github.com/example-org/example-repo",
      "checkout": {
        "name": "main",
        "type": "branch"
      }
    }
  ],
  "stats": {
    "active_seconds": 0,
    "duration_seconds": 0
  },
  "status": "idle",
  "title": "Order #1234 inquiry",
  "type": "session",
  "updated_at": "2026-03-15T10:00:00Z",
  "usage": {
    "active_seconds": 0,
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_read_input_tokens": 0,
    "input_tokens": 0,
    "list_cost": {
      "amount": "2500",
      "currency": "USD"
    },
    "output_tokens": 0,
    "server_tool_use": {
      "web_fetch_requests": 0,
      "web_search_requests": 3
    }
  },
  "vault_ids": [
    "vlt_011CZkZDLs7fYzm1hXNPeRjv"
  ],
  "deployment_id": "deployment_id"
}
```

### Parameters

```ts
sessionID: string; // path parameter

interface SessionRetrieveParams {
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Update Session

- Signature: `client.beta.sessions.update(sessionID: string, params: SessionUpdateParams, options?: RequestOptions): BetaManagedAgentsSession`
- Endpoint: `POST /v1/sessions/{session_id}`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsSession = await client.beta.sessions.update(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  {}
);

console.log(betaManagedAgentsSession.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsSession = await client.beta.sessions.update(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  {}
);

console.log(betaManagedAgentsSession.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsSession = await client.beta.sessions.update(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  {}
);

console.log(betaManagedAgentsSession.id);
```

### Example response (200)

```json
{
  "id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
  "agent": {
    "id": "agent_011CZkYpogX7uDKUyvBTophP",
    "description": "A general-purpose starter agent.",
    "execution_identity": {
      "type": "service_account"
    },
    "mcp_servers": [
      {
        "name": "example-mcp",
        "type": "url",
        "url": "https://example-server.modelcontextprotocol.io/sse"
      }
    ],
    "model": {
      "id": "claude-opus-5-5",
      "effort": {
        "type": "low"
      },
      "inference_geo": "inference_geo",
      "speed": "standard"
    },
    "multiagent": null,
    "name": "My First Agent",
    "skills": [
      {
        "skill_id": "xlsx",
        "type": "anthropic",
        "version": "1"
      },
      {
        "skill_id": "skill_011CZkZFNu9hAbo3jZPRgTmx",
        "type": "custom",
        "version": "2"
      }
    ],
    "system": "You are a general-purpose agent that can research, write code, run commands, and use connected tools to complete the user's task end to end.",
    "tools": [
      {
        "configs": [],
        "default_config": {
          "enabled": true,
          "permission_policy": {
            "type": "always_ask"
          }
        },
        "type": "agent_toolset_20260401"
      }
    ],
    "type": "agent",
    "version": 1
  },
  "archived_at": null,
  "async_tools": {
    "type": "disabled"
  },
  "budget": null,
  "created_at": "2026-03-15T10:00:00Z",
  "environment_id": "env_011CZkZ9X2dpNyB7HsEFoRfW",
  "metadata": {},
  "outcome_evaluations": [
    {
      "completed_at": "2026-03-15T10:02:31Z",
      "description": "Produce a 2-page summary as summary.md",
      "explanation": "All five sections present with inline citations.",
      "iteration": 0,
      "outcome_id": "outc_011CZkZRSw2kEfs6ncTVmjxP",
      "result": "satisfied",
      "type": "outcome_evaluation"
    }
  ],
  "resources": [
    {
      "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
      "created_at": "2026-03-15T10:00:00Z",
      "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
      "mount_path": "/uploads/receipt.pdf",
      "type": "file",
      "updated_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
      "created_at": "2026-03-15T10:00:00Z",
      "mount_path": "/workspace/example-repo",
      "type": "github_repository",
      "updated_at": "2026-03-15T10:00:00Z",
      "url": "https://github.com/example-org/example-repo",
      "checkout": {
        "name": "main",
        "type": "branch"
      }
    }
  ],
  "stats": {
    "active_seconds": 0,
    "duration_seconds": 0
  },
  "status": "idle",
  "title": "Order #1234 inquiry",
  "type": "session",
  "updated_at": "2026-03-15T10:00:00Z",
  "usage": {
    "active_seconds": 0,
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_read_input_tokens": 0,
    "input_tokens": 0,
    "list_cost": {
      "amount": "2500",
      "currency": "USD"
    },
    "output_tokens": 0,
    "server_tool_use": {
      "web_fetch_requests": 0,
      "web_search_requests": 3
    }
  },
  "vault_ids": [
    "vlt_011CZkZDLs7fYzm1hXNPeRjv"
  ],
  "deployment_id": "deployment_id"
}
```

### Parameters

```ts
sessionID: string; // path parameter

interface SessionUpdateParams {
  /** Agent configuration update. Only `tools` and `mcp_servers` are updatable mid-session. Only valid for sessions created from an agent or deployment reference. The session must not be running. */
  agent?: BetaManagedAgentsSessionAgentUpdate;
  /** Enforced spend ceiling for the session. Set an object to replace the budget of a session that was created with one, or `null` to remove it; omit to preserve. A budget cannot be added to a session created without one (rejected with reason `budget_create_only`), and a removed budget cannot be re-added. Allowed in any non-terminated status. Lowering `max_list_cost` to at or below the session's consumed list cost is rejected with reason `budget_not_raised`, and every model the session can run must have a public list price or the request is rejected with reason `model_not_budgetable`. */
  budget?: BetaManagedAgentsBudgetLimit | null;
  /** Metadata patch. Set a key to a string to upsert it, or to null to delete it. Omit the field to preserve. */
  metadata?: Record<string, string | null> | null;
  /** Human-readable session title. */
  title?: string | null; // minLength: 1, maxLength: 500
  /** Vault IDs (`vlt_*`) to attach to the session. Not yet supported; requests setting this field are rejected. Reserved for future use. */
  vault_ids?: Array<string>;
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Types

```ts
/** Mid-session agent configuration update. Only `tools` and `mcp_servers` are updatable. Full replacement: the provided array becomes the new value. To preserve existing entries, GET the session, modify the array, and POST it back. */
interface BetaManagedAgentsSessionAgentUpdate {
  /** Replacement MCP server list. Full replacement: the provided array becomes the new value. Send an empty array to clear; omit to preserve. */
  mcp_servers?: Array<BetaManagedAgentsURLMCPServerParams>;
  /** Replacement tool list. Full replacement: the provided array becomes the new value. Send an empty array to clear; omit to preserve. */
  tools?: Array<BetaManagedAgentsAgentToolset20260401Params | BetaManagedAgentsMCPToolsetParams | BetaManagedAgentsCustomToolParams>;
}
```

## Delete Session

- Signature: `client.beta.sessions.delete(sessionID: string, params?: SessionDeleteParams, options?: RequestOptions): BetaManagedAgentsDeletedSession`
- Endpoint: `DELETE /v1/sessions/{session_id}`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsDeletedSession = await client.beta.sessions.delete(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsDeletedSession.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsDeletedSession = await client.beta.sessions.delete(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsDeletedSession.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsDeletedSession = await client.beta.sessions.delete(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsDeletedSession.id);
```

### Example response (200)

```json
{
  "id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
  "type": "session_deleted"
}
```

### Parameters

```ts
sessionID: string; // path parameter

interface SessionDeleteParams {
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Returns

```ts
/** Confirmation that a `session` has been permanently deleted. */
interface BetaManagedAgentsDeletedSession {
  type: "session_deleted";
  id: string;
}
```

## Archive Session

- Signature: `client.beta.sessions.archive(sessionID: string, params?: SessionArchiveParams, options?: RequestOptions): BetaManagedAgentsSession`
- Endpoint: `POST /v1/sessions/{session_id}/archive`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsSession = await client.beta.sessions.archive(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsSession.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsSession = await client.beta.sessions.archive(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsSession.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsSession = await client.beta.sessions.archive(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
);

console.log(betaManagedAgentsSession.id);
```

### Example response (200)

```json
{
  "id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
  "agent": {
    "id": "agent_011CZkYpogX7uDKUyvBTophP",
    "description": "A general-purpose starter agent.",
    "execution_identity": {
      "type": "service_account"
    },
    "mcp_servers": [
      {
        "name": "example-mcp",
        "type": "url",
        "url": "https://example-server.modelcontextprotocol.io/sse"
      }
    ],
    "model": {
      "id": "claude-opus-5-5",
      "effort": {
        "type": "low"
      },
      "inference_geo": "inference_geo",
      "speed": "standard"
    },
    "multiagent": null,
    "name": "My First Agent",
    "skills": [
      {
        "skill_id": "xlsx",
        "type": "anthropic",
        "version": "1"
      },
      {
        "skill_id": "skill_011CZkZFNu9hAbo3jZPRgTmx",
        "type": "custom",
        "version": "2"
      }
    ],
    "system": "You are a general-purpose agent that can research, write code, run commands, and use connected tools to complete the user's task end to end.",
    "tools": [
      {
        "configs": [],
        "default_config": {
          "enabled": true,
          "permission_policy": {
            "type": "always_ask"
          }
        },
        "type": "agent_toolset_20260401"
      }
    ],
    "type": "agent",
    "version": 1
  },
  "archived_at": null,
  "async_tools": {
    "type": "disabled"
  },
  "budget": null,
  "created_at": "2026-03-15T10:00:00Z",
  "environment_id": "env_011CZkZ9X2dpNyB7HsEFoRfW",
  "metadata": {},
  "outcome_evaluations": [
    {
      "completed_at": "2026-03-15T10:02:31Z",
      "description": "Produce a 2-page summary as summary.md",
      "explanation": "All five sections present with inline citations.",
      "iteration": 0,
      "outcome_id": "outc_011CZkZRSw2kEfs6ncTVmjxP",
      "result": "satisfied",
      "type": "outcome_evaluation"
    }
  ],
  "resources": [
    {
      "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
      "created_at": "2026-03-15T10:00:00Z",
      "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
      "mount_path": "/uploads/receipt.pdf",
      "type": "file",
      "updated_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
      "created_at": "2026-03-15T10:00:00Z",
      "mount_path": "/workspace/example-repo",
      "type": "github_repository",
      "updated_at": "2026-03-15T10:00:00Z",
      "url": "https://github.com/example-org/example-repo",
      "checkout": {
        "name": "main",
        "type": "branch"
      }
    }
  ],
  "stats": {
    "active_seconds": 0,
    "duration_seconds": 0
  },
  "status": "idle",
  "title": "Order #1234 inquiry",
  "type": "session",
  "updated_at": "2026-03-15T10:00:00Z",
  "usage": {
    "active_seconds": 0,
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_read_input_tokens": 0,
    "input_tokens": 0,
    "list_cost": {
      "amount": "2500",
      "currency": "USD"
    },
    "output_tokens": 0,
    "server_tool_use": {
      "web_fetch_requests": 0,
      "web_search_requests": 3
    }
  },
  "vault_ids": [
    "vlt_011CZkZDLs7fYzm1hXNPeRjv"
  ],
  "deployment_id": "deployment_id"
}
```

### Parameters

```ts
sessionID: string; // path parameter

interface SessionArchiveParams {
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Sessions › Events

### List Events

- Signature: `client.beta.sessions.events.list(sessionID: string, params?: EventListParams, options?: RequestOptions): PageCursor<BetaManagedAgentsSessionEvent>`
- Endpoint: `GET /v1/sessions/{session_id}/events`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionEvent of client.beta.sessions.events.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionEvent);
}
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionEvent of client.beta.sessions.events.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionEvent);
}
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionEvent of client.beta.sessions.events.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionEvent);
}
```

#### Example response (200)

```json
{
  "data": [
    {
      "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
      "content": [
        {
          "text": "Where is my order #1234?",
          "type": "text"
        }
      ],
      "type": "user.message",
      "processed_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sevt_011CZkZHPq1jCdq5mbRTjiVn",
      "content": [
        {
          "text": "Let me look up order #1234 for you.",
          "type": "text"
        }
      ],
      "processed_at": "2026-03-15T10:00:00Z",
      "type": "agent.message"
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```

#### Parameters

```ts
sessionID: string; // path parameter

interface EventListParams {
  /** Return events created after this time (exclusive). Compared against the event's `processed_at` value. */
  "created_at[gt]"?: string; // query parameter, format: date-time
  /** Return events created at or after this time (inclusive). Compared against the event's `processed_at` value. */
  "created_at[gte]"?: string; // query parameter, format: date-time
  /** Return events created before this time (exclusive). Compared against the event's `processed_at` value. */
  "created_at[lt]"?: string; // query parameter, format: date-time
  /** Return events created at or before this time (inclusive). Compared against the event's `processed_at` value. */
  "created_at[lte]"?: string; // query parameter, format: date-time
  limit?: number; // query parameter, format: int32
  /** Sort direction for results, ordered by the event's `processed_at`. Defaults to `asc` (chronological). */
  order?: "asc" | "desc"; // query parameter
  /** Opaque pagination cursor from a previous response's `next_page`. */
  page?: string; // query parameter
  /** Filter by event type. Values match the `type` field on returned events (for example, `user.message` or `agent.tool_use`). Omit to return all event types. */
  types?: Array<BetaManagedAgentsSessionEventType>; // query parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** Union type for all event types in a session. */
type BetaManagedAgentsSessionEvent = BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | BetaManagedAgentsUserCustomToolResultEvent | BetaManagedAgentsAgentCustomToolUseEvent | BetaManagedAgentsAgentMessageEvent | BetaManagedAgentsAgentThinkingEvent | BetaManagedAgentsAgentMCPToolUseEvent | BetaManagedAgentsAgentMCPToolResultEvent | BetaManagedAgentsAgentToolUseEvent | BetaManagedAgentsAgentToolResultEvent | BetaManagedAgentsAgentThreadMessageReceivedEvent | BetaManagedAgentsAgentThreadMessageSentEvent | BetaManagedAgentsAgentThreadContextCompactedEvent | BetaManagedAgentsSessionErrorEvent | BetaManagedAgentsSessionStatusRescheduledEvent | BetaManagedAgentsSessionStatusRunningEvent | BetaManagedAgentsSessionStatusIdleEvent | BetaManagedAgentsSessionStatusTerminatedEvent | BetaManagedAgentsSessionThreadCreatedEvent | BetaManagedAgentsSpanOutcomeEvaluationStartEvent | BetaManagedAgentsSpanOutcomeEvaluationEndEvent | BetaManagedAgentsSpanModelRequestStartEvent | BetaManagedAgentsSpanModelRequestEndEvent | BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent | BetaManagedAgentsUserDefineOutcomeEvent | BetaManagedAgentsSessionDeletedEvent | BetaManagedAgentsSessionThreadStatusRunningEvent | BetaManagedAgentsSessionThreadStatusIdleEvent | BetaManagedAgentsSessionThreadStatusTerminatedEvent | BetaManagedAgentsUserToolResultEvent | BetaManagedAgentsSessionThreadStatusRescheduledEvent | BetaManagedAgentsSessionUpdatedEvent | BetaManagedAgentsSystemMessageEvent | BetaManagedAgentsSessionUsageEvent | BetaManagedAgentsWorkflowRunCreatedEvent | BetaManagedAgentsWorkflowRunStatusEndedEvent | BetaManagedAgentsWorkflowRunPhaseStartedEvent | BetaManagedAgentsWorkflowRunPhaseEndedEvent | BetaManagedAgentsWorkflowRunStatusRunningEvent | BetaManagedAgentsWorkflowRunStatusIdleEvent | BetaManagedAgentsWorkflowRunErrorEvent;
```

#### Types

```ts
type BetaManagedAgentsSessionEventType = "user.message" | "user.interrupt" | "user.tool_confirmation" | "user.custom_tool_result" | "agent.custom_tool_use" | "agent.message" | "agent.thinking" | "agent.mcp_tool_use" | "agent.mcp_tool_result" | "agent.tool_use" | "agent.tool_result" | "agent.thread_message_received" | "agent.thread_message_sent" | "agent.thread_context_compacted" | "session.error" | "session.status_rescheduled" | "session.status_running" | "session.status_idle" | "session.status_terminated" | "session.thread_created" | "span.outcome_evaluation_start" | "span.outcome_evaluation_end" | "span.model_request_start" | "span.model_request_end" | "span.outcome_evaluation_ongoing" | "user.define_outcome" | "session.thread_status_running" | "session.thread_status_idle" | "session.thread_status_terminated" | "user.tool_result" | "session.thread_status_rescheduled" | "session.updated" | "system.message" | "session.usage" | "workflow_run.created" | "workflow_run.status_running" | "workflow_run.status_idle" | "workflow_run.status_ended" | "workflow_run.error" | "workflow_run.phase_started" | "workflow_run.phase_ended";

/** A user message event in the session conversation. */
interface BetaManagedAgentsUserMessageEvent {
  type: "user.message";
  /** Unique identifier for this event. */
  id: string;
  /** Array of content blocks comprising the user message. */
  content: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock>;
  /** Timestamp when the agent finished processing this message. */
  processed_at?: string | null; // format: date-time
}

/** An interrupt event that pauses agent execution and returns control to the user. */
interface BetaManagedAgentsUserInterruptEvent {
  type: "user.interrupt";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when the interrupt was processed. */
  processed_at?: string | null; // format: date-time
  /** If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread. */
  session_thread_id?: string | null;
}

/** A tool confirmation event that approves or denies a pending tool execution. */
interface BetaManagedAgentsUserToolConfirmationEvent {
  type: "user.tool_confirmation";
  /** Unique identifier for this event. */
  id: string;
  /** The confirmation result: 'allow' or 'deny'. */
  result: "allow" | "deny";
  /** The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=typescript#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never. */
  tool_use_id: string;
  /** Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'. */
  deny_message?: string | null; // maxLength: 10000
  /** Timestamp when the confirmation was processed. */
  processed_at?: string | null; // format: date-time
  /** Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread. */
  session_thread_id?: string | null;
}

/** Event sent by the client providing the result of a custom tool execution. */
interface BetaManagedAgentsUserCustomToolResultEvent {
  type: "user.custom_tool_result";
  /** Unique identifier for this event. */
  id: string;
  /** The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=typescript#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never. */
  custom_tool_use_id: string;
  /** The result content returned by the tool. */
  content?: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock>;
  /** Whether the tool execution resulted in an error. */
  is_error?: boolean | null;
  /** Timestamp when this result was processed. */
  processed_at?: string | null; // format: date-time
  /** Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread. */
  session_thread_id?: string | null;
}

/** Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id. */
interface BetaManagedAgentsAgentCustomToolUseEvent {
  type: "agent.custom_tool_use";
  /** Unique identifier for this event. */
  id: string;
  /** Input parameters for the tool call. */
  input: Record<string, unknown>;
  /** Name of the custom tool being called. */
  name: string;
  /** Timestamp when this tool use was processed. */
  processed_at: string; // format: date-time
  /** The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event. */
  evaluated_permission?: BetaManagedAgentsAgentEvaluatedPermission;
  /** Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny. */
  evaluation?: BetaManagedAgentsAgentToolEvaluation;
  /** When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back. */
  session_thread_id?: string | null;
}

/** An agent response event in the session conversation. */
interface BetaManagedAgentsAgentMessageEvent {
  type: "agent.message";
  /** Unique identifier for this event. */
  id: string;
  /** Array of text blocks comprising the agent response. */
  content: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsRedactedBlock>;
  /** Timestamp when this response was generated. */
  processed_at: string; // format: date-time
}

/** Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier. */
interface BetaManagedAgentsAgentThinkingEvent {
  type: "agent.thinking";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when this thinking was produced. */
  processed_at: string; // format: date-time
}

/** Event emitted when the agent invokes a tool provided by an MCP server. */
interface BetaManagedAgentsAgentMCPToolUseEvent {
  type: "agent.mcp_tool_use";
  /** Unique identifier for this event. */
  id: string;
  /** Input parameters for the tool call. */
  input: Record<string, unknown>;
  /** Name of the MCP server providing the tool. */
  mcp_server_name: string;
  /** Name of the MCP tool being used. */
  name: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** The evaluated permission policy for this tool invocation. */
  evaluated_permission?: BetaManagedAgentsAgentEvaluatedPermission;
  /** Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask). */
  evaluation?: BetaManagedAgentsAgentToolEvaluation;
  /** When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back. */
  session_thread_id?: string | null;
}

/** Event representing the result of an MCP tool execution. */
interface BetaManagedAgentsAgentMCPToolResultEvent {
  type: "agent.mcp_tool_result";
  /** Unique identifier for this event. */
  id: string;
  /** The id of the `agent.mcp_tool_use` event this result corresponds to. */
  mcp_tool_use_id: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** The result content returned by the tool. */
  content?: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock>;
  /** Whether the tool execution resulted in an error. */
  is_error?: boolean | null;
}

/** Event emitted when the agent invokes a built-in agent tool. */
interface BetaManagedAgentsAgentToolUseEvent {
  type: "agent.tool_use";
  /** Unique identifier for this event. */
  id: string;
  /** Input parameters for the tool call. */
  input: Record<string, unknown>;
  /** Name of the agent tool being used. */
  name: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** The evaluated permission policy for this tool invocation. */
  evaluated_permission?: BetaManagedAgentsAgentEvaluatedPermission;
  /** Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask). */
  evaluation?: BetaManagedAgentsAgentToolEvaluation;
  /** When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back. */
  session_thread_id?: string | null;
}

/** Event representing the result of an agent tool execution. */
interface BetaManagedAgentsAgentToolResultEvent {
  type: "agent.tool_result";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** The id of the `agent.tool_use` event this result corresponds to. */
  tool_use_id: string;
  /** The result content returned by the tool. */
  content?: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock>;
  /** Whether the tool execution resulted in an error. */
  is_error?: boolean | null;
}

/** Delivery event written to the target thread's input stream when an agent-to-agent message arrives. */
interface BetaManagedAgentsAgentThreadMessageReceivedEvent {
  type: "agent.thread_message_received";
  /** Unique identifier for this event. */
  id: string;
  /** Message content blocks. */
  content: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock>;
  /** Public `sthr_` ID of the thread that sent the message. */
  from_session_thread_id: string;
  /** Timestamp when the message was received. */
  processed_at: string; // format: date-time
  /** Name of the callable agent this message came from. Absent when received from the primary agent. */
  from_agent_name?: string | null;
}

/** Observability event emitted to the sender's output stream when an agent-to-agent message is sent. */
interface BetaManagedAgentsAgentThreadMessageSentEvent {
  type: "agent.thread_message_sent";
  /** Unique identifier for this event. */
  id: string;
  /** Message content blocks. */
  content: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsRedactedBlock>;
  /** Timestamp when the message was sent. */
  processed_at: string; // format: date-time
  /** Public `sthr_` ID of the thread the message was sent to. */
  to_session_thread_id: string;
  /** Name of the callable agent this message was sent to. Absent when sent to the primary agent. */
  to_agent_name?: string | null;
}

/** Indicates that context compaction (summarization) occurred during the session. */
interface BetaManagedAgentsAgentThreadContextCompactedEvent {
  type: "agent.thread_context_compacted";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when compaction was processed. */
  processed_at: string; // format: date-time
}

/** An error event indicating a problem occurred during session execution. */
interface BetaManagedAgentsSessionErrorEvent {
  type: "session.error";
  /** Unique identifier for this event. */
  id: string;
  error: BetaManagedAgentsUnknownErrorObject | BetaManagedAgentsModelOverloadedErrorObject | BetaManagedAgentsModelRateLimitedErrorObject | BetaManagedAgentsModelRequestFailedErrorObject | BetaManagedAgentsMCPConnectionFailedErrorObject | BetaManagedAgentsMCPAuthenticationFailedErrorObject | BetaManagedAgentsBillingErrorObject | BetaManagedAgentsCredentialHostUnreachableErrorObject | BetaManagedAgentsToolUseLimitReachedErrorObject | BetaManagedAgentsCompactionLimitReachedErrorObject | BetaManagedAgentsRepositoryAuthenticationErrorObject | BetaManagedAgentsRepositoryForbiddenErrorObject | BetaManagedAgentsRepositoryNotFoundErrorObject | BetaManagedAgentsRepositoryCheckoutErrorObject | BetaManagedAgentsRepositoryCloneErrorObject | BetaManagedAgentsMediaDownloadFailedErrorObject | BetaManagedAgentsMediaProcessingFailedErrorObject | BetaManagedAgentsImageDimensionsTooLargeErrorObject | BetaManagedAgentsFileNotFoundErrorObject | BetaManagedAgentsMediaRejectedErrorObject;
  /** Timestamp when the error occurred. */
  processed_at: string; // format: date-time
}

/** Indicates the session is recovering from an error state and is rescheduled for execution. */
interface BetaManagedAgentsSessionStatusRescheduledEvent {
  type: "session.status_rescheduled";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp of status change. */
  processed_at: string; // format: date-time
}

/** Indicates the session is actively running and the agent is working. */
interface BetaManagedAgentsSessionStatusRunningEvent {
  type: "session.status_running";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp of status change. */
  processed_at: string; // format: date-time
}

/** Indicates the agent has paused and is awaiting user input. */
interface BetaManagedAgentsSessionStatusIdleEvent {
  type: "session.status_idle";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp of status change. */
  processed_at: string; // format: date-time
  /** Structured information about why the session stopped. `null` when there is nothing more to report. */
  stop_details: BetaManagedAgentsSessionRefusalStopDetails | null;
  stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | BetaManagedAgentsSessionBudgetReached | BetaManagedAgentsSessionRefusal;
}

/** Indicates the session has terminated, either due to an error or completion. */
interface BetaManagedAgentsSessionStatusTerminatedEvent {
  type: "session.status_terminated";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp of status change. */
  processed_at: string; // format: date-time
}

/** Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation. */
interface BetaManagedAgentsSessionThreadCreatedEvent {
  type: "session.thread_created";
  /** Unique identifier for this event. */
  id: string;
  /** Name of the callable agent the thread runs. */
  agent_name: string;
  /** Timestamp when the thread was created. */
  processed_at: string; // format: date-time
  /** Public `sthr_` ID of the newly created thread. */
  session_thread_id: string;
  /** Identifier of the workflow run that created the thread, or `null` for any other thread. */
  workflow_run_id: string | null;
}

/** Emitted when an outcome evaluation cycle begins. */
interface BetaManagedAgentsSpanOutcomeEvaluationStartEvent {
  type: "span.outcome_evaluation_start";
  /** Unique identifier for this event. */
  id: string;
  /** 0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc. */
  iteration: number; // format: int32
  /** The `outc_` ID of the outcome being evaluated. */
  outcome_id: string;
  /** Timestamp when outcome evaluation started. */
  processed_at: string; // format: date-time
}

/** Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow. */
interface BetaManagedAgentsSpanOutcomeEvaluationEndEvent {
  type: "span.outcome_evaluation_end";
  /** Unique identifier for this event. */
  id: string;
  /** Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why. */
  explanation: string;
  /** 0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`. */
  iteration: number; // format: int32
  /** The id of the corresponding `span.outcome_evaluation_start` event. */
  outcome_evaluation_start_id: string;
  /** The `outc_` ID of the outcome being evaluated. */
  outcome_id: string;
  /** Timestamp when outcome evaluation ended. */
  processed_at: string; // format: date-time
  /** Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress. */
  result: string;
  /** Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle. */
  usage: BetaManagedAgentsSpanModelUsage;
}

/** Emitted when a model request is initiated by the agent. */
interface BetaManagedAgentsSpanModelRequestStartEvent {
  type: "span.model_request_start";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when the model request started. */
  processed_at: string; // format: date-time
}

/** Emitted when a model request completes. */
interface BetaManagedAgentsSpanModelRequestEndEvent {
  type: "span.model_request_end";
  /** Unique identifier for this event. */
  id: string;
  /** Whether the model request resulted in an error. */
  is_error: boolean | null;
  /** The id of the corresponding `span.model_request_start` event. */
  model_request_start_id: string;
  /** Token usage for this model request. */
  model_usage: BetaManagedAgentsSpanModelUsage;
  /** Timestamp when the model request completed. */
  processed_at: string; // format: date-time
}

/** Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events. */
interface BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent {
  type: "span.outcome_evaluation_ongoing";
  /** Unique identifier for this event. */
  id: string;
  /** 0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`. */
  iteration: number; // format: int32
  /** The `outc_` ID of the outcome being evaluated. */
  outcome_id: string;
  /** Timestamp when this heartbeat was emitted. */
  processed_at: string; // format: date-time
}

/** Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference. */
interface BetaManagedAgentsUserDefineOutcomeEvent {
  type: "user.define_outcome";
  /** Unique identifier for this event. */
  id: string;
  /** What the agent should produce. Copied from the input event. */
  description: string;
  /** Evaluate-then-revise cycles before giving up. Default 3, max 20. */
  max_iterations: number | null; // format: int32
  /** Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list. */
  outcome_id: string;
  /** Timestamp when the outcome was accepted. */
  processed_at: string; // format: date-time
  /** How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants. */
  rubric: BetaManagedAgentsFileRubric | BetaManagedAgentsTextRubric;
}

/** Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session. */
interface BetaManagedAgentsSessionDeletedEvent {
  type: "session.deleted";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when the session was deleted. */
  processed_at: string; // format: date-time
}

/** A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads. */
interface BetaManagedAgentsSessionThreadStatusRunningEvent {
  type: "session.thread_status_running";
  /** Unique identifier for this event. */
  id: string;
  /** Name of the agent the thread runs. */
  agent_name: string;
  /** Timestamp of the status transition. */
  processed_at: string; // format: date-time
  /** Public sthr_ ID of the thread that started running. */
  session_thread_id: string;
}

/** A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads. */
interface BetaManagedAgentsSessionThreadStatusIdleEvent {
  type: "session.thread_status_idle";
  /** Unique identifier for this event. */
  id: string;
  /** Name of the agent the thread runs. */
  agent_name: string;
  /** Timestamp of the status transition. */
  processed_at: string; // format: date-time
  /** Public sthr_ ID of the thread that went idle. */
  session_thread_id: string;
  /** Structured information about why the thread stopped. `null` when there is nothing more to report. */
  stop_details: BetaManagedAgentsSessionRefusalStopDetails | null;
  stop_reason: BetaManagedAgentsSessionEndTurn | BetaManagedAgentsSessionRequiresAction | BetaManagedAgentsSessionRetriesExhausted | BetaManagedAgentsSessionBudgetReached | BetaManagedAgentsSessionRefusal;
}

/** A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads. */
interface BetaManagedAgentsSessionThreadStatusTerminatedEvent {
  type: "session.thread_status_terminated";
  /** Unique identifier for this event. */
  id: string;
  /** Name of the agent the thread runs. */
  agent_name: string;
  /** Timestamp of the status transition. */
  processed_at: string; // format: date-time
  /** Public sthr_ ID of the thread that terminated. */
  session_thread_id: string;
}

/** Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server. */
interface BetaManagedAgentsUserToolResultEvent {
  type: "user.tool_result";
  /** Unique identifier for this event. */
  id: string;
  /** The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=typescript#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it. */
  tool_use_id: string;
  /** The result content returned by the tool. */
  content?: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock>;
  /** Whether the tool execution resulted in an error. */
  is_error?: boolean | null;
  /** Timestamp when this result was processed. */
  processed_at?: string | null; // format: date-time
  /** Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread. */
  session_thread_id?: string | null;
}

/** A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads. */
interface BetaManagedAgentsSessionThreadStatusRescheduledEvent {
  type: "session.thread_status_rescheduled";
  /** Unique identifier for this event. */
  id: string;
  /** Name of the agent the thread runs. */
  agent_name: string;
  /** Timestamp of the status transition. */
  processed_at: string; // format: date-time
  /** Public sthr_ ID of the thread that is retrying. */
  session_thread_id: string;
}

/** Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn. */
interface BetaManagedAgentsSessionUpdatedEvent {
  type: "session.updated";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when the update was applied. */
  processed_at: string; // format: date-time
  /** The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff. */
  agent?: BetaManagedAgentsSessionAgent | null;
  /** The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget. */
  budget?: BetaManagedAgentsBudgetLimit | null;
  /** The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty. */
  metadata?: Record<string, string>;
  /** The session's new title. Present only when the update changed it. */
  title?: string | null;
}

/** A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn. */
interface BetaManagedAgentsSystemMessageEvent {
  type: "system.message";
  /** Unique identifier for this event. */
  id: string;
  /** System content blocks. Text-only. */
  content: Array<BetaManagedAgentsSystemContentBlock>;
  /** Timestamp when this system message was processed. */
  processed_at?: string | null; // format: date-time
}

/** Periodic snapshot of the session's cumulative usage and tracked list cost. */
interface BetaManagedAgentsSessionUsageEvent {
  type: "session.usage";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when the snapshot was taken. */
  processed_at: string; // format: date-time
  /** The session's cumulative usage at the snapshot time. */
  usage: BetaManagedAgentsSessionUsageSnapshot;
  /** The session's configured budget at the snapshot time, or null when the session has no budget. */
  budget?: BetaManagedAgentsBudgetLimit | null;
}

/** A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events. */
interface BetaManagedAgentsWorkflowRunCreatedEvent {
  type: "workflow_run.created";
  /** Unique identifier for this event. */
  id: string;
  /** Description that the agent gave the run, passed on as written, or `null` if it gave none. */
  description: string | null;
  /** Name that the agent gave the run, passed on as written, or a name that the server assigned. */
  name: string;
  /** The phases that the run's plan declares, in the plan's order. Can be empty. */
  phases: Array<BetaManagedAgentsWorkflowRunPhase>;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** Identifier of the run. The same value is on all of the run's `workflow_run.*` events. */
  workflow_run_id: string;
}

/** A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events. */
interface BetaManagedAgentsWorkflowRunStatusEndedEvent {
  type: "workflow_run.status_ended";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** How the run ended. */
  result: BetaManagedAgentsWorkflowRunResult;
  /** Identifier of the run. The same value is on all of the run's `workflow_run.*` events. */
  workflow_run_id: string;
}

/** A workflow run's plan entered a phase. */
interface BetaManagedAgentsWorkflowRunPhaseStartedEvent {
  type: "workflow_run.phase_started";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** Identifier of the run. The same value is on all of the run's `workflow_run.*` events. */
  workflow_run_id: string;
  /** Identifier of the phase, as in `phases` on the run's `workflow_run.created` event. */
  workflow_run_phase_id: string;
}

/** A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left. */
interface BetaManagedAgentsWorkflowRunPhaseEndedEvent {
  type: "workflow_run.phase_ended";
  /** Unique identifier for this event. */
  id: string;
  /** Identifier of the `workflow_run.phase_started` event that opened the phase. */
  phase_started_id: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** Identifier of the run. The same value is on all of the run's `workflow_run.*` events. */
  workflow_run_id: string;
  /** Identifier of the phase, as in `phases` on the run's `workflow_run.created` event. */
  workflow_run_phase_id: string;
}

/** A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first. */
interface BetaManagedAgentsWorkflowRunStatusRunningEvent {
  type: "workflow_run.status_running";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** Identifier of the run. The same value is on all of the run's `workflow_run.*` events. */
  workflow_run_id: string;
}

/** A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`. */
interface BetaManagedAgentsWorkflowRunStatusIdleEvent {
  type: "workflow_run.status_idle";
  /** Unique identifier for this event. */
  id: string;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** Identifier of the run. The same value is on all of the run's `workflow_run.*` events. */
  workflow_run_id: string;
}

/** A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`. */
interface BetaManagedAgentsWorkflowRunErrorEvent {
  type: "workflow_run.error";
  /** Unique identifier for this event. */
  id: string;
  /** Why the run did not finish, or was not created. */
  error: BetaManagedAgentsWorkflowRunErrorObject;
  /** Timestamp when this event was processed. */
  processed_at: string; // format: date-time
  /** Identifier of the run that met the error, or `null` when the error kept a run from being created. */
  workflow_run_id: string | null;
}

/** A block containing a web search result. */
interface BetaManagedAgentsSearchResultBlock {
  type: "search_result";
  /** Citation settings for this search result. */
  citations: BetaManagedAgentsSearchResultCitations;
  /** Array of text content blocks from the search result. */
  content: Array<BetaManagedAgentsSearchResultContent>;
  /** The URL source of the search result. */
  source: string; // minLength: 1
  /** The title of the search result. */
  title: string; // minLength: 1
}

interface BetaManagedAgentsSearchResultCitations {
  /** Whether citations are enabled for this search result. */
  enabled: boolean;
}

interface BetaManagedAgentsSearchResultContent {
  type: "text";
  /** The text content. */
  text: string; // minLength: 1
}

type BetaManagedAgentsAgentEvaluatedPermission = "allow" | "ask" | "deny";

type BetaManagedAgentsAgentToolEvaluation = BetaManagedAgentsAgentToolEvaluationAlwaysAllow | BetaManagedAgentsAgentToolEvaluationAlwaysAsk | BetaManagedAgentsAgentToolEvaluationAuto;

/** The resolved permission_policy was always_allow; accompanies evaluated_permission "allow". */
interface BetaManagedAgentsAgentToolEvaluationAlwaysAllow {
  type: "always_allow";
}

/** The resolved permission_policy was always_ask; accompanies evaluated_permission "ask". */
interface BetaManagedAgentsAgentToolEvaluationAlwaysAsk {
  type: "always_ask";
}

/** The resolved permission_policy was auto: the server judged this invocation individually. */
interface BetaManagedAgentsAgentToolEvaluationAuto {
  type: "auto";
  /** The server's judgement for this invocation. */
  evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission;
}

type BetaManagedAgentsAgentAutoEvaluatedPermission = BetaManagedAgentsAgentAutoEvaluatedPermissionAllow | BetaManagedAgentsAgentAutoEvaluatedPermissionAsk | BetaManagedAgentsAgentAutoEvaluatedPermissionDeny;

/** The server judged the invocation safe to execute without client approval. */
interface BetaManagedAgentsAgentAutoEvaluatedPermissionAllow {
  type: "allow";
}

/** The server reached no judgement; the invocation is held for client approval. */
interface BetaManagedAgentsAgentAutoEvaluatedPermissionAsk {
  type: "ask";
  /** The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set. */
  reason_code: string; // maxLength: 64
}

/** The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place. */
interface BetaManagedAgentsAgentAutoEvaluatedPermissionDeny {
  type: "deny";
  /** The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set. */
  reason_code: string; // maxLength: 64
}

interface BetaManagedAgentsSessionRefusalStopDetails {
  type: "refusal";
  /** The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time. */
  category: "cyber" | "bio" | "frontier_llm" | "reasoning_extraction" | "general_harms" | "cryptanalysis" | null;
  /** Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it. */
  explanation: string | null;
}

/** The agent completed its turn naturally and is ready for the next user message. */
interface BetaManagedAgentsSessionEndTurn {
  type: "end_turn";
}

/** The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client. */
interface BetaManagedAgentsSessionRequiresAction {
  type: "requires_action";
  /** The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once. */
  event_ids: Array<string>;
}

/** The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`. */
interface BetaManagedAgentsSessionRetriesExhausted {
  type: "retries_exhausted";
}

/** The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget. */
interface BetaManagedAgentsSessionBudgetReached {
  type: "budget_reached";
}

/** The turn ended because the model's response was refused, for example by a safety classifier. */
interface BetaManagedAgentsSessionRefusal {
  type: "refusal";
}

interface BetaManagedAgentsSpanModelUsage {
  /** Tokens used to create prompt cache in this request. */
  cache_creation_input_tokens: number; // format: int32
  /** Tokens read from prompt cache in this request. */
  cache_read_input_tokens: number; // format: int32
  /** Input tokens consumed by this request. */
  input_tokens: number; // format: int32
  /** Output tokens generated by this request. */
  output_tokens: number; // format: int32
  /** Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active. */
  speed?: "standard" | "fast" | null;
}

/** Rubric referenced by a file uploaded via the Files API. */
interface BetaManagedAgentsFileRubric {
  type: "file";
  /** ID of the rubric file. */
  file_id: string;
}

/** Rubric content provided inline as text. */
interface BetaManagedAgentsTextRubric {
  type: "text";
  /** Rubric content. Plain text or markdown — the grader treats it as freeform text. */
  content: string;
}

/** Content block in a mid-conversation system message. Text-only. */
interface BetaManagedAgentsSystemContentBlock {
  type: "text";
  /** The text content. */
  text: string; // minLength: 1
}

interface BetaManagedAgentsSessionUsageSnapshot {
  /** Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on. */
  active_seconds?: number; // format: double
  /** Tokens used to create prompt cache entries, broken down by cache TTL. */
  cache_creation?: BetaManagedAgentsCacheCreationUsage;
  /** Total tokens read from prompt cache. */
  cache_read_input_tokens?: number; // format: int64
  /** Total input tokens consumed across all turns. */
  input_tokens?: number; // format: int64
  /** Cumulative list cost of the session across all turns, priced at public list rates. */
  list_cost?: BetaMonetaryAmount;
  /** Total output tokens generated across all turns. */
  output_tokens?: number; // format: int64
  /** Cumulative server-executed tool usage across all turns. */
  server_tool_use?: BetaManagedAgentsServerToolUsage;
}

interface BetaManagedAgentsWorkflowRunPhase {
  /** Unique identifier for the phase. */
  id: string;
  /** Description that the agent gave the phase, passed on as written, or `null` if it gave none. */
  description: string | null;
  /** Name that the agent gave the phase, passed on as written. */
  name: string;
}

type BetaManagedAgentsWorkflowRunResult = BetaManagedAgentsWorkflowRunResultCompleted | BetaManagedAgentsWorkflowRunResultErrorObject | BetaManagedAgentsWorkflowRunResultStopped;

/** The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded. */
interface BetaManagedAgentsWorkflowRunResultCompleted {
  type: "completed";
}

/** The run failed or reached its time limit. */
interface BetaManagedAgentsWorkflowRunResultErrorObject {
  type: "error";
  /** Why the run did not finish. */
  error: BetaManagedAgentsWorkflowRunErrorObject;
}

/** The agent stopped the run. */
interface BetaManagedAgentsWorkflowRunResultStopped {
  type: "stopped";
}

type BetaManagedAgentsWorkflowRunErrorObject = BetaManagedAgentsTimeoutWorkflowRunErrorObject | BetaManagedAgentsProgramWorkflowRunErrorObject | BetaManagedAgentsUnknownWorkflowRunErrorObject | BetaManagedAgentsThreadLimitWorkflowRunErrorObject | BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject;

/** The run reached its time limit. */
interface BetaManagedAgentsTimeoutWorkflowRunErrorObject {
  type: "timeout_error";
  /** Short explanation written by the server. It never contains content from the run or its agents. */
  message: string;
}

/** The plan, a program that the agent wrote, failed, or the server refused it. */
interface BetaManagedAgentsProgramWorkflowRunErrorObject {
  type: "program_error";
  /** Short explanation written by the server. It never contains content from the run or its agents. */
  message: string;
}

/** A failure that has no type of its own. */
interface BetaManagedAgentsUnknownWorkflowRunErrorObject {
  type: "unknown_error";
  /** Short explanation written by the server. It never contains content from the run or its agents. */
  message: string;
}

/** The run exceeded the limit on the number of threads that a run can create. */
interface BetaManagedAgentsThreadLimitWorkflowRunErrorObject {
  type: "thread_limit_error";
  /** Short explanation written by the server. It never contains content from the run or its agents. */
  message: string;
}

/** No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type. */
interface BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject {
  type: "max_workflow_runs_error";
  /** Short explanation written by the server. It never contains content from the run or its agents. */
  message: string;
}

/** An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone. */
interface BetaManagedAgentsUnknownErrorObject {
  type: "unknown_error";
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The model is currently overloaded. Emitted after automatic retries are exhausted. */
interface BetaManagedAgentsModelOverloadedErrorObject {
  type: "model_overloaded_error";
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The model request was rate-limited. */
interface BetaManagedAgentsModelRateLimitedErrorObject {
  type: "model_rate_limited_error";
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** A model request failed for a reason other than overload or rate-limiting. */
interface BetaManagedAgentsModelRequestFailedErrorObject {
  type: "model_request_failed_error";
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** Failed to connect to an MCP server. */
interface BetaManagedAgentsMCPConnectionFailedErrorObject {
  type: "mcp_connection_failed_error";
  /** Name of the MCP server that failed to connect. */
  mcp_server_name: string;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** Authentication to an MCP server failed. */
interface BetaManagedAgentsMCPAuthenticationFailedErrorObject {
  type: "mcp_authentication_failed_error";
  /** Name of the MCP server that failed authentication. */
  mcp_server_name: string;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state. */
interface BetaManagedAgentsBillingErrorObject {
  type: "billing_error";
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit. */
interface BetaManagedAgentsCredentialHostUnreachableErrorObject {
  type: "credential_host_unreachable_error";
  /** ID of the affected credential. */
  credential_id: string;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
  /** ID of the vault containing the affected credential. */
  vault_id: string;
}

/** The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client. */
interface BetaManagedAgentsToolUseLimitReachedErrorObject {
  type: "tool_use_limit_reached_error";
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client. */
interface BetaManagedAgentsCompactionLimitReachedErrorObject {
  type: "compaction_limit_reached_error";
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The repository host rejected the credentials, or required credentials and received none. */
interface BetaManagedAgentsRepositoryAuthenticationErrorObject {
  type: "repository_authentication_error";
  /** Human-readable error description. */
  message: string;
  /** URL of the repository that could not be cloned. Null when it could not be identified. */
  repository_url: string | null;
  /** What the client should do next. Always `retrying`: the session keeps running without the repository. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The repository host refused access to the repository. */
interface BetaManagedAgentsRepositoryForbiddenErrorObject {
  type: "repository_forbidden_error";
  /** Human-readable error description. */
  message: string;
  /** URL of the repository that could not be cloned. Null when it could not be identified. */
  repository_url: string | null;
  /** What the client should do next. Always `retrying`: the session keeps running without the repository. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The repository host reported the repository as not found. */
interface BetaManagedAgentsRepositoryNotFoundErrorObject {
  type: "repository_not_found_error";
  /** Human-readable error description. */
  message: string;
  /** URL of the repository that could not be cloned. Null when it could not be identified. */
  repository_url: string | null;
  /** What the client should do next. Always `retrying`: the session keeps running without the repository. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The requested branch or commit does not exist in the repository. */
interface BetaManagedAgentsRepositoryCheckoutErrorObject {
  type: "repository_checkout_error";
  /** Human-readable error description. */
  message: string;
  /** URL of the repository that could not be cloned. Null when it could not be identified. */
  repository_url: string | null;
  /** What the client should do next. Always `retrying`: the session keeps running without the repository. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The repository could not be cloned. */
interface BetaManagedAgentsRepositoryCloneErrorObject {
  type: "repository_clone_error";
  /** Human-readable error description. */
  message: string;
  /** URL of the repository that could not be cloned. Null when it could not be identified. */
  repository_url: string | null;
  /** What the client should do next. Always `retrying`: the session keeps running without the repository. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The agent went on without an image or document, because its URL could not be downloaded. */
interface BetaManagedAgentsMediaDownloadFailedErrorObject {
  type: "media_download_failed_error";
  /** The block's zero-based position in that event's `content`. Null when the position is not known. */
  content_index: number | null; // format: int32
  /** The `id` of the event whose `content` holds the block. Null when the event is not known. */
  event_id: string | null;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. Always `retrying`: the session keeps running without the content block. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The agent went on without an image or document, because its content could not be read. */
interface BetaManagedAgentsMediaProcessingFailedErrorObject {
  type: "media_processing_failed_error";
  /** The block's zero-based position in that event's `content`. Null when the position is not known. */
  content_index: number | null; // format: int32
  /** The `id` of the event whose `content` holds the block. Null when the event is not known. */
  event_id: string | null;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. Always `retrying`: the session keeps running without the content block. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images. */
interface BetaManagedAgentsImageDimensionsTooLargeErrorObject {
  type: "image_dimensions_too_large_error";
  /** The block's zero-based position in that event's `content`. Null when the position is not known. */
  content_index: number | null; // format: int32
  /** The `id` of the event whose `content` holds the block. Null when the event is not known. */
  event_id: string | null;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. Always `retrying`: the session keeps running without the content block. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The agent went on without an image or document, because its File no longer exists or the session cannot access it. */
interface BetaManagedAgentsFileNotFoundErrorObject {
  type: "file_not_found_error";
  /** The block's zero-based position in that event's `content`. Null when the position is not known. */
  content_index: number | null; // format: int32
  /** The `id` of the event whose `content` holds the block. Null when the event is not known. */
  event_id: string | null;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. Always `retrying`: the session keeps running without the content block. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine. */
interface BetaManagedAgentsMediaRejectedErrorObject {
  type: "media_rejected_error";
  /** The block's zero-based position in that event's `content`. Null when the position is not known. */
  content_index: number | null; // format: int32
  /** The `id` of the event whose `content` holds the block. Null when the event is not known. */
  event_id: string | null;
  /** Human-readable error description. */
  message: string;
  /** What the client should do next. Always `retrying`: the session keeps running without the content block. */
  retry_status: BetaManagedAgentsRetryStatusRetrying | BetaManagedAgentsRetryStatusExhausted | BetaManagedAgentsRetryStatusTerminal;
}

/** The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out. */
interface BetaManagedAgentsRetryStatusRetrying {
  type: "retrying";
}

/** This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client. */
interface BetaManagedAgentsRetryStatusExhausted {
  type: "exhausted";
}

/** The session encountered a terminal error and will transition to `terminated` state. */
interface BetaManagedAgentsRetryStatusTerminal {
  type: "terminal";
}
```

### Send Events

- Signature: `client.beta.sessions.events.send(sessionID: string, params: EventSendParams, options?: RequestOptions): BetaManagedAgentsSendSessionEvents`
- Endpoint: `POST /v1/sessions/{session_id}/events`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsSendSessionEvents = await client.beta.sessions.events.send(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  {
    events: [
      { content: [{ text: "Where is my order #1234?", type: "text" }], type: "user.message" }
    ]
  }
);

console.log(betaManagedAgentsSendSessionEvents.data);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsSendSessionEvents = await client.beta.sessions.events.send(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  {
    events: [
      { content: [{ text: "Where is my order #1234?", type: "text" }], type: "user.message" }
    ]
  }
);

console.log(betaManagedAgentsSendSessionEvents.data);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsSendSessionEvents = await client.beta.sessions.events.send(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  {
    events: [
      { content: [{ text: "Where is my order #1234?", type: "text" }], type: "user.message" }
    ]
  }
);

console.log(betaManagedAgentsSendSessionEvents.data);
```

#### Example response (200)

```json
{
  "data": [
    {
      "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
      "content": [
        {
          "text": "Where is my order #1234?",
          "type": "text"
        }
      ],
      "type": "user.message",
      "processed_at": "2026-03-15T10:00:00Z"
    }
  ]
}
```

#### Parameters

```ts
sessionID: string; // path parameter

interface EventSendParams {
  /** Events to send to the `session`. */
  events: Array<BetaManagedAgentsEventParams>;
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** Events that were successfully sent to the session. */
interface BetaManagedAgentsSendSessionEvents {
  /** Sent events */
  data?: Array<BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | BetaManagedAgentsUserCustomToolResultEvent | BetaManagedAgentsUserDefineOutcomeEvent | BetaManagedAgentsUserToolResultEvent | BetaManagedAgentsSystemMessageEvent>;
}
```

#### Types

```ts
type BetaManagedAgentsEventParams = BetaManagedAgentsUserMessageEventParams | BetaManagedAgentsUserInterruptEventParams | BetaManagedAgentsUserToolConfirmationEventParams | BetaManagedAgentsUserCustomToolResultEventParams | BetaManagedAgentsUserDefineOutcomeEventParams | BetaManagedAgentsUserToolResultEventParams | BetaManagedAgentsSystemMessageEventParams;

/** Parameters for sending an interrupt to pause the agent. */
interface BetaManagedAgentsUserInterruptEventParams {
  type: "user.interrupt";
  /** If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread. */
  session_thread_id?: string | null;
}

/** Parameters for confirming or denying a tool execution request. */
interface BetaManagedAgentsUserToolConfirmationEventParams {
  type: "user.tool_confirmation";
  /** The confirmation result: 'allow' or 'deny'. */
  result: "allow" | "deny";
  /** The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=typescript#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never. */
  tool_use_id: string; // minLength: 1, maxLength: 128
  /** Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'. */
  deny_message?: string | null; // maxLength: 10000
}

/** Parameters for providing the result of a custom tool execution. */
interface BetaManagedAgentsUserCustomToolResultEventParams {
  type: "user.custom_tool_result";
  /** The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=typescript#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never. */
  custom_tool_use_id: string; // minLength: 1, maxLength: 128
  /** The result content returned by the tool. */
  content?: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock>;
  /** Whether the tool execution resulted in an error. */
  is_error?: boolean | null;
}

/** Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server. */
interface BetaManagedAgentsUserToolResultEventParams {
  type: "user.tool_result";
  /** The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=typescript#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it. */
  tool_use_id: string; // minLength: 1, maxLength: 128
  /** The result content returned by the tool. */
  content?: Array<BetaManagedAgentsTextBlock | BetaManagedAgentsImageBlock | BetaManagedAgentsDocumentBlock | BetaManagedAgentsSearchResultBlock>;
  /** Whether the tool execution resulted in an error. */
  is_error?: boolean | null;
}

/** Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages. */
interface BetaManagedAgentsSystemMessageEventParams {
  type: "system.message";
  /** System content blocks to append. Text-only. */
  content: Array<BetaManagedAgentsSystemContentBlock>;
}
```

### Stream Events

- Signature: `client.beta.sessions.events.stream(sessionID: string, params?: EventStreamParams, options?: RequestOptions): Stream<BetaManagedAgentsStreamSessionEvents>`
- Endpoint: `GET /v1/sessions/{session_id}/events/stream`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const stream = await client.beta.sessions.events.stream("sesn_011CZkZAtmR3yMPDzynEDxu7");
for await (const betaManagedAgentsStreamSessionEvents of stream) {
  console.log(betaManagedAgentsStreamSessionEvents);
}
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const stream = await client.beta.sessions.events.stream("sesn_011CZkZAtmR3yMPDzynEDxu7");
for await (const betaManagedAgentsStreamSessionEvents of stream) {
  console.log(betaManagedAgentsStreamSessionEvents);
}
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const stream = await client.beta.sessions.events.stream("sesn_011CZkZAtmR3yMPDzynEDxu7");
for await (const betaManagedAgentsStreamSessionEvents of stream) {
  console.log(betaManagedAgentsStreamSessionEvents);
}
```

#### Example response (200)

```json
{
  "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
  "content": [
    {
      "text": "Where is my order #1234?",
      "type": "text"
    }
  ],
  "type": "user.message",
  "processed_at": "2026-03-15T10:00:00Z"
}
```

#### Parameters

```ts
sessionID: string; // path parameter

interface EventStreamParams {
  /** When set, this connection also receives streaming deltas (`event_start`, `event_delta`) while an event is being produced, before the event itself arrives. Deltas are best-effort; when the final event is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no final event — its terminal `span.model_request_end` closes the preview. Accepts one or more event types to preview and may be repeated: `agent.message` streams `content_delta` fragments; `agent.thinking` is start-only — a signal that the agent has begun extended thinking, concluded by the `agent.thinking` event itself. Only previews of the requested event types are sent. */
  event_deltas?: Array<BetaManagedAgentsDeltaType>; // query parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** Server-sent event in the session stream. */
type BetaManagedAgentsStreamSessionEvents = BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | BetaManagedAgentsUserCustomToolResultEvent | BetaManagedAgentsAgentCustomToolUseEvent | BetaManagedAgentsAgentMessageEvent | BetaManagedAgentsAgentThinkingEvent | BetaManagedAgentsAgentMCPToolUseEvent | BetaManagedAgentsAgentMCPToolResultEvent | BetaManagedAgentsAgentToolUseEvent | BetaManagedAgentsAgentToolResultEvent | BetaManagedAgentsAgentThreadMessageReceivedEvent | BetaManagedAgentsAgentThreadMessageSentEvent | BetaManagedAgentsAgentThreadContextCompactedEvent | BetaManagedAgentsSessionErrorEvent | BetaManagedAgentsSessionStatusRescheduledEvent | BetaManagedAgentsSessionStatusRunningEvent | BetaManagedAgentsSessionStatusIdleEvent | BetaManagedAgentsSessionStatusTerminatedEvent | BetaManagedAgentsSessionThreadCreatedEvent | BetaManagedAgentsSpanOutcomeEvaluationStartEvent | BetaManagedAgentsSpanOutcomeEvaluationEndEvent | BetaManagedAgentsSpanModelRequestStartEvent | BetaManagedAgentsSpanModelRequestEndEvent | BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent | BetaManagedAgentsUserDefineOutcomeEvent | BetaManagedAgentsSessionDeletedEvent | BetaManagedAgentsSessionThreadStatusRunningEvent | BetaManagedAgentsSessionThreadStatusIdleEvent | BetaManagedAgentsSessionThreadStatusTerminatedEvent | BetaManagedAgentsUserToolResultEvent | BetaManagedAgentsSessionThreadStatusRescheduledEvent | BetaManagedAgentsSessionUpdatedEvent | BetaManagedAgentsStartEvent | BetaManagedAgentsDeltaEvent | BetaManagedAgentsSystemMessageEvent | BetaManagedAgentsSessionUsageEvent | BetaManagedAgentsWorkflowRunCreatedEvent | BetaManagedAgentsWorkflowRunStatusEndedEvent | BetaManagedAgentsWorkflowRunPhaseStartedEvent | BetaManagedAgentsWorkflowRunPhaseEndedEvent | BetaManagedAgentsWorkflowRunStatusRunningEvent | BetaManagedAgentsWorkflowRunStatusIdleEvent | BetaManagedAgentsWorkflowRunErrorEvent;
```

#### Types

```ts
type BetaManagedAgentsDeltaType = "agent.message" | "agent.thinking";

/** Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history. */
interface BetaManagedAgentsStartEvent {
  type: "event_start";
  /** The previewed event's type and id. The event type determines which delta types the preview's event_delta events carry: agent.message events stream content_delta fragments; agent.thinking previews are start-only — no deltas follow, and the buffered agent.thinking with the same id concludes them. */
  event: BetaManagedAgentsStartEventPreview;
}

/** An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history. */
interface BetaManagedAgentsDeltaEvent {
  type: "event_delta";
  /** One fragment of the previewed event. The delta type is named for the previewed event's field it streams into: agent.message events stream content_delta fragments, each a partial element of the content array. */
  delta: BetaManagedAgentsDeltaContent;
  /** The id of the event being previewed. Matches event.id on the corresponding event_start and the buffered event that reconciles the preview. */
  event_id: string;
}

interface BetaManagedAgentsDeltaContent {
  type: "content_delta";
  /** A partial element of the content array at index, typed like the element itself — the same shape the buffered agent.message carries in content. */
  content: BetaManagedAgentsTextBlock;
  /** Which entry in the previewed event's content array this fragment lands in. Insert content as that entry when the index is new; append to the existing entry otherwise. */
  index?: number;
}

type BetaManagedAgentsStartEventPreview = BetaManagedAgentsAgentMessagePreview | BetaManagedAgentsAgentThinkingPreview;

interface BetaManagedAgentsAgentMessagePreview {
  type: "agent.message";
  /** The id the buffered agent.message will carry if it is emitted. Matches the event_id on this preview's event_delta events. */
  id: string;
}

interface BetaManagedAgentsAgentThinkingPreview {
  type: "agent.thinking";
  /** The id the buffered agent.thinking will carry if it is emitted. Start-only — no event_delta events follow. */
  id: string;
}
```

## Sessions › Resources

### Add Session Resource

- Signature: `client.beta.sessions.resources.add(sessionID: string, params: ResourceAddParams, options?: RequestOptions): BetaManagedAgentsFileResource`
- Endpoint: `POST /v1/sessions/{session_id}/resources`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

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

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsFileResource = await client.beta.sessions.resources.add(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  { file_id: "file_011CNha8iCJcU1wXNR6q4V8w", type: "file" }
);

console.log(betaManagedAgentsFileResource.id);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsFileResource = await client.beta.sessions.resources.add(
  "sesn_011CZkZAtmR3yMPDzynEDxu7",
  { file_id: "file_011CNha8iCJcU1wXNR6q4V8w", type: "file" }
);

console.log(betaManagedAgentsFileResource.id);
```

#### Example response (200)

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

#### Parameters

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

### List Session Resources

- Signature: `client.beta.sessions.resources.list(sessionID: string, params?: ResourceListParams, options?: RequestOptions): PageCursor<BetaManagedAgentsSessionResource>`
- Endpoint: `GET /v1/sessions/{session_id}/resources`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionResource of client.beta.sessions.resources.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionResource);
}
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionResource of client.beta.sessions.resources.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionResource);
}
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionResource of client.beta.sessions.resources.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionResource);
}
```

#### Example response (200)

```json
{
  "data": [
    {
      "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
      "created_at": "2026-03-15T10:00:00Z",
      "file_id": "file_011CNha8iCJcU1wXNR6q4V8w",
      "mount_path": "/uploads/receipt.pdf",
      "type": "file",
      "updated_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
      "created_at": "2026-03-15T10:00:00Z",
      "mount_path": "/workspace/example-repo",
      "type": "github_repository",
      "updated_at": "2026-03-15T10:00:00Z",
      "url": "https://github.com/example-org/example-repo",
      "checkout": {
        "name": "main",
        "type": "branch"
      }
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```

#### Parameters

```ts
sessionID: string; // path parameter

interface ResourceListParams {
  /** Maximum number of resources to return per page (max 1000). If omitted, returns all resources. */
  limit?: number; // query parameter, format: int32
  /** Opaque cursor from a previous response's `next_page` field. */
  page?: string; // query parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Get Session Resource

- Signature: `client.beta.sessions.resources.retrieve(resourceID: string, params: ResourceRetrieveParams, options?: RequestOptions): ResourceRetrieveResponse`
- Endpoint: `GET /v1/sessions/{session_id}/resources/{resource_id}`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const resource = await client.beta.sessions.resources.retrieve(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(resource);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const resource = await client.beta.sessions.resources.retrieve(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(resource);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const resource = await client.beta.sessions.resources.retrieve(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(resource);
```

#### Example response (200)

```json
{
  "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
  "created_at": "2026-03-15T10:00:00Z",
  "mount_path": "/workspace/example-repo",
  "type": "github_repository",
  "updated_at": "2026-03-15T10:00:00Z",
  "url": "https://github.com/example-org/example-repo",
  "checkout": {
    "name": "main",
    "type": "branch"
  }
}
```

#### Parameters

```ts
resourceID: string; // path parameter

interface ResourceRetrieveParams {
  session_id: string; // path parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** The requested session resource. */
type ResourceRetrieveResponse = BetaManagedAgentsGitHubRepositoryResource | BetaManagedAgentsFileResource | BetaManagedAgentsMemoryStoreResource;
```

### Update Session Resource

- Signature: `client.beta.sessions.resources.update(resourceID: string, params: ResourceUpdateParams, options?: RequestOptions): ResourceUpdateResponse`
- Endpoint: `POST /v1/sessions/{session_id}/resources/{resource_id}`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const resource = await client.beta.sessions.resources.update(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7", authorization_token: "ghp_exampletoken" }
);

console.log(resource);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const resource = await client.beta.sessions.resources.update(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7", authorization_token: "ghp_exampletoken" }
);

console.log(resource);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const resource = await client.beta.sessions.resources.update(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7", authorization_token: "ghp_exampletoken" }
);

console.log(resource);
```

#### Example response (200)

```json
{
  "id": "sesrsc_011CZkZCKr6eXym1gWMPdQiu",
  "created_at": "2026-03-15T10:00:00Z",
  "mount_path": "/workspace/example-repo",
  "type": "github_repository",
  "updated_at": "2026-03-15T10:00:00Z",
  "url": "https://github.com/example-org/example-repo",
  "checkout": {
    "name": "main",
    "type": "branch"
  }
}
```

#### Parameters

```ts
resourceID: string; // path parameter

interface ResourceUpdateParams {
  session_id: string; // path parameter
  /** New authorization token for the resource. Currently only `github_repository` resources support token rotation. */
  authorization_token: string; // minLength: 1, maxLength: 4096
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** The updated session resource. */
type ResourceUpdateResponse = BetaManagedAgentsGitHubRepositoryResource | BetaManagedAgentsFileResource | BetaManagedAgentsMemoryStoreResource;
```

### Delete Session Resource

- Signature: `client.beta.sessions.resources.delete(resourceID: string, params: ResourceDeleteParams, options?: RequestOptions): BetaManagedAgentsDeleteSessionResource`
- Endpoint: `DELETE /v1/sessions/{session_id}/resources/{resource_id}`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsDeleteSessionResource = await client.beta.sessions.resources.delete(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsDeleteSessionResource.id);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsDeleteSessionResource = await client.beta.sessions.resources.delete(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsDeleteSessionResource.id);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsDeleteSessionResource = await client.beta.sessions.resources.delete(
  "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsDeleteSessionResource.id);
```

#### Example response (200)

```json
{
  "id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  "session_resource_id": "sesrsc_011CZkZBJq5dWxk9fVLNcPht",
  "type": "session_resource_deleted"
}
```

#### Parameters

```ts
resourceID: string; // path parameter

interface ResourceDeleteParams {
  session_id: string; // path parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** Confirmation of resource deletion. */
interface BetaManagedAgentsDeleteSessionResource {
  type: "session_resource_deleted";
  /** ID of the deleted session resource. */
  session_resource_id: string;
  /** @deprecated Use `session_resource_id` instead; `id` always has the same value. */
  id: string;
}
```

## Sessions › Threads

### List Session Threads

- Signature: `client.beta.sessions.threads.list(sessionID: string, params?: ThreadListParams, options?: RequestOptions): PageCursor<BetaManagedAgentsSessionThread>`
- Endpoint: `GET /v1/sessions/{session_id}/threads`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionThread of client.beta.sessions.threads.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionThread.id);
}
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionThread of client.beta.sessions.threads.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionThread.id);
}
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionThread of client.beta.sessions.threads.list(
  "sesn_011CZkZAtmR3yMPDzynEDxu7"
)) {
  console.log(betaManagedAgentsSessionThread.id);
}
```

#### Example response (200)

```json
{
  "data": [
    {
      "id": "sthr_011CZkZVWa6oJjw1rgXZpnBt",
      "agent": {
        "id": "agent_011CZkYqphY8vELVzwCUpqiQ",
        "description": "A focused research subagent.",
        "execution_identity": {
          "type": "service_account"
        },
        "mcp_servers": [],
        "model": {
          "id": "claude-opus-5-5",
          "effort": {
            "type": "low"
          },
          "inference_geo": "inference_geo",
          "speed": "standard"
        },
        "name": "Researcher",
        "skills": [],
        "system": "You are a research subagent that gathers and summarises sources for the coordinating agent.",
        "tools": [
          {
            "configs": [],
            "default_config": {
              "enabled": true,
              "permission_policy": {
                "type": "always_ask"
              }
            },
            "type": "agent_toolset_20260401"
          }
        ],
        "type": "agent",
        "version": 1
      },
      "archived_at": null,
      "created_at": "2026-03-15T10:00:00Z",
      "parent_thread_id": null,
      "session_id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
      "stats": {
        "active_seconds": 0,
        "duration_seconds": 0,
        "startup_seconds": 0
      },
      "status": "idle",
      "type": "session_thread",
      "updated_at": "2026-03-15T10:00:00Z",
      "usage": {
        "active_seconds": 0,
        "cache_creation": {
          "ephemeral_1h_input_tokens": 0,
          "ephemeral_5m_input_tokens": 0
        },
        "cache_read_input_tokens": 0,
        "input_tokens": 0,
        "list_cost": {
          "amount": "2500",
          "currency": "USD"
        },
        "output_tokens": 0,
        "server_tool_use": {
          "web_fetch_requests": 0,
          "web_search_requests": 3
        }
      },
      "workflow_run_id": null
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```

#### Parameters

```ts
sessionID: string; // path parameter

interface ThreadListParams {
  /** Maximum results per page. Defaults to 1000. */
  limit?: number; // query parameter, format: int32
  /** Opaque pagination cursor from a previous response's `next_page`. Forward-only. */
  page?: string; // query parameter
  /** Return only threads that have one of these statuses. Repeat the parameter to give more than one status. Leave it out to return threads of every status. */
  statuses?: Array<BetaManagedAgentsSessionThreadStatus>; // query parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** An execution thread within a `session`. Each session has one primary thread plus zero or more child threads. */
interface BetaManagedAgentsSessionThread {
  type: "session_thread";
  /** Unique identifier for this thread. */
  id: string;
  /** Resolved agent definition for this thread. Snapshot of the agent at thread creation time. */
  agent: BetaManagedAgentsSessionThreadAgent | BetaManagedAgentsAdvisor | BetaManagedAgentsInlineAgent;
  /** When the thread was archived. Null if not archived. */
  archived_at: string | null; // format: date-time
  /** When the thread was created. */
  created_at: string; // format: date-time
  /** Parent thread that spawned this thread. Null for the primary thread. */
  parent_thread_id: string | null;
  /** The session this thread belongs to. */
  session_id: string;
  /** Timing statistics for this thread. Null until the thread's first status transition. */
  stats: BetaManagedAgentsSessionThreadStats | null;
  /** Current execution status of the thread. */
  status: BetaManagedAgentsSessionThreadStatus;
  /** When the thread was last updated. */
  updated_at: string; // format: date-time
  /** Cumulative token usage for this thread. Null until the thread's first idle transition. */
  usage: BetaManagedAgentsSessionThreadUsage | null;
  /** Identifier of the workflow run that created the thread, or `null` for any other thread. */
  workflow_run_id: string | null;
}
```

#### Types

```ts
type BetaManagedAgentsSessionThreadStatus = "running" | "idle" | "rescheduling" | "terminated";

/** An agent that has no Agent resource, and so no `id` or `version`. It is defined inline, in a workflow run's plan or when a session thread is spawned, and is not saved. */
interface BetaManagedAgentsInlineAgent {
  type: "inline";
  description: string | null;
  /** The session's execution principal. */
  execution_identity: BetaManagedAgentsExecutionIdentity;
  mcp_servers: Array<BetaManagedAgentsMCPServerURLDefinition>;
  /** Model identifier and configuration. */
  model: BetaManagedAgentsModelConfig;
  /** The name that the agent's definition gave, or one that the server assigned. */
  name: string;
  skills: Array<BetaManagedAgentsAnthropicSkill | BetaManagedAgentsCustomSkill>;
  system: string | null;
  tools: Array<BetaManagedAgentsAgentToolset20260401 | BetaManagedAgentsMCPToolset | BetaManagedAgentsCustomTool>;
}

interface BetaManagedAgentsSessionThreadStats {
  /** Cumulative time in seconds the thread spent actively running. Excludes idle time. */
  active_seconds?: number; // format: double
  /** Elapsed time since thread creation in seconds. For archived threads, frozen at the final update. */
  duration_seconds?: number; // format: double
  /** Time in seconds for the thread to begin running. Zero for child threads, which start immediately. */
  startup_seconds?: number; // format: double
}

interface BetaManagedAgentsSessionThreadUsage {
  /** Cumulative time in seconds this thread spent in running status. Equal to `stats.active_seconds`; surfaced here so a thread's usage carries every quantity its cost is priced on. */
  active_seconds?: number; // format: double
  /** Tokens used to create prompt cache entries, broken down by cache TTL. */
  cache_creation?: BetaManagedAgentsCacheCreationUsage;
  /** Total tokens read from prompt cache. */
  cache_read_input_tokens?: number; // format: int64
  /** Total input tokens consumed across all turns. */
  input_tokens?: number; // format: int64
  /** Cumulative list cost of this thread across all turns, priced at public list rates. Absent until cost tracking is available for the thread. Each figure is rounded to the nearest cent independently and the session's aggregate `usage.list_cost` additionally includes session runtime, so per-thread costs do not sum exactly to the session figure; the session figure is authoritative and is what a budget is enforced against. */
  list_cost?: BetaMonetaryAmount | null;
  /** Total output tokens generated across all turns. */
  output_tokens?: number; // format: int64
  /** Cumulative server-executed tool usage across all turns of this thread. Absent until server-tool tracking is available for the thread. */
  server_tool_use?: BetaManagedAgentsServerToolUsage | null;
}
```

### Get Session Thread

- Signature: `client.beta.sessions.threads.retrieve(threadID: string, params: ThreadRetrieveParams, options?: RequestOptions): BetaManagedAgentsSessionThread`
- Endpoint: `GET /v1/sessions/{session_id}/threads/{thread_id}`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsSessionThread = await client.beta.sessions.threads.retrieve(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsSessionThread.id);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsSessionThread = await client.beta.sessions.threads.retrieve(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsSessionThread.id);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsSessionThread = await client.beta.sessions.threads.retrieve(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsSessionThread.id);
```

#### Example response (200)

```json
{
  "id": "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  "agent": {
    "id": "agent_011CZkYqphY8vELVzwCUpqiQ",
    "description": "A focused research subagent.",
    "execution_identity": {
      "type": "service_account"
    },
    "mcp_servers": [],
    "model": {
      "id": "claude-opus-5-5",
      "effort": {
        "type": "low"
      },
      "inference_geo": "inference_geo",
      "speed": "standard"
    },
    "name": "Researcher",
    "skills": [],
    "system": "You are a research subagent that gathers and summarises sources for the coordinating agent.",
    "tools": [
      {
        "configs": [],
        "default_config": {
          "enabled": true,
          "permission_policy": {
            "type": "always_ask"
          }
        },
        "type": "agent_toolset_20260401"
      }
    ],
    "type": "agent",
    "version": 1
  },
  "archived_at": null,
  "created_at": "2026-03-15T10:00:00Z",
  "parent_thread_id": null,
  "session_id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
  "stats": {
    "active_seconds": 0,
    "duration_seconds": 0,
    "startup_seconds": 0
  },
  "status": "idle",
  "type": "session_thread",
  "updated_at": "2026-03-15T10:00:00Z",
  "usage": {
    "active_seconds": 0,
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_read_input_tokens": 0,
    "input_tokens": 0,
    "list_cost": {
      "amount": "2500",
      "currency": "USD"
    },
    "output_tokens": 0,
    "server_tool_use": {
      "web_fetch_requests": 0,
      "web_search_requests": 3
    }
  },
  "workflow_run_id": null
}
```

#### Parameters

```ts
threadID: string; // path parameter

interface ThreadRetrieveParams {
  session_id: string; // path parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Archive Session Thread

- Signature: `client.beta.sessions.threads.archive(threadID: string, params: ThreadArchiveParams, options?: RequestOptions): BetaManagedAgentsSessionThread`
- Endpoint: `POST /v1/sessions/{session_id}/threads/{thread_id}/archive`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaManagedAgentsSessionThread = await client.beta.sessions.threads.archive(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsSessionThread.id);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaManagedAgentsSessionThread = await client.beta.sessions.threads.archive(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsSessionThread.id);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaManagedAgentsSessionThread = await client.beta.sessions.threads.archive(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);

console.log(betaManagedAgentsSessionThread.id);
```

#### Example response (200)

```json
{
  "id": "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  "agent": {
    "id": "agent_011CZkYqphY8vELVzwCUpqiQ",
    "description": "A focused research subagent.",
    "execution_identity": {
      "type": "service_account"
    },
    "mcp_servers": [],
    "model": {
      "id": "claude-opus-5-5",
      "effort": {
        "type": "low"
      },
      "inference_geo": "inference_geo",
      "speed": "standard"
    },
    "name": "Researcher",
    "skills": [],
    "system": "You are a research subagent that gathers and summarises sources for the coordinating agent.",
    "tools": [
      {
        "configs": [],
        "default_config": {
          "enabled": true,
          "permission_policy": {
            "type": "always_ask"
          }
        },
        "type": "agent_toolset_20260401"
      }
    ],
    "type": "agent",
    "version": 1
  },
  "archived_at": null,
  "created_at": "2026-03-15T10:00:00Z",
  "parent_thread_id": null,
  "session_id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
  "stats": {
    "active_seconds": 0,
    "duration_seconds": 0,
    "startup_seconds": 0
  },
  "status": "idle",
  "type": "session_thread",
  "updated_at": "2026-03-15T10:00:00Z",
  "usage": {
    "active_seconds": 0,
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_read_input_tokens": 0,
    "input_tokens": 0,
    "list_cost": {
      "amount": "2500",
      "currency": "USD"
    },
    "output_tokens": 0,
    "server_tool_use": {
      "web_fetch_requests": 0,
      "web_search_requests": 3
    }
  },
  "workflow_run_id": null
}
```

#### Parameters

```ts
threadID: string; // path parameter

interface ThreadArchiveParams {
  session_id: string; // path parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Sessions › Threads › Events

### List Session Thread Events

- Signature: `client.beta.sessions.threads.events.list(threadID: string, params: EventListParams, options?: RequestOptions): PageCursor<BetaManagedAgentsSessionEvent>`
- Endpoint: `GET /v1/sessions/{session_id}/threads/{thread_id}/events`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionEvent of client.beta.sessions.threads.events.list(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
)) {
  console.log(betaManagedAgentsSessionEvent);
}
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionEvent of client.beta.sessions.threads.events.list(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
)) {
  console.log(betaManagedAgentsSessionEvent);
}
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaManagedAgentsSessionEvent of client.beta.sessions.threads.events.list(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
)) {
  console.log(betaManagedAgentsSessionEvent);
}
```

#### Example response (200)

```json
{
  "data": [
    {
      "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
      "content": [
        {
          "text": "Where is my order #1234?",
          "type": "text"
        }
      ],
      "type": "user.message",
      "processed_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sevt_011CZkZHPq1jCdq5mbRTjiVn",
      "content": [
        {
          "text": "Let me look up order #1234 for you.",
          "type": "text"
        }
      ],
      "processed_at": "2026-03-15T10:00:00Z",
      "type": "agent.message"
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```

#### Parameters

```ts
threadID: string; // path parameter

interface EventListParams {
  session_id: string; // path parameter
  limit?: number; // query parameter, format: int32
  page?: string; // query parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Stream Session Thread Events

- Signature: `client.beta.sessions.threads.events.stream(threadID: string, params: EventStreamParams, options?: RequestOptions): Stream<BetaManagedAgentsStreamSessionThreadEvents>`
- Endpoint: `GET /v1/sessions/{session_id}/threads/{thread_id}/stream`
- Beta header: `anthropic-beta: managed-agents-2026-04-01`

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const stream = await client.beta.sessions.threads.events.stream(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);
for await (const betaManagedAgentsStreamSessionThreadEvents of stream) {
  console.log(betaManagedAgentsStreamSessionThreadEvents);
}
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const stream = await client.beta.sessions.threads.events.stream(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);
for await (const betaManagedAgentsStreamSessionThreadEvents of stream) {
  console.log(betaManagedAgentsStreamSessionThreadEvents);
}
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const stream = await client.beta.sessions.threads.events.stream(
  "sthr_011CZkZVWa6oJjw1rgXZpnBt",
  { session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7" }
);
for await (const betaManagedAgentsStreamSessionThreadEvents of stream) {
  console.log(betaManagedAgentsStreamSessionThreadEvents);
}
```

#### Example response (200)

```json
{
  "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
  "content": [
    {
      "text": "Where is my order #1234?",
      "type": "text"
    }
  ],
  "type": "user.message",
  "processed_at": "2026-03-15T10:00:00Z"
}
```

#### Parameters

```ts
threadID: string; // path parameter

interface EventStreamParams {
  session_id: string; // path parameter
  /** When set, this connection also receives streaming deltas (`event_start`, `event_delta`) while an event is being produced, before the event itself arrives. Deltas are best-effort; when the final event is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no final event — its terminal `span.model_request_end` closes the preview. Accepts one or more event types to preview and may be repeated: `agent.message` streams `content_delta` fragments; `agent.thinking` is start-only — a signal that the agent has begun extended thinking, concluded by the `agent.thinking` event itself. Only previews of the requested event types are sent. */
  event_deltas?: Array<BetaManagedAgentsDeltaType>; // query parameter
  /** This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** Server-sent event in a single thread's stream. */
type BetaManagedAgentsStreamSessionThreadEvents = BetaManagedAgentsUserMessageEvent | BetaManagedAgentsUserInterruptEvent | BetaManagedAgentsUserToolConfirmationEvent | BetaManagedAgentsUserCustomToolResultEvent | BetaManagedAgentsAgentCustomToolUseEvent | BetaManagedAgentsAgentMessageEvent | BetaManagedAgentsAgentThinkingEvent | BetaManagedAgentsAgentMCPToolUseEvent | BetaManagedAgentsAgentMCPToolResultEvent | BetaManagedAgentsAgentToolUseEvent | BetaManagedAgentsAgentToolResultEvent | BetaManagedAgentsAgentThreadMessageReceivedEvent | BetaManagedAgentsAgentThreadMessageSentEvent | BetaManagedAgentsAgentThreadContextCompactedEvent | BetaManagedAgentsSessionErrorEvent | BetaManagedAgentsSessionStatusRescheduledEvent | BetaManagedAgentsSessionStatusRunningEvent | BetaManagedAgentsSessionStatusIdleEvent | BetaManagedAgentsSessionStatusTerminatedEvent | BetaManagedAgentsSessionThreadCreatedEvent | BetaManagedAgentsSpanOutcomeEvaluationStartEvent | BetaManagedAgentsSpanOutcomeEvaluationEndEvent | BetaManagedAgentsSpanModelRequestStartEvent | BetaManagedAgentsSpanModelRequestEndEvent | BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent | BetaManagedAgentsUserDefineOutcomeEvent | BetaManagedAgentsSessionDeletedEvent | BetaManagedAgentsSessionThreadStatusRunningEvent | BetaManagedAgentsSessionThreadStatusIdleEvent | BetaManagedAgentsSessionThreadStatusTerminatedEvent | BetaManagedAgentsUserToolResultEvent | BetaManagedAgentsSessionThreadStatusRescheduledEvent | BetaManagedAgentsSessionUpdatedEvent | BetaManagedAgentsStartEvent | BetaManagedAgentsDeltaEvent | BetaManagedAgentsSystemMessageEvent | BetaManagedAgentsSessionUsageEvent | BetaManagedAgentsWorkflowRunCreatedEvent | BetaManagedAgentsWorkflowRunStatusEndedEvent | BetaManagedAgentsWorkflowRunPhaseStartedEvent | BetaManagedAgentsWorkflowRunPhaseEndedEvent | BetaManagedAgentsWorkflowRunStatusRunningEvent | BetaManagedAgentsWorkflowRunStatusIdleEvent | BetaManagedAgentsWorkflowRunErrorEvent;
```

## Types

```ts
/** Platform advisor roster entry: a model the session's primary thread may consult mid-turn. At most one per roster; the entry occupies the roster name `anthropic.advisor`. */
interface BetaManagedAgentsAdvisorParams {
  type: "advisor";
  /** A Claude model id. The model must be permitted as an advisor for this agent's model. */
  model: string; // minLength: 1, maxLength: 256
}

/** Resolved multiagent orchestration configuration as returned in API responses. */
type BetaManagedAgentsMultiagent = BetaManagedAgentsMultiagentCoordinator | BetaManagedAgentsMultiagent20261001;

/** Multiagent orchestration configuration. */
type BetaManagedAgentsMultiagentParams = BetaManagedAgentsMultiagentCoordinatorParams | BetaManagedAgentsMultiagent20261001Params;

/** An entry in a multiagent roster: an agent ID string, a versioned agent reference, or `self`. */
type BetaManagedAgentsMultiagentRosterEntryParams = string | BetaManagedAgentsAgentParams | BetaManagedAgentsMultiagentSelfParams | BetaManagedAgentsAdvisorParams;

/** Resolved coordinator topology with a concrete agent roster. */
interface BetaManagedAgentsMultiagentCoordinator {
  type: "coordinator";
  /** Agents the coordinator may spawn as session threads, each resolved to a specific version. */
  agents: Array<BetaManagedAgentsAgentReference | BetaManagedAgentsAdvisor>;
}

/** Resolved multiagent configuration with three members, each enabled or disabled on its own. */
interface BetaManagedAgentsMultiagent20261001 {
  type: "multiagent_20261001";
  /** Whether the session's primary thread can consult an advisor model. */
  advisor: BetaManagedAgentsMultiagentAdvisor;
  /** Whether the agent can spawn session threads. */
  subagents: BetaManagedAgentsMultiagentSubagents;
  /** Whether the agent can start workflow runs. */
  workflows: BetaManagedAgentsMultiagentWorkflows;
}

/** A resolved agent reference with a concrete version. */
interface BetaManagedAgentsAgentReference {
  type: "agent";
  id: string;
  version: number; // format: int32
}

type BetaManagedAgentsMultiagentSubagents = BetaManagedAgentsMultiagentSubagentsEnabled | BetaManagedAgentsMultiagentSubagentsDisabled;

type BetaManagedAgentsMultiagentWorkflows = BetaManagedAgentsMultiagentWorkflowsEnabled | BetaManagedAgentsMultiagentWorkflowsDisabled;

/** The agent can spawn session threads. */
interface BetaManagedAgentsMultiagentSubagentsEnabled {
  type: "enabled";
  /** Whether the agent can define inline agents, which are not saved, when it spawns session threads. */
  inline_agents: BetaManagedAgentsMultiagentInlineAgents;
  /** Predefined agents, which are saved agents that this agent can spawn as session threads, each resolved to a specific version. */
  predefined_agents: Array<BetaManagedAgentsAgentReference>;
}

/** The agent can start workflow runs. */
interface BetaManagedAgentsMultiagentWorkflowsEnabled {
  type: "enabled";
  /** Whether a run's plan can define inline agents, which are not saved. */
  inline_agents: BetaManagedAgentsMultiagentInlineAgents;
  /** Predefined agents, which are saved agents that a run's plan can use, each resolved to a specific version. */
  predefined_agents: Array<BetaManagedAgentsAgentReference>;
}

/** Recommendation: use `multiagent_20261001` instead of `coordinator`. A coordinator topology: the session's primary thread orchestrates work by spawning session threads, each running an agent drawn from the `agents` roster. */
interface BetaManagedAgentsMultiagentCoordinatorParams {
  type: "coordinator";
  /** Agents the coordinator may spawn as session threads. 1–20 entries. Each entry is an agent ID string, a versioned `{"type":"agent","id","version"}` reference, or `{"type":"self"}` to allow recursive self-invocation. Entries must reference distinct agents (after resolving `self` and string forms); at most one `self`. Referenced agents must exist, must not be archived, and must not themselves have `multiagent` set (depth limit 1). */
  agents: Array<BetaManagedAgentsMultiagentRosterEntryParams>;
}

/** Multiagent configuration with three members, each enabled or disabled on its own. On an update, if the agent's stored `multiagent` also has type `multiagent_20261001`, this configuration is merged into the stored one, level by level, instead of replacing it. A key that the update omits keeps its stored value. A key sent as null takes its default, on create as well, so `"workflows": null` enables workflows. An object sent with a `type` other than the stored one replaces the stored object, and the keys that it omits take their defaults. A `predefined_agents` list that is sent replaces the stored list. Every object that is sent needs its `type`, and an enabled `advisor` needs its `model`. Other validation applies to the merged result. */
interface BetaManagedAgentsMultiagent20261001Params {
  type: "multiagent_20261001";
  /** Whether the session's primary thread can consult an advisor model. Defaults to disabled. */
  advisor?: BetaManagedAgentsMultiagentAdvisorParams | null;
  /** Whether the agent can spawn session threads. Defaults to enabled. */
  subagents?: BetaManagedAgentsMultiagentSubagentsParams | null;
  /** Whether the agent can start workflow runs. Defaults to enabled. */
  workflows?: BetaManagedAgentsMultiagentWorkflowsParams | null;
}

type BetaManagedAgentsMultiagentAdvisorParams = BetaManagedAgentsMultiagentAdvisorEnabledParams | BetaManagedAgentsMultiagentAdvisorDisabledParams;

type BetaManagedAgentsMultiagentSubagentsParams = BetaManagedAgentsMultiagentSubagentsEnabledParams | BetaManagedAgentsMultiagentSubagentsDisabledParams;

type BetaManagedAgentsMultiagentWorkflowsParams = BetaManagedAgentsMultiagentWorkflowsEnabledParams | BetaManagedAgentsMultiagentWorkflowsDisabledParams;

/** The session's primary thread can consult `model` mid-turn. */
interface BetaManagedAgentsMultiagentAdvisorEnabledParams {
  type: "enabled";
  /** A Claude model id. The model must be permitted as an advisor for this agent's model. */
  model: string; // minLength: 1, maxLength: 256
}

/** The agent has no advisor. */
interface BetaManagedAgentsMultiagentAdvisorDisabledParams {
  type: "disabled";
}

/** The agent can start workflow runs. Each run follows a plan, a program that the agent writes. A plan can use predefined agents, which are the saved agents in `predefined_agents`, and inline agents, which it defines itself and which are not saved. If `inline_agents` is disabled, `predefined_agents` must name at least one agent. */
interface BetaManagedAgentsMultiagentWorkflowsEnabledParams {
  type: "enabled";
  /** Whether a run's plan can define inline agents. Defaults to enabled. */
  inline_agents?: BetaManagedAgentsMultiagentInlineAgentsParams | null;
  /** Predefined agents that a run's plan can use. At most 20. Defaults to null. Null and an empty list both mean no predefined agents. This list is separate from `subagents.predefined_agents`, and an agent in one list is not added to the other. */
  predefined_agents?: Array<BetaManagedAgentsMultiagentPredefinedAgentParams> | null;
}

/** The agent cannot start workflow runs. */
interface BetaManagedAgentsMultiagentWorkflowsDisabledParams {
  type: "disabled";
}

/** The agent can spawn session threads. Each thread runs a predefined agent, which is a saved agent in `predefined_agents`, or an inline agent, which the agent defines when it spawns the thread and which is not saved. If `inline_agents` is disabled, `predefined_agents` must name at least one agent. */
interface BetaManagedAgentsMultiagentSubagentsEnabledParams {
  type: "enabled";
  /** Whether the agent can define inline agents when it spawns session threads. Defaults to enabled. */
  inline_agents?: BetaManagedAgentsMultiagentInlineAgentsParams | null;
  /** Predefined agents that this agent can spawn as session threads. At most 20. Defaults to null. Null and an empty list both mean no predefined agents. This list is separate from `workflows.predefined_agents`, and an agent in one list is not added to the other. */
  predefined_agents?: Array<BetaManagedAgentsMultiagentPredefinedAgentParams> | null;
}

/** The agent cannot spawn session threads. */
interface BetaManagedAgentsMultiagentSubagentsDisabledParams {
  type: "disabled";
}

type BetaManagedAgentsMultiagentInlineAgentsParams = BetaManagedAgentsMultiagentInlineAgentsEnabledParams | BetaManagedAgentsMultiagentInlineAgentsDisabledParams;

type BetaManagedAgentsMultiagentPredefinedAgentParams = string | BetaManagedAgentsAgentParams | BetaManagedAgentsMultiagentSelfParams;

/** Sentinel roster entry meaning "the agent that owns this configuration". Resolved server-side to a concrete agent reference. */
interface BetaManagedAgentsMultiagentSelfParams {
  type: "self";
}

/** The agent can define inline agents. */
interface BetaManagedAgentsMultiagentInlineAgentsEnabledParams {
  type: "enabled";
}

/** The agent cannot define inline agents. */
interface BetaManagedAgentsMultiagentInlineAgentsDisabledParams {
  type: "disabled";
}
```
