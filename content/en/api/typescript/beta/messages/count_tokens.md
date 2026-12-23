---
title: Count tokens in a Message
url: https://platform.claude.com/docs/en/api/typescript/beta/messages/count_tokens
---

# Count tokens in a Message

- Signature: `client.beta.messages.countTokens(params: MessageCountTokensParams, options?: RequestOptions): BetaMessageTokensCount`
- Endpoint: `POST /v1/messages/count_tokens`

Count the number of tokens in a Message.

The Token Count API can be used to count the number of tokens in a Message, including tools, images, and documents, without creating it.

Learn more about token counting in our [user guide](https://platform.claude.com/docs/en/build-with-claude/token-counting?sdk_languages=typescript)

## Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaMessageTokensCount = await client.beta.messages.countTokens({
  messages: [{ content: "Hello, world", role: "user" }],
  model: "claude-opus-5-5"
});

console.log(betaMessageTokensCount.context_management);
```

## Example request (Amazon Bedrock)

```ts
import { AnthropicBedrockMantle } from "@anthropic-ai/bedrock-sdk";

const client = new AnthropicBedrockMantle();

const betaMessageTokensCount = await client.beta.messages.countTokens({
  messages: [{ content: "Hello, world", role: "user" }],
  model: "anthropic.claude-opus-5-5"
});

console.log(betaMessageTokensCount.context_management);
```

## Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaMessageTokensCount = await client.beta.messages.countTokens({
  messages: [{ content: "Hello, world", role: "user" }],
  model: "claude-opus-5-5"
});

console.log(betaMessageTokensCount.context_management);
```

## Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaMessageTokensCount = await client.beta.messages.countTokens({
  messages: [{ content: "Hello, world", role: "user" }],
  model: "claude-opus-5-5"
});

console.log(betaMessageTokensCount.context_management);
```

## Example request (Microsoft Foundry)

```ts
import { AnthropicFoundry } from "@anthropic-ai/foundry-sdk";

const client = new AnthropicFoundry();

const betaMessageTokensCount = await client.beta.messages.countTokens({
  messages: [{ content: "Hello, world", role: "user" }],
  model: "claude-opus-5-5"
});

console.log(betaMessageTokensCount.context_management);
```

## Example request (Google Cloud, Google managed)

```ts
import { AnthropicVertex } from "@anthropic-ai/vertex-sdk";

const client = new AnthropicVertex({ region: "global" });

const betaMessageTokensCount = await client.beta.messages.countTokens({
  messages: [{ content: "Hello, world", role: "user" }],
  model: "claude-opus-5-5"
});

console.log(betaMessageTokensCount.context_management);
```

## Example response (200)

```json
{
  "context_management": {
    "original_input_tokens": 0
  },
  "input_tokens": 2095
}
```

## Parameters

````ts
interface MessageCountTokensParams {
  /**
   * Input messages.
   *
   * Our models are trained to operate on alternating `user` and `assistant` conversational turns. When creating a new `Message`, you specify the prior conversational turns with the `messages` parameter, and the model then generates the next `Message` in the conversation. Consecutive `user` or `assistant` turns in your request will be combined into a single turn.
   *
   * Each input message must be an object with a `role` and `content`. You can specify a single `user`-role message, or you can include multiple `user` and `assistant` messages.
   *
   * If the final message uses the `assistant` role, the response content will continue immediately from the content in that message. This can be used to constrain part of the model's response. This is called prefill. On models that don't support prefill, creating a message that ends with a partial `assistant` response returns a 400 error. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors?sdk_languages=typescript#prefill-not-supported).
   *
   * Example with a single `user` message:
   *
   * ```json
   * [{"role": "user", "content": "Hello, Claude"}]
   * ```
   *
   * Example with multiple conversational turns:
   *
   * ```json
   * [
   *   {"role": "user", "content": "Hello there."},
   *   {"role": "assistant", "content": "Hi, I'm Claude. How can I help you?"},
   *   {"role": "user", "content": "Can you explain LLMs in plain English?"},
   * ]
   * ```
   *
   * Example with a partially-filled response from Claude, for models that support prefill:
   *
   * ```json
   * [
   *   {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
   *   {"role": "assistant", "content": "The best answer is ("},
   * ]
   * ```
   *
   * Each input message `content` may be either a single `string` or an array of content blocks, where each block has a specific `type`. Using a `string` for `content` is shorthand for an array of one content block of type `"text"`. The following input messages are equivalent:
   *
   * ```json
   * {"role": "user", "content": "Hello, Claude"}
   * ```
   *
   * ```json
   * {"role": "user", "content": [{"type": "text", "text": "Hello, Claude"}]}
   * ```
   *
   * See [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages?sdk_languages=typescript).
   *
   * Note that if you want to include a [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=typescript#give-claude-a-role), you can use the top-level `system` parameter.
   *
   * There is a limit of 100,000 messages in a single request.
   */
  messages: Array<BetaMessageParam>;
  /** The model that will complete your prompt. See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options. */
  model: Model;
  /** Declares which organization is billed when this body is sent to `/v1/messages`. Accepted here so that you can count the tokens of the exact body you will send, and otherwise ignored: counting tokens bills nobody, so no user profile is required. */
  billing_policy?: BetaBillingPolicy | null; // beta header: user-profiles-billing-2026-10-01
  /** Top-level cache control automatically applies a cache_control marker to the last cacheable block in the request. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Compaction configuration. When set on `POST /v1/messages`, the request is a compaction request: the conversation in `messages` is summarized and the response holds only the resulting `compaction` block (`stop_reason` `"compaction"`), which later requests send first in `messages` in place of the messages it summarizes. `POST /v1/messages/count_tokens` accepts this parameter and ignores it: the count it returns is for the conversation in `messages` as sent. Cannot be combined with `context_management`. */
  compaction?: BetaCompactionConfig | null; // beta header: compact-2026-09-04
  /** Context management configuration. This allows you to control how Claude manages context across multiple requests, such as whether to clear function results or not. */
  context_management?: BetaContextManagementConfig | null; // beta header: context-management-2025-06-27 or compact-2026-01-12
  /** MCP servers to be utilized in this request */
  mcp_servers?: Array<BetaRequestMCPServerURLDefinition>; // maxItems: 20, beta header: mcp-client-2025-04-04 or mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
  /** Configuration options for the model's output, such as the output format. */
  output_config?: BetaOutputConfig;
  /** Accepted here so that you can count the request that continues a paused turn. The request must match the paused request in the fields that this endpoint accepts. The block that the token stands for is counted. Counting does not use the token up. */
  resumption?: BetaResumptionParam | null; // beta header: resumption-2026-10-08
  /** The inference speed mode for this request. `"fast"` enables high output-tokens-per-second inference. Some models require the `fast-mode-2026-02-01` beta header when `speed` is `"fast"`. See [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode?sdk_languages=typescript) for which models. */
  speed?: "standard" | "fast" | null;
  /** System prompt. A system prompt is a way of providing context and instructions to Claude, such as specifying a particular goal or role. See our [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=typescript#give-claude-a-role). */
  system?: string | Array<BetaTextBlockParam>;
  /** Configuration for Claude's thinking. With `{"type": "adaptive"}`, Claude decides when and how much to think. With `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of at least 1,024. Thinking tokens count toward your `max_tokens` limit. Which `type` values are accepted, and what happens when you omit `thinking`, depend on the model. See [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=typescript#configuring-thinking) for each model's behavior. */
  thinking?: BetaThinkingConfigParam;
  /** How the model should use the provided tools. The model can use a specific tool, any available tool, decide by itself, or not use tools at all. */
  tool_choice?: BetaToolChoice;
  /**
   * Definitions of tools that the model may use.
   *
   * If you include `tools` in your API request, the model may return `tool_use` content blocks that represent the model's use of those tools. You can then run those tools using the tool input generated by the model and then optionally return results back to the model using `tool_result` content blocks.
   *
   * There are two types of tools: **client tools** and **server tools**. The behavior described below applies to client tools. For [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools?sdk_languages=typescript), see their individual documentation as each has its own behavior (e.g., the [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool?sdk_languages=typescript)).
   *
   * Each tool definition includes:
   *
   * * `name`: Name of the tool.
   * * `description`: Optional, but strongly-recommended description of the tool.
   * * `input_schema`: [JSON schema](https://json-schema.org/draft/2020-12) for the tool `input` shape that the model will produce in `tool_use` output content blocks.
   *
   * For example, if you defined `tools` as:
   *
   * ```json
   * [
   *   {
   *     "name": "get_stock_price",
   *     "description": "Get the current stock price for a given ticker symbol.",
   *     "input_schema": {
   *       "type": "object",
   *       "properties": {
   *         "ticker": {
   *           "type": "string",
   *           "description": "The stock ticker symbol, e.g. AAPL for Apple Inc."
   *         }
   *       },
   *       "required": ["ticker"]
   *     }
   *   }
   * ]
   * ```
   *
   * And then asked the model "What's the S&P 500 at today?", the model might produce `tool_use` content blocks in the response like this:
   *
   * ```json
   * [
   *   {
   *     "type": "tool_use",
   *     "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
   *     "name": "get_stock_price",
   *     "input": { "ticker": "^GSPC" }
   *   }
   * ]
   * ```
   *
   * You might then run your `get_stock_price` tool with `{"ticker": "^GSPC"}` as an input, and return the following back to the model in a subsequent `user` message:
   *
   * ```json
   * [
   *   {
   *     "type": "tool_result",
   *     "tool_use_id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
   *     "content": "259.75 USD"
   *   }
   * ]
   * ```
   *
   * Tools can be used for workflows that include running client-side tools and functions, or more generally whenever you want the model to produce a particular JSON structure of output.
   *
   * See our [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview?sdk_languages=typescript) for more details.
   * - `BetaToolBash20241022`: beta header: computer-use-2024-10-22
   * - `BetaToolComputerUse20241022`: beta header: computer-use-2024-10-22
   * - `BetaToolComputerUse20250124`: beta header: computer-use-2025-01-24
   * - `BetaToolTextEditor20241022`: beta header: computer-use-2024-10-22
   * - `BetaToolComputerUse20251124`: beta header: computer-use-2025-11-24
   * - `BetaAdvisorTool20260301`: beta header: advisor-tool-2026-03-01
   * - `BetaMCPToolset`: beta header: mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
   */
  tools?: Array<BetaTool | BetaToolBash20241022 | BetaToolBash20250124 | BetaCodeExecutionTool20250522 | BetaCodeExecutionTool20250825 | BetaCodeExecutionTool20260120 | BetaCodeExecutionTool20260521 | BetaBrowserToolset20260801 | BetaToolComputerUse20241022 | BetaMemoryTool20250818 | BetaToolComputerUse20250124 | BetaToolTextEditor20241022 | BetaToolComputerUse20251124 | BetaComputerToolset20260801 | BetaToolTextEditor20250124 | BetaToolTextEditor20250429 | BetaToolTextEditor20250728 | BetaWebSearchTool20250305 | BetaWebFetchTool20250910 | BetaWebSearchTool20260209 | BetaWebFetchTool20260209 | BetaWebFetchTool20260309 | BetaWebSearchTool20260318 | BetaWebFetchTool20260318 | BetaAdvisorTool20260301 | BetaToolSearchToolBm25_20251119 | BetaToolSearchToolRegex20251119 | BetaMCPToolset | BetaWaitTool20261101>;
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** The user profile ID to attribute this request to. Use when acting on behalf of a party other than your organization. */
  user_profile_id?: string; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
  /**
   * A schema to specify Claude's output format in responses. `output_config.format` replaces this parameter. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=typescript)
   * @deprecated Use `output_config.format` instead. This parameter will be removed in a future release.
   */
  output_format?: BetaJSONOutputFormat | null; // beta header: structured-outputs-2025-11-13
}
````

## Returns

```ts
interface BetaMessageTokensCount {
  /** Information about context management applied to the message. */
  context_management: BetaCountTokensContextManagementResponse | null; // beta header: context-management-2025-06-27 or compact-2026-01-12 or compact-2026-09-04
  /** The total number of tokens across the provided list of messages, system prompt, and tools. */
  input_tokens: number;
}
```

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=typescript).

- `AvailableToolsLimitExceededError` (HTTP status 400, error code `available_tools_limit_exceeded`)

  The tools available after a message exceed a limit on their number or their size.

- `ClaudeCodeKeyCreatorNotMemberError` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `CompactionBlockAmbiguousError` (HTTP status 400, error code `compaction_block_ambiguous`)

  `messages` holds more than one `compaction` block with content. Send only the block the conversation returned last.

- `CompactionBlockMisplacedError` (HTTP status 400, error code `compaction_block_misplaced`)

  The `compaction` block is not the first block of the conversation, or is in a `system` message.

- `CompactionContentMismatchError` (HTTP status 400, error code `compaction_content_mismatch`)

  The `compaction` block's `content` differs from the text its `signature` recorded.

- `CompactionNothingToSummarizeError` (HTTP status 400, error code `compaction_nothing_to_summarize`)

  `messages` holds no `user` or `assistant` content to summarize or adopt.

- `CompactionSignatureInvalidError` (HTTP status 400, error code `compaction_signature_invalid`)

  The `compaction` block's `signature` does not verify.

- `CompactionToolChangesMismatchError` (HTTP status 400, error code `compaction_tool_changes_mismatch`)

  The `compaction` block's `tool_changes` differs from what was returned with the block.

- `DocumentTextLimitExceededError` (HTTP status 400, error code `document_text_limit_exceeded`)

  The request's PDFs hold too much text, or its cited documents and web search results could be split into too many sentences. Send less text.

- `BetaMCPServerNameInvalidError` (HTTP status 400, error code `mcp_server_name_invalid`)

  The model does not accept the name of an MCP server that the request names, in `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the request names it, then retry.

- `MediaProcessingFailedError` (HTTP status 400, error code `media_processing_failed`)

  The content of one or more images or documents in the request is corrupt, is not the kind of file that the block takes, or cannot be rendered. Replace or remove each block in `paths`, then retry. Token counting stops at the first PDF that fails, and then lists only that block.

- `OrganizationOnHoldError` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

- `OrganizationURLFetchDisabledError` (HTTP status 400, error code `organization_url_fetch_disabled`)

  Anthropic has turned off URL image and document sources, the `web_fetch` tool and `mcp_servers` for the organization, so the request cannot use them.

- `RequestBodyEncodingInvalidError` (HTTP status 400, error code `request_body_encoding_invalid`)

  The request body is not valid for its `Content-Encoding`.

- `RequestBodyEncodingUnsupportedError` (HTTP status 400, error code `request_body_encoding_unsupported`)

  The request's `Content-Encoding` is not supported.

- `RequestJSONValuesLimitExceededError` (HTTP status 400, error code `request_json_values_limit_exceeded`)

  The request body holds more JSON values than the limit. Each string, number, boolean, null, array and object counts, at any depth; object keys do not. Send a request with fewer values.

- `BetaResumptionRequestChangedError` (HTTP status 400, error code `resumption_request_changed`)

  The request differs from the paused request in a field that it must keep, or the blocks you appended are not the complete blocks returned before the pause. The message names the first field that differs. Send the same value, or the complete blocks.

- `BetaResumptionTokenInvalidError` (HTTP status 400, error code `resumption_token_invalid`)

  `resumption.token` is malformed or was not issued by Anthropic. Send the token from the paused response, unchanged.

- `BetaResumptionTokenRequiredError` (HTTP status 400, error code `resumption_token_required`)

  With `resumption` enabled, only a token can continue this response. Send the token from the paused response. If it has no token, start a new turn or disable `resumption`.

- `BetaResumptionTokenUnusableError` (HTTP status 400, error code `resumption_token_unusable`)

  The request could not continue from `resumption.token`. To start a new turn, remove the token and the blocks you appended, or on a Thread, create a new Thread.

- `ToolNameConflictError` (HTTP status 400, error code `tool_name_conflict`)

  A tool made available in `messages` takes a name that an available tool of another kind, or of another MCP server, already holds.

- `ToolReferenceUnresolvedError` (HTTP status 400, error code `tool_reference_unresolved`)

  A tool change or MCP tool listing references a tool or MCP server that is not defined at that position in the conversation.

- `BetaOrganizationMCPServersDisabledError` (HTTP status 403, error code `organization_mcp_servers_disabled`)

  An admin of the organization has turned off MCP servers in the Console, so the request cannot use `mcp_servers`.

- `OrganizationMediaURLsDisabledError` (HTTP status 403, error code `organization_media_urls_disabled`)

  An admin of the organization has turned off URL sources in the Console, so the request cannot give an image or document by URL.

- `RequestBodyTooLargeAfterDecodingError` (HTTP status 413, error code `request_body_too_large_after_decoding`)

  The compressed request body exceeds the request size limit once decoded.

- `EnforcedSpendLimitReachedError` (HTTP status 429, error code `enforced_spend_limit_reached`)

  The organization has crossed the monthly API usage threshold of its API tier.

- `CompactionUnavailableError` (HTTP status 529, error code `compaction_unavailable`)

  The compaction could not be completed for a transient server reason. Retry the request.

- `BetaResumptionTokenCheckUnavailableError` (HTTP status 529, error code `resumption_token_check_unavailable`)

  The server cannot check `resumption.token`, for a temporary reason. The token stays usable. Send the same request again.

## Types

```ts
type BetaMessageParam = BetaUserMessageParam | BetaAssistantMessageParam | BetaSystemMessageParam;

type Model =
  /** Powerful intelligence for coding, knowledge work, and long-running agents */
  | "claude-opus-5-6"
  /** Efficient model for coding and agents */
  | "claude-sonnet-5-6"
  /** Built for the most ambitious work in coding, enterprise workflows, and the sciences */
  | "claude-fable-5-2"
  /** Built for the most demanding cybersecurity and life sciences research, available through verification programs */
  | "claude-mythos-5-2"
  /** Fastest model for high-volume, real-time tasks */
  | "claude-haiku-5-5"
  /** Efficient model for coding and agents */
  | "claude-sonnet-5-5"
  /** Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows */
  | "claude-fable-5-1"
  /** Powerful intelligence for coding, knowledge work, and long-running agents */
  | "claude-opus-5-5"
  /** Our most capable model for cybersecurity and biology research, available through trusted access programs */
  | "claude-mythos-5-1"
  /** Efficient model for coding and agents */
  | "claude-sonnet-5"
  /** Next generation of intelligence for the hardest knowledge work and coding problems */
  | "claude-fable-5"
  /** Most capable model for cybersecurity and biology research */
  | "claude-mythos-5"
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

interface BetaBillingPolicy {
  type: "billing_policy";
  /** Who is billed. `self`, the default, bills your organization, as if `billing_policy` were omitted. `user_profile` bills the customer behind the user profile the request names; if that customer has not linked an Anthropic organization to the profile, or has not allowed your organization to bill it, the request is rejected rather than billed to you. */
  bill_to?: BetaBillTo;
}

interface BetaCacheControlEphemeral {
  type: "ephemeral";
  /**
   * The time-to-live for the cache control breakpoint.
   *
   * This may be one the following values:
   *
   * - `5m`: 5 minutes
   * - `1h`: 1 hour
   *
   * Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=typescript) for details.
   */
  ttl?: "5m" | "1h";
}

interface BetaCompactionConfig {
  type: "summarize";
  /** Replaces the server's default summarization prompt for this request. An empty or whitespace-only value counts as absent. */
  instructions?: string | null; // maxLength: 16384
}

interface BetaContextManagementConfig {
  /**
   * List of context management edits to apply
   * - `BetaClearThinking20251015Edit`: beta header: context-management-2025-06-27
   * - `BetaCompact20260112Edit`: beta header: compact-2026-01-12
   */
  edits?: Array<BetaClearToolUses20250919Edit | BetaClearThinking20251015Edit | BetaCompact20260112Edit>;
}

interface BetaRequestMCPServerURLDefinition {
  type: "url";
  name: string;
  url: string;
  authorization_token?: string | null;
  tool_configuration?: BetaRequestMCPServerToolConfiguration | null;
}

interface BetaOutputConfig {
  /** How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer. Valid values are `low`, `medium`, `high`, `xhigh`, or `max`. */
  effort?: "low" | "medium" | "high" | "xhigh" | "max" | null;
  /** A schema to specify Claude's output format in responses. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=typescript) */
  format?: BetaJSONOutputFormat | null;
  /** Configuration for token budget tracking across contexts. */
  task_budget?: BetaTokenTaskBudget | null; // beta header: task-budgets-2026-03-13
}

type BetaResumptionParam = BetaResumptionEnabled | BetaResumptionDisabled;

interface BetaTextBlockParam {
  type: "text";
  text: string; // minLength: 1
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  citations?: Array<BetaTextCitationParam> | null;
}

type BetaThinkingConfigParam = BetaThinkingConfigEnabled | BetaThinkingConfigDisabled | BetaThinkingConfigBetweenTools | BetaThinkingConfigAdaptive;

type BetaToolChoice = BetaToolChoiceAuto | BetaToolChoiceAny | BetaToolChoiceTool | BetaToolChoiceNone;

interface BetaTool {
  type?: "custom" | null;
  /** [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input. This defines the shape of the `input` that your tool accepts and that the model will produce. */
  input_schema: InputSchema;
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: string; // minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Description of what this tool does. Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema. */
  description?: string;
  /** Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers. */
  eager_input_streaming?: boolean | null;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolBash20241022 {
  type: "bash_20241022";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "bash";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolBash20250124 {
  type: "bash_20250124";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "bash";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaCodeExecutionTool20250522 {
  type: "code_execution_20250522";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "code_execution";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaCodeExecutionTool20250825 {
  type: "code_execution_20250825";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "code_execution";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

/** A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`. REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container. See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=typescript#tool-versions) to learn what each tool version adds. */
interface BetaCodeExecutionTool20260120 {
  type: "code_execution_20260120";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "code_execution";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

/** Code execution tool with REPL state persistence. */
interface BetaCodeExecutionTool20260521 {
  type: "code_execution_20260521";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "code_execution";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

/** The browser toolset: a single `tools[]` entry (carrying no `name`) that declares the browser tool family. The model is served the family's tool with any members disabled via `configs` removed from its schema. */
interface BetaBrowserToolset20260801 {
  type: "browser_toolset_20260801";
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent. */
  configs?: BetaBrowserToolsetConfigs | null;
}

interface BetaToolComputerUse20241022 {
  type: "computer_20241022";
  /** The height of the display in pixels. */
  display_height_px: number; // minimum: 1
  /** The width of the display in pixels. */
  display_width_px: number; // minimum: 1
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "computer";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** The X11 display number (e.g. 0, 1) for the display. */
  display_number?: number | null; // minimum: 0
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaMemoryTool20250818 {
  type: "memory_20250818";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "memory";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolComputerUse20250124 {
  type: "computer_20250124";
  /** The height of the display in pixels. */
  display_height_px: number; // minimum: 1
  /** The width of the display in pixels. */
  display_width_px: number; // minimum: 1
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "computer";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** The X11 display number (e.g. 0, 1) for the display. */
  display_number?: number | null; // minimum: 0
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolTextEditor20241022 {
  type: "text_editor_20241022";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "str_replace_editor";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolComputerUse20251124 {
  type: "computer_20251124";
  /** The height of the display in pixels. */
  display_height_px: number; // minimum: 1
  /** The width of the display in pixels. */
  display_width_px: number; // minimum: 1
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "computer";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** The X11 display number (e.g. 0, 1) for the display. */
  display_number?: number | null; // minimum: 0
  /** Whether to enable an action to take a zoomed-in screenshot of the screen. */
  enable_zoom?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

/** The computer toolset: a single `tools[]` entry (carrying no `name`) that declares the computer tool family. The model is served the family's tool with any members disabled via `configs` removed from its schema. Every member is enabled by default, zoom included. The single-tool options `display_number` and `enable_zoom` are not fields of a toolset entry — it carries only `type`, `configs`, and `cache_control`; zoom is controlled via `configs.zoom.enabled`. */
interface BetaComputerToolset20260801 {
  type: "computer_toolset_20260801";
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent. */
  configs?: BetaComputerToolsetConfigs | null;
}

interface BetaToolTextEditor20250124 {
  type: "text_editor_20250124";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "str_replace_editor";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolTextEditor20250429 {
  type: "text_editor_20250429";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "str_replace_based_edit_tool";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolTextEditor20250728 {
  type: "text_editor_20250728";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "str_replace_based_edit_tool";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  input_examples?: Array<Record<string, unknown>>;
  /** Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file. */
  max_characters?: number | null; // minimum: 1
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaWebSearchTool20250305 {
  type: "web_search_20250305";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "web_search";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`. */
  allowed_domains?: Array<string> | null;
  /** If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`. */
  blocked_domains?: Array<string> | null;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
  /** Parameters for the user's location. Used to provide more relevant search results. */
  user_location?: BetaUserLocation | null;
}

interface BetaWebFetchTool20250910 {
  type: "web_fetch_20250910";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "web_fetch";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** List of domains to allow fetching from */
  allowed_domains?: Array<string> | null;
  /** List of domains to block fetching from */
  blocked_domains?: Array<string> | null;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Citations configuration for fetched documents. Citations are disabled by default. */
  citations?: BetaCitationsConfigParam | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs. */
  max_content_tokens?: number | null; // minimum: 1
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
  /** Which sources contribute to the set of URLs the tool may fetch. Omitted means every source. */
  url_sources?: BetaWebFetchURLSources | null;
}

interface BetaWebSearchTool20260209 {
  type: "web_search_20260209";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "web_search";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`. */
  allowed_domains?: Array<string> | null;
  /** If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`. */
  blocked_domains?: Array<string> | null;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
  /** Parameters for the user's location. Used to provide more relevant search results. */
  user_location?: BetaUserLocation | null;
}

interface BetaWebFetchTool20260209 {
  type: "web_fetch_20260209";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "web_fetch";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** List of domains to allow fetching from */
  allowed_domains?: Array<string> | null;
  /** List of domains to block fetching from */
  blocked_domains?: Array<string> | null;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Citations configuration for fetched documents. Citations are disabled by default. */
  citations?: BetaCitationsConfigParam | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs. */
  max_content_tokens?: number | null; // minimum: 1
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
  /** Which sources contribute to the set of URLs the tool may fetch. Omitted means every source. */
  url_sources?: BetaWebFetchURLSources | null;
}

/** Web fetch tool with use_cache parameter for bypassing cached content. */
interface BetaWebFetchTool20260309 {
  type: "web_fetch_20260309";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "web_fetch";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** List of domains to allow fetching from */
  allowed_domains?: Array<string> | null;
  /** List of domains to block fetching from */
  blocked_domains?: Array<string> | null;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Citations configuration for fetched documents. Citations are disabled by default. */
  citations?: BetaCitationsConfigParam | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs. */
  max_content_tokens?: number | null; // minimum: 1
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
  /** Which sources contribute to the set of URLs the tool may fetch. Omitted means every source. */
  url_sources?: BetaWebFetchURLSources | null;
  /** Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources. */
  use_cache?: boolean;
}

interface BetaWebSearchTool20260318 {
  type: "web_search_20260318";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "web_search";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`. */
  allowed_domains?: Array<string> | null;
  /** If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`. */
  blocked_domains?: Array<string> | null;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn. */
  response_inclusion?: "full" | "excluded";
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
  /** Parameters for the user's location. Used to provide more relevant search results. */
  user_location?: BetaUserLocation | null;
}

interface BetaWebFetchTool20260318 {
  type: "web_fetch_20260318";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "web_fetch";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** List of domains to allow fetching from */
  allowed_domains?: Array<string> | null;
  /** List of domains to block fetching from */
  blocked_domains?: Array<string> | null;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Citations configuration for fetched documents. Citations are disabled by default. */
  citations?: BetaCitationsConfigParam | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs. */
  max_content_tokens?: number | null; // minimum: 1
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn. */
  response_inclusion?: "full" | "excluded";
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
  /** Which sources contribute to the set of URLs the tool may fetch. Omitted means every source. */
  url_sources?: BetaWebFetchURLSources | null;
  /** Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources. */
  use_cache?: boolean;
}

interface BetaAdvisorTool20260301 {
  type: "advisor_20260301";
  /** The model that will complete your prompt. See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options. */
  model: Model;
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "advisor";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached. */
  caching?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget. */
  max_tokens?: number | null; // minimum: 1024
  /** Maximum number of times the tool can be used in the API request. */
  max_uses?: number | null; // minimum: 1
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolSearchToolBm25_20251119 {
  type: "tool_search_tool_bm25_20251119" | "tool_search_tool_bm25";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "tool_search_tool_bm25";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

interface BetaToolSearchToolRegex20251119 {
  type: "tool_search_tool_regex_20251119" | "tool_search_tool_regex";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "tool_search_tool_regex";
  allowed_callers?: Array<"direct" | "code_execution_20250825" | "code_execution_20260120" | "code_execution_20260521">;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search. */
  defer_loading?: boolean;
  /** When true, guarantees schema validation on tool names and inputs */
  strict?: boolean;
}

/** Configuration for a group of tools from an MCP server. Allows configuring enabled status and defer_loading for all tools from an MCP server, with optional per-tool overrides. */
interface BetaMCPToolset {
  type: "mcp_toolset";
  /** Name of the MCP server to configure tools for */
  mcp_server_name: string; // minLength: 1, maxLength: 255
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Configuration overrides for specific tools, keyed by tool name */
  configs?: Record<string, BetaMCPToolConfig> | null;
  /** Default configuration applied to all tools from this server */
  default_config?: BetaMCPToolDefaultConfig;
  /** The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response. */
  tools?: Array<BetaMCPToolParam> | null; // beta header: mcp-client-2026-09-15 or mcp-client-2026-11-21
}

/** The tool that the model calls when it has nothing to do until a running tool call has a result. Declare it from the first request of a conversation, so that `tools` does not change midway. A request must declare it once `messages` holds a `tool_result` whose `status` is `running`, or a later result for the same call. The API does not wait. After a `wait` call, send your next request when a result is ready, or when any `timeout_seconds` in the `wait` call's input or your `max_wait_seconds` has passed. In that request, answer the `wait` call with a `tool_result` of its own, and send each ready result as a `tool_result` with the `tool_use_id` of the call that it belongs to. */
interface BetaWaitTool20261101 {
  type: "wait_20261101";
  /** Name of the tool. This is how the tool will be called by the model and in `tool_use` blocks. */
  name: "wait";
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait. */
  max_wait_seconds?: number; // minimum: 1, maximum: 86400
}

type AnthropicBeta = (string & {}) | "computer-use-2024-10-22" | "computer-use-2025-01-24" | "output-128k-2025-02-19" | "mcp-client-2025-04-04" | "mcp-client-2025-11-20" | "dev-full-thinking-2025-05-14" | "interleaved-thinking-2025-05-14" | "code-execution-2025-05-22" | "context-1m-2025-08-07" | "context-management-2025-06-27" | "model-context-window-exceeded-2025-08-26" | "fast-mode-2026-02-01" | "output-300k-2026-03-24" | "user-profiles-2026-03-24" | "user-profiles-2026-08-18" | "user-profiles-2026-09-04" | "advisor-tool-2026-03-01" | "managed-agents-2026-04-01" | "dreaming-2026-04-21" | "thinking-token-count-2026-05-13" | "server-side-fallback-2026-06-01" | "server-side-fallback-2026-07-01" | "fallback-credit-2026-06-01" | "fallback-credit-2026-07-01" | "agent-memory-2026-07-22" | "mid-conversation-tool-changes-2026-07-01" | "compact-2026-01-12" | "computer-use-2025-11-24" | "mcp-tunnels-2026-06-22" | "structured-outputs-2025-11-13" | "task-budgets-2026-03-13" | "thinking-display-updates-2026-08-18" | "mid-conversation-output-config-2026-07-01" | "thinking-binding-controls-2026-08-01" | "mid-conversation-system-clear-at-2026-08-21" | "compact-2026-09-04" | "inline-tools-2026-09-15" | "mcp-client-2026-09-15" | "ce-plugins-2026-09-01" | "spend-limit-reads-2026-09-26" | "telemetry-destinations-2026-08-11" | "webhooks-2026-10-07" | "admin-user-sign-out-2026-10-08" | "message-threads-2026-08-12" | "analytics-usage-cost-2026-08-24" | "experimental-claude-tag-2026-10-21" | "admin-ip-allowlist-2026-10-22" | "ce-claude-code-managed-settings-2026-10-06" | "ce-connectors-2026-09-16" | "ce-project-tags-2026-10-09" | "efs-2026-10-01" | "google-managed-data-controls-2026-09-01" | "mcp-client-2026-11-21" | "platform-efs-attestation-2026-11-05" | "resumption-2026-10-08" | "thinking-display-titles-2026-12-01" | "user-profiles-billing-2026-10-01";

interface BetaJSONOutputFormat {
  type: "json_schema";
  /** The JSON schema of the format */
  schema: Record<string, unknown>;
}

interface BetaCountTokensContextManagementResponse {
  /** The original token count before context management was applied */
  original_input_tokens: number;
}

interface BetaUserMessageParam {
  content: BetaMessageContentParam;
  role: "user";
}

interface BetaAssistantMessageParam {
  content: BetaMessageContentParam;
  role: "assistant";
}

interface BetaSystemMessageParam {
  role: "system";
  /** How long this system message's text stays in front of the model. `"never"` (the default) renders it on every request that includes it. `"next_user_message"` renders it only for the user turn it follows: once a later `role: "user"` message exists in `messages` the message stays in the array (send it unchanged) but is no longer shown to the model. Only permitted on `role: "system"` messages. */
  clear_at?: "next_user_message" | "never" | null; // beta header: mid-conversation-system-clear-at-2026-08-21
  /**
   * - `BetaRequestToolAdditionBlock`: beta header: mid-conversation-tool-changes-2026-07-01 or inline-tools-2026-09-15
   * - `BetaRequestToolRemovalBlock`: beta header: mid-conversation-tool-changes-2026-07-01 or inline-tools-2026-09-15
   */
  content?: string | Array<BetaTextBlockParam | BetaRequestToolAdditionBlock | BetaRequestToolRemovalBlock>;
  /** Per-message output configuration on a role:"system" input message. Fields here apply per-turn; `format` remains top-level only. An empty `{}` is accepted on a message that carries content; a message with neither content nor output_config fields is rejected. */
  output_config?: BetaSystemMessageOutputConfig | null; // beta header: mid-conversation-output-config-2026-07-01
}

interface BetaSystemMessageOutputConfig {
  /** How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer. Valid values are `low`, `medium`, `high`, `xhigh`, or `max`. */
  effort?: "low" | "medium" | "high" | "xhigh" | "max" | null;
}

type BetaMessageContentParam = string | Array<BetaContentBlockParam>;

type BetaContentBlockParam =
  | BetaTextBlockParam
  | BetaImageBlockParam
  | BetaRequestDocumentBlock
  | BetaSearchResultBlockParam
  | BetaThinkingBlockParam
  | BetaRedactedThinkingBlockParam
  | BetaToolUseBlockParam
  | BetaToolResultBlockParam
  | BetaServerToolUseBlockParam
  | BetaWebSearchToolResultBlockParam
  | BetaWebFetchToolResultBlockParam
  | BetaAdvisorToolResultBlockParam // beta header: advisor-tool-2026-03-01
  | BetaCodeExecutionToolResultBlockParam
  | BetaBashCodeExecutionToolResultBlockParam
  | BetaTextEditorCodeExecutionToolResultBlockParam
  | BetaToolSearchToolResultBlockParam
  | BetaMCPToolUseBlockParam // beta header: mcp-client-2025-04-04 or mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
  | BetaRequestMCPToolResultBlockParam // beta header: mcp-client-2025-04-04 or mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
  | BetaContainerUploadBlockParam
  | BetaCompactionBlockParam // beta header: compact-2026-01-12 or compact-2026-09-04
  | BetaRequestToolAdditionBlock // beta header: mid-conversation-tool-changes-2026-07-01 or inline-tools-2026-09-15
  | BetaRequestToolRemovalBlock // beta header: mid-conversation-tool-changes-2026-07-01 or inline-tools-2026-09-15
  | BetaMCPToolListingBlockParam // beta header: mcp-client-2026-09-15 or mcp-client-2026-11-21
  | BetaFallbackBlockParam; // beta header: server-side-fallback-2026-06-01 or server-side-fallback-2026-07-01

interface BetaImageBlockParam {
  type: "image";
  source: BetaBase64ImageSource | BetaURLImageSource | BetaFileImageSource;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Configures the transformations the server applies to this image before the model observes it. Each key names a condition the server transforms images for; its value selects the transformation applied. Omitted keys keep their default behavior, and an empty object is equivalent to omitting the field. */
  transformations?: BetaImageTransformationsParam | null;
}

interface BetaRequestDocumentBlock {
  type: "document";
  source: BetaBase64PDFSource | BetaPlainTextSource | BetaContentBlockSource | BetaURLPDFSource | BetaFileDocumentSource;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  citations?: BetaCitationsConfigParam | null;
  context?: string | null; // minLength: 1
  title?: string | null; // minLength: 1, maxLength: 500
}

interface BetaSearchResultBlockParam {
  type: "search_result";
  content: Array<BetaTextBlockParam>;
  source: string;
  title: string;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  citations?: BetaCitationsConfigParam;
}

interface BetaThinkingBlockParam {
  type: "thinking";
  /** The `signature` value of this thinking block, exactly as returned by the API in a previous response. Used to verify that the block was generated by Claude. Thinking blocks must be passed back unmodified and in their original order; a modified block results in a 400 `invalid_request_error`. */
  signature: string;
  /** The `thinking` text of this block as returned by the API. */
  thinking: string;
}

interface BetaRedactedThinkingBlockParam {
  type: "redacted_thinking";
  /** The `data` value of this redacted thinking block, exactly as returned by the API in a previous response. Opaque and encrypted; pass it back unchanged. */
  data: string;
}

interface BetaToolUseBlockParam {
  type: "tool_use";
  id: string; // pattern: ^[a-zA-Z0-9_-]+$
  input: unknown;
  name: string; // minLength: 1, maxLength: 200
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  caller?: BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120;
  /** For a toolset member tool_use, the toolset family this member belongs to. */
  toolset_name?: string | null; // minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$
}

interface BetaToolResultBlockParam {
  type: "tool_result";
  tool_use_id: string; // pattern: ^[a-zA-Z0-9_-]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  content?: string | Array<BetaTextBlockParam | BetaImageBlockParam | BetaSearchResultBlockParam | BetaRequestDocumentBlock | BetaToolReferenceBlockParam | BetaBrowserStateBlockParam>;
  is_error?: boolean;
  /** The state of the tool call after this result. `running` keeps the call open, so that later `user` messages can send more results for it. `running` works only for a call to a custom tool that the request defines, and only when the model made that call directly, not from code execution. The request must then declare the `wait_20261101` tool. `completed` and `failed` end the call, and `failed` means the same as `is_error: true`. `status` and `is_error` cannot be sent together. Without `status`, the call ends as `failed` if `is_error` is true, and as `completed` otherwise. */
  status?: "running" | "completed" | "failed";
  /** For a toolset member tool_result, the toolset family of the paired tool_use. */
  toolset_name?: string | null; // minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$
}

interface BetaServerToolUseBlockParam {
  type: "server_tool_use";
  id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  input: unknown;
  /** - `"advisor"`: beta header: advisor-tool-2026-03-01 */
  name: "advisor" | "web_search" | "web_fetch" | "code_execution" | "bash_code_execution" | "text_editor_code_execution" | "tool_search_tool_regex" | "tool_search_tool_bm25";
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  caller?: BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120;
}

interface BetaWebSearchToolResultBlockParam {
  type: "web_search_tool_result";
  content: BetaWebSearchToolResultBlockParamContent;
  tool_use_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  caller?: BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120;
}

interface BetaWebFetchToolResultBlockParam {
  type: "web_fetch_tool_result";
  content: BetaWebFetchToolResultErrorBlockParam | BetaWebFetchBlockParam;
  tool_use_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  caller?: BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120;
}

interface BetaAdvisorToolResultBlockParam {
  type: "advisor_tool_result";
  content: BetaAdvisorToolResultErrorParam | BetaAdvisorResultBlockParam | BetaAdvisorRedactedResultBlockParam;
  tool_use_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

interface BetaCodeExecutionToolResultBlockParam {
  type: "code_execution_tool_result";
  content: BetaCodeExecutionToolResultBlockParamContent;
  tool_use_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

interface BetaBashCodeExecutionToolResultBlockParam {
  type: "bash_code_execution_tool_result";
  content: BetaBashCodeExecutionToolResultErrorParam | BetaBashCodeExecutionResultBlockParam;
  tool_use_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

interface BetaTextEditorCodeExecutionToolResultBlockParam {
  type: "text_editor_code_execution_tool_result";
  content: BetaTextEditorCodeExecutionToolResultErrorParam | BetaTextEditorCodeExecutionViewResultBlockParam | BetaTextEditorCodeExecutionCreateResultBlockParam | BetaTextEditorCodeExecutionStrReplaceResultBlockParam;
  tool_use_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

interface BetaToolSearchToolResultBlockParam {
  type: "tool_search_tool_result";
  content: BetaToolSearchToolResultErrorParam | BetaToolSearchToolSearchResultBlockParam;
  tool_use_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

interface BetaMCPToolUseBlockParam {
  type: "mcp_tool_use";
  id: string; // pattern: ^[a-zA-Z0-9_-]+$
  input: unknown;
  name: string;
  /** The name of the MCP server */
  server_name: string;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

interface BetaRequestMCPToolResultBlockParam {
  type: "mcp_tool_result";
  tool_use_id: string; // pattern: ^[a-zA-Z0-9_-]+$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  content?: string | Array<BetaMCPToolResultContentParam>;
  is_error?: boolean;
}

/** A content block that represents a file to be uploaded to the container Files uploaded via this block will be available in the container's input directory. */
interface BetaContainerUploadBlockParam {
  type: "container_upload";
  file_id: string;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

/** A compaction block containing summary of previous context. Users should round-trip these blocks from responses to subsequent requests to maintain context across compaction boundaries. When content is None, the block represents a failed compaction. The server treats these as no-ops. Empty string content is not allowed. */
interface BetaCompactionBlockParam {
  type: "compaction";
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Summary of previously compacted content, or null if compaction failed */
  content?: string | null;
  /** Opaque metadata from prior compaction, to be round-tripped verbatim */
  encrypted_content?: string | null; // beta header: task-budgets-2026-03-13
  /** The block's signature as returned, to be sent back verbatim */
  signature?: string | null; // beta header: compact-2026-09-04
  /** The tool changes of the compacted range, as the server returned them on this block: the `tool_addition` and `tool_removal` entries that take the request's `tools` to the tool set in effect at the end of the range. Send them back unchanged with the block. */
  tool_changes?: Array<BetaRequestToolAdditionBlock | BetaRequestToolRemovalBlock> | null; // beta header: inline-tools-2026-09-15
}

/** Mid-conversation directive to make a tool available. `tool` is a reference to a tool (or MCP toolset) declared in the request's `tools`. Under the `inline-tools-2026-09-15` beta it may instead be a reference to a tool defined earlier in `messages`, or a `tool_definition` object that carries an inline tool definition in `definition` (the same object a `tools` entry holds). An `mcp_toolset` definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is offered to the model from this point in the conversation onward. */
interface BetaRequestToolAdditionBlock {
  type: "tool_addition";
  /**
   * - `BetaToolChangeMCPToolReference`: beta header: mcp-client-2025-04-04 or mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
   * - `BetaToolChangeMCPToolsetReference`: beta header: mcp-client-2025-04-04 or mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
   * - `BetaToolChangeToolDefinitionParam`: beta header: inline-tools-2026-09-15
   */
  tool: BetaToolChangeToolReference | BetaToolChangeMCPToolReference | BetaToolChangeMCPToolsetReference | BetaToolChangeToolDefinitionParam;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

/** Mid-conversation directive to withdraw a tool. `tool` references a tool (or MCP toolset) by name: one declared in the request's `tools` or defined earlier in `messages`. It is no longer offered to the model from this point in the conversation onward. */
interface BetaRequestToolRemovalBlock {
  type: "tool_removal";
  /**
   * - `BetaToolChangeMCPToolReference`: beta header: mcp-client-2025-04-04 or mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
   * - `BetaToolChangeMCPToolsetReference`: beta header: mcp-client-2025-04-04 or mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
   */
  tool: BetaToolChangeToolReference | BetaToolChangeMCPToolReference | BetaToolChangeMCPToolsetReference;
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

/** The tool listing an MCP server returned while an earlier response was produced, as that response carried it. Send the assistant message back unchanged, this block included, and the server uses this listing for the matching `mcp_toolset` instead of asking the MCP server again. */
interface BetaMCPToolListingBlockParam {
  type: "mcp_tool_listing";
  /** The name of the MCP server this listing came from, as `mcp_servers` declares it. */
  mcp_server_name: string; // minLength: 1, maxLength: 255
  /** The server's tools, exactly as the response listed them. */
  tools: Array<BetaMCPToolParam>;
}

/** A `fallback` block echoed back from a prior response. Accepted in `messages[].content` and not rendered into the prompt; not validated against the request's `fallbacks` chain or top-level `model`. When you send the assistant turn back, keep this block in its original position. The block marks the boundary between content produced before and after a fallback hop, and the server relies on that boundary to validate the turn: when thinking runs flank the boundary, omitting the block merges them into one span the server cannot validate (the request is rejected), and moving it into the middle of a single run is likewise rejected; between non-thinking blocks the block's placement has no effect on thinking validation. Some blocks from before the turn's final `fallback` block must be left out when you send the turn back, and no `tool_result` is sent for a `tool_use` block you left out. See the [refusals and fallback guide](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback?sdk_languages=typescript#continuing-the-conversation) to learn which blocks to keep. */
interface BetaFallbackBlockParam {
  type: "fallback";
  /** Identifies one hop of a fallback transition. */
  from: BetaFallbackInfoParam;
  /** Identifies one hop of a fallback transition. */
  to: BetaFallbackInfoParam;
  /** The response block's `trigger`, echoed verbatim. Accepted and ignored by the server; any object or `null` is allowed. */
  trigger?: unknown;
}

interface BetaBase64ImageSource {
  type: "base64";
  data: string; // format: byte
  media_type: "image/jpeg" | "image/png" | "image/gif" | "image/webp";
}

interface BetaURLImageSource {
  type: "url";
  url: string;
}

interface BetaFileImageSource {
  type: "file";
  file_id: string;
}

interface BetaImageTransformationsParam {
  /** What the server does when this image exceeds the model's maximum image size. `"downsize"` (the default) scales the image down to fit, which changes the dimensions the model observes without telling you. `"error"` instead rejects the request with a 400 error naming the image's dimensions and the largest dimensions that fit, so you can scale the image deliberately — your image is never silently scaled down. */
  oversized_image?: "downsize" | "error";
}

interface BetaBase64PDFSource {
  type: "base64";
  data: string; // format: byte
  media_type: "application/pdf";
}

interface BetaPlainTextSource {
  type: "text";
  data: string;
  media_type: "text/plain";
}

interface BetaContentBlockSource {
  type: "content";
  content: string | Array<BetaContentBlockSourceContent>;
}

interface BetaURLPDFSource {
  type: "url";
  url: string;
}

interface BetaFileDocumentSource {
  type: "file";
  file_id: string;
}

interface BetaCitationsConfigParam {
  enabled?: boolean;
}

type BetaContentBlockSourceContent = BetaTextBlockParam | BetaImageBlockParam;

/** Tool invocation directly from the model. */
interface BetaDirectCaller {
  type: "direct";
}

/** Tool invocation generated by a server-side tool. */
interface BetaServerToolCaller {
  type: "code_execution_20250825";
  tool_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
}

interface BetaServerToolCaller20260120 {
  type: "code_execution_20260120";
  tool_id: string; // pattern: ^srvtoolu_[a-zA-Z0-9_]+$
}

type BetaWebSearchToolResultBlockParamContent = Array<BetaWebSearchResultBlockParam> | BetaWebSearchToolRequestErrorObject;

interface BetaWebSearchResultBlockParam {
  type: "web_search_result";
  encrypted_content: string;
  title: string;
  url: string;
  page_age?: string | null;
}

interface BetaWebSearchToolRequestErrorObject {
  type: "web_search_tool_result_error";
  error_code: BetaWebSearchToolResultErrorCode;
}

type BetaWebSearchToolResultErrorCode = "invalid_tool_input" | "unavailable" | "max_uses_exceeded" | "too_many_requests" | "query_too_long" | "request_too_large";

interface BetaWebFetchToolResultErrorBlockParam {
  type: "web_fetch_tool_result_error";
  error_code: BetaWebFetchToolResultErrorCode;
}

interface BetaWebFetchBlockParam {
  type: "web_fetch_result";
  content: BetaRequestDocumentBlock;
  /** Fetched content URL */
  url: string;
  /** ISO 8601 timestamp when the content was retrieved */
  retrieved_at?: string | null;
}

type BetaWebFetchToolResultErrorCode = "invalid_tool_input" | "url_too_long" | "url_not_allowed" | "url_not_in_prior_context" | "url_not_accessible" | "unsupported_content_type" | "too_many_requests" | "max_uses_exceeded" | "unavailable" | "content_too_large";

interface BetaAdvisorToolResultErrorParam {
  type: "advisor_tool_result_error";
  error_code: "max_uses_exceeded" | "prompt_too_long" | "too_many_requests" | "overloaded" | "unavailable" | "execution_time_exceeded" | "model_not_found";
}

interface BetaAdvisorResultBlockParam {
  type: "advisor_result";
  text: string;
  stop_reason?: string | null;
}

interface BetaAdvisorRedactedResultBlockParam {
  type: "advisor_redacted_result";
  /** Opaque blob produced by a prior response; must be round-tripped verbatim. */
  encrypted_content: string;
  stop_reason?: string | null;
}

type BetaCodeExecutionToolResultBlockParamContent = BetaCodeExecutionToolResultErrorParam | BetaCodeExecutionResultBlockParam | BetaEncryptedCodeExecutionResultBlockParam;

interface BetaCodeExecutionToolResultErrorParam {
  type: "code_execution_tool_result_error";
  error_code: BetaCodeExecutionToolResultErrorCode;
}

interface BetaCodeExecutionResultBlockParam {
  type: "code_execution_result";
  content: Array<BetaCodeExecutionOutputBlockParam>;
  return_code: number;
  stderr: string;
  stdout: string;
}

/** The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form, sent back in a later request. */
interface BetaEncryptedCodeExecutionResultBlockParam {
  type: "encrypted_code_execution_result";
  content: Array<BetaCodeExecutionOutputBlockParam>;
  encrypted_stdout: string;
  return_code: number;
  stderr: string;
}

type BetaCodeExecutionToolResultErrorCode = "invalid_tool_input" | "unavailable" | "too_many_requests" | "execution_time_exceeded";

interface BetaCodeExecutionOutputBlockParam {
  type: "code_execution_output";
  file_id: string;
}

interface BetaBashCodeExecutionToolResultErrorParam {
  type: "bash_code_execution_tool_result_error";
  error_code: "invalid_tool_input" | "unavailable" | "too_many_requests" | "execution_time_exceeded" | "output_file_too_large";
}

interface BetaBashCodeExecutionResultBlockParam {
  type: "bash_code_execution_result";
  content: Array<BetaBashCodeExecutionOutputBlockParam>;
  return_code: number;
  stderr: string;
  stdout: string;
}

interface BetaBashCodeExecutionOutputBlockParam {
  type: "bash_code_execution_output";
  file_id: string;
}

interface BetaTextEditorCodeExecutionToolResultErrorParam {
  type: "text_editor_code_execution_tool_result_error";
  error_code: "invalid_tool_input" | "unavailable" | "too_many_requests" | "execution_time_exceeded" | "file_not_found";
  error_message?: string | null;
}

interface BetaTextEditorCodeExecutionViewResultBlockParam {
  type: "text_editor_code_execution_view_result";
  content: string;
  file_type: "text" | "image" | "pdf";
  num_lines?: number | null;
  start_line?: number | null;
  total_lines?: number | null;
}

interface BetaTextEditorCodeExecutionCreateResultBlockParam {
  type: "text_editor_code_execution_create_result";
  is_file_update: boolean;
}

interface BetaTextEditorCodeExecutionStrReplaceResultBlockParam {
  type: "text_editor_code_execution_str_replace_result";
  lines?: Array<string> | null;
  new_lines?: number | null;
  new_start?: number | null;
  old_lines?: number | null;
  old_start?: number | null;
}

interface BetaToolSearchToolResultErrorParam {
  type: "tool_search_tool_result_error";
  error_code: "invalid_tool_input" | "unavailable" | "too_many_requests" | "execution_time_exceeded";
  error_message?: string | null;
}

interface BetaToolSearchToolSearchResultBlockParam {
  type: "tool_search_tool_search_result";
  tool_references: Array<BetaToolReferenceBlockParam>;
}

type BetaMCPToolResultContentParam =
  | BetaTextBlockParam
  | BetaMCPToolResultImageBlockParam; // beta header: mcp-client-2026-11-21

/** An image from an MCP tool's result, sent back from an earlier response. */
interface BetaMCPToolResultImageBlockParam {
  type: "image";
  /** The image's media type and base64 data. */
  source: BetaBase64ImageSource;
  /** Configures the transformations the server applies to this image before the model observes it. */
  transformations?: BetaImageTransformationsParam | null;
}

/** Reference to a single tool, by the name the model uses to call it: a tool declared in `tools` or defined by an earlier `tool_addition` block. Does not accept the composed `{server}_{name}` form the server assigns to MCP-resolved tools; use `mcp_tool_reference` or `mcp_toolset_reference` for those. */
interface BetaToolChangeToolReference {
  type: "tool_reference";
  name: string; // pattern: ^[a-zA-Z0-9_-]{1,128}$
}

/** Reference to a single MCP tool by its server and remote name; the same `server_name`/`name` pair `mcp_tool_use` carries. */
interface BetaToolChangeMCPToolReference {
  type: "mcp_tool_reference";
  name: string;
  server_name: string;
}

/** Reference to every tool in the named MCP server's toolset. */
interface BetaToolChangeMCPToolsetReference {
  type: "mcp_toolset_reference";
  server_name: string;
}

/** A tool defined by value: `definition` is a `tools` entry (any kind `tools` accepts, an MCP toolset included). An `mcp_toolset` given here also requires `mcp-client-2026-09-15` or a later MCP beta. */
interface BetaToolChangeToolDefinitionParam {
  type: "tool_definition";
  definition: BetaToolUnion;
}

type BetaToolUnion =
  | BetaTool
  | BetaToolBash20241022 // beta header: computer-use-2024-10-22
  | BetaToolBash20250124
  | BetaCodeExecutionTool20250522
  | BetaCodeExecutionTool20250825
  | BetaCodeExecutionTool20260120
  | BetaCodeExecutionTool20260521
  | BetaBrowserToolset20260801
  | BetaToolComputerUse20241022 // beta header: computer-use-2024-10-22
  | BetaMemoryTool20250818
  | BetaToolComputerUse20250124 // beta header: computer-use-2025-01-24
  | BetaToolTextEditor20241022 // beta header: computer-use-2024-10-22
  | BetaToolComputerUse20251124 // beta header: computer-use-2025-11-24
  | BetaComputerToolset20260801
  | BetaToolTextEditor20250124
  | BetaToolTextEditor20250429
  | BetaToolTextEditor20250728
  | BetaWebSearchTool20250305
  | BetaWebFetchTool20250910
  | BetaWebSearchTool20260209
  | BetaWebFetchTool20260209
  | BetaWebFetchTool20260309
  | BetaWebSearchTool20260318
  | BetaWebFetchTool20260318
  | BetaAdvisorTool20260301 // beta header: advisor-tool-2026-03-01
  | BetaToolSearchToolBm25_20251119
  | BetaToolSearchToolRegex20251119
  | BetaMCPToolset // beta header: mcp-client-2025-11-20 or mcp-client-2026-09-15 or mcp-client-2026-11-21
  | BetaWaitTool20261101;

interface BetaMCPToolParam {
  /** The tool's input schema as the MCP server lists it, verbatim. */
  input_schema: Record<string, unknown>;
  /** The tool's name as the MCP server lists it (not prefixed with the server name). */
  name: string; // minLength: 1
  /** The tool's description as the MCP server lists it. */
  description?: string | null;
}

interface BetaFallbackInfoParam {
  /** The model that will complete your prompt. See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options. */
  model: Model;
}

/** Tool reference block that can be included in tool_result content. */
interface BetaToolReferenceBlockParam {
  type: "tool_reference";
  tool_name: string; // minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
}

/** The caller's browser state after a browser toolset member call — the full inventory of open tabs, which tab is active, and any side effects (tabs opened, download state changes) the call produced. At most one per `tool_result`, only on a non-error result answering a browser toolset member `tool_use`. The server renders the model-visible text from it; the model never sees the raw fields. */
interface BetaBrowserStateBlockParam {
  type: "browser_state";
  /** All tabs open in the browser after this call — the full inventory, not a delta. May be empty. Whenever non-empty, exactly one entry carries `active: true`. */
  tabs: Array<BetaBrowserStateTabEntry>; // maxItems: 100
  /** Create a cache control breakpoint at this content block. */
  cache_control?: BetaCacheControlEphemeral | null;
  /** Tabs opened and download state changes during this call. "Nothing to report" is expressed by omitting the field, never by an empty list. */
  state_changes?: Array<BetaBrowserStateChange> | null; // minItems: 1, maxItems: 200
}

interface BetaBrowserStateTabEntry {
  /** The caller-assigned identifier for this tab, unique within the inventory. */
  tab_id: string; // minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** The title of the page the tab is showing. May be empty. */
  title: string; // maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** The URL of the page the tab is showing. May be empty. */
  url: string; // maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** Whether this tab is the active tab after this call. Whenever `tabs` is non-empty, exactly one entry is marked `active: true`. */
  active?: boolean;
}

type BetaBrowserStateChange = BetaBrowserStateChangeTabOpened | BetaBrowserStateChangeDownloadStarted | BetaBrowserStateChangeDownloadCompleted | BetaBrowserStateChangeDownloadFailed;

/** A tab this call's execution opened that remains open at its end — the creation delta of the `tabs` inventory, not an event log. Carries only the `tab_id`; the tab's `title` and `url` live on its `tabs` entry, which must include the same `tab_id`. A tab opened during a failed call gets no deferred `tab_opened`; it simply appears in the next result's `tabs` inventory. */
interface BetaBrowserStateChangeTabOpened {
  type: "tab_opened";
  /** The `tab_id` of the opened tab, present in `tabs`. */
  tab_id: string; // minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
}

/** A file download that started during this call. */
interface BetaBrowserStateChangeDownloadStarted {
  type: "download_started";
  /** The caller-assigned identifier for this download, stable across the state changes reporting it. */
  download_id: string; // minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** The final post-redirect URL the download was served from. */
  url: string; // maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
}

/** A file download that finished during this call, reported with the same `download_id` as its `download_started` — or without a prior `download_started`, when the download finished during the call that started it (at most one state change per `download_id` per result). */
interface BetaBrowserStateChangeDownloadCompleted {
  type: "download_completed";
  /** The caller-assigned identifier for this download, stable across the state changes reporting it. */
  download_id: string; // minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** The final post-redirect URL the download was served from. */
  url: string; // maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** Where the executor saved the file, on the executor's filesystem. Only included when another tool in the same environment can read the file at that path. */
  path?: string | null; // maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** The completed download's size. */
  size_bytes?: number | null; // minimum: 0
}

/** A file download that failed — or was cancelled — during this call. */
interface BetaBrowserStateChangeDownloadFailed {
  type: "download_failed";
  /** The caller-assigned identifier for this download, stable across the state changes reporting it. */
  download_id: string; // minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** The final post-redirect URL the download was served from. */
  url: string; // maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
  /** The failure or cancellation detail, when known. */
  error?: string | null; // maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$
}

type BetaBillTo = "self" | "user_profile";

interface BetaClearToolUses20250919Edit {
  type: "clear_tool_uses_20250919";
  /** Minimum number of tokens that must be cleared when triggered. Context will only be modified if at least this many tokens can be removed. */
  clear_at_least?: BetaInputTokensClearAtLeast | null;
  /** Whether to clear all tool inputs (bool) or specific tool inputs to clear (list) */
  clear_tool_inputs?: boolean | Array<string> | null;
  /** Tool names whose uses are preserved from clearing */
  exclude_tools?: Array<string> | null;
  /** Number of tool uses to retain in the conversation */
  keep?: BetaToolUsesKeep;
  /** Condition that triggers the context management strategy */
  trigger?: BetaInputTokensTrigger | BetaToolUsesTrigger;
}

interface BetaClearThinking20251015Edit {
  type: "clear_thinking_20251015";
  /** Number of most recent assistant turns to keep thinking blocks for. Older turns will have their thinking blocks removed. */
  keep?: BetaThinkingTurns | BetaAllThinkingTurns | "all";
}

/** Automatically compact older context when reaching the configured trigger threshold. */
interface BetaCompact20260112Edit {
  type: "compact_20260112";
  /** Additional instructions for summarization. */
  instructions?: string | null;
  /** Whether to pause after compaction and return the compaction block to the user. */
  pause_after_compaction?: boolean;
  /** When to trigger compaction. Defaults to 150000 input tokens. */
  trigger?: BetaInputTokensTrigger | null;
}

interface BetaThinkingTurns {
  type: "thinking_turns";
  value: number; // minimum: 1
}

interface BetaAllThinkingTurns {
  type: "all";
}

interface BetaInputTokensClearAtLeast {
  type: "input_tokens";
  value: number; // minimum: 0
}

interface BetaToolUsesKeep {
  type: "tool_uses";
  value: number; // minimum: 0
}

interface BetaInputTokensTrigger {
  type: "input_tokens";
  value: number; // minimum: 1
}

interface BetaToolUsesTrigger {
  type: "tool_uses";
  value: number; // minimum: 1
}

interface BetaRequestMCPServerToolConfiguration {
  allowed_tools?: Array<string> | null;
  enabled?: boolean | null;
}

interface BetaTokenTaskBudget {
  /** The budget type. Currently only 'tokens' is supported. */
  type: "tokens";
  /** Total token budget across all contexts in the session. */
  total: number; // minimum: 1024
  /** Remaining tokens in the budget. Use this to track usage across contexts when implementing compaction client-side. Defaults to total if not provided. */
  remaining?: number | null; // minimum: 0
}

/** Pause the turn at a limit. */
interface BetaResumptionEnabled {
  type: "enabled";
  /** The token in `stop_details.resumption` of the response that this request continues. */
  token?: string | null;
}

/** End the response at a limit. */
interface BetaResumptionDisabled {
  type: "disabled";
}

type BetaTextCitationParam = BetaCitationCharLocationParam | BetaCitationPageLocationParam | BetaCitationContentBlockLocationParam | BetaCitationWebSearchResultLocationParam | BetaCitationSearchResultLocationParam;

interface BetaCitationCharLocationParam {
  type: "char_location";
  cited_text: string;
  document_index: number; // minimum: 0
  document_title: string | null; // minLength: 1, maxLength: 500
  end_char_index: number;
  start_char_index: number; // minimum: 0
}

interface BetaCitationPageLocationParam {
  type: "page_location";
  cited_text: string;
  document_index: number; // minimum: 0
  document_title: string | null; // minLength: 1, maxLength: 500
  end_page_number: number;
  start_page_number: number; // minimum: 1
}

interface BetaCitationContentBlockLocationParam {
  type: "content_block_location";
  /** The full text of the cited block range, concatenated. Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns. */
  cited_text: string;
  document_index: number; // minimum: 0
  document_title: string | null; // minLength: 1, maxLength: 500
  /** Exclusive 0-based end index of the cited block range in the source's `content` array. Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`. */
  end_block_index: number;
  /** 0-based index of the first cited block in the source's `content` array. */
  start_block_index: number; // minimum: 0
}

interface BetaCitationWebSearchResultLocationParam {
  type: "web_search_result_location";
  cited_text: string;
  encrypted_index: string;
  title: string | null; // minLength: 1, maxLength: 512
  url: string; // minLength: 1
}

interface BetaCitationSearchResultLocationParam {
  type: "search_result_location";
  /** The full text of the cited block range, concatenated. Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns. */
  cited_text: string;
  /** Exclusive 0-based end index of the cited block range in the source's `content` array. Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`. */
  end_block_index: number;
  /** 0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results. Counted separately from `document_index`; server-side web search results are not included in this count. */
  search_result_index: number; // minimum: 0
  source: string;
  /** 0-based index of the first cited block in the source's `content` array. */
  start_block_index: number; // minimum: 0
  title: string | null;
}

interface BetaThinkingConfigEnabled {
  type: "enabled";
  /** Determines how many tokens Claude can use for its internal reasoning process. Larger budgets can enable more thorough analysis for complex problems, improving response quality. Must be ≥1024 and less than `max_tokens`. See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=typescript) for details. */
  budget_tokens: number; // minimum: 1024
  /** Controls for block binding: what happens when a thinking block this request sends back fails the conversation check. `null`, absent or an empty object means every default. */
  block_binding?: BetaThinkingBlockBinding | null; // beta header: thinking-binding-controls-2026-08-01
  /**
   * Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=typescript#controlling-thinking-display).
   * - `"updates"`: beta header: thinking-display-updates-2026-08-18
   * - `"titles"`: beta header: thinking-display-titles-2026-12-01
   */
  display?: "summarized" | "omitted" | "updates" | "titles" | null;
}

interface BetaThinkingConfigDisabled {
  type: "disabled";
}

interface BetaThinkingConfigBetweenTools {
  type: "between_tools";
}

interface BetaThinkingConfigAdaptive {
  type: "adaptive";
  /** Controls for block binding: what happens when a thinking block this request sends back fails the conversation check. `null`, absent or an empty object means every default. */
  block_binding?: BetaThinkingBlockBinding | null; // beta header: thinking-binding-controls-2026-08-01
  /**
   * Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=typescript#controlling-thinking-display).
   * - `"updates"`: beta header: thinking-display-updates-2026-08-18
   * - `"titles"`: beta header: thinking-display-titles-2026-12-01
   */
  display?: "summarized" | "omitted" | "updates" | "titles" | null;
}

interface BetaThinkingBlockBinding {
  /** "error" (default) | "drop_block". What happens when a thinking block in `messages` fails the conversation check (it was created in a different conversation, or the messages before it have changed since). "error" fails the request with a 400 error. "drop_block" removes the failing blocks and the request proceeds; each removal is reported in `input_transformations`. */
  prefix_mismatch_behavior?: BetaThinkingPrefixMismatchBehavior | null;
}

type BetaThinkingPrefixMismatchBehavior = "error" | "drop_block";

/** The model will automatically decide whether to use tools. */
interface BetaToolChoiceAuto {
  type: "auto";
  /** Whether to disable parallel tool use. Defaults to `false`. If set to `true`, the model will output at most one tool use. */
  disable_parallel_tool_use?: boolean;
}

/** The model will use any available tools. */
interface BetaToolChoiceAny {
  type: "any";
  /** Whether to disable parallel tool use. Defaults to `false`. If set to `true`, the model will output exactly one tool use. */
  disable_parallel_tool_use?: boolean;
}

/** The model will use the specified tool with `tool_choice.name`. */
interface BetaToolChoiceTool {
  type: "tool";
  /** The name of the tool to use. */
  name: string;
  /** Whether to disable parallel tool use. Defaults to `false`. If set to `true`, the model will output exactly one tool use. */
  disable_parallel_tool_use?: boolean;
}

/** The model will not be allowed to use tools. */
interface BetaToolChoiceNone {
  type: "none";
}

interface InputSchema {
  type: "object";
  properties?: Record<string, unknown> | null;
  required?: Array<string> | null;
}

interface BetaComputerToolsetConfigs {
  /** `type`'s config overrides. */
  type?: BetaComputerTypeConfig | null;
  /** `cursor_position`'s config overrides. */
  cursor_position?: BetaComputerCursorPositionConfig | null;
  /** `double_click`'s config overrides. */
  double_click?: BetaComputerDoubleClickConfig | null;
  /** `hold_key`'s config overrides. */
  hold_key?: BetaComputerHoldKeyConfig | null;
  /** `key`'s config overrides. */
  key?: BetaComputerKeyConfig | null;
  /** `left_click`'s config overrides. */
  left_click?: BetaComputerLeftClickConfig | null;
  /** `left_click_drag`'s config overrides. */
  left_click_drag?: BetaComputerLeftClickDragConfig | null;
  /** `left_mouse_down`'s config overrides. */
  left_mouse_down?: BetaComputerLeftMouseDownConfig | null;
  /** `left_mouse_up`'s config overrides. */
  left_mouse_up?: BetaComputerLeftMouseUpConfig | null;
  /** `middle_click`'s config overrides. */
  middle_click?: BetaComputerMiddleClickConfig | null;
  /** `mouse_move`'s config overrides. */
  mouse_move?: BetaComputerMouseMoveConfig | null;
  /** `right_click`'s config overrides. */
  right_click?: BetaComputerRightClickConfig | null;
  /** `screenshot`'s config overrides. */
  screenshot?: BetaComputerScreenshotConfig | null;
  /** `scroll`'s config overrides. */
  scroll?: BetaComputerScrollConfig | null;
  /** `triple_click`'s config overrides. */
  triple_click?: BetaComputerTripleClickConfig | null;
  /** `wait`'s config overrides. */
  wait?: BetaComputerWaitConfig | null;
  /** `zoom`'s config overrides. */
  zoom?: BetaComputerZoomConfig | null;
}

interface BetaComputerTypeConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerCursorPositionConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerDoubleClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerHoldKeyConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerKeyConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerLeftClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerLeftClickDragConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerLeftMouseDownConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerLeftMouseUpConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerMiddleClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerMouseMoveConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerRightClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerScreenshotConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerScrollConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerTripleClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerWaitConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaComputerZoomConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaUserLocation {
  type: "approximate";
  /** The city of the user. */
  city?: string | null; // minLength: 1, maxLength: 255
  /** The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user. */
  country?: string | null; // minLength: 2, maxLength: 2
  /** The region of the user. */
  region?: string | null; // minLength: 1, maxLength: 255
  /** The [IANA timezone](https://nodatime.org/TimeZones) of the user. */
  timezone?: string | null; // minLength: 1, maxLength: 255
}

interface BetaWebFetchURLSources {
  /** Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[]. */
  client_tool_results?: BetaWebFetchURLSourceAll | BetaWebFetchURLSourceNone | BetaWebFetchURLSourceOnly | BetaWebFetchURLSourceExcept;
  /** Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute. */
  server_tool_results?: BetaWebFetchURLSourceAll | BetaWebFetchURLSourceNone | BetaWebFetchURLSourceOnly | BetaWebFetchURLSourceExcept;
  /** Whether URLs in user messages are fetchable: "all" or "none". */
  user_input?: BetaWebFetchURLSourceAll | BetaWebFetchURLSourceNone;
}

/** The `url_sources` variant under which a source contributes in full: every result of the tool filter's source, or all user input. */
interface BetaWebFetchURLSourceAll {
  type: "all";
}

/** The `url_sources` variant under which a source contributes nothing: no result of the tool filter's source, or no user input. */
interface BetaWebFetchURLSourceNone {
  type: "none";
}

/** The tool filter variant under which only the named tools' results contribute. */
interface BetaWebFetchURLSourceOnly {
  type: "only";
  tools: Array<BetaWebFetchURLSourceToolReference>;
}

/** The tool filter variant under which every result but the named tools' contributes. */
interface BetaWebFetchURLSourceExcept {
  type: "except";
  tools: Array<BetaWebFetchURLSourceToolReference>;
}

/** One entry of a tool filter's `tools`: it must name a tool declared in this request's `tools[]`. */
interface BetaWebFetchURLSourceToolReference {
  type: "tool_reference";
  name: string;
}

interface BetaMCPToolConfig {
  defer_loading?: boolean;
  enabled?: boolean;
}

interface BetaMCPToolDefaultConfig {
  defer_loading?: boolean;
  enabled?: boolean;
}

interface BetaBrowserToolsetConfigs {
  /** `type`'s config overrides. */
  type?: BetaBrowserTypeConfig | null;
  /** `close_tab`'s config overrides. */
  close_tab?: BetaBrowserCloseTabConfig | null;
  /** `double_click`'s config overrides. */
  double_click?: BetaBrowserDoubleClickConfig | null;
  /** `file_upload`'s config overrides. */
  file_upload?: BetaBrowserFileUploadConfig | null;
  /** `find`'s config overrides. */
  find?: BetaBrowserFindConfig | null;
  /** `form_input`'s config overrides. */
  form_input?: BetaBrowserFormInputConfig | null;
  /** `get_page_text`'s config overrides. */
  get_page_text?: BetaBrowserGetPageTextConfig | null;
  /** `hold_key`'s config overrides. */
  hold_key?: BetaBrowserHoldKeyConfig | null;
  /** `hover`'s config overrides. */
  hover?: BetaBrowserHoverConfig | null;
  /** `javascript_exec`'s config overrides. */
  javascript_exec?: BetaBrowserJavascriptExecConfig | null;
  /** `key`'s config overrides. */
  key?: BetaBrowserKeyConfig | null;
  /** `left_click`'s config overrides. */
  left_click?: BetaBrowserLeftClickConfig | null;
  /** `left_click_drag`'s config overrides. */
  left_click_drag?: BetaBrowserLeftClickDragConfig | null;
  /** `left_mouse_down`'s config overrides. */
  left_mouse_down?: BetaBrowserLeftMouseDownConfig | null;
  /** `left_mouse_up`'s config overrides. */
  left_mouse_up?: BetaBrowserLeftMouseUpConfig | null;
  /** `list_tabs`'s config overrides. */
  list_tabs?: BetaBrowserListTabsConfig | null;
  /** `middle_click`'s config overrides. */
  middle_click?: BetaBrowserMiddleClickConfig | null;
  /** `mouse_move`'s config overrides. */
  mouse_move?: BetaBrowserMouseMoveConfig | null;
  /** `navigate`'s config overrides. */
  navigate?: BetaBrowserNavigateConfig | null;
  /** `new_tab`'s config overrides. */
  new_tab?: BetaBrowserNewTabConfig | null;
  /** `read_console`'s config overrides. */
  read_console?: BetaBrowserReadConsoleConfig | null;
  /** `read_network`'s config overrides. */
  read_network?: BetaBrowserReadNetworkConfig | null;
  /** `read_page`'s config overrides. */
  read_page?: BetaBrowserReadPageConfig | null;
  /** `right_click`'s config overrides. */
  right_click?: BetaBrowserRightClickConfig | null;
  /** `screenshot`'s config overrides. */
  screenshot?: BetaBrowserScreenshotConfig | null;
  /** `scroll`'s config overrides. */
  scroll?: BetaBrowserScrollConfig | null;
  /** `scroll_to`'s config overrides. */
  scroll_to?: BetaBrowserScrollToConfig | null;
  /** `switch_tab`'s config overrides. */
  switch_tab?: BetaBrowserSwitchTabConfig | null;
  /** `triple_click`'s config overrides. */
  triple_click?: BetaBrowserTripleClickConfig | null;
  /** `wait`'s config overrides. */
  wait?: BetaBrowserWaitConfig | null;
  /** `zoom`'s config overrides. */
  zoom?: BetaBrowserZoomConfig | null;
}

interface BetaBrowserTypeConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserCloseTabConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserDoubleClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserFileUploadConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserFindConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserFormInputConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserGetPageTextConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserHoldKeyConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserHoverConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserJavascriptExecConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserKeyConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserLeftClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserLeftClickDragConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserLeftMouseDownConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserLeftMouseUpConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserListTabsConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserMiddleClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserMouseMoveConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserNavigateConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserNewTabConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserReadConsoleConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserReadNetworkConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserReadPageConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserRightClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserScreenshotConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserScrollConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserScrollToConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserSwitchTabConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserTripleClickConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserWaitConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}

interface BetaBrowserZoomConfig {
  /** Defer loading for this member. Must resolve to the same value on every enabled member of the toolset. */
  defer_loading?: boolean | null;
  /** Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema. */
  enabled?: boolean | null;
}
```
