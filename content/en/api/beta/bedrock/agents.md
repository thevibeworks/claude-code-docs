---
title: Agents (Amazon Bedrock)
url: https://platform.claude.com/docs/en/api/beta/bedrock/agents
---

# Agents (Amazon Bedrock)

To set up the client, see [Claude Managed Agents for Amazon Bedrock](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock?sdk_languages=http).

## Create Agent

**POST** `/anthropic/v1/agents`

Create Agent

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `string`

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

### Body parameters

- `execution_identity: BetaManagedAgentsBedrockExecutionIdentityParams`

  The IAM role, in your account, that a session of this agent can take when its create-session request names no role (see the text of `execution_identity` on create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. This field is required: if a create-agent request names no role, or an empty one, Amazon Bedrock refuses it with a 400 error. The role cannot be set, changed or removed after the agent is created: a different role needs a new agent. This field does not limit the roles of the agent's sessions: a create-session request can name another role. It is not the execution role of the session's sandbox. Only a caller that signs in as an IAM role can send a role, so only such a caller can create an agent.

  - `BetaManagedAgentsAWSRoleExecutionIdentityParams object`

    An AWS IAM role principal.

    - `type: "aws_role"`

    - `role_arn: string`

      The IAM role's ARN, e.g. "arn:aws:iam::123456789012:role/my-agent-runner". Maximum 2048 characters.

      maxLength: 2048, pattern: ^arn:aws(-[a-z]+)*:iam::[0-9]{12}:role/[\w+=,.@/-]+$

- `model: string or BetaManagedAgentsBedrockModelConfigParams`

  Model identifier. Amazon Bedrock takes an inference profile ID, such as `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400 error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference profile ID as a string, or as `id` in an object.

  - `string`

  - `BetaManagedAgentsBedrockModelConfigParams object`

    An object that defines additional configuration control over model use

    - `id: string`

      The inference profile ID of the model, such as `us.anthropic.claude-sonnet-5-5`.

      minLength: 1, maxLength: 256

    - `effort: optional "low" or "medium" or "high" or 2 more or BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or 3 more or null`

      How hard Claude works on each inference call. Accepts a bare level string (`"high"`) or `{"type": "high"}`. When omitted, the model's default level applies, if the model has one. An agent update that omits it and sends the stored model ID keeps the stored level, if the model still accepts that level.

      - `"low"`

        Low effort. Favors latency over reasoning depth.

      - `"medium"`

        Medium effort. Balances latency and reasoning depth.

      - `"high"`

        High effort. Favors reasoning depth.

      - `"xhigh"`

        Extra-high effort. Not all models accept this level.

      - `"max"`

        Maximum effort. Favors reasoning depth over latency.

      - `BetaManagedAgentsEffortLow object`

        Low effort. Favors latency over reasoning depth.

        - `type: "low"`

      - `BetaManagedAgentsEffortMedium object`

        Medium effort. Balances latency and reasoning depth.

        - `type: "medium"`

      - `BetaManagedAgentsEffortHigh object`

        High effort. Favors reasoning depth.

        - `type: "high"`

      - `BetaManagedAgentsEffortXhigh object`

        Extra-high effort. Not all models accept this level.

        - `type: "xhigh"`

      - `BetaManagedAgentsEffortMax object`

        Maximum effort. Favors reasoning depth over latency.

        - `type: "max"`

- `name: string`

  Human-readable name for the agent.

  minLength: 1, maxLength: 256

- `description: optional string or null`

  Description of what the agent does.

  maxLength: 2048

- `mcp_servers: optional array of BetaManagedAgentsGatewayMCPServerParams or null`

  MCP servers this agent connects to. Maximum 20. Names must be unique within the array. Every server must be referenced by an `mcp_toolset` in `tools`; unreferenced servers are rejected. Null is treated as an empty array.

  - `BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams object`

    MCP server connection through an Amazon Bedrock AgentCore gateway.

    - `type: "aws_agentcore_gateway"`

    - `gateway_arn: string`

      ARN of the gateway. Each server of an agent names a different gateway.

      minLength: 1, maxLength: 2048, pattern: ^arn:aws:bedrock-agentcore:[a-z]{2}(-[a-z]+)+-[0-9]:[0-9]{12}:gateway/([0-9a-z]-?){1,48}-[0-9a-z]{10}$

    - `name: string`

      Unique name for this server, referenced by mcp_toolset configurations. 1-255 characters.

      minLength: 1, maxLength: 255

- `metadata: optional map[string]`

  Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

- `multiagent: optional BetaManagedAgentsBedrockMultiagentParams or null`

  Multiagent orchestration configuration. Amazon Bedrock supports only the `coordinator` type: a request with any other type fails with a 400 error.

  - `BetaManagedAgentsBedrockMultiagentCoordinatorParams object`

    A coordinator topology: the session's primary thread orchestrates work by spawning session threads, each running an agent drawn from the `agents` roster.

    - `type: "coordinator"`

    - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntryParams`

      Agents the coordinator may spawn as session threads. 1–20 entries. Each entry is an agent ID string, a versioned `{"type":"agent","id","version"}` reference, or `{"type":"self"}` to allow recursive self-invocation. Entries must reference distinct agents (after resolving `self` and string forms); at most one `self`. No two entries can name agents with the same name, in any letter case. Referenced agents must exist, must not be archived, and must not themselves have `multiagent` set (depth limit 1).

      - `string`

      - `BetaManagedAgentsAgentParams object`

        Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version

        - `type: "agent"`

        - `id: string`

          The `agent` ID.

          minLength: 1, maxLength: 128

        - `version: optional number`

          The specific `agent` version to use. Omit to use the latest version. Must be at least 1 if specified.

          format: int32

      - `BetaManagedAgentsMultiagentSelfParams object`

        Sentinel roster entry meaning "the agent that owns this configuration". Resolved server-side to a concrete agent reference.

        - `type: "self"`

- `skills: optional array of BetaManagedAgentsSandboxSkillParams or null`

  Folders of skills available to the agent. Maximum 20. Null is treated as an empty array.

  - `BetaManagedAgentsSandboxPathSkillParams object`

    A folder in the session's sandbox that contains skills. The session's agent must have the `read` tool enabled.

    - `type: "sandbox_path"`

    - `path: string`

      Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".." segment and no template variable. Not `/mnt/memory` or anything under it, because sessions write there.

      minLength: 1, maxLength: 1024, pattern: ^/[\x20-\x7E]*$

  - `BetaManagedAgentsS3MountSkillParams object`

    An S3 folder that contains skills. It is mounted read-only at `mount_path` each time the session's sandbox starts. S3 folders and files must be turned on for your account (ask your AWS contact), or any request that names this entry fails with a 400 error. The session's `environment_id` must name an AgentCore Runtime on platform version V2, or an endpoint of one, and that runtime's image must be able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build one). Otherwise the create-session request fails with a 400 error, or every start of the sandbox fails with `s3_mount_error`. The session's agent must have the `read` tool enabled. The runtime's execution role must be able to list and read the folder. That role is not the one in `execution_identity`.

    - `type: "s3_mount"`

    - `mount_path: string`

      Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A segment is the text between two `/`, or the text after the last `/`. Not `/mnt/workspace`, `/mnt/memory`, or anything under either.

      maxLength: 1024, pattern: ^/mnt(/[A-Za-z0-9._-]+)+$

    - `region: string`

      AWS Region of the bucket, such as `us-east-1`.

      minLength: 1, maxLength: 32, pattern: ^[a-z]{2}(-[a-z]+)+-[0-9]+$

    - `s3_uri: string`

      The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 1024 characters, with any `{session_id}` filled in. The bucket must be a general purpose bucket. Use the bucket's name, not an access point alias. A folder name can be the template variable `{session_id}`. Send those characters as written: the service replaces them with each session's own ID when that session is created.

      maxLength: 1024, pattern: ^s3://[a-z0-9][a-z0-9.-]{1,61}[a-z0-9](/(\{session_id\}|[A-Za-z0-9][A-Za-z0-9._-]{0,254}))+/?$

- `system: optional string or null`

  System prompt for the agent.

  maxLength: 100000

- `tools: optional array of BetaManagedAgentsBedrockAgentToolParams or null`

  Tool configurations available to the agent. Maximum 128. Null is treated as an empty array. `web_fetch` and `web_search` are not supported on Amazon Bedrock: a `configs` entry that names either fails with a 400 error.

  - `BetaManagedAgentsAgentToolset20260401Params object`

    Configuration for built-in agent tools. Use this to enable or disable groups of tools available to the agent.

    - `type: "agent_toolset_20260401"`

    - `configs: optional array of BetaManagedAgentsAgentToolConfigParams`

      Per-tool configuration overrides.

      - `BetaManagedAgentsBashToolConfigParams object`

        Configuration override for the bash tool.

        - `type: optional "bash"`

        - `name: "bash"`

          Must be "bash".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

            - `type: "always_allow"`

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

            - `type: "always_ask"`

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `type: "auto"`

      - `BetaManagedAgentsEditToolConfigParams object`

        Configuration override for the edit tool.

        - `type: optional "edit"`

        - `name: "edit"`

          Must be "edit".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsReadToolConfigParams object`

        Configuration override for the read tool.

        - `type: optional "read"`

        - `name: "read"`

          Must be "read".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWriteToolConfigParams object`

        Configuration override for the write tool.

        - `type: optional "write"`

        - `name: "write"`

          Must be "write".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGlobToolConfigParams object`

        Configuration override for the glob tool.

        - `type: optional "glob"`

        - `name: "glob"`

          Must be "glob".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGrepToolConfigParams object`

        Configuration override for the grep tool.

        - `type: optional "grep"`

        - `name: "grep"`

          Must be "grep".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWebFetchToolConfigParams object`

        Configuration override for the web_fetch tool.

        - `type: optional "web_fetch"`

        - `name: "web_fetch"`

          Must be "web_fetch".

        - `allowed_domains: optional array of string`

          Only fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

        - `blocked_domains: optional array of string`

          Never fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `max_content_tokens: optional number or null`

          Maximum number of tokens of fetched text content to include in context per call. Does not apply to binary content such as PDFs.

          format: int32

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `url_sources: optional BetaManagedAgentsWebFetchURLSourcesParams or null`

          Which sources contribute URLs the tool may fetch. Omit to allow every source.

          - `client_tool_results: optional BetaManagedAgentsWebFetchURLSourceToolFilterParams or null`

            Which custom tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be a custom tool in the same tools array.

            - `BetaManagedAgentsWebFetchURLSourceShorthand = "all" or "none"`

              String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

              - `"all"`

              - `"none"`

            - `BetaManagedAgentsWebFetchURLSourceToolFilter = BetaManagedAgentsWebFetchURLSourceAll or BetaManagedAgentsWebFetchURLSourceNone or BetaManagedAgentsWebFetchURLSourceOnly or BetaManagedAgentsWebFetchURLSourceExcept`

              Which tools' results contribute URLs that may be fetched.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

          - `server_tool_results: optional BetaManagedAgentsWebFetchURLSourceToolFilterParams or null`

            Which of the web_search and web_fetch tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be "web_search" or "web_fetch".

          - `user_input: optional BetaManagedAgentsWebFetchURLSourceUserInputParams or null`

            Whether URLs in the text of user messages may be fetched: "all" (the default) or "none".

            - `BetaManagedAgentsWebFetchURLSourceShorthand = "all" or "none"`

              String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

            - `BetaManagedAgentsWebFetchURLSourceUserInput = BetaManagedAgentsWebFetchURLSourceAll or BetaManagedAgentsWebFetchURLSourceNone`

              Whether URLs in the text of user messages may be fetched.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

      - `BetaManagedAgentsWebSearchToolConfigParams object`

        Configuration override for the web_search tool.

        - `type: optional "web_search"`

        - `name: "web_search"`

          Must be "web_search".

        - `allowed_domains: optional array of string`

          Only return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

        - `blocked_domains: optional array of string`

          Never return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `user_location: optional BetaManagedAgentsUserLocation or null`

          Approximate user location for search result localization.

          - `type: "approximate"`

            Location precision. Only "approximate" is supported.

          - `city: optional string or null`

            City name.

            minLength: 1, maxLength: 255

          - `country: optional string or null`

            Two-letter ISO 3166-1 country code, uppercase.

            pattern: ^[A-Z]{2}$

          - `region: optional string or null`

            Region or state name.

            minLength: 1, maxLength: 255

          - `timezone: optional string or null`

            IANA timezone identifier, e.g. "America/Los_Angeles".

            minLength: 1, maxLength: 255

    - `default_config: optional BetaManagedAgentsAgentToolsetDefaultConfigParams or null`

      Default configuration applied to all tools in this set.

      - `enabled: optional boolean or null`

        Whether tools are enabled and available to Claude by default. Defaults to true if not specified.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Default permission policy for tools. Controls whether tool calls are auto-approved or require confirmation.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMCPToolsetParams object`

    Configuration for tools from an MCP server defined in `mcp_servers`.

    - `type: "mcp_toolset"`

    - `mcp_server_name: string`

      Name of the MCP server. Must match a server name from the mcp_servers array. 1-255 characters.

      minLength: 1, maxLength: 255

    - `configs: optional array of BetaManagedAgentsMCPToolConfigParams`

      Per-tool configuration overrides.

      - `name: string`

        Name of the MCP tool to configure. 1-128 characters.

        minLength: 1, maxLength: 128

      - `enabled: optional boolean or null`

        Whether this tool is enabled. Overrides the `default_config` setting.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Permission policy for this tool. Overrides the `default_config` setting.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: optional BetaManagedAgentsMCPToolsetDefaultConfigParams or null`

      Default configuration for all tools from this server.

      - `enabled: optional boolean or null`

        Whether tools are enabled by default. Defaults to true if not specified.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Default permission policy for tools from this server.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsCustomToolParams object`

    A custom tool that the API client runs rather than the agent. Calls reach the client as `agent.custom_tool_use` events, and each event says what the client does next. The tool's `permission_policy` sets how the server decides each call: it allows the call (`always_allow`), asks for a `user.tool_confirmation` first (`always_ask`), or judges each call and can allow it, ask or refuse it (`auto`).

    - `type: "custom"`

    - `description: string`

      Description of what the tool does, shown to the agent to help it decide when to use the tool.

      minLength: 1

    - `input_schema: BetaManagedAgentsCustomToolInputSchema`

      JSON Schema defining the expected input parameters for the tool.

      - `type: "object"`

      - `properties: optional map[unknown] or null`

      - `required: optional array of string or null`

    - `name: string`

      Unique name for the tool. 1-128 characters; letters, digits, underscores, and hyphens.

      minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

    - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

      Permission policy for this tool, evaluated by the server for each call. The decision is in `evaluated_permission` on the call's `agent.custom_tool_use` event. On allow the client runs the tool and sends `user.custom_tool_result`. On ask the client first answers with `user.tool_confirmation` naming the event id and, if it allowed the call, runs the tool and sends `user.custom_tool_result` for the same id. On deny the client does not run the tool: the server closes the call with an error result itself, any result the client sends for that id has no effect, and the agent continues. Defaults to always_allow.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMemoryToolset20261030Params object`

    Gives an agent the memory tools, through which it reads and writes the memory stores attached to its session. An entry with `type` alone enables every memory tool with `always_allow`.

    A thread is offered a memory tool only if its own agent's entry enables it and the session has a `memory_store` resource. A writing tool also needs a store attached `read_write`.

    - `type: "memory_toolset_20261030"`

    - `configs: optional array of BetaManagedAgentsMemoryToolConfigParams or null`

      Per-tool configuration overrides. Null is treated as an empty array.

      - `type: optional BetaManagedAgentsMemoryToolName`

        Optional. Must equal `name`.

        - `"memory_list"`

        - `"memory_read"`

        - `"memory_search"`

        - `"memory_write"`

        - `"memory_str_replace"`

        - `"memory_append"`

        - `"memory_delete"`

      - `name: BetaManagedAgentsMemoryToolName`

        The memory tool this entry configures. At most one entry per tool.

      - `enabled: optional boolean or null`

        Whether this tool is enabled and available to Claude. Overrides the default_config setting.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Permission policy for this tool. Overrides the default_config setting.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: optional BetaManagedAgentsAgentToolsetDefaultConfigParams or null`

      Default configuration applied to all tools in this set. Defaults: `enabled` true, `permission_policy` `always_allow`.

### Returns

- `BetaManagedAgentsBedrockAgent object`

  A Managed Agents `agent` on Amazon Bedrock.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `created_by: BetaManagedAgentsCallerIdentity or null`

    The caller that created the agent. The same on every version. Null when no creator was recorded.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `description: string or null`

    Description of what the agent does. Null until set.

  - `mcp_servers: array of BetaManagedAgentsGatewayMCPServer`

    MCP servers the agent connects to.

    - `BetaManagedAgentsAWSAgentCoreGatewayMCPServer object`

      MCP server connection through an Amazon Bedrock AgentCore gateway as returned in API responses.

      - `type: "aws_agentcore_gateway"`

      - `gateway_arn: string`

        ARN of the gateway.

      - `name: string`

        Unique name of this server, referenced by mcp_toolset configurations.

  - `metadata: map[string]`

    Arbitrary key-value metadata.

  - `model: BetaManagedAgentsModelConfig`

    Model the agent uses.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

    - `effort: optional BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or BetaManagedAgentsEffortHigh or 2 more`

      How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

      - `BetaManagedAgentsEffortLow object`

        Low effort. Favors latency over reasoning depth.

        - `type: "low"`

      - `BetaManagedAgentsEffortMedium object`

        Medium effort. Balances latency and reasoning depth.

        - `type: "medium"`

      - `BetaManagedAgentsEffortHigh object`

        High effort. Favors reasoning depth.

        - `type: "high"`

      - `BetaManagedAgentsEffortXhigh object`

        Extra-high effort. Not all models accept this level.

        - `type: "xhigh"`

      - `BetaManagedAgentsEffortMax object`

        Maximum effort. Favors reasoning depth over latency.

        - `type: "max"`

    - `inference_geo: optional string`

      Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

    - `speed: optional "standard" or "fast"`

      Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

      - `"standard"`

      - `"fast"`

  - `multiagent: BetaManagedAgentsBedrockMultiagent or null`

    Multiagent orchestration configuration. Null when the agent is single-threaded.

    - `BetaManagedAgentsBedrockMultiagentCoordinator object`

      Resolved coordinator topology with a concrete agent roster.

      - `type: "coordinator"`

      - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntry`

        Agents the coordinator may spawn as session threads, each resolved to a specific version.

        - `BetaManagedAgentsAgentReference object`

          A resolved agent reference with a concrete version.

          - `type: "agent"`

          - `id: string`

          - `version: number`

            format: int32

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `skills: array of BetaManagedAgentsSandboxSkill`

    Folders of skills available to the agent.

    - `BetaManagedAgentsSandboxPathSkill object`

      A folder in the session's sandbox that contains skills, as returned in API responses.

      - `type: "sandbox_path"`

      - `path: string`

        Absolute path of the folder.

    - `BetaManagedAgentsS3MountSkill object`

      An S3 folder that contains skills, as returned in API responses.

      - `type: "s3_mount"`

      - `mount_path: string`

        Where the folder is mounted in the sandbox.

      - `region: string`

        AWS Region of the bucket.

      - `s3_uri: string`

        The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as written.

  - `system: string or null`

    System prompt. Null until set.

  - `tools: array of BetaManagedAgentsBedrockAgentTool`

    Tool configurations available to the agent, with every default filled in.

    - `BetaManagedAgentsAgentToolset20260401 object`

      - `type: "agent_toolset_20260401"`

      - `configs: array of BetaManagedAgentsAgentToolConfig`

        - `BetaManagedAgentsBashToolConfig object`

          Configuration for the bash tool.

          - `type: "bash"`

          - `enabled: boolean`

          - `name: "bash"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

              - `type: "always_allow"`

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

              - `type: "always_ask"`

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `type: "auto"`

        - `BetaManagedAgentsEditToolConfig object`

          Configuration for the edit tool.

          - `type: "edit"`

          - `enabled: boolean`

          - `name: "edit"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsReadToolConfig object`

          Configuration for the read tool.

          - `type: "read"`

          - `enabled: boolean`

          - `name: "read"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWriteToolConfig object`

          Configuration for the write tool.

          - `type: "write"`

          - `enabled: boolean`

          - `name: "write"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGlobToolConfig object`

          Configuration for the glob tool.

          - `type: "glob"`

          - `enabled: boolean`

          - `name: "glob"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGrepToolConfig object`

          Configuration for the grep tool.

          - `type: "grep"`

          - `enabled: boolean`

          - `name: "grep"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWebFetchToolConfig object`

          Configuration for the web_fetch tool.

          - `type: "web_fetch"`

          - `enabled: boolean`

          - `name: "web_fetch"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `url_sources: BetaManagedAgentsWebFetchURLSources or null`

            Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

            - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

            - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

            - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput or null`

              Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `max_content_tokens: optional number or null`

            format: int32

        - `BetaManagedAgentsWebSearchToolConfig object`

          Configuration for the web_search tool.

          - `type: "web_search"`

          - `enabled: boolean`

          - `name: "web_search"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `user_location: optional BetaManagedAgentsUserLocation or null`

            Approximate user location for search result localization.

            - `type: "approximate"`

              Location precision. Only "approximate" is supported.

            - `city: optional string or null`

              City name.

              minLength: 1, maxLength: 255

            - `country: optional string or null`

              Two-letter ISO 3166-1 country code, uppercase.

              pattern: ^[A-Z]{2}$

            - `region: optional string or null`

              Region or state name.

              minLength: 1, maxLength: 255

            - `timezone: optional string or null`

              IANA timezone identifier, e.g. "America/Los_Angeles".

              minLength: 1, maxLength: 255

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMCPToolset object`

      - `type: "mcp_toolset"`

      - `configs: array of BetaManagedAgentsMCPToolConfig`

        - `enabled: boolean`

        - `name: string`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

        Resolved default configuration for all tools from an MCP server.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `mcp_server_name: string`

    - `BetaManagedAgentsCustomTool object`

      A custom tool as returned in API responses.

      - `type: "custom"`

      - `description: string`

      - `input_schema: BetaManagedAgentsCustomToolInputSchema`

        JSON Schema for custom tool input parameters.

        - `type: "object"`

        - `properties: optional map[unknown] or null`

        - `required: optional array of string or null`

      - `name: string`

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for this tool. Can be absent when none was set, which means always_allow.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMemoryToolset20261030 object`

      The memory toolset of an agent, with every default filled in.

      - `type: "memory_toolset_20261030"`

      - `configs: array of BetaManagedAgentsMemoryToolConfig`

        The entries the request sent, in its order. Empty if it sent none.

        - `type: BetaManagedAgentsMemoryToolName`

          The same value as `name`.

          - `"memory_list"`

          - `"memory_read"`

          - `"memory_search"`

          - `"memory_write"`

          - `"memory_str_replace"`

          - `"memory_append"`

          - `"memory_delete"`

        - `enabled: boolean`

        - `name: BetaManagedAgentsMemoryToolName`

          Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The agent's current version. Starts at 1 and increments when an update changes the agent.

    format: int32

  - `execution_identity: optional BetaManagedAgentsBedrockExecutionIdentity or null`

    The IAM role that a session of this agent can take when its create-session request names no role (see the text of `execution_identity` on create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is set when the agent is created and never changes, so every version returns the same value. A different role needs a new agent. This field does not limit the roles of the agent's sessions: a create-session request can name another role. It is not the execution role of the session's sandbox. This field is null only for an agent that was stored with no role, which no request can create.

    - `BetaManagedAgentsAWSRoleExecutionIdentity object`

      An AWS IAM role principal as returned in API responses.

      - `type: "aws_role"`

      - `role_arn: string`

        The IAM role's ARN.

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/agents \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
    -d '{
          "execution_identity": {
            "role_arn": "arn:aws:iam::111122223333:role/ExampleAgentRole",
            "type": "aws_role"
          },
          "model": "us.anthropic.claude-sonnet-5-5",
          "name": "My First Agent",
          "description": "A general-purpose starter agent.",
          "metadata": {
            "foo": "bar"
          },
          "skills": [
            {
              "path": "/workspace/skills",
              "type": "sandbox_path"
            }
          ],
          "system": "You are a general-purpose agent that can research, write code, run commands, and use connected tools to complete the user'\''s task end to end.",
          "tools": [
            {
              "type": "agent_toolset_20260401"
            }
          ]
        }'
```

#### Response (200)

```json
{
  "id": "agent_011CZkYpogX7uDKUyvBTophP",
  "archived_at": null,
  "created_at": "2026-03-15T10:00:00Z",
  "created_by": {
    "arn": "arn:aws:iam::111122223333:role/ExampleRole",
    "role_id": "AROAEXAMPLEID",
    "type": "role_actor"
  },
  "description": "A general-purpose starter agent.",
  "mcp_servers": [
    {
      "gateway_arn": "arn:aws:bedrock-agentcore:us-east-1:111122223333:gateway/example-gateway-a1b2c3d4e5",
      "name": "example-mcp",
      "type": "aws_agentcore_gateway"
    }
  ],
  "metadata": {
    "foo": "bar"
  },
  "model": {
    "id": "us.anthropic.claude-sonnet-5-5",
    "effort": {
      "type": "low"
    },
    "inference_geo": "inference_geo",
    "speed": "standard"
  },
  "multiagent": null,
  "name": "My First Agent",
  "resource_arn": null,
  "skills": [
    {
      "path": "/workspace/skills",
      "type": "sandbox_path"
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
    },
    {
      "configs": [],
      "default_config": {
        "enabled": true,
        "permission_policy": {
          "type": "always_ask"
        }
      },
      "mcp_server_name": "example-mcp",
      "type": "mcp_toolset"
    }
  ],
  "type": "agent",
  "updated_at": "2026-03-15T10:00:00Z",
  "version": 1,
  "execution_identity": {
    "role_arn": "arn:aws:iam::111122223333:role/ExampleAgentRole",
    "type": "aws_role"
  }
}
```

## List Agents

**GET** `/anthropic/v1/agents`

List Agents

### Query parameters

- `"created_at[gte]": optional string`

  Return agents created at or after this time (inclusive).

  format: date-time

- `"created_at[lte]": optional string`

  Return agents created at or before this time (inclusive).

  format: date-time

- `include_archived: optional boolean`

  Include archived agents in results. Defaults to false.

- `limit: optional number`

  Maximum results per page. Default 20, maximum 100.

  format: int32

- `page: optional string`

  Opaque pagination cursor from a previous response.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `string`

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

### Returns

- `data: array of BetaManagedAgentsBedrockAgentListItem`

  List of agents.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `model: BetaManagedAgentsBedrockAgentListItemModel`

    Model the agent uses. A list returns only the model's `id`.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The version of the agent that this item shows. In the list of agents, it is the agent's current version. In the list of an agent's versions, each item shows a different version. Starts at 1 and increments when an update changes the agent.

    format: int32

- `next_page: optional string or null`

  Opaque cursor for the next page. Null or omitted when there are no more results.

  pattern: ^page_[A-Za-z0-9_-]+$

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/agents \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "agent_011CZkYpogX7uDKUyvBTophP",
      "archived_at": null,
      "created_at": "2026-03-15T10:00:00Z",
      "model": {
        "id": "us.anthropic.claude-sonnet-5-5"
      },
      "name": "My First Agent",
      "resource_arn": null,
      "type": "agent",
      "updated_at": "2026-03-15T10:00:00Z",
      "version": 1
    }
  ],
  "next_page": "page_N"
}
```

## Get Agent

**GET** `/anthropic/v1/agents/{agent_id}`

Get Agent

### Path parameters

- `agent_id: string`

  Unique identifier of the agent to retrieve.

### Query parameters

- `version: optional number`

  Agent version. Omit for the most recent version. Must be at least 1 if specified.

  format: int32

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `string`

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

### Returns

- `BetaManagedAgentsBedrockAgent object`

  A Managed Agents `agent` on Amazon Bedrock.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `created_by: BetaManagedAgentsCallerIdentity or null`

    The caller that created the agent. The same on every version. Null when no creator was recorded.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `description: string or null`

    Description of what the agent does. Null until set.

  - `mcp_servers: array of BetaManagedAgentsGatewayMCPServer`

    MCP servers the agent connects to.

    - `BetaManagedAgentsAWSAgentCoreGatewayMCPServer object`

      MCP server connection through an Amazon Bedrock AgentCore gateway as returned in API responses.

      - `type: "aws_agentcore_gateway"`

      - `gateway_arn: string`

        ARN of the gateway.

      - `name: string`

        Unique name of this server, referenced by mcp_toolset configurations.

  - `metadata: map[string]`

    Arbitrary key-value metadata.

  - `model: BetaManagedAgentsModelConfig`

    Model the agent uses.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

    - `effort: optional BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or BetaManagedAgentsEffortHigh or 2 more`

      How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

      - `BetaManagedAgentsEffortLow object`

        Low effort. Favors latency over reasoning depth.

        - `type: "low"`

      - `BetaManagedAgentsEffortMedium object`

        Medium effort. Balances latency and reasoning depth.

        - `type: "medium"`

      - `BetaManagedAgentsEffortHigh object`

        High effort. Favors reasoning depth.

        - `type: "high"`

      - `BetaManagedAgentsEffortXhigh object`

        Extra-high effort. Not all models accept this level.

        - `type: "xhigh"`

      - `BetaManagedAgentsEffortMax object`

        Maximum effort. Favors reasoning depth over latency.

        - `type: "max"`

    - `inference_geo: optional string`

      Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

    - `speed: optional "standard" or "fast"`

      Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

      - `"standard"`

      - `"fast"`

  - `multiagent: BetaManagedAgentsBedrockMultiagent or null`

    Multiagent orchestration configuration. Null when the agent is single-threaded.

    - `BetaManagedAgentsBedrockMultiagentCoordinator object`

      Resolved coordinator topology with a concrete agent roster.

      - `type: "coordinator"`

      - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntry`

        Agents the coordinator may spawn as session threads, each resolved to a specific version.

        - `BetaManagedAgentsAgentReference object`

          A resolved agent reference with a concrete version.

          - `type: "agent"`

          - `id: string`

          - `version: number`

            format: int32

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `skills: array of BetaManagedAgentsSandboxSkill`

    Folders of skills available to the agent.

    - `BetaManagedAgentsSandboxPathSkill object`

      A folder in the session's sandbox that contains skills, as returned in API responses.

      - `type: "sandbox_path"`

      - `path: string`

        Absolute path of the folder.

    - `BetaManagedAgentsS3MountSkill object`

      An S3 folder that contains skills, as returned in API responses.

      - `type: "s3_mount"`

      - `mount_path: string`

        Where the folder is mounted in the sandbox.

      - `region: string`

        AWS Region of the bucket.

      - `s3_uri: string`

        The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as written.

  - `system: string or null`

    System prompt. Null until set.

  - `tools: array of BetaManagedAgentsBedrockAgentTool`

    Tool configurations available to the agent, with every default filled in.

    - `BetaManagedAgentsAgentToolset20260401 object`

      - `type: "agent_toolset_20260401"`

      - `configs: array of BetaManagedAgentsAgentToolConfig`

        - `BetaManagedAgentsBashToolConfig object`

          Configuration for the bash tool.

          - `type: "bash"`

          - `enabled: boolean`

          - `name: "bash"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

              - `type: "always_allow"`

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

              - `type: "always_ask"`

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `type: "auto"`

        - `BetaManagedAgentsEditToolConfig object`

          Configuration for the edit tool.

          - `type: "edit"`

          - `enabled: boolean`

          - `name: "edit"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsReadToolConfig object`

          Configuration for the read tool.

          - `type: "read"`

          - `enabled: boolean`

          - `name: "read"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWriteToolConfig object`

          Configuration for the write tool.

          - `type: "write"`

          - `enabled: boolean`

          - `name: "write"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGlobToolConfig object`

          Configuration for the glob tool.

          - `type: "glob"`

          - `enabled: boolean`

          - `name: "glob"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGrepToolConfig object`

          Configuration for the grep tool.

          - `type: "grep"`

          - `enabled: boolean`

          - `name: "grep"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWebFetchToolConfig object`

          Configuration for the web_fetch tool.

          - `type: "web_fetch"`

          - `enabled: boolean`

          - `name: "web_fetch"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `url_sources: BetaManagedAgentsWebFetchURLSources or null`

            Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

            - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

            - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

            - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput or null`

              Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `max_content_tokens: optional number or null`

            format: int32

        - `BetaManagedAgentsWebSearchToolConfig object`

          Configuration for the web_search tool.

          - `type: "web_search"`

          - `enabled: boolean`

          - `name: "web_search"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `user_location: optional BetaManagedAgentsUserLocation or null`

            Approximate user location for search result localization.

            - `type: "approximate"`

              Location precision. Only "approximate" is supported.

            - `city: optional string or null`

              City name.

              minLength: 1, maxLength: 255

            - `country: optional string or null`

              Two-letter ISO 3166-1 country code, uppercase.

              pattern: ^[A-Z]{2}$

            - `region: optional string or null`

              Region or state name.

              minLength: 1, maxLength: 255

            - `timezone: optional string or null`

              IANA timezone identifier, e.g. "America/Los_Angeles".

              minLength: 1, maxLength: 255

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMCPToolset object`

      - `type: "mcp_toolset"`

      - `configs: array of BetaManagedAgentsMCPToolConfig`

        - `enabled: boolean`

        - `name: string`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

        Resolved default configuration for all tools from an MCP server.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `mcp_server_name: string`

    - `BetaManagedAgentsCustomTool object`

      A custom tool as returned in API responses.

      - `type: "custom"`

      - `description: string`

      - `input_schema: BetaManagedAgentsCustomToolInputSchema`

        JSON Schema for custom tool input parameters.

        - `type: "object"`

        - `properties: optional map[unknown] or null`

        - `required: optional array of string or null`

      - `name: string`

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for this tool. Can be absent when none was set, which means always_allow.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMemoryToolset20261030 object`

      The memory toolset of an agent, with every default filled in.

      - `type: "memory_toolset_20261030"`

      - `configs: array of BetaManagedAgentsMemoryToolConfig`

        The entries the request sent, in its order. Empty if it sent none.

        - `type: BetaManagedAgentsMemoryToolName`

          The same value as `name`.

          - `"memory_list"`

          - `"memory_read"`

          - `"memory_search"`

          - `"memory_write"`

          - `"memory_str_replace"`

          - `"memory_append"`

          - `"memory_delete"`

        - `enabled: boolean`

        - `name: BetaManagedAgentsMemoryToolName`

          Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The agent's current version. Starts at 1 and increments when an update changes the agent.

    format: int32

  - `execution_identity: optional BetaManagedAgentsBedrockExecutionIdentity or null`

    The IAM role that a session of this agent can take when its create-session request names no role (see the text of `execution_identity` on create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is set when the agent is created and never changes, so every version returns the same value. A different role needs a new agent. This field does not limit the roles of the agent's sessions: a create-session request can name another role. It is not the execution role of the session's sandbox. This field is null only for an agent that was stored with no role, which no request can create.

    - `BetaManagedAgentsAWSRoleExecutionIdentity object`

      An AWS IAM role principal as returned in API responses.

      - `type: "aws_role"`

      - `role_arn: string`

        The IAM role's ARN.

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/agents/$AGENT_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

#### Response (200)

```json
{
  "id": "agent_011CZkYpogX7uDKUyvBTophP",
  "archived_at": null,
  "created_at": "2026-03-15T10:00:00Z",
  "created_by": {
    "arn": "arn:aws:iam::111122223333:role/ExampleRole",
    "role_id": "AROAEXAMPLEID",
    "type": "role_actor"
  },
  "description": "A general-purpose starter agent.",
  "mcp_servers": [
    {
      "gateway_arn": "arn:aws:bedrock-agentcore:us-east-1:111122223333:gateway/example-gateway-a1b2c3d4e5",
      "name": "example-mcp",
      "type": "aws_agentcore_gateway"
    }
  ],
  "metadata": {
    "foo": "bar"
  },
  "model": {
    "id": "us.anthropic.claude-sonnet-5-5",
    "effort": {
      "type": "low"
    },
    "inference_geo": "inference_geo",
    "speed": "standard"
  },
  "multiagent": null,
  "name": "My First Agent",
  "resource_arn": null,
  "skills": [
    {
      "path": "/workspace/skills",
      "type": "sandbox_path"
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
    },
    {
      "configs": [],
      "default_config": {
        "enabled": true,
        "permission_policy": {
          "type": "always_ask"
        }
      },
      "mcp_server_name": "example-mcp",
      "type": "mcp_toolset"
    }
  ],
  "type": "agent",
  "updated_at": "2026-03-15T10:00:00Z",
  "version": 1,
  "execution_identity": {
    "role_arn": "arn:aws:iam::111122223333:role/ExampleAgentRole",
    "type": "aws_role"
  }
}
```

## Update Agent

**POST** `/anthropic/v1/agents/{agent_id}`

Update Agent

### Path parameters

- `agent_id: string`

  Unique identifier of the agent to update.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `string`

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

### Body parameters

- `description: optional string or null`

  Description. Omit to preserve; send null to clear.

  maxLength: 2048

- `mcp_servers: optional array of BetaManagedAgentsGatewayMCPServerParams or null`

  MCP servers. Full replacement. Omit to preserve; send empty array or `null` to clear. Names must be unique. Maximum 20. Every server must be referenced by an `mcp_toolset` in the agent's resulting `tools`; unreferenced servers are rejected.

  - `BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams object`

    MCP server connection through an Amazon Bedrock AgentCore gateway.

    - `type: "aws_agentcore_gateway"`

    - `gateway_arn: string`

      ARN of the gateway. Each server of an agent names a different gateway.

      minLength: 1, maxLength: 2048, pattern: ^arn:aws:bedrock-agentcore:[a-z]{2}(-[a-z]+)+-[0-9]:[0-9]{12}:gateway/([0-9a-z]-?){1,48}-[0-9a-z]{10}$

    - `name: string`

      Unique name for this server, referenced by mcp_toolset configurations. 1-255 characters.

      minLength: 1, maxLength: 255

- `metadata: optional map[string] or null`

  Changes to the metadata. Set a key to a string to add or replace it, or to null to delete it. Omit this field to keep the metadata as it is. Do not set the whole field to null. It does not clear the metadata: the service either ignores the null or fails the request with a 400 error and saves nothing. To clear the metadata, set each key to null. The stored metadata is limited to 16 keys (up to 64 characters each) with values up to 512 characters.

- `model: optional string or BetaManagedAgentsBedrockModelConfigParams`

  Model identifier. Amazon Bedrock takes an inference profile ID, such as `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400 error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference profile ID as a string, or as `id` in an object. Full replacement. Omit to preserve. Cannot be cleared.

  - `string`

  - `BetaManagedAgentsBedrockModelConfigParams object`

    An object that defines additional configuration control over model use

    - `id: string`

      The inference profile ID of the model, such as `us.anthropic.claude-sonnet-5-5`.

      minLength: 1, maxLength: 256

    - `effort: optional "low" or "medium" or "high" or 2 more or BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or 3 more or null`

      How hard Claude works on each inference call. Accepts a bare level string (`"high"`) or `{"type": "high"}`. When omitted, the model's default level applies, if the model has one. An agent update that omits it and sends the stored model ID keeps the stored level, if the model still accepts that level.

      - `"low"`

        Low effort. Favors latency over reasoning depth.

      - `"medium"`

        Medium effort. Balances latency and reasoning depth.

      - `"high"`

        High effort. Favors reasoning depth.

      - `"xhigh"`

        Extra-high effort. Not all models accept this level.

      - `"max"`

        Maximum effort. Favors reasoning depth over latency.

      - `BetaManagedAgentsEffortLow object`

        Low effort. Favors latency over reasoning depth.

        - `type: "low"`

      - `BetaManagedAgentsEffortMedium object`

        Medium effort. Balances latency and reasoning depth.

        - `type: "medium"`

      - `BetaManagedAgentsEffortHigh object`

        High effort. Favors reasoning depth.

        - `type: "high"`

      - `BetaManagedAgentsEffortXhigh object`

        Extra-high effort. Not all models accept this level.

        - `type: "xhigh"`

      - `BetaManagedAgentsEffortMax object`

        Maximum effort. Favors reasoning depth over latency.

        - `type: "max"`

- `multiagent: optional BetaManagedAgentsBedrockMultiagentParams or null`

  Multiagent orchestration configuration. Amazon Bedrock supports only the `coordinator` type: a request with any other type fails with a 400 error. Full replacement. Omit to preserve; send null to clear.

  - `BetaManagedAgentsBedrockMultiagentCoordinatorParams object`

    A coordinator topology: the session's primary thread orchestrates work by spawning session threads, each running an agent drawn from the `agents` roster.

    - `type: "coordinator"`

    - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntryParams`

      Agents the coordinator may spawn as session threads. 1–20 entries. Each entry is an agent ID string, a versioned `{"type":"agent","id","version"}` reference, or `{"type":"self"}` to allow recursive self-invocation. Entries must reference distinct agents (after resolving `self` and string forms); at most one `self`. No two entries can name agents with the same name, in any letter case. Referenced agents must exist, must not be archived, and must not themselves have `multiagent` set (depth limit 1).

      - `string`

      - `BetaManagedAgentsAgentParams object`

        Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version

        - `type: "agent"`

        - `id: string`

          The `agent` ID.

          minLength: 1, maxLength: 128

        - `version: optional number`

          The specific `agent` version to use. Omit to use the latest version. Must be at least 1 if specified.

          format: int32

      - `BetaManagedAgentsMultiagentSelfParams object`

        Sentinel roster entry meaning "the agent that owns this configuration". Resolved server-side to a concrete agent reference.

        - `type: "self"`

- `name: optional string`

  Human-readable name. Must be non-empty. Omit to preserve. Cannot be cleared.

  minLength: 1, maxLength: 256

- `skills: optional array of BetaManagedAgentsSandboxSkillParams or null`

  Folders of skills. Full replacement. Omit to preserve; send empty array or null to clear. Maximum 20.

  - `BetaManagedAgentsSandboxPathSkillParams object`

    A folder in the session's sandbox that contains skills. The session's agent must have the `read` tool enabled.

    - `type: "sandbox_path"`

    - `path: string`

      Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".." segment and no template variable. Not `/mnt/memory` or anything under it, because sessions write there.

      minLength: 1, maxLength: 1024, pattern: ^/[\x20-\x7E]*$

  - `BetaManagedAgentsS3MountSkillParams object`

    An S3 folder that contains skills. It is mounted read-only at `mount_path` each time the session's sandbox starts. S3 folders and files must be turned on for your account (ask your AWS contact), or any request that names this entry fails with a 400 error. The session's `environment_id` must name an AgentCore Runtime on platform version V2, or an endpoint of one, and that runtime's image must be able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build one). Otherwise the create-session request fails with a 400 error, or every start of the sandbox fails with `s3_mount_error`. The session's agent must have the `read` tool enabled. The runtime's execution role must be able to list and read the folder. That role is not the one in `execution_identity`.

    - `type: "s3_mount"`

    - `mount_path: string`

      Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A segment is the text between two `/`, or the text after the last `/`. Not `/mnt/workspace`, `/mnt/memory`, or anything under either.

      maxLength: 1024, pattern: ^/mnt(/[A-Za-z0-9._-]+)+$

    - `region: string`

      AWS Region of the bucket, such as `us-east-1`.

      minLength: 1, maxLength: 32, pattern: ^[a-z]{2}(-[a-z]+)+-[0-9]+$

    - `s3_uri: string`

      The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 1024 characters, with any `{session_id}` filled in. The bucket must be a general purpose bucket. Use the bucket's name, not an access point alias. A folder name can be the template variable `{session_id}`. Send those characters as written: the service replaces them with each session's own ID when that session is created.

      maxLength: 1024, pattern: ^s3://[a-z0-9][a-z0-9.-]{1,61}[a-z0-9](/(\{session_id\}|[A-Za-z0-9][A-Za-z0-9._-]{0,254}))+/?$

- `system: optional string or null`

  System prompt. Omit to preserve; send null to clear.

  maxLength: 100000

- `tools: optional array of BetaManagedAgentsBedrockAgentToolParams or null`

  Tool configurations available to the agent. Full replacement. Omit to preserve; send empty array or null to clear. Maximum 128. `web_fetch` and `web_search` are not supported on Amazon Bedrock: a `configs` entry that names either fails with a 400 error.

  - `BetaManagedAgentsAgentToolset20260401Params object`

    Configuration for built-in agent tools. Use this to enable or disable groups of tools available to the agent.

    - `type: "agent_toolset_20260401"`

    - `configs: optional array of BetaManagedAgentsAgentToolConfigParams`

      Per-tool configuration overrides.

      - `BetaManagedAgentsBashToolConfigParams object`

        Configuration override for the bash tool.

        - `type: optional "bash"`

        - `name: "bash"`

          Must be "bash".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

            - `type: "always_allow"`

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

            - `type: "always_ask"`

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `type: "auto"`

      - `BetaManagedAgentsEditToolConfigParams object`

        Configuration override for the edit tool.

        - `type: optional "edit"`

        - `name: "edit"`

          Must be "edit".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsReadToolConfigParams object`

        Configuration override for the read tool.

        - `type: optional "read"`

        - `name: "read"`

          Must be "read".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWriteToolConfigParams object`

        Configuration override for the write tool.

        - `type: optional "write"`

        - `name: "write"`

          Must be "write".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGlobToolConfigParams object`

        Configuration override for the glob tool.

        - `type: optional "glob"`

        - `name: "glob"`

          Must be "glob".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGrepToolConfigParams object`

        Configuration override for the grep tool.

        - `type: optional "grep"`

        - `name: "grep"`

          Must be "grep".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWebFetchToolConfigParams object`

        Configuration override for the web_fetch tool.

        - `type: optional "web_fetch"`

        - `name: "web_fetch"`

          Must be "web_fetch".

        - `allowed_domains: optional array of string`

          Only fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

        - `blocked_domains: optional array of string`

          Never fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `max_content_tokens: optional number or null`

          Maximum number of tokens of fetched text content to include in context per call. Does not apply to binary content such as PDFs.

          format: int32

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `url_sources: optional BetaManagedAgentsWebFetchURLSourcesParams or null`

          Which sources contribute URLs the tool may fetch. Omit to allow every source.

          - `client_tool_results: optional BetaManagedAgentsWebFetchURLSourceToolFilterParams or null`

            Which custom tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be a custom tool in the same tools array.

            - `BetaManagedAgentsWebFetchURLSourceShorthand = "all" or "none"`

              String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

              - `"all"`

              - `"none"`

            - `BetaManagedAgentsWebFetchURLSourceToolFilter = BetaManagedAgentsWebFetchURLSourceAll or BetaManagedAgentsWebFetchURLSourceNone or BetaManagedAgentsWebFetchURLSourceOnly or BetaManagedAgentsWebFetchURLSourceExcept`

              Which tools' results contribute URLs that may be fetched.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

          - `server_tool_results: optional BetaManagedAgentsWebFetchURLSourceToolFilterParams or null`

            Which of the web_search and web_fetch tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be "web_search" or "web_fetch".

          - `user_input: optional BetaManagedAgentsWebFetchURLSourceUserInputParams or null`

            Whether URLs in the text of user messages may be fetched: "all" (the default) or "none".

            - `BetaManagedAgentsWebFetchURLSourceShorthand = "all" or "none"`

              String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

            - `BetaManagedAgentsWebFetchURLSourceUserInput = BetaManagedAgentsWebFetchURLSourceAll or BetaManagedAgentsWebFetchURLSourceNone`

              Whether URLs in the text of user messages may be fetched.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

      - `BetaManagedAgentsWebSearchToolConfigParams object`

        Configuration override for the web_search tool.

        - `type: optional "web_search"`

        - `name: "web_search"`

          Must be "web_search".

        - `allowed_domains: optional array of string`

          Only return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

        - `blocked_domains: optional array of string`

          Never return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `user_location: optional BetaManagedAgentsUserLocation or null`

          Approximate user location for search result localization.

          - `type: "approximate"`

            Location precision. Only "approximate" is supported.

          - `city: optional string or null`

            City name.

            minLength: 1, maxLength: 255

          - `country: optional string or null`

            Two-letter ISO 3166-1 country code, uppercase.

            pattern: ^[A-Z]{2}$

          - `region: optional string or null`

            Region or state name.

            minLength: 1, maxLength: 255

          - `timezone: optional string or null`

            IANA timezone identifier, e.g. "America/Los_Angeles".

            minLength: 1, maxLength: 255

    - `default_config: optional BetaManagedAgentsAgentToolsetDefaultConfigParams or null`

      Default configuration applied to all tools in this set.

      - `enabled: optional boolean or null`

        Whether tools are enabled and available to Claude by default. Defaults to true if not specified.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Default permission policy for tools. Controls whether tool calls are auto-approved or require confirmation.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMCPToolsetParams object`

    Configuration for tools from an MCP server defined in `mcp_servers`.

    - `type: "mcp_toolset"`

    - `mcp_server_name: string`

      Name of the MCP server. Must match a server name from the mcp_servers array. 1-255 characters.

      minLength: 1, maxLength: 255

    - `configs: optional array of BetaManagedAgentsMCPToolConfigParams`

      Per-tool configuration overrides.

      - `name: string`

        Name of the MCP tool to configure. 1-128 characters.

        minLength: 1, maxLength: 128

      - `enabled: optional boolean or null`

        Whether this tool is enabled. Overrides the `default_config` setting.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Permission policy for this tool. Overrides the `default_config` setting.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: optional BetaManagedAgentsMCPToolsetDefaultConfigParams or null`

      Default configuration for all tools from this server.

      - `enabled: optional boolean or null`

        Whether tools are enabled by default. Defaults to true if not specified.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Default permission policy for tools from this server.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsCustomToolParams object`

    A custom tool that the API client runs rather than the agent. Calls reach the client as `agent.custom_tool_use` events, and each event says what the client does next. The tool's `permission_policy` sets how the server decides each call: it allows the call (`always_allow`), asks for a `user.tool_confirmation` first (`always_ask`), or judges each call and can allow it, ask or refuse it (`auto`).

    - `type: "custom"`

    - `description: string`

      Description of what the tool does, shown to the agent to help it decide when to use the tool.

      minLength: 1

    - `input_schema: BetaManagedAgentsCustomToolInputSchema`

      JSON Schema defining the expected input parameters for the tool.

      - `type: "object"`

      - `properties: optional map[unknown] or null`

      - `required: optional array of string or null`

    - `name: string`

      Unique name for the tool. 1-128 characters; letters, digits, underscores, and hyphens.

      minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

    - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

      Permission policy for this tool, evaluated by the server for each call. The decision is in `evaluated_permission` on the call's `agent.custom_tool_use` event. On allow the client runs the tool and sends `user.custom_tool_result`. On ask the client first answers with `user.tool_confirmation` naming the event id and, if it allowed the call, runs the tool and sends `user.custom_tool_result` for the same id. On deny the client does not run the tool: the server closes the call with an error result itself, any result the client sends for that id has no effect, and the agent continues. Defaults to always_allow.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMemoryToolset20261030Params object`

    Gives an agent the memory tools, through which it reads and writes the memory stores attached to its session. An entry with `type` alone enables every memory tool with `always_allow`.

    A thread is offered a memory tool only if its own agent's entry enables it and the session has a `memory_store` resource. A writing tool also needs a store attached `read_write`.

    - `type: "memory_toolset_20261030"`

    - `configs: optional array of BetaManagedAgentsMemoryToolConfigParams or null`

      Per-tool configuration overrides. Null is treated as an empty array.

      - `type: optional BetaManagedAgentsMemoryToolName`

        Optional. Must equal `name`.

        - `"memory_list"`

        - `"memory_read"`

        - `"memory_search"`

        - `"memory_write"`

        - `"memory_str_replace"`

        - `"memory_append"`

        - `"memory_delete"`

      - `name: BetaManagedAgentsMemoryToolName`

        The memory tool this entry configures. At most one entry per tool.

      - `enabled: optional boolean or null`

        Whether this tool is enabled and available to Claude. Overrides the default_config setting.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Permission policy for this tool. Overrides the default_config setting.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: optional BetaManagedAgentsAgentToolsetDefaultConfigParams or null`

      Default configuration applied to all tools in this set. Defaults: `enabled` true, `permission_policy` `always_allow`.

- `version: optional number or null`

  The agent's current version, used to prevent concurrent overwrites. Obtain this value from a create or retrieve response. Must be at least 1 if specified. When supplied, the request fails if it does not match the server's current version; omit, or send null, to apply the update unconditionally.

  format: int32

### Returns

- `BetaManagedAgentsBedrockAgent object`

  A Managed Agents `agent` on Amazon Bedrock.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `created_by: BetaManagedAgentsCallerIdentity or null`

    The caller that created the agent. The same on every version. Null when no creator was recorded.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `description: string or null`

    Description of what the agent does. Null until set.

  - `mcp_servers: array of BetaManagedAgentsGatewayMCPServer`

    MCP servers the agent connects to.

    - `BetaManagedAgentsAWSAgentCoreGatewayMCPServer object`

      MCP server connection through an Amazon Bedrock AgentCore gateway as returned in API responses.

      - `type: "aws_agentcore_gateway"`

      - `gateway_arn: string`

        ARN of the gateway.

      - `name: string`

        Unique name of this server, referenced by mcp_toolset configurations.

  - `metadata: map[string]`

    Arbitrary key-value metadata.

  - `model: BetaManagedAgentsModelConfig`

    Model the agent uses.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

    - `effort: optional BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or BetaManagedAgentsEffortHigh or 2 more`

      How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

      - `BetaManagedAgentsEffortLow object`

        Low effort. Favors latency over reasoning depth.

        - `type: "low"`

      - `BetaManagedAgentsEffortMedium object`

        Medium effort. Balances latency and reasoning depth.

        - `type: "medium"`

      - `BetaManagedAgentsEffortHigh object`

        High effort. Favors reasoning depth.

        - `type: "high"`

      - `BetaManagedAgentsEffortXhigh object`

        Extra-high effort. Not all models accept this level.

        - `type: "xhigh"`

      - `BetaManagedAgentsEffortMax object`

        Maximum effort. Favors reasoning depth over latency.

        - `type: "max"`

    - `inference_geo: optional string`

      Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

    - `speed: optional "standard" or "fast"`

      Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

      - `"standard"`

      - `"fast"`

  - `multiagent: BetaManagedAgentsBedrockMultiagent or null`

    Multiagent orchestration configuration. Null when the agent is single-threaded.

    - `BetaManagedAgentsBedrockMultiagentCoordinator object`

      Resolved coordinator topology with a concrete agent roster.

      - `type: "coordinator"`

      - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntry`

        Agents the coordinator may spawn as session threads, each resolved to a specific version.

        - `BetaManagedAgentsAgentReference object`

          A resolved agent reference with a concrete version.

          - `type: "agent"`

          - `id: string`

          - `version: number`

            format: int32

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `skills: array of BetaManagedAgentsSandboxSkill`

    Folders of skills available to the agent.

    - `BetaManagedAgentsSandboxPathSkill object`

      A folder in the session's sandbox that contains skills, as returned in API responses.

      - `type: "sandbox_path"`

      - `path: string`

        Absolute path of the folder.

    - `BetaManagedAgentsS3MountSkill object`

      An S3 folder that contains skills, as returned in API responses.

      - `type: "s3_mount"`

      - `mount_path: string`

        Where the folder is mounted in the sandbox.

      - `region: string`

        AWS Region of the bucket.

      - `s3_uri: string`

        The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as written.

  - `system: string or null`

    System prompt. Null until set.

  - `tools: array of BetaManagedAgentsBedrockAgentTool`

    Tool configurations available to the agent, with every default filled in.

    - `BetaManagedAgentsAgentToolset20260401 object`

      - `type: "agent_toolset_20260401"`

      - `configs: array of BetaManagedAgentsAgentToolConfig`

        - `BetaManagedAgentsBashToolConfig object`

          Configuration for the bash tool.

          - `type: "bash"`

          - `enabled: boolean`

          - `name: "bash"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

              - `type: "always_allow"`

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

              - `type: "always_ask"`

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `type: "auto"`

        - `BetaManagedAgentsEditToolConfig object`

          Configuration for the edit tool.

          - `type: "edit"`

          - `enabled: boolean`

          - `name: "edit"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsReadToolConfig object`

          Configuration for the read tool.

          - `type: "read"`

          - `enabled: boolean`

          - `name: "read"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWriteToolConfig object`

          Configuration for the write tool.

          - `type: "write"`

          - `enabled: boolean`

          - `name: "write"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGlobToolConfig object`

          Configuration for the glob tool.

          - `type: "glob"`

          - `enabled: boolean`

          - `name: "glob"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGrepToolConfig object`

          Configuration for the grep tool.

          - `type: "grep"`

          - `enabled: boolean`

          - `name: "grep"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWebFetchToolConfig object`

          Configuration for the web_fetch tool.

          - `type: "web_fetch"`

          - `enabled: boolean`

          - `name: "web_fetch"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `url_sources: BetaManagedAgentsWebFetchURLSources or null`

            Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

            - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

            - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

            - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput or null`

              Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `max_content_tokens: optional number or null`

            format: int32

        - `BetaManagedAgentsWebSearchToolConfig object`

          Configuration for the web_search tool.

          - `type: "web_search"`

          - `enabled: boolean`

          - `name: "web_search"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `user_location: optional BetaManagedAgentsUserLocation or null`

            Approximate user location for search result localization.

            - `type: "approximate"`

              Location precision. Only "approximate" is supported.

            - `city: optional string or null`

              City name.

              minLength: 1, maxLength: 255

            - `country: optional string or null`

              Two-letter ISO 3166-1 country code, uppercase.

              pattern: ^[A-Z]{2}$

            - `region: optional string or null`

              Region or state name.

              minLength: 1, maxLength: 255

            - `timezone: optional string or null`

              IANA timezone identifier, e.g. "America/Los_Angeles".

              minLength: 1, maxLength: 255

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMCPToolset object`

      - `type: "mcp_toolset"`

      - `configs: array of BetaManagedAgentsMCPToolConfig`

        - `enabled: boolean`

        - `name: string`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

        Resolved default configuration for all tools from an MCP server.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `mcp_server_name: string`

    - `BetaManagedAgentsCustomTool object`

      A custom tool as returned in API responses.

      - `type: "custom"`

      - `description: string`

      - `input_schema: BetaManagedAgentsCustomToolInputSchema`

        JSON Schema for custom tool input parameters.

        - `type: "object"`

        - `properties: optional map[unknown] or null`

        - `required: optional array of string or null`

      - `name: string`

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for this tool. Can be absent when none was set, which means always_allow.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMemoryToolset20261030 object`

      The memory toolset of an agent, with every default filled in.

      - `type: "memory_toolset_20261030"`

      - `configs: array of BetaManagedAgentsMemoryToolConfig`

        The entries the request sent, in its order. Empty if it sent none.

        - `type: BetaManagedAgentsMemoryToolName`

          The same value as `name`.

          - `"memory_list"`

          - `"memory_read"`

          - `"memory_search"`

          - `"memory_write"`

          - `"memory_str_replace"`

          - `"memory_append"`

          - `"memory_delete"`

        - `enabled: boolean`

        - `name: BetaManagedAgentsMemoryToolName`

          Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The agent's current version. Starts at 1 and increments when an update changes the agent.

    format: int32

  - `execution_identity: optional BetaManagedAgentsBedrockExecutionIdentity or null`

    The IAM role that a session of this agent can take when its create-session request names no role (see the text of `execution_identity` on create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is set when the agent is created and never changes, so every version returns the same value. A different role needs a new agent. This field does not limit the roles of the agent's sessions: a create-session request can name another role. It is not the execution role of the session's sandbox. This field is null only for an agent that was stored with no role, which no request can create.

    - `BetaManagedAgentsAWSRoleExecutionIdentity object`

      An AWS IAM role principal as returned in API responses.

      - `type: "aws_role"`

      - `role_arn: string`

        The IAM role's ARN.

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/agents/$AGENT_ID \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
    -d '{
          "system": "You are a general-purpose agent that can research, write code, run commands, and use connected tools to complete the user'\''s task end to end.",
          "version": 1
        }'
```

#### Response (200)

```json
{
  "id": "agent_011CZkYpogX7uDKUyvBTophP",
  "archived_at": null,
  "created_at": "2026-03-15T10:00:00Z",
  "created_by": {
    "arn": "arn:aws:iam::111122223333:role/ExampleRole",
    "role_id": "AROAEXAMPLEID",
    "type": "role_actor"
  },
  "description": "A general-purpose starter agent.",
  "mcp_servers": [
    {
      "gateway_arn": "arn:aws:bedrock-agentcore:us-east-1:111122223333:gateway/example-gateway-a1b2c3d4e5",
      "name": "example-mcp",
      "type": "aws_agentcore_gateway"
    }
  ],
  "metadata": {
    "foo": "bar"
  },
  "model": {
    "id": "us.anthropic.claude-sonnet-5-5",
    "effort": {
      "type": "low"
    },
    "inference_geo": "inference_geo",
    "speed": "standard"
  },
  "multiagent": null,
  "name": "My First Agent",
  "resource_arn": null,
  "skills": [
    {
      "path": "/workspace/skills",
      "type": "sandbox_path"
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
    },
    {
      "configs": [],
      "default_config": {
        "enabled": true,
        "permission_policy": {
          "type": "always_ask"
        }
      },
      "mcp_server_name": "example-mcp",
      "type": "mcp_toolset"
    }
  ],
  "type": "agent",
  "updated_at": "2026-03-15T10:00:00Z",
  "version": 1,
  "execution_identity": {
    "role_arn": "arn:aws:iam::111122223333:role/ExampleAgentRole",
    "type": "aws_role"
  }
}
```

## Archive Agent

**POST** `/anthropic/v1/agents/{agent_id}/archive`

Archive Agent

### Path parameters

- `agent_id: string`

  Unique identifier of the agent to archive.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `string`

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

### Returns

- `BetaManagedAgentsBedrockAgent object`

  A Managed Agents `agent` on Amazon Bedrock.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `created_by: BetaManagedAgentsCallerIdentity or null`

    The caller that created the agent. The same on every version. Null when no creator was recorded.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `description: string or null`

    Description of what the agent does. Null until set.

  - `mcp_servers: array of BetaManagedAgentsGatewayMCPServer`

    MCP servers the agent connects to.

    - `BetaManagedAgentsAWSAgentCoreGatewayMCPServer object`

      MCP server connection through an Amazon Bedrock AgentCore gateway as returned in API responses.

      - `type: "aws_agentcore_gateway"`

      - `gateway_arn: string`

        ARN of the gateway.

      - `name: string`

        Unique name of this server, referenced by mcp_toolset configurations.

  - `metadata: map[string]`

    Arbitrary key-value metadata.

  - `model: BetaManagedAgentsModelConfig`

    Model the agent uses.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

    - `effort: optional BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or BetaManagedAgentsEffortHigh or 2 more`

      How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

      - `BetaManagedAgentsEffortLow object`

        Low effort. Favors latency over reasoning depth.

        - `type: "low"`

      - `BetaManagedAgentsEffortMedium object`

        Medium effort. Balances latency and reasoning depth.

        - `type: "medium"`

      - `BetaManagedAgentsEffortHigh object`

        High effort. Favors reasoning depth.

        - `type: "high"`

      - `BetaManagedAgentsEffortXhigh object`

        Extra-high effort. Not all models accept this level.

        - `type: "xhigh"`

      - `BetaManagedAgentsEffortMax object`

        Maximum effort. Favors reasoning depth over latency.

        - `type: "max"`

    - `inference_geo: optional string`

      Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

    - `speed: optional "standard" or "fast"`

      Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

      - `"standard"`

      - `"fast"`

  - `multiagent: BetaManagedAgentsBedrockMultiagent or null`

    Multiagent orchestration configuration. Null when the agent is single-threaded.

    - `BetaManagedAgentsBedrockMultiagentCoordinator object`

      Resolved coordinator topology with a concrete agent roster.

      - `type: "coordinator"`

      - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntry`

        Agents the coordinator may spawn as session threads, each resolved to a specific version.

        - `BetaManagedAgentsAgentReference object`

          A resolved agent reference with a concrete version.

          - `type: "agent"`

          - `id: string`

          - `version: number`

            format: int32

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `skills: array of BetaManagedAgentsSandboxSkill`

    Folders of skills available to the agent.

    - `BetaManagedAgentsSandboxPathSkill object`

      A folder in the session's sandbox that contains skills, as returned in API responses.

      - `type: "sandbox_path"`

      - `path: string`

        Absolute path of the folder.

    - `BetaManagedAgentsS3MountSkill object`

      An S3 folder that contains skills, as returned in API responses.

      - `type: "s3_mount"`

      - `mount_path: string`

        Where the folder is mounted in the sandbox.

      - `region: string`

        AWS Region of the bucket.

      - `s3_uri: string`

        The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as written.

  - `system: string or null`

    System prompt. Null until set.

  - `tools: array of BetaManagedAgentsBedrockAgentTool`

    Tool configurations available to the agent, with every default filled in.

    - `BetaManagedAgentsAgentToolset20260401 object`

      - `type: "agent_toolset_20260401"`

      - `configs: array of BetaManagedAgentsAgentToolConfig`

        - `BetaManagedAgentsBashToolConfig object`

          Configuration for the bash tool.

          - `type: "bash"`

          - `enabled: boolean`

          - `name: "bash"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

              - `type: "always_allow"`

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

              - `type: "always_ask"`

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `type: "auto"`

        - `BetaManagedAgentsEditToolConfig object`

          Configuration for the edit tool.

          - `type: "edit"`

          - `enabled: boolean`

          - `name: "edit"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsReadToolConfig object`

          Configuration for the read tool.

          - `type: "read"`

          - `enabled: boolean`

          - `name: "read"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWriteToolConfig object`

          Configuration for the write tool.

          - `type: "write"`

          - `enabled: boolean`

          - `name: "write"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGlobToolConfig object`

          Configuration for the glob tool.

          - `type: "glob"`

          - `enabled: boolean`

          - `name: "glob"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGrepToolConfig object`

          Configuration for the grep tool.

          - `type: "grep"`

          - `enabled: boolean`

          - `name: "grep"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWebFetchToolConfig object`

          Configuration for the web_fetch tool.

          - `type: "web_fetch"`

          - `enabled: boolean`

          - `name: "web_fetch"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `url_sources: BetaManagedAgentsWebFetchURLSources or null`

            Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

            - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

            - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

            - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput or null`

              Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `max_content_tokens: optional number or null`

            format: int32

        - `BetaManagedAgentsWebSearchToolConfig object`

          Configuration for the web_search tool.

          - `type: "web_search"`

          - `enabled: boolean`

          - `name: "web_search"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `user_location: optional BetaManagedAgentsUserLocation or null`

            Approximate user location for search result localization.

            - `type: "approximate"`

              Location precision. Only "approximate" is supported.

            - `city: optional string or null`

              City name.

              minLength: 1, maxLength: 255

            - `country: optional string or null`

              Two-letter ISO 3166-1 country code, uppercase.

              pattern: ^[A-Z]{2}$

            - `region: optional string or null`

              Region or state name.

              minLength: 1, maxLength: 255

            - `timezone: optional string or null`

              IANA timezone identifier, e.g. "America/Los_Angeles".

              minLength: 1, maxLength: 255

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMCPToolset object`

      - `type: "mcp_toolset"`

      - `configs: array of BetaManagedAgentsMCPToolConfig`

        - `enabled: boolean`

        - `name: string`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

        Resolved default configuration for all tools from an MCP server.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `mcp_server_name: string`

    - `BetaManagedAgentsCustomTool object`

      A custom tool as returned in API responses.

      - `type: "custom"`

      - `description: string`

      - `input_schema: BetaManagedAgentsCustomToolInputSchema`

        JSON Schema for custom tool input parameters.

        - `type: "object"`

        - `properties: optional map[unknown] or null`

        - `required: optional array of string or null`

      - `name: string`

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for this tool. Can be absent when none was set, which means always_allow.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMemoryToolset20261030 object`

      The memory toolset of an agent, with every default filled in.

      - `type: "memory_toolset_20261030"`

      - `configs: array of BetaManagedAgentsMemoryToolConfig`

        The entries the request sent, in its order. Empty if it sent none.

        - `type: BetaManagedAgentsMemoryToolName`

          The same value as `name`.

          - `"memory_list"`

          - `"memory_read"`

          - `"memory_search"`

          - `"memory_write"`

          - `"memory_str_replace"`

          - `"memory_append"`

          - `"memory_delete"`

        - `enabled: boolean`

        - `name: BetaManagedAgentsMemoryToolName`

          Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The agent's current version. Starts at 1 and increments when an update changes the agent.

    format: int32

  - `execution_identity: optional BetaManagedAgentsBedrockExecutionIdentity or null`

    The IAM role that a session of this agent can take when its create-session request names no role (see the text of `execution_identity` on create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is set when the agent is created and never changes, so every version returns the same value. A different role needs a new agent. This field does not limit the roles of the agent's sessions: a create-session request can name another role. It is not the execution role of the session's sandbox. This field is null only for an agent that was stored with no role, which no request can create.

    - `BetaManagedAgentsAWSRoleExecutionIdentity object`

      An AWS IAM role principal as returned in API responses.

      - `type: "aws_role"`

      - `role_arn: string`

        The IAM role's ARN.

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/agents/$AGENT_ID/archive \
    -X POST \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

#### Response (200)

```json
{
  "id": "agent_011CZkYpogX7uDKUyvBTophP",
  "archived_at": null,
  "created_at": "2026-03-15T10:00:00Z",
  "created_by": {
    "arn": "arn:aws:iam::111122223333:role/ExampleRole",
    "role_id": "AROAEXAMPLEID",
    "type": "role_actor"
  },
  "description": "A general-purpose starter agent.",
  "mcp_servers": [
    {
      "gateway_arn": "arn:aws:bedrock-agentcore:us-east-1:111122223333:gateway/example-gateway-a1b2c3d4e5",
      "name": "example-mcp",
      "type": "aws_agentcore_gateway"
    }
  ],
  "metadata": {
    "foo": "bar"
  },
  "model": {
    "id": "us.anthropic.claude-sonnet-5-5",
    "effort": {
      "type": "low"
    },
    "inference_geo": "inference_geo",
    "speed": "standard"
  },
  "multiagent": null,
  "name": "My First Agent",
  "resource_arn": null,
  "skills": [
    {
      "path": "/workspace/skills",
      "type": "sandbox_path"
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
    },
    {
      "configs": [],
      "default_config": {
        "enabled": true,
        "permission_policy": {
          "type": "always_ask"
        }
      },
      "mcp_server_name": "example-mcp",
      "type": "mcp_toolset"
    }
  ],
  "type": "agent",
  "updated_at": "2026-03-15T10:00:00Z",
  "version": 1,
  "execution_identity": {
    "role_arn": "arn:aws:iam::111122223333:role/ExampleAgentRole",
    "type": "aws_role"
  }
}
```

## Domain types

### Beta Managed Agents AWS Agent Core Gateway MCP Server

- `BetaManagedAgentsAWSAgentCoreGatewayMCPServer object`

  MCP server connection through an Amazon Bedrock AgentCore gateway as returned in API responses.

  - `type: "aws_agentcore_gateway"`

  - `gateway_arn: string`

    ARN of the gateway.

  - `name: string`

    Unique name of this server, referenced by mcp_toolset configurations.

### Beta Managed Agents AWS Agent Core Gateway MCP Server Params

- `BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams object`

  MCP server connection through an Amazon Bedrock AgentCore gateway.

  - `type: "aws_agentcore_gateway"`

  - `gateway_arn: string`

    ARN of the gateway. Each server of an agent names a different gateway.

    minLength: 1, maxLength: 2048, pattern: ^arn:aws:bedrock-agentcore:[a-z]{2}(-[a-z]+)+-[0-9]:[0-9]{12}:gateway/([0-9a-z]-?){1,48}-[0-9a-z]{10}$

  - `name: string`

    Unique name for this server, referenced by mcp_toolset configurations. 1-255 characters.

    minLength: 1, maxLength: 255

### Beta Managed Agents Bedrock Agent

- `BetaManagedAgentsBedrockAgent object`

  A Managed Agents `agent` on Amazon Bedrock.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `created_by: BetaManagedAgentsCallerIdentity or null`

    The caller that created the agent. The same on every version. Null when no creator was recorded.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `description: string or null`

    Description of what the agent does. Null until set.

  - `mcp_servers: array of BetaManagedAgentsGatewayMCPServer`

    MCP servers the agent connects to.

    - `BetaManagedAgentsAWSAgentCoreGatewayMCPServer object`

      MCP server connection through an Amazon Bedrock AgentCore gateway as returned in API responses.

      - `type: "aws_agentcore_gateway"`

      - `gateway_arn: string`

        ARN of the gateway.

      - `name: string`

        Unique name of this server, referenced by mcp_toolset configurations.

  - `metadata: map[string]`

    Arbitrary key-value metadata.

  - `model: BetaManagedAgentsModelConfig`

    Model the agent uses.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

    - `effort: optional BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or BetaManagedAgentsEffortHigh or 2 more`

      How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

      - `BetaManagedAgentsEffortLow object`

        Low effort. Favors latency over reasoning depth.

        - `type: "low"`

      - `BetaManagedAgentsEffortMedium object`

        Medium effort. Balances latency and reasoning depth.

        - `type: "medium"`

      - `BetaManagedAgentsEffortHigh object`

        High effort. Favors reasoning depth.

        - `type: "high"`

      - `BetaManagedAgentsEffortXhigh object`

        Extra-high effort. Not all models accept this level.

        - `type: "xhigh"`

      - `BetaManagedAgentsEffortMax object`

        Maximum effort. Favors reasoning depth over latency.

        - `type: "max"`

    - `inference_geo: optional string`

      Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

    - `speed: optional "standard" or "fast"`

      Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

      - `"standard"`

      - `"fast"`

  - `multiagent: BetaManagedAgentsBedrockMultiagent or null`

    Multiagent orchestration configuration. Null when the agent is single-threaded.

    - `BetaManagedAgentsBedrockMultiagentCoordinator object`

      Resolved coordinator topology with a concrete agent roster.

      - `type: "coordinator"`

      - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntry`

        Agents the coordinator may spawn as session threads, each resolved to a specific version.

        - `BetaManagedAgentsAgentReference object`

          A resolved agent reference with a concrete version.

          - `type: "agent"`

          - `id: string`

          - `version: number`

            format: int32

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `skills: array of BetaManagedAgentsSandboxSkill`

    Folders of skills available to the agent.

    - `BetaManagedAgentsSandboxPathSkill object`

      A folder in the session's sandbox that contains skills, as returned in API responses.

      - `type: "sandbox_path"`

      - `path: string`

        Absolute path of the folder.

    - `BetaManagedAgentsS3MountSkill object`

      An S3 folder that contains skills, as returned in API responses.

      - `type: "s3_mount"`

      - `mount_path: string`

        Where the folder is mounted in the sandbox.

      - `region: string`

        AWS Region of the bucket.

      - `s3_uri: string`

        The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as written.

  - `system: string or null`

    System prompt. Null until set.

  - `tools: array of BetaManagedAgentsBedrockAgentTool`

    Tool configurations available to the agent, with every default filled in.

    - `BetaManagedAgentsAgentToolset20260401 object`

      - `type: "agent_toolset_20260401"`

      - `configs: array of BetaManagedAgentsAgentToolConfig`

        - `BetaManagedAgentsBashToolConfig object`

          Configuration for the bash tool.

          - `type: "bash"`

          - `enabled: boolean`

          - `name: "bash"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

              - `type: "always_allow"`

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

              - `type: "always_ask"`

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `type: "auto"`

        - `BetaManagedAgentsEditToolConfig object`

          Configuration for the edit tool.

          - `type: "edit"`

          - `enabled: boolean`

          - `name: "edit"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsReadToolConfig object`

          Configuration for the read tool.

          - `type: "read"`

          - `enabled: boolean`

          - `name: "read"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWriteToolConfig object`

          Configuration for the write tool.

          - `type: "write"`

          - `enabled: boolean`

          - `name: "write"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGlobToolConfig object`

          Configuration for the glob tool.

          - `type: "glob"`

          - `enabled: boolean`

          - `name: "glob"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsGrepToolConfig object`

          Configuration for the grep tool.

          - `type: "grep"`

          - `enabled: boolean`

          - `name: "grep"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `BetaManagedAgentsWebFetchToolConfig object`

          Configuration for the web_fetch tool.

          - `type: "web_fetch"`

          - `enabled: boolean`

          - `name: "web_fetch"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `url_sources: BetaManagedAgentsWebFetchURLSources or null`

            Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

            - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

            - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

              Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

            - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput or null`

              Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `max_content_tokens: optional number or null`

            format: int32

        - `BetaManagedAgentsWebSearchToolConfig object`

          Configuration for the web_search tool.

          - `type: "web_search"`

          - `enabled: boolean`

          - `name: "web_search"`

          - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

            Permission policy for tool execution.

            - `BetaManagedAgentsAlwaysAllowPolicy object`

              Tool calls are automatically approved without user confirmation.

            - `BetaManagedAgentsAlwaysAskPolicy object`

              Tool calls require user confirmation before execution.

            - `BetaManagedAgentsAutoPolicy object`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `allowed_domains: optional array of string`

          - `blocked_domains: optional array of string`

          - `user_location: optional BetaManagedAgentsUserLocation or null`

            Approximate user location for search result localization.

            - `type: "approximate"`

              Location precision. Only "approximate" is supported.

            - `city: optional string or null`

              City name.

              minLength: 1, maxLength: 255

            - `country: optional string or null`

              Two-letter ISO 3166-1 country code, uppercase.

              pattern: ^[A-Z]{2}$

            - `region: optional string or null`

              Region or state name.

              minLength: 1, maxLength: 255

            - `timezone: optional string or null`

              IANA timezone identifier, e.g. "America/Los_Angeles".

              minLength: 1, maxLength: 255

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMCPToolset object`

      - `type: "mcp_toolset"`

      - `configs: array of BetaManagedAgentsMCPToolConfig`

        - `enabled: boolean`

        - `name: string`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

        Resolved default configuration for all tools from an MCP server.

        - `enabled: boolean`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `mcp_server_name: string`

    - `BetaManagedAgentsCustomTool object`

      A custom tool as returned in API responses.

      - `type: "custom"`

      - `description: string`

      - `input_schema: BetaManagedAgentsCustomToolInputSchema`

        JSON Schema for custom tool input parameters.

        - `type: "object"`

        - `properties: optional map[unknown] or null`

        - `required: optional array of string or null`

      - `name: string`

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for this tool. Can be absent when none was set, which means always_allow.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `BetaManagedAgentsMemoryToolset20261030 object`

      The memory toolset of an agent, with every default filled in.

      - `type: "memory_toolset_20261030"`

      - `configs: array of BetaManagedAgentsMemoryToolConfig`

        The entries the request sent, in its order. Empty if it sent none.

        - `type: BetaManagedAgentsMemoryToolName`

          The same value as `name`.

          - `"memory_list"`

          - `"memory_read"`

          - `"memory_search"`

          - `"memory_write"`

          - `"memory_str_replace"`

          - `"memory_append"`

          - `"memory_delete"`

        - `enabled: boolean`

        - `name: BetaManagedAgentsMemoryToolName`

          Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The agent's current version. Starts at 1 and increments when an update changes the agent.

    format: int32

  - `execution_identity: optional BetaManagedAgentsBedrockExecutionIdentity or null`

    The IAM role that a session of this agent can take when its create-session request names no role (see the text of `execution_identity` on create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is set when the agent is created and never changes, so every version returns the same value. A different role needs a new agent. This field does not limit the roles of the agent's sessions: a create-session request can name another role. It is not the execution role of the session's sandbox. This field is null only for an agent that was stored with no role, which no request can create.

    - `BetaManagedAgentsAWSRoleExecutionIdentity object`

      An AWS IAM role principal as returned in API responses.

      - `type: "aws_role"`

      - `role_arn: string`

        The IAM role's ARN.

### Beta Managed Agents Bedrock Agent List Item

- `BetaManagedAgentsBedrockAgentListItem object`

  A Managed Agents `agent` on Amazon Bedrock, as a list returns it, with only these fields. To read the other fields, such as `system`, `tools` and `metadata`, retrieve the agent by its `id`, with `version` for a version that is not the current one.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `model: BetaManagedAgentsBedrockAgentListItemModel`

    Model the agent uses. A list returns only the model's `id`.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The version of the agent that this item shows. In the list of agents, it is the agent's current version. In the list of an agent's versions, each item shows a different version. Starts at 1 and increments when an update changes the agent.

    format: int32

### Beta Managed Agents Bedrock Agent List Item Model

- `BetaManagedAgentsBedrockAgentListItemModel object`

  The model of an `agent` in a list on Amazon Bedrock: its ID only. Retrieve the agent to read the model's other settings.

  - `id: BetaManagedAgentsModel`

    The model that will power your agent.

    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

    - `"claude-fable-5-2"`

      Built for the most ambitious work in coding, enterprise workflows, and the sciences

    - `"claude-haiku-5-5"`

      Fastest model for high-volume, real-time tasks

    - `"claude-sonnet-5-5"`

      Efficient model for coding and agents

    - `"claude-opus-5-5"`

      Powerful intelligence for coding, knowledge work, and long-running agents

    - `"claude-fable-5-1"`

      Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

    - `"claude-sonnet-5"`

      Efficient model for coding and agents

    - `"claude-fable-5"`

      Next generation of intelligence for the hardest knowledge work and coding problems

    - `"claude-opus-5"`

      Powerful intelligence for long-running agents and coding

    - `"claude-opus-4-8"`

      Powerful intelligence for long-running agents and coding

    - `"claude-opus-4-7"`

      Powerful intelligence for long-running agents and coding

    - `"claude-opus-4-6"`

      Powerful intelligence for long-running agents and coding

    - `"claude-sonnet-4-6"`

      Best combination of speed and intelligence

    - `"claude-haiku-4-5"`

    - `"claude-haiku-4-5-20251001"`

    - `"claude-opus-4-5"`

      **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

      Powerful intelligence for long-running agents and coding

    - `"claude-opus-4-5-20251101"`

      **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

      Powerful intelligence for long-running agents and coding

    - `string`

### Beta Managed Agents Bedrock Agent Tool

- `BetaManagedAgentsBedrockAgentTool = BetaManagedAgentsAgentToolset20260401 or BetaManagedAgentsMCPToolset or BetaManagedAgentsCustomTool or BetaManagedAgentsMemoryToolset20261030`

  Union type for tool configurations returned in API responses on Amazon Bedrock.

  - `BetaManagedAgentsAgentToolset20260401 object`

    - `type: "agent_toolset_20260401"`

    - `configs: array of BetaManagedAgentsAgentToolConfig`

      - `BetaManagedAgentsBashToolConfig object`

        Configuration for the bash tool.

        - `type: "bash"`

        - `enabled: boolean`

        - `name: "bash"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

            - `type: "always_allow"`

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

            - `type: "always_ask"`

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `type: "auto"`

      - `BetaManagedAgentsEditToolConfig object`

        Configuration for the edit tool.

        - `type: "edit"`

        - `enabled: boolean`

        - `name: "edit"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsReadToolConfig object`

        Configuration for the read tool.

        - `type: "read"`

        - `enabled: boolean`

        - `name: "read"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWriteToolConfig object`

        Configuration for the write tool.

        - `type: "write"`

        - `enabled: boolean`

        - `name: "write"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGlobToolConfig object`

        Configuration for the glob tool.

        - `type: "glob"`

        - `enabled: boolean`

        - `name: "glob"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGrepToolConfig object`

        Configuration for the grep tool.

        - `type: "grep"`

        - `enabled: boolean`

        - `name: "grep"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWebFetchToolConfig object`

        Configuration for the web_fetch tool.

        - `type: "web_fetch"`

        - `enabled: boolean`

        - `name: "web_fetch"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `url_sources: BetaManagedAgentsWebFetchURLSources or null`

          Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

          - `client_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

            Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

            - `BetaManagedAgentsWebFetchURLSourceAll object`

              Every URL from this source may be fetched. This is the default.

              - `type: "all"`

            - `BetaManagedAgentsWebFetchURLSourceNone object`

              This source contributes no URLs that may be fetched.

              - `type: "none"`

            - `BetaManagedAgentsWebFetchURLSourceOnly object`

              Only the named tools' results contribute URLs that may be fetched.

              - `type: "only"`

              - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                - `type: "tool_reference"`

                  Must be "tool_reference".

                - `name: string`

                  Name of the tool. Compared exactly, so upper and lower case letters are different.

                  minLength: 1, maxLength: 128

            - `BetaManagedAgentsWebFetchURLSourceExcept object`

              Every tool's results contribute URLs that may be fetched, except the named tools' results.

              - `type: "except"`

              - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                - `type: "tool_reference"`

                  Must be "tool_reference".

                - `name: string`

                  Name of the tool. Compared exactly, so upper and lower case letters are different.

                  minLength: 1, maxLength: 128

          - `server_tool_results: BetaManagedAgentsWebFetchURLSourceToolFilter or null`

            Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

          - `user_input: BetaManagedAgentsWebFetchURLSourceUserInput or null`

            Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

            - `BetaManagedAgentsWebFetchURLSourceAll object`

              Every URL from this source may be fetched. This is the default.

            - `BetaManagedAgentsWebFetchURLSourceNone object`

              This source contributes no URLs that may be fetched.

        - `allowed_domains: optional array of string`

        - `blocked_domains: optional array of string`

        - `max_content_tokens: optional number or null`

          format: int32

      - `BetaManagedAgentsWebSearchToolConfig object`

        Configuration for the web_search tool.

        - `type: "web_search"`

        - `enabled: boolean`

        - `name: "web_search"`

        - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

          Permission policy for tool execution.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `allowed_domains: optional array of string`

        - `blocked_domains: optional array of string`

        - `user_location: optional BetaManagedAgentsUserLocation or null`

          Approximate user location for search result localization.

          - `type: "approximate"`

            Location precision. Only "approximate" is supported.

          - `city: optional string or null`

            City name.

            minLength: 1, maxLength: 255

          - `country: optional string or null`

            Two-letter ISO 3166-1 country code, uppercase.

            pattern: ^[A-Z]{2}$

          - `region: optional string or null`

            Region or state name.

            minLength: 1, maxLength: 255

          - `timezone: optional string or null`

            IANA timezone identifier, e.g. "America/Los_Angeles".

            minLength: 1, maxLength: 255

    - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

      Resolved default configuration for agent tools.

      - `enabled: boolean`

      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for tool execution.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMCPToolset object`

    - `type: "mcp_toolset"`

    - `configs: array of BetaManagedAgentsMCPToolConfig`

      - `enabled: boolean`

      - `name: string`

      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for tool execution.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

      Resolved default configuration for all tools from an MCP server.

      - `enabled: boolean`

      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for tool execution.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `mcp_server_name: string`

  - `BetaManagedAgentsCustomTool object`

    A custom tool as returned in API responses.

    - `type: "custom"`

    - `description: string`

    - `input_schema: BetaManagedAgentsCustomToolInputSchema`

      JSON Schema for custom tool input parameters.

      - `type: "object"`

      - `properties: optional map[unknown] or null`

      - `required: optional array of string or null`

    - `name: string`

    - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

      Permission policy for this tool. Can be absent when none was set, which means always_allow.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMemoryToolset20261030 object`

    The memory toolset of an agent, with every default filled in.

    - `type: "memory_toolset_20261030"`

    - `configs: array of BetaManagedAgentsMemoryToolConfig`

      The entries the request sent, in its order. Empty if it sent none.

      - `type: BetaManagedAgentsMemoryToolName`

        The same value as `name`.

        - `"memory_list"`

        - `"memory_read"`

        - `"memory_search"`

        - `"memory_write"`

        - `"memory_str_replace"`

        - `"memory_append"`

        - `"memory_delete"`

      - `enabled: boolean`

      - `name: BetaManagedAgentsMemoryToolName`

        Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

      - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

        Permission policy for tool execution.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

      Resolved default configuration for agent tools.

### Beta Managed Agents Bedrock Agent Tool Params

- `BetaManagedAgentsBedrockAgentToolParams = BetaManagedAgentsAgentToolset20260401Params or BetaManagedAgentsMCPToolsetParams or BetaManagedAgentsCustomToolParams or BetaManagedAgentsMemoryToolset20261030Params`

  Union type for tool configurations in the tools array of an agent on Amazon Bedrock.

  Amazon Bedrock does not support the `web_fetch` and `web_search` tools, so `agent_toolset_20260401` holds only `bash`, `read`, `write`, `edit`, `glob` and `grep`. A request fails with a 400 error if a `configs` entry of an `agent_toolset_20260401` tool names `web_fetch` or `web_search`, even with `enabled: false`.

  - `BetaManagedAgentsAgentToolset20260401Params object`

    Configuration for built-in agent tools. Use this to enable or disable groups of tools available to the agent.

    - `type: "agent_toolset_20260401"`

    - `configs: optional array of BetaManagedAgentsAgentToolConfigParams`

      Per-tool configuration overrides.

      - `BetaManagedAgentsBashToolConfigParams object`

        Configuration override for the bash tool.

        - `type: optional "bash"`

        - `name: "bash"`

          Must be "bash".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

            - `type: "always_allow"`

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

            - `type: "always_ask"`

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `type: "auto"`

      - `BetaManagedAgentsEditToolConfigParams object`

        Configuration override for the edit tool.

        - `type: optional "edit"`

        - `name: "edit"`

          Must be "edit".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsReadToolConfigParams object`

        Configuration override for the read tool.

        - `type: optional "read"`

        - `name: "read"`

          Must be "read".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWriteToolConfigParams object`

        Configuration override for the write tool.

        - `type: optional "write"`

        - `name: "write"`

          Must be "write".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGlobToolConfigParams object`

        Configuration override for the glob tool.

        - `type: optional "glob"`

        - `name: "glob"`

          Must be "glob".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsGrepToolConfigParams object`

        Configuration override for the grep tool.

        - `type: optional "grep"`

        - `name: "grep"`

          Must be "grep".

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `BetaManagedAgentsWebFetchToolConfigParams object`

        Configuration override for the web_fetch tool.

        - `type: optional "web_fetch"`

        - `name: "web_fetch"`

          Must be "web_fetch".

        - `allowed_domains: optional array of string`

          Only fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

        - `blocked_domains: optional array of string`

          Never fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `max_content_tokens: optional number or null`

          Maximum number of tokens of fetched text content to include in context per call. Does not apply to binary content such as PDFs.

          format: int32

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `url_sources: optional BetaManagedAgentsWebFetchURLSourcesParams or null`

          Which sources contribute URLs the tool may fetch. Omit to allow every source.

          - `client_tool_results: optional BetaManagedAgentsWebFetchURLSourceToolFilterParams or null`

            Which custom tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be a custom tool in the same tools array.

            - `BetaManagedAgentsWebFetchURLSourceShorthand = "all" or "none"`

              String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

              - `"all"`

              - `"none"`

            - `BetaManagedAgentsWebFetchURLSourceToolFilter = BetaManagedAgentsWebFetchURLSourceAll or BetaManagedAgentsWebFetchURLSourceNone or BetaManagedAgentsWebFetchURLSourceOnly or BetaManagedAgentsWebFetchURLSourceExcept`

              Which tools' results contribute URLs that may be fetched.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

                - `type: "all"`

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

                - `type: "none"`

              - `BetaManagedAgentsWebFetchURLSourceOnly object`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: "only"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `BetaManagedAgentsWebFetchURLSourceExcept object`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: "except"`

                - `tools: array of BetaManagedAgentsWebFetchURLSourceToolReference`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: "tool_reference"`

                    Must be "tool_reference".

                  - `name: string`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

          - `server_tool_results: optional BetaManagedAgentsWebFetchURLSourceToolFilterParams or null`

            Which of the web_search and web_fetch tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be "web_search" or "web_fetch".

          - `user_input: optional BetaManagedAgentsWebFetchURLSourceUserInputParams or null`

            Whether URLs in the text of user messages may be fetched: "all" (the default) or "none".

            - `BetaManagedAgentsWebFetchURLSourceShorthand = "all" or "none"`

              String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

            - `BetaManagedAgentsWebFetchURLSourceUserInput = BetaManagedAgentsWebFetchURLSourceAll or BetaManagedAgentsWebFetchURLSourceNone`

              Whether URLs in the text of user messages may be fetched.

              - `BetaManagedAgentsWebFetchURLSourceAll object`

                Every URL from this source may be fetched. This is the default.

              - `BetaManagedAgentsWebFetchURLSourceNone object`

                This source contributes no URLs that may be fetched.

      - `BetaManagedAgentsWebSearchToolConfigParams object`

        Configuration override for the web_search tool.

        - `type: optional "web_search"`

        - `name: "web_search"`

          Must be "web_search".

        - `allowed_domains: optional array of string`

          Only return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

        - `blocked_domains: optional array of string`

          Never return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

        - `enabled: optional boolean or null`

          Whether this tool is enabled and available to Claude. Overrides the default_config setting.

        - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

          Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

          - `BetaManagedAgentsAlwaysAllowPolicy object`

            Tool calls are automatically approved without user confirmation.

          - `BetaManagedAgentsAlwaysAskPolicy object`

            Tool calls require user confirmation before execution.

          - `BetaManagedAgentsAutoPolicy object`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `user_location: optional BetaManagedAgentsUserLocation or null`

          Approximate user location for search result localization.

          - `type: "approximate"`

            Location precision. Only "approximate" is supported.

          - `city: optional string or null`

            City name.

            minLength: 1, maxLength: 255

          - `country: optional string or null`

            Two-letter ISO 3166-1 country code, uppercase.

            pattern: ^[A-Z]{2}$

          - `region: optional string or null`

            Region or state name.

            minLength: 1, maxLength: 255

          - `timezone: optional string or null`

            IANA timezone identifier, e.g. "America/Los_Angeles".

            minLength: 1, maxLength: 255

    - `default_config: optional BetaManagedAgentsAgentToolsetDefaultConfigParams or null`

      Default configuration applied to all tools in this set.

      - `enabled: optional boolean or null`

        Whether tools are enabled and available to Claude by default. Defaults to true if not specified.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Default permission policy for tools. Controls whether tool calls are auto-approved or require confirmation.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMCPToolsetParams object`

    Configuration for tools from an MCP server defined in `mcp_servers`.

    - `type: "mcp_toolset"`

    - `mcp_server_name: string`

      Name of the MCP server. Must match a server name from the mcp_servers array. 1-255 characters.

      minLength: 1, maxLength: 255

    - `configs: optional array of BetaManagedAgentsMCPToolConfigParams`

      Per-tool configuration overrides.

      - `name: string`

        Name of the MCP tool to configure. 1-128 characters.

        minLength: 1, maxLength: 128

      - `enabled: optional boolean or null`

        Whether this tool is enabled. Overrides the `default_config` setting.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Permission policy for this tool. Overrides the `default_config` setting.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: optional BetaManagedAgentsMCPToolsetDefaultConfigParams or null`

      Default configuration for all tools from this server.

      - `enabled: optional boolean or null`

        Whether tools are enabled by default. Defaults to true if not specified.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Default permission policy for tools from this server.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsCustomToolParams object`

    A custom tool that the API client runs rather than the agent. Calls reach the client as `agent.custom_tool_use` events, and each event says what the client does next. The tool's `permission_policy` sets how the server decides each call: it allows the call (`always_allow`), asks for a `user.tool_confirmation` first (`always_ask`), or judges each call and can allow it, ask or refuse it (`auto`).

    - `type: "custom"`

    - `description: string`

      Description of what the tool does, shown to the agent to help it decide when to use the tool.

      minLength: 1

    - `input_schema: BetaManagedAgentsCustomToolInputSchema`

      JSON Schema defining the expected input parameters for the tool.

      - `type: "object"`

      - `properties: optional map[unknown] or null`

      - `required: optional array of string or null`

    - `name: string`

      Unique name for the tool. 1-128 characters; letters, digits, underscores, and hyphens.

      minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

    - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

      Permission policy for this tool, evaluated by the server for each call. The decision is in `evaluated_permission` on the call's `agent.custom_tool_use` event. On allow the client runs the tool and sends `user.custom_tool_result`. On ask the client first answers with `user.tool_confirmation` naming the event id and, if it allowed the call, runs the tool and sends `user.custom_tool_result` for the same id. On deny the client does not run the tool: the server closes the call with an error result itself, any result the client sends for that id has no effect, and the agent continues. Defaults to always_allow.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

  - `BetaManagedAgentsMemoryToolset20261030Params object`

    Gives an agent the memory tools, through which it reads and writes the memory stores attached to its session. An entry with `type` alone enables every memory tool with `always_allow`.

    A thread is offered a memory tool only if its own agent's entry enables it and the session has a `memory_store` resource. A writing tool also needs a store attached `read_write`.

    - `type: "memory_toolset_20261030"`

    - `configs: optional array of BetaManagedAgentsMemoryToolConfigParams or null`

      Per-tool configuration overrides. Null is treated as an empty array.

      - `type: optional BetaManagedAgentsMemoryToolName`

        Optional. Must equal `name`.

        - `"memory_list"`

        - `"memory_read"`

        - `"memory_search"`

        - `"memory_write"`

        - `"memory_str_replace"`

        - `"memory_append"`

        - `"memory_delete"`

      - `name: BetaManagedAgentsMemoryToolName`

        The memory tool this entry configures. At most one entry per tool.

      - `enabled: optional boolean or null`

        Whether this tool is enabled and available to Claude. Overrides the default_config setting.

      - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

        Permission policy for this tool. Overrides the default_config setting.

        - `BetaManagedAgentsAlwaysAllowPolicy object`

          Tool calls are automatically approved without user confirmation.

        - `BetaManagedAgentsAlwaysAskPolicy object`

          Tool calls require user confirmation before execution.

        - `BetaManagedAgentsAutoPolicy object`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `default_config: optional BetaManagedAgentsAgentToolsetDefaultConfigParams or null`

      Default configuration applied to all tools in this set. Defaults: `enabled` true, `permission_policy` `always_allow`.

### Beta Managed Agents Bedrock Execution Identity

- `BetaManagedAgentsBedrockExecutionIdentity = BetaManagedAgentsAWSRoleExecutionIdentity`

  An IAM role that a session runs as, as shown in API responses.

  - `BetaManagedAgentsAWSRoleExecutionIdentity object`

    An AWS IAM role principal as returned in API responses.

    - `type: "aws_role"`

    - `role_arn: string`

      The IAM role's ARN.

### Beta Managed Agents Bedrock Execution Identity Params

- `BetaManagedAgentsBedrockExecutionIdentityParams = BetaManagedAgentsAWSRoleExecutionIdentityParams`

  An IAM role that a session runs as on Amazon Bedrock.

  - `BetaManagedAgentsAWSRoleExecutionIdentityParams object`

    An AWS IAM role principal.

    - `type: "aws_role"`

    - `role_arn: string`

      The IAM role's ARN, e.g. "arn:aws:iam::123456789012:role/my-agent-runner". Maximum 2048 characters.

      maxLength: 2048, pattern: ^arn:aws(-[a-z]+)*:iam::[0-9]{12}:role/[\w+=,.@/-]+$

### Beta Managed Agents Bedrock Model Config Params

- `BetaManagedAgentsBedrockModelConfigParams object`

  An object that defines additional configuration control over model use

  - `id: string`

    The inference profile ID of the model, such as `us.anthropic.claude-sonnet-5-5`.

    minLength: 1, maxLength: 256

  - `effort: optional "low" or "medium" or "high" or 2 more or BetaManagedAgentsEffortLow or BetaManagedAgentsEffortMedium or 3 more or null`

    How hard Claude works on each inference call. Accepts a bare level string (`"high"`) or `{"type": "high"}`. When omitted, the model's default level applies, if the model has one. An agent update that omits it and sends the stored model ID keeps the stored level, if the model still accepts that level.

    - `"low"`

      Low effort. Favors latency over reasoning depth.

    - `"medium"`

      Medium effort. Balances latency and reasoning depth.

    - `"high"`

      High effort. Favors reasoning depth.

    - `"xhigh"`

      Extra-high effort. Not all models accept this level.

    - `"max"`

      Maximum effort. Favors reasoning depth over latency.

    - `BetaManagedAgentsEffortLow object`

      Low effort. Favors latency over reasoning depth.

      - `type: "low"`

    - `BetaManagedAgentsEffortMedium object`

      Medium effort. Balances latency and reasoning depth.

      - `type: "medium"`

    - `BetaManagedAgentsEffortHigh object`

      High effort. Favors reasoning depth.

      - `type: "high"`

    - `BetaManagedAgentsEffortXhigh object`

      Extra-high effort. Not all models accept this level.

      - `type: "xhigh"`

    - `BetaManagedAgentsEffortMax object`

      Maximum effort. Favors reasoning depth over latency.

      - `type: "max"`

### Beta Managed Agents Bedrock Multiagent

- `BetaManagedAgentsBedrockMultiagent = BetaManagedAgentsBedrockMultiagentCoordinator`

  Resolved multiagent orchestration configuration as returned on an `agent` on Amazon Bedrock.

  - `BetaManagedAgentsBedrockMultiagentCoordinator object`

    Resolved coordinator topology with a concrete agent roster.

    - `type: "coordinator"`

    - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntry`

      Agents the coordinator may spawn as session threads, each resolved to a specific version.

      - `BetaManagedAgentsAgentReference object`

        A resolved agent reference with a concrete version.

        - `type: "agent"`

        - `id: string`

        - `version: number`

          format: int32

### Beta Managed Agents Bedrock Multiagent Coordinator

- `BetaManagedAgentsBedrockMultiagentCoordinator object`

  Resolved coordinator topology with a concrete agent roster.

  - `type: "coordinator"`

  - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntry`

    Agents the coordinator may spawn as session threads, each resolved to a specific version.

    - `BetaManagedAgentsAgentReference object`

      A resolved agent reference with a concrete version.

      - `type: "agent"`

      - `id: string`

      - `version: number`

        format: int32

### Beta Managed Agents Bedrock Multiagent Coordinator Params

- `BetaManagedAgentsBedrockMultiagentCoordinatorParams object`

  A coordinator topology: the session's primary thread orchestrates work by spawning session threads, each running an agent drawn from the `agents` roster.

  - `type: "coordinator"`

  - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntryParams`

    Agents the coordinator may spawn as session threads. 1–20 entries. Each entry is an agent ID string, a versioned `{"type":"agent","id","version"}` reference, or `{"type":"self"}` to allow recursive self-invocation. Entries must reference distinct agents (after resolving `self` and string forms); at most one `self`. No two entries can name agents with the same name, in any letter case. Referenced agents must exist, must not be archived, and must not themselves have `multiagent` set (depth limit 1).

    - `string`

    - `BetaManagedAgentsAgentParams object`

      Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version

      - `type: "agent"`

      - `id: string`

        The `agent` ID.

        minLength: 1, maxLength: 128

      - `version: optional number`

        The specific `agent` version to use. Omit to use the latest version. Must be at least 1 if specified.

        format: int32

    - `BetaManagedAgentsMultiagentSelfParams object`

      Sentinel roster entry meaning "the agent that owns this configuration". Resolved server-side to a concrete agent reference.

      - `type: "self"`

### Beta Managed Agents Bedrock Multiagent Params

- `BetaManagedAgentsBedrockMultiagentParams = BetaManagedAgentsBedrockMultiagentCoordinatorParams`

  Multiagent orchestration configuration for an `agent` on Amazon Bedrock.

  - `BetaManagedAgentsBedrockMultiagentCoordinatorParams object`

    A coordinator topology: the session's primary thread orchestrates work by spawning session threads, each running an agent drawn from the `agents` roster.

    - `type: "coordinator"`

    - `agents: array of BetaManagedAgentsBedrockMultiagentRosterEntryParams`

      Agents the coordinator may spawn as session threads. 1–20 entries. Each entry is an agent ID string, a versioned `{"type":"agent","id","version"}` reference, or `{"type":"self"}` to allow recursive self-invocation. Entries must reference distinct agents (after resolving `self` and string forms); at most one `self`. No two entries can name agents with the same name, in any letter case. Referenced agents must exist, must not be archived, and must not themselves have `multiagent` set (depth limit 1).

      - `string`

      - `BetaManagedAgentsAgentParams object`

        Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version

        - `type: "agent"`

        - `id: string`

          The `agent` ID.

          minLength: 1, maxLength: 128

        - `version: optional number`

          The specific `agent` version to use. Omit to use the latest version. Must be at least 1 if specified.

          format: int32

      - `BetaManagedAgentsMultiagentSelfParams object`

        Sentinel roster entry meaning "the agent that owns this configuration". Resolved server-side to a concrete agent reference.

        - `type: "self"`

### Beta Managed Agents Bedrock Multiagent Roster Entry

- `BetaManagedAgentsBedrockMultiagentRosterEntry = BetaManagedAgentsAgentReference`

  A resolved multiagent roster entry.

  - `BetaManagedAgentsAgentReference object`

    A resolved agent reference with a concrete version.

    - `type: "agent"`

    - `id: string`

    - `version: number`

      format: int32

### Beta Managed Agents Bedrock Multiagent Roster Entry Params

- `BetaManagedAgentsBedrockMultiagentRosterEntryParams = string or BetaManagedAgentsAgentParams or BetaManagedAgentsMultiagentSelfParams`

  An entry in a multiagent roster: an agent ID string, a versioned agent reference, or `self`.

  - `string`

  - `BetaManagedAgentsAgentParams object`

    Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version

    - `type: "agent"`

    - `id: string`

      The `agent` ID.

      minLength: 1, maxLength: 128

    - `version: optional number`

      The specific `agent` version to use. Omit to use the latest version. Must be at least 1 if specified.

      format: int32

  - `BetaManagedAgentsMultiagentSelfParams object`

    Sentinel roster entry meaning "the agent that owns this configuration". Resolved server-side to a concrete agent reference.

    - `type: "self"`

### Beta Managed Agents Caller Identity

- `BetaManagedAgentsCallerIdentity = BetaManagedAgentsPersonActor or BetaManagedAgentsRoleActor`

  The caller that made a request: a person or an IAM role.

  - `BetaManagedAgentsPersonActor object`

    A person who signed in through an identity provider.

    - `type: "person_actor"`

    - `issuer: string`

      The person's identity provider.

      maxLength: 512

    - `subject: string`

      The person's subject at that identity provider.

      maxLength: 1024

  - `BetaManagedAgentsRoleActor object`

    An IAM role.

    - `type: "role_actor"`

    - `arn: string`

      The IAM role's ARN.

      maxLength: 768

    - `role_id: string`

      The IAM role's unique ID.

      maxLength: 128

### Beta Managed Agents Gateway MCP Server

- `BetaManagedAgentsGatewayMCPServer = BetaManagedAgentsAWSAgentCoreGatewayMCPServer`

  MCP server connection through a gateway as returned in API responses.

  - `BetaManagedAgentsAWSAgentCoreGatewayMCPServer object`

    MCP server connection through an Amazon Bedrock AgentCore gateway as returned in API responses.

    - `type: "aws_agentcore_gateway"`

    - `gateway_arn: string`

      ARN of the gateway.

    - `name: string`

      Unique name of this server, referenced by mcp_toolset configurations.

### Beta Managed Agents Gateway MCP Server Params

- `BetaManagedAgentsGatewayMCPServerParams = BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams`

  MCP server connection through a gateway.

  - `BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams object`

    MCP server connection through an Amazon Bedrock AgentCore gateway.

    - `type: "aws_agentcore_gateway"`

    - `gateway_arn: string`

      ARN of the gateway. Each server of an agent names a different gateway.

      minLength: 1, maxLength: 2048, pattern: ^arn:aws:bedrock-agentcore:[a-z]{2}(-[a-z]+)+-[0-9]:[0-9]{12}:gateway/([0-9a-z]-?){1,48}-[0-9a-z]{10}$

    - `name: string`

      Unique name for this server, referenced by mcp_toolset configurations. 1-255 characters.

      minLength: 1, maxLength: 255

### Beta Managed Agents Memory Tool Config

- `BetaManagedAgentsMemoryToolConfig object`

  Configuration for a specific memory tool, with every default filled in.

  - `type: BetaManagedAgentsMemoryToolName`

    The same value as `name`.

    - `"memory_list"`

    - `"memory_read"`

    - `"memory_search"`

    - `"memory_write"`

    - `"memory_str_replace"`

    - `"memory_append"`

    - `"memory_delete"`

  - `enabled: boolean`

  - `name: BetaManagedAgentsMemoryToolName`

    Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

  - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

    Permission policy for tool execution.

    - `BetaManagedAgentsAlwaysAllowPolicy object`

      Tool calls are automatically approved without user confirmation.

      - `type: "always_allow"`

    - `BetaManagedAgentsAlwaysAskPolicy object`

      Tool calls require user confirmation before execution.

      - `type: "always_ask"`

    - `BetaManagedAgentsAutoPolicy object`

      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `type: "auto"`

### Beta Managed Agents Memory Tool Config Params

- `BetaManagedAgentsMemoryToolConfigParams object`

  Configuration override for a specific memory tool.

  - `type: optional BetaManagedAgentsMemoryToolName`

    Optional. Must equal `name`.

    - `"memory_list"`

    - `"memory_read"`

    - `"memory_search"`

    - `"memory_write"`

    - `"memory_str_replace"`

    - `"memory_append"`

    - `"memory_delete"`

  - `name: BetaManagedAgentsMemoryToolName`

    The memory tool this entry configures. At most one entry per tool.

  - `enabled: optional boolean or null`

    Whether this tool is enabled and available to Claude. Overrides the default_config setting.

  - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

    Permission policy for this tool. Overrides the default_config setting.

    - `BetaManagedAgentsAlwaysAllowPolicy object`

      Tool calls are automatically approved without user confirmation.

      - `type: "always_allow"`

    - `BetaManagedAgentsAlwaysAskPolicy object`

      Tool calls require user confirmation before execution.

      - `type: "always_ask"`

    - `BetaManagedAgentsAutoPolicy object`

      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `type: "auto"`

### Beta Managed Agents Memory Tool Name

- `BetaManagedAgentsMemoryToolName = "memory_list" or "memory_read" or "memory_search" or 4 more`

  Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

  - `"memory_list"`

  - `"memory_read"`

  - `"memory_search"`

  - `"memory_write"`

  - `"memory_str_replace"`

  - `"memory_append"`

  - `"memory_delete"`

### Beta Managed Agents Memory Toolset20261030

- `BetaManagedAgentsMemoryToolset20261030 object`

  The memory toolset of an agent, with every default filled in.

  - `type: "memory_toolset_20261030"`

  - `configs: array of BetaManagedAgentsMemoryToolConfig`

    The entries the request sent, in its order. Empty if it sent none.

    - `type: BetaManagedAgentsMemoryToolName`

      The same value as `name`.

      - `"memory_list"`

      - `"memory_read"`

      - `"memory_search"`

      - `"memory_write"`

      - `"memory_str_replace"`

      - `"memory_append"`

      - `"memory_delete"`

    - `enabled: boolean`

    - `name: BetaManagedAgentsMemoryToolName`

      Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read. `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.

    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

      Permission policy for tool execution.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

        - `type: "always_allow"`

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

        - `type: "always_ask"`

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `type: "auto"`

  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

    Resolved default configuration for agent tools.

    - `enabled: boolean`

    - `permission_policy: BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy`

      Permission policy for tool execution.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

### Beta Managed Agents Memory Toolset20261030 Params

- `BetaManagedAgentsMemoryToolset20261030Params object`

  Gives an agent the memory tools, through which it reads and writes the memory stores attached to its session. An entry with `type` alone enables every memory tool with `always_allow`.

  A thread is offered a memory tool only if its own agent's entry enables it and the session has a `memory_store` resource. A writing tool also needs a store attached `read_write`.

  - `type: "memory_toolset_20261030"`

  - `configs: optional array of BetaManagedAgentsMemoryToolConfigParams or null`

    Per-tool configuration overrides. Null is treated as an empty array.

    - `type: optional BetaManagedAgentsMemoryToolName`

      Optional. Must equal `name`.

      - `"memory_list"`

      - `"memory_read"`

      - `"memory_search"`

      - `"memory_write"`

      - `"memory_str_replace"`

      - `"memory_append"`

      - `"memory_delete"`

    - `name: BetaManagedAgentsMemoryToolName`

      The memory tool this entry configures. At most one entry per tool.

    - `enabled: optional boolean or null`

      Whether this tool is enabled and available to Claude. Overrides the default_config setting.

    - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

      Permission policy for this tool. Overrides the default_config setting.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

        - `type: "always_allow"`

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

        - `type: "always_ask"`

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `type: "auto"`

  - `default_config: optional BetaManagedAgentsAgentToolsetDefaultConfigParams or null`

    Default configuration applied to all tools in this set. Defaults: `enabled` true, `permission_policy` `always_allow`.

    - `enabled: optional boolean or null`

      Whether tools are enabled and available to Claude by default. Defaults to true if not specified.

    - `permission_policy: optional BetaManagedAgentsAlwaysAllowPolicy or BetaManagedAgentsAlwaysAskPolicy or BetaManagedAgentsAutoPolicy or null`

      Default permission policy for tools. Controls whether tool calls are auto-approved or require confirmation.

      - `BetaManagedAgentsAlwaysAllowPolicy object`

        Tool calls are automatically approved without user confirmation.

      - `BetaManagedAgentsAlwaysAskPolicy object`

        Tool calls require user confirmation before execution.

      - `BetaManagedAgentsAutoPolicy object`

        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

### Beta Managed Agents Person Actor

- `BetaManagedAgentsPersonActor object`

  A person who signed in through an identity provider.

  - `type: "person_actor"`

  - `issuer: string`

    The person's identity provider.

    maxLength: 512

  - `subject: string`

    The person's subject at that identity provider.

    maxLength: 1024

### Beta Managed Agents Role Actor

- `BetaManagedAgentsRoleActor object`

  An IAM role.

  - `type: "role_actor"`

  - `arn: string`

    The IAM role's ARN.

    maxLength: 768

  - `role_id: string`

    The IAM role's unique ID.

    maxLength: 128

### Beta Managed Agents S3 Mount Skill

- `BetaManagedAgentsS3MountSkill object`

  An S3 folder that contains skills, as returned in API responses.

  - `type: "s3_mount"`

  - `mount_path: string`

    Where the folder is mounted in the sandbox.

  - `region: string`

    AWS Region of the bucket.

  - `s3_uri: string`

    The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as written.

### Beta Managed Agents S3 Mount Skill Params

- `BetaManagedAgentsS3MountSkillParams object`

  An S3 folder that contains skills. It is mounted read-only at `mount_path` each time the session's sandbox starts. S3 folders and files must be turned on for your account (ask your AWS contact), or any request that names this entry fails with a 400 error. The session's `environment_id` must name an AgentCore Runtime on platform version V2, or an endpoint of one, and that runtime's image must be able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build one). Otherwise the create-session request fails with a 400 error, or every start of the sandbox fails with `s3_mount_error`. The session's agent must have the `read` tool enabled. The runtime's execution role must be able to list and read the folder. That role is not the one in `execution_identity`.

  - `type: "s3_mount"`

  - `mount_path: string`

    Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A segment is the text between two `/`, or the text after the last `/`. Not `/mnt/workspace`, `/mnt/memory`, or anything under either.

    maxLength: 1024, pattern: ^/mnt(/[A-Za-z0-9._-]+)+$

  - `region: string`

    AWS Region of the bucket, such as `us-east-1`.

    minLength: 1, maxLength: 32, pattern: ^[a-z]{2}(-[a-z]+)+-[0-9]+$

  - `s3_uri: string`

    The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 1024 characters, with any `{session_id}` filled in. The bucket must be a general purpose bucket. Use the bucket's name, not an access point alias. A folder name can be the template variable `{session_id}`. Send those characters as written: the service replaces them with each session's own ID when that session is created.

    maxLength: 1024, pattern: ^s3://[a-z0-9][a-z0-9.-]{1,61}[a-z0-9](/(\{session_id\}|[A-Za-z0-9][A-Za-z0-9._-]{0,254}))+/?$

### Beta Managed Agents Sandbox Path Skill

- `BetaManagedAgentsSandboxPathSkill object`

  A folder in the session's sandbox that contains skills, as returned in API responses.

  - `type: "sandbox_path"`

  - `path: string`

    Absolute path of the folder.

### Beta Managed Agents Sandbox Path Skill Params

- `BetaManagedAgentsSandboxPathSkillParams object`

  A folder in the session's sandbox that contains skills. The session's agent must have the `read` tool enabled.

  - `type: "sandbox_path"`

  - `path: string`

    Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".." segment and no template variable. Not `/mnt/memory` or anything under it, because sessions write there.

    minLength: 1, maxLength: 1024, pattern: ^/[\x20-\x7E]*$

### Beta Managed Agents Sandbox Skill

- `BetaManagedAgentsSandboxSkill = BetaManagedAgentsSandboxPathSkill or BetaManagedAgentsS3MountSkill`

  A folder of skills for the session's sandbox, as returned in API responses.

  - `BetaManagedAgentsSandboxPathSkill object`

    A folder in the session's sandbox that contains skills, as returned in API responses.

    - `type: "sandbox_path"`

    - `path: string`

      Absolute path of the folder.

  - `BetaManagedAgentsS3MountSkill object`

    An S3 folder that contains skills, as returned in API responses.

    - `type: "s3_mount"`

    - `mount_path: string`

      Where the folder is mounted in the sandbox.

    - `region: string`

      AWS Region of the bucket.

    - `s3_uri: string`

      The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as written.

### Beta Managed Agents Sandbox Skill Params

- `BetaManagedAgentsSandboxSkillParams = BetaManagedAgentsSandboxPathSkillParams or BetaManagedAgentsS3MountSkillParams`

  A folder of skills for the session's sandbox. If the folder holds a `SKILL.md` file, it is one skill. Otherwise, each direct subfolder that holds a `SKILL.md` file is a skill. The model gets a list of the skills only if the session's agent has the `bash` tool enabled. The service runs a fixed command in the sandbox to make the list, and it never asks the client to confirm that command. If the `bash` tool's permission policy is `auto`, the list can be missing. Only the settings on the session's agent count, and they apply to every agent in that agent's `multiagent` roster. The list can also be missing when the sandbox is slow to start, or when those settings change to allow it only after the session's first model request. Without the list of skills, the model gets only the folder's path, and it must find the skills itself.

  - `BetaManagedAgentsSandboxPathSkillParams object`

    A folder in the session's sandbox that contains skills. The session's agent must have the `read` tool enabled.

    - `type: "sandbox_path"`

    - `path: string`

      Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".." segment and no template variable. Not `/mnt/memory` or anything under it, because sessions write there.

      minLength: 1, maxLength: 1024, pattern: ^/[\x20-\x7E]*$

  - `BetaManagedAgentsS3MountSkillParams object`

    An S3 folder that contains skills. It is mounted read-only at `mount_path` each time the session's sandbox starts. S3 folders and files must be turned on for your account (ask your AWS contact), or any request that names this entry fails with a 400 error. The session's `environment_id` must name an AgentCore Runtime on platform version V2, or an endpoint of one, and that runtime's image must be able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build one). Otherwise the create-session request fails with a 400 error, or every start of the sandbox fails with `s3_mount_error`. The session's agent must have the `read` tool enabled. The runtime's execution role must be able to list and read the folder. That role is not the one in `execution_identity`.

    - `type: "s3_mount"`

    - `mount_path: string`

      Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A segment is the text between two `/`, or the text after the last `/`. Not `/mnt/workspace`, `/mnt/memory`, or anything under either.

      maxLength: 1024, pattern: ^/mnt(/[A-Za-z0-9._-]+)+$

    - `region: string`

      AWS Region of the bucket, such as `us-east-1`.

      minLength: 1, maxLength: 32, pattern: ^[a-z]{2}(-[a-z]+)+-[0-9]+$

    - `s3_uri: string`

      The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 1024 characters, with any `{session_id}` filled in. The bucket must be a general purpose bucket. Use the bucket's name, not an access point alias. A folder name can be the template variable `{session_id}`. Send those characters as written: the service replaces them with each session's own ID when that session is created.

      maxLength: 1024, pattern: ^s3://[a-z0-9][a-z0-9.-]{1,61}[a-z0-9](/(\{session_id\}|[A-Za-z0-9][A-Za-z0-9._-]{0,254}))+/?$

## Agents › Versions

### List Agent Versions

**GET** `/anthropic/v1/agents/{agent_id}/versions`

List Agent Versions

#### Path parameters

- `agent_id: string`

  Agent ID to list versions for.

#### Query parameters

- `limit: optional number`

  Maximum results per page. Default 20, maximum 100.

  format: int32

- `page: optional string`

  Opaque pagination cursor.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `string`

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

#### Returns

- `data: array of BetaManagedAgentsBedrockAgentListItem`

  Agent versions.

  - `type: "agent"`

  - `id: string`

    Unique identifier of the agent.

    pattern: ^agent_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `archived_at: string or null`

    When the agent was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When version 1 was created. The same on every version.

    format: date-time

  - `model: BetaManagedAgentsBedrockAgentListItemModel`

    Model the agent uses. A list returns only the model's `id`.

    - `id: BetaManagedAgentsModel`

      The model that will power your agent.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `"claude-fable-5-2"`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `"claude-haiku-5-5"`

        Fastest model for high-volume, real-time tasks

      - `"claude-sonnet-5-5"`

        Efficient model for coding and agents

      - `"claude-opus-5-5"`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `"claude-fable-5-1"`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `"claude-sonnet-5"`

        Efficient model for coding and agents

      - `"claude-fable-5"`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `"claude-opus-5"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-8"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-7"`

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-6"`

        Powerful intelligence for long-running agents and coding

      - `"claude-sonnet-4-6"`

        Best combination of speed and intelligence

      - `"claude-haiku-4-5"`

      - `"claude-haiku-4-5-20251001"`

      - `"claude-opus-4-5"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `"claude-opus-4-5-20251101"`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `string`

  - `name: string`

    Human-readable name of the agent.

  - `resource_arn: string or null`

    ARN of the agent itself, not of an IAM role. It never changes. Null for an agent that was created without one.

    maxLength: 512

  - `updated_at: string`

    When this version was written.

    format: date-time

  - `version: number`

    The version of the agent that this item shows. In the list of agents, it is the agent's current version. In the list of an agent's versions, each item shows a different version. Starts at 1 and increments when an update changes the agent.

    format: int32

- `next_page: optional string or null`

  Opaque cursor for the next page. Null or omitted when there are no more results.

  pattern: ^page_[A-Za-z0-9_-]+$

#### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/agents/$AGENT_ID/versions \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "agent_011CZkYpogX7uDKUyvBTophP",
      "archived_at": null,
      "created_at": "2026-03-15T10:00:00Z",
      "model": {
        "id": "us.anthropic.claude-sonnet-5-5"
      },
      "name": "My First Agent",
      "resource_arn": null,
      "type": "agent",
      "updated_at": "2026-03-15T10:00:00Z",
      "version": 1
    }
  ],
  "next_page": "page_N"
}
```
