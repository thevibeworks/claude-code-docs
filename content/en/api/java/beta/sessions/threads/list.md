---
title: List Session Threads
url: https://platform.claude.com/docs/en/api/java/beta/sessions/threads/list
---

# List Session Threads

See the [Amazon Bedrock version](/docs/en/api/java/beta/bedrock/sessions/threads/list.md) of this page.

`ThreadListPage beta().sessions().threads().list(params = ThreadListParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/sessions/{session_id}/threads`

List Session Threads

## Parameters

- `ThreadListParams params`

  - `Optional<String> sessionId` (path parameter)

  - `Optional<Integer> limit` (query parameter)

    Maximum results per page. Defaults to 1000.

    format: int32

  - `Optional<String> page` (query parameter)

    Opaque pagination cursor from a previous response's `next_page`. Forward-only.

  - `Optional<List<BetaManagedAgentsSessionThreadStatus>> statuses` (query parameter)

    Return only threads that have one of these statuses.

    Repeat the parameter to give more than one status. Leave it out to return threads of every status.

    - `RUNNING("running")`

    - `IDLE("idle")`

    - `RESCHEDULING("rescheduling")`

    - `TERMINATED("terminated")`

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

    - `COMPUTER_USE_2024_10_22("computer-use-2024-10-22")`

    - `COMPUTER_USE_2025_01_24("computer-use-2025-01-24")`

    - `OUTPUT_128K_2025_02_19("output-128k-2025-02-19")`

    - `MCP_CLIENT_2025_04_04("mcp-client-2025-04-04")`

    - `MCP_CLIENT_2025_11_20("mcp-client-2025-11-20")`

    - `DEV_FULL_THINKING_2025_05_14("dev-full-thinking-2025-05-14")`

    - `INTERLEAVED_THINKING_2025_05_14("interleaved-thinking-2025-05-14")`

    - `CODE_EXECUTION_2025_05_22("code-execution-2025-05-22")`

    - `CONTEXT_1M_2025_08_07("context-1m-2025-08-07")`

    - `CONTEXT_MANAGEMENT_2025_06_27("context-management-2025-06-27")`

    - `MODEL_CONTEXT_WINDOW_EXCEEDED_2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FAST_MODE_2026_02_01("fast-mode-2026-02-01")`

    - `OUTPUT_300K_2026_03_24("output-300k-2026-03-24")`

    - `USER_PROFILES_2026_03_24("user-profiles-2026-03-24")`

    - `USER_PROFILES_2026_08_18("user-profiles-2026-08-18")`

    - `USER_PROFILES_2026_09_04("user-profiles-2026-09-04")`

    - `ADVISOR_TOOL_2026_03_01("advisor-tool-2026-03-01")`

    - `MANAGED_AGENTS_2026_04_01("managed-agents-2026-04-01")`

    - `DREAMING_2026_04_21("dreaming-2026-04-21")`

    - `THINKING_TOKEN_COUNT_2026_05_13("thinking-token-count-2026-05-13")`

    - `SERVER_SIDE_FALLBACK_2026_06_01("server-side-fallback-2026-06-01")`

    - `SERVER_SIDE_FALLBACK_2026_07_01("server-side-fallback-2026-07-01")`

    - `FALLBACK_CREDIT_2026_06_01("fallback-credit-2026-06-01")`

    - `FALLBACK_CREDIT_2026_07_01("fallback-credit-2026-07-01")`

    - `AGENT_MEMORY_2026_07_22("agent-memory-2026-07-22")`

    - `MID_CONVERSATION_TOOL_CHANGES_2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `COMPACT_2026_01_12("compact-2026-01-12")`

    - `COMPUTER_USE_2025_11_24("computer-use-2025-11-24")`

    - `MCP_TUNNELS_2026_06_22("mcp-tunnels-2026-06-22")`

    - `STRUCTURED_OUTPUTS_2025_11_13("structured-outputs-2025-11-13")`

    - `TASK_BUDGETS_2026_03_13("task-budgets-2026-03-13")`

    - `THINKING_DISPLAY_UPDATES_2026_08_18("thinking-display-updates-2026-08-18")`

    - `MID_CONVERSATION_OUTPUT_CONFIG_2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `THINKING_BINDING_CONTROLS_2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MID_CONVERSATION_SYSTEM_CLEAR_AT_2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `COMPACT_2026_09_04("compact-2026-09-04")`

    - `INLINE_TOOLS_2026_09_15("inline-tools-2026-09-15")`

    - `MCP_CLIENT_2026_09_15("mcp-client-2026-09-15")`

    - `CE_PLUGINS_2026_09_01("ce-plugins-2026-09-01")`

    - `SPEND_LIMIT_READS_2026_09_26("spend-limit-reads-2026-09-26")`

    - `TELEMETRY_DESTINATIONS_2026_08_11("telemetry-destinations-2026-08-11")`

    - `WEBHOOKS_2026_10_07("webhooks-2026-10-07")`

    - `ADMIN_USER_SIGN_OUT_2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MESSAGE_THREADS_2026_08_12("message-threads-2026-08-12")`

    - `ANALYTICS_USAGE_COST_2026_08_24("analytics-usage-cost-2026-08-24")`

    - `EXPERIMENTAL_CLAUDE_TAG_2026_10_21("experimental-claude-tag-2026-10-21")`

    - `ADMIN_IP_ALLOWLIST_2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CE_CLAUDE_CODE_MANAGED_SETTINGS_2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CE_CONNECTORS_2026_09_16("ce-connectors-2026-09-16")`

    - `CE_PROJECT_TAGS_2026_10_09("ce-project-tags-2026-10-09")`

    - `EFS_2026_10_01("efs-2026-10-01")`

    - `GOOGLE_MANAGED_DATA_CONTROLS_2026_09_01("google-managed-data-controls-2026-09-01")`

    - `MCP_CLIENT_2026_11_21("mcp-client-2026-11-21")`

    - `PLATFORM_EFS_ATTESTATION_2026_11_05("platform-efs-attestation-2026-11-05")`

    - `THINKING_DISPLAY_TITLES_2026_12_01("thinking-display-titles-2026-12-01")`

    - `USER_PROFILES_BILLING_2026_10_01("user-profiles-billing-2026-10-01")`

    - `RESUMPTION_2026_10_08("resumption-2026-10-08")`

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

## Returns

- `class BetaManagedAgentsSessionThread`

  An execution thread within a `session`. Each session has one primary thread plus zero or more child threads.

  - `JsonValue type = "session_thread"`

  - `String id`

    Unique identifier for this thread.

  - `Agent agent`

    Resolved agent definition for this thread. Snapshot of the agent at thread creation time.

    - `class BetaManagedAgentsSessionThreadAgent`

      Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

      - `JsonValue type = "agent"`

      - `String id`

      - `Optional<String> description`

      - `BetaManagedAgentsExecutionIdentity executionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAwsRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `JsonValue type = "aws_role"`

          - `String roleArn`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `JsonValue type = "service_account"`

      - `List<BetaManagedAgentsMcpServerUrlDefinition> mcpServers`

        - `JsonValue type = "url"`

        - `String name`

        - `String url`

      - `BetaManagedAgentsModelConfig model`

        Model identifier and configuration.

        - `BetaManagedAgentsModel id`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `CLAUDE_OPUS_5_6("claude-opus-5-6")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `CLAUDE_SONNET_5_6("claude-sonnet-5-6")`

            Efficient model for coding and agents

          - `CLAUDE_FABLE_5_2("claude-fable-5-2")`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `CLAUDE_HAIKU_5_5("claude-haiku-5-5")`

            Fastest model for high-volume, real-time tasks

          - `CLAUDE_SONNET_5_5("claude-sonnet-5-5")`

            Efficient model for coding and agents

          - `CLAUDE_OPUS_5_5("claude-opus-5-5")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `CLAUDE_FABLE_5_1("claude-fable-5-1")`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `CLAUDE_SONNET_5("claude-sonnet-5")`

            Efficient model for coding and agents

          - `CLAUDE_FABLE_5("claude-fable-5")`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `CLAUDE_OPUS_5("claude-opus-5")`

            Powerful intelligence for long-running agents and coding

          - `CLAUDE_OPUS_4_8("claude-opus-4-8")`

            Powerful intelligence for long-running agents and coding

          - `CLAUDE_OPUS_4_7("claude-opus-4-7")`

            Powerful intelligence for long-running agents and coding

          - `CLAUDE_OPUS_4_6("claude-opus-4-6")`

            Powerful intelligence for long-running agents and coding

          - `CLAUDE_SONNET_4_6("claude-sonnet-4-6")`

            Best combination of speed and intelligence

          - `CLAUDE_HAIKU_4_5("claude-haiku-4-5")`

          - `CLAUDE_HAIKU_4_5_20251001("claude-haiku-4-5-20251001")`

          - `CLAUDE_OPUS_4_5("claude-opus-4-5")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `CLAUDE_OPUS_4_5_20251101("claude-opus-4-5-20251101")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `Optional<Effort> effort`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `JsonValue type = "low"`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `JsonValue type = "medium"`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `JsonValue type = "high"`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `JsonValue type = "xhigh"`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `JsonValue type = "max"`

        - `Optional<String> inferenceGeo`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `Optional<Speed> speed`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `STANDARD("standard")`

          - `FAST("fast")`

      - `String name`

      - `List<Skill> skills`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

          - `JsonValue type = "anthropic"`

          - `String skillId`

          - `String version`

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

          - `JsonValue type = "custom"`

          - `String skillId`

          - `String version`

      - `Optional<String> system`

      - `List<Tool> tools`

        - `class BetaManagedAgentsAgentToolset20260401`

          - `JsonValue type = "agent_toolset_20260401"`

          - `List<BetaManagedAgentsAgentToolConfig> configs`

            - `class BetaManagedAgentsBashToolConfig`

              Configuration for the bash tool.

              - `JsonValue type = "bash"`

              - `boolean enabled`

              - `JsonValue name = "bash"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                  - `JsonValue type = "always_allow"`

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                  - `JsonValue type = "always_ask"`

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `JsonValue type = "auto"`

            - `class BetaManagedAgentsEditToolConfig`

              Configuration for the edit tool.

              - `JsonValue type = "edit"`

              - `boolean enabled`

              - `JsonValue name = "edit"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsReadToolConfig`

              Configuration for the read tool.

              - `JsonValue type = "read"`

              - `boolean enabled`

              - `JsonValue name = "read"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWriteToolConfig`

              Configuration for the write tool.

              - `JsonValue type = "write"`

              - `boolean enabled`

              - `JsonValue name = "write"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGlobToolConfig`

              Configuration for the glob tool.

              - `JsonValue type = "glob"`

              - `boolean enabled`

              - `JsonValue name = "glob"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGrepToolConfig`

              Configuration for the grep tool.

              - `JsonValue type = "grep"`

              - `boolean enabled`

              - `JsonValue name = "grep"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWebFetchToolConfig`

              Configuration for the web_fetch tool.

              - `JsonValue type = "web_fetch"`

              - `boolean enabled`

              - `JsonValue name = "web_fetch"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `Optional<BetaManagedAgentsWebFetchUrlSources> urlSources`

                Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                - `Optional<BetaManagedAgentsWebFetchUrlSourceToolFilter> clientToolResults`

                  Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                  - `class BetaManagedAgentsWebFetchUrlSourceAll`

                    Every URL from this source may be fetched. This is the default.

                    - `JsonValue type = "all"`

                  - `class BetaManagedAgentsWebFetchUrlSourceNone`

                    This source contributes no URLs that may be fetched.

                    - `JsonValue type = "none"`

                  - `class BetaManagedAgentsWebFetchUrlSourceOnly`

                    Only the named tools' results contribute URLs that may be fetched.

                    - `JsonValue type = "only"`

                    - `List<BetaManagedAgentsWebFetchUrlSourceToolReference> tools`

                      The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                      - `JsonValue type = "tool_reference"`

                        Must be "tool_reference".

                      - `String name`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                  - `class BetaManagedAgentsWebFetchUrlSourceExcept`

                    Every tool's results contribute URLs that may be fetched, except the named tools' results.

                    - `JsonValue type = "except"`

                    - `List<BetaManagedAgentsWebFetchUrlSourceToolReference> tools`

                      The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                      - `JsonValue type = "tool_reference"`

                        Must be "tool_reference".

                      - `String name`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                - `Optional<BetaManagedAgentsWebFetchUrlSourceToolFilter> serverToolResults`

                  Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                - `Optional<BetaManagedAgentsWebFetchUrlSourceUserInput> userInput`

                  Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                  - `class BetaManagedAgentsWebFetchUrlSourceAll`

                    Every URL from this source may be fetched. This is the default.

                  - `class BetaManagedAgentsWebFetchUrlSourceNone`

                    This source contributes no URLs that may be fetched.

              - `Optional<List<String>> allowedDomains`

              - `Optional<List<String>> blockedDomains`

              - `Optional<Integer> maxContentTokens`

                format: int32

            - `class BetaManagedAgentsWebSearchToolConfig`

              Configuration for the web_search tool.

              - `JsonValue type = "web_search"`

              - `boolean enabled`

              - `JsonValue name = "web_search"`

              - `PermissionPolicy permissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `Optional<List<String>> allowedDomains`

              - `Optional<List<String>> blockedDomains`

              - `Optional<BetaManagedAgentsUserLocation> userLocation`

                Approximate user location for search result localization.

                - `JsonValue type = "approximate"`

                  Location precision. Only "approximate" is supported.

                - `Optional<String> city`

                  City name.

                  minLength: 1, maxLength: 255

                - `Optional<String> country`

                  Two-letter ISO 3166-1 country code, uppercase.

                  pattern: ^[A-Z]{2}$

                - `Optional<String> region`

                  Region or state name.

                  minLength: 1, maxLength: 255

                - `Optional<String> timezone`

                  IANA timezone identifier, e.g. "America/Los_Angeles".

                  minLength: 1, maxLength: 255

          - `BetaManagedAgentsAgentToolsetDefaultConfig defaultConfig`

            Resolved default configuration for agent tools.

            - `boolean enabled`

            - `PermissionPolicy permissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsMcpToolset`

          - `JsonValue type = "mcp_toolset"`

          - `List<BetaManagedAgentsMcpToolConfig> configs`

            - `boolean enabled`

            - `String name`

            - `PermissionPolicy permissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `BetaManagedAgentsMcpToolsetDefaultConfig defaultConfig`

            Resolved default configuration for all tools from an MCP server.

            - `boolean enabled`

            - `PermissionPolicy permissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `String mcpServerName`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

          - `JsonValue type = "custom"`

          - `String description`

          - `BetaManagedAgentsCustomToolInputSchema inputSchema`

            JSON Schema for custom tool input parameters.

            - `JsonValue type = "object"`

            - `Optional<Properties> properties`

            - `Optional<List<String>> required`

          - `String name`

          - `Optional<PermissionPolicy> permissionPolicy`

            Permission policy for this tool. Can be absent when none was set, which means always_allow.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `int version`

        format: int32

    - `class BetaManagedAgentsAdvisor`

      Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

      - `JsonValue type = "advisor"`

      - `String model`

        The advisor model id.

    - `class BetaManagedAgentsInlineAgent`

      An agent that has no Agent resource, and so no `id` or `version`. It is defined inline, in a workflow run's plan or when a session thread is spawned, and is not saved.

      - `JsonValue type = "inline"`

      - `Optional<String> description`

      - `BetaManagedAgentsExecutionIdentity executionIdentity`

        The session's execution principal.

      - `List<BetaManagedAgentsMcpServerUrlDefinition> mcpServers`

        - `JsonValue type = "url"`

        - `String name`

        - `String url`

      - `BetaManagedAgentsModelConfig model`

        Model identifier and configuration.

      - `String name`

        The name that the agent's definition gave, or one that the server assigned.

      - `List<Skill> skills`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `Optional<String> system`

      - `List<Tool> tools`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMcpToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

  - `Optional<OffsetDateTime> archivedAt`

    When the thread was archived. Null if not archived.

    format: date-time

  - `OffsetDateTime createdAt`

    When the thread was created.

    format: date-time

  - `Optional<String> parentThreadId`

    Parent thread that spawned this thread. Null for the primary thread.

  - `String sessionId`

    The session this thread belongs to.

  - `Optional<BetaManagedAgentsSessionThreadStats> stats`

    Timing statistics for this thread. Null until the thread's first status transition.

    - `Optional<Double> activeSeconds`

      Cumulative time in seconds the thread spent actively running. Excludes idle time.

      format: double

    - `Optional<Double> durationSeconds`

      Elapsed time since thread creation in seconds. For archived threads, frozen at the final update.

      format: double

    - `Optional<Double> startupSeconds`

      Time in seconds for the thread to begin running. Zero for child threads, which start immediately.

      format: double

  - `BetaManagedAgentsSessionThreadStatus status`

    Current execution status of the thread.

    - `RUNNING("running")`

    - `IDLE("idle")`

    - `RESCHEDULING("rescheduling")`

    - `TERMINATED("terminated")`

  - `OffsetDateTime updatedAt`

    When the thread was last updated.

    format: date-time

  - `Optional<BetaManagedAgentsSessionThreadUsage> usage`

    Cumulative token usage for this thread. Null until the thread's first idle transition.

    - `Optional<Double> activeSeconds`

      Cumulative time in seconds this thread spent in running status. Equal to `stats.active_seconds`; surfaced here so a thread's usage carries every quantity its cost is priced on.

      format: double

    - `Optional<BetaManagedAgentsCacheCreationUsage> cacheCreation`

      Tokens used to create prompt cache entries, broken down by cache TTL.

      - `Optional<Long> ephemeral1hInputTokens`

        Tokens used to create 1-hour ephemeral cache entries.

        format: int64

      - `Optional<Long> ephemeral5mInputTokens`

        Tokens used to create 5-minute ephemeral cache entries.

        format: int64

    - `Optional<Long> cacheReadInputTokens`

      Total tokens read from prompt cache.

      format: int64

    - `Optional<Long> inputTokens`

      Total input tokens consumed across all turns.

      format: int64

    - `Optional<BetaMonetaryAmount> listCost`

      Cumulative list cost of this thread across all turns, priced at public list rates. Absent until cost tracking is available for the thread. Each figure is rounded to the nearest cent independently and the session's aggregate `usage.list_cost` additionally includes session runtime, so per-thread costs do not sum exactly to the session figure; the session figure is authoritative and is what a budget is enforced against.

      - `String amount`

        Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

        maxLength: 19, pattern: ^(0|[1-9]\d*)$

      - `BetaCurrency currency`

        Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `Optional<Long> outputTokens`

      Total output tokens generated across all turns.

      format: int64

    - `Optional<BetaManagedAgentsServerToolUsage> serverToolUse`

      Cumulative server-executed tool usage across all turns of this thread. Absent until server-tool tracking is available for the thread.

      - `Optional<Integer> webFetchRequests`

        Number of server-executed web fetch requests.

        format: int32

      - `Optional<Integer> webSearchRequests`

        Number of server-executed web search requests.

        format: int32

  - `Optional<String> workflowRunId`

    Identifier of the workflow run that created the thread, or `null` for any other thread.

## Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.sessions.threads.ThreadListPage;
import com.anthropic.models.beta.sessions.threads.ThreadListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        ThreadListPage page = client.beta().sessions().threads().list("sesn_011CZkZAtmR3yMPDzynEDxu7");
    }
}
```

### Response (200)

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

## Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.sessions.threads.ThreadListPage;
import com.anthropic.models.beta.sessions.threads.ThreadListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        ThreadListPage page = client.beta().sessions().threads().list("sesn_011CZkZAtmR3yMPDzynEDxu7");
    }
}
```

## Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.beta.sessions.threads.ThreadListPage;
import com.anthropic.models.beta.sessions.threads.ThreadListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        ThreadListPage page = client.beta().sessions().threads().list("sesn_011CZkZAtmR3yMPDzynEDxu7");
    }
}
```
