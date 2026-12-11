---
title: Threads
url: https://platform.claude.com/docs/en/api/python/beta/sessions/threads
---

# Threads

See the [Amazon Bedrock version](/docs/en/api/python/beta/bedrock/sessions/threads.md) of this page.

## List Session Threads

`beta.sessions.threads.list(session_id, **kwargs) -> SyncPageCursor[BetaManagedAgentsSessionThread]`

**GET** `/v1/sessions/{session_id}/threads`

List Session Threads

### Parameters

- `session_id: str` (path parameter)

- `limit: Optional[int]` (query parameter)

  Maximum results per page. Defaults to 1000.

  format: int32

- `page: Optional[str]` (query parameter)

  Opaque pagination cursor from a previous response's `next_page`. Forward-only.

- `statuses: Optional[List[BetaManagedAgentsSessionThreadStatus]]` (query parameter)

  Return only threads that have one of these statuses.

  Repeat the parameter to give more than one status. Leave it out to return threads of every status.

  - `"running"`

  - `"idle"`

  - `"rescheduling"`

  - `"terminated"`

- `betas: Optional[List[AnthropicBetaParam]]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `str`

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

- `workspace_id: Optional[str]` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaManagedAgentsSessionThread`

  An execution thread within a `session`. Each session has one primary thread plus zero or more child threads.

  - `type: Literal["session_thread"]`

  - `id: str`

    Unique identifier for this thread.

  - `agent: Agent`

    Resolved agent definition for this thread. Snapshot of the agent at thread creation time.

    - `class BetaManagedAgentsSessionThreadAgent`

      Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

      - `type: Literal["agent"]`

      - `id: str`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: Literal["aws_role"]`

          - `role_arn: str`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: Literal["service_account"]`

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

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

          - `str`

        - `effort: Optional[Effort]`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: Literal["low"]`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: Literal["medium"]`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: Literal["high"]`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: Literal["xhigh"]`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: Literal["max"]`

        - `inference_geo: Optional[str]`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: Optional[Literal["standard", "fast"]]`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `"standard"`

          - `"fast"`

      - `name: str`

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

          - `type: Literal["anthropic"]`

          - `skill_id: str`

          - `version: str`

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

          - `type: Literal["custom"]`

          - `skill_id: str`

          - `version: str`

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

          - `type: Literal["agent_toolset_20260401"]`

          - `configs: List[BetaManagedAgentsAgentToolConfig]`

            - `class BetaManagedAgentsBashToolConfig`

              Configuration for the bash tool.

              - `type: Literal["bash"]`

              - `enabled: bool`

              - `name: Literal["bash"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                  - `type: Literal["always_allow"]`

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                  - `type: Literal["always_ask"]`

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `type: Literal["auto"]`

            - `class BetaManagedAgentsEditToolConfig`

              Configuration for the edit tool.

              - `type: Literal["edit"]`

              - `enabled: bool`

              - `name: Literal["edit"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsReadToolConfig`

              Configuration for the read tool.

              - `type: Literal["read"]`

              - `enabled: bool`

              - `name: Literal["read"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWriteToolConfig`

              Configuration for the write tool.

              - `type: Literal["write"]`

              - `enabled: bool`

              - `name: Literal["write"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGlobToolConfig`

              Configuration for the glob tool.

              - `type: Literal["glob"]`

              - `enabled: bool`

              - `name: Literal["glob"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGrepToolConfig`

              Configuration for the grep tool.

              - `type: Literal["grep"]`

              - `enabled: bool`

              - `name: Literal["grep"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWebFetchToolConfig`

              Configuration for the web_fetch tool.

              - `type: Literal["web_fetch"]`

              - `enabled: bool`

              - `name: Literal["web_fetch"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

                Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                    - `type: Literal["all"]`

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

                    - `type: Literal["none"]`

                  - `class BetaManagedAgentsWebFetchURLSourceOnly`

                    Only the named tools' results contribute URLs that may be fetched.

                    - `type: Literal["only"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                  - `class BetaManagedAgentsWebFetchURLSourceExcept`

                    Every tool's results contribute URLs that may be fetched, except the named tools' results.

                    - `type: Literal["except"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

                  Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `max_content_tokens: Optional[int]`

                format: int32

            - `class BetaManagedAgentsWebSearchToolConfig`

              Configuration for the web_search tool.

              - `type: Literal["web_search"]`

              - `enabled: bool`

              - `name: Literal["web_search"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `user_location: Optional[BetaManagedAgentsUserLocation]`

                Approximate user location for search result localization.

                - `type: Literal["approximate"]`

                  Location precision. Only "approximate" is supported.

                - `city: Optional[str]`

                  City name.

                  minLength: 1, maxLength: 255

                - `country: Optional[str]`

                  Two-letter ISO 3166-1 country code, uppercase.

                  pattern: ^[A-Z]{2}$

                - `region: Optional[str]`

                  Region or state name.

                  minLength: 1, maxLength: 255

                - `timezone: Optional[str]`

                  IANA timezone identifier, e.g. "America/Los_Angeles".

                  minLength: 1, maxLength: 255

          - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

            Resolved default configuration for agent tools.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsMCPToolset`

          - `type: Literal["mcp_toolset"]`

          - `configs: List[BetaManagedAgentsMCPToolConfig]`

            - `enabled: bool`

            - `name: str`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

            Resolved default configuration for all tools from an MCP server.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `mcp_server_name: str`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

          - `type: Literal["custom"]`

          - `description: str`

          - `input_schema: BetaManagedAgentsCustomToolInputSchema`

            JSON Schema for custom tool input parameters.

            - `type: Literal["object"]`

            - `properties: Optional[Dict[str, object]]`

            - `required: Optional[List[str]]`

          - `name: str`

          - `permission_policy: Optional[PermissionPolicy]`

            Permission policy for this tool. Can be absent when none was set, which means always_allow.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `version: int`

        format: int32

    - `class BetaManagedAgentsAdvisor`

      Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

      - `type: Literal["advisor"]`

      - `model: str`

        The advisor model id.

    - `class BetaManagedAgentsInlineAgent`

      An agent that has no Agent resource, and so no `id` or `version`. It is defined inline, in a workflow run's plan or when a session thread is spawned, and is not saved.

      - `type: Literal["inline"]`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        The session's execution principal.

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

      - `name: str`

        The name that the agent's definition gave, or one that the server assigned.

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

  - `archived_at: Optional[datetime]`

    When the thread was archived. Null if not archived.

    format: date-time

  - `created_at: datetime`

    When the thread was created.

    format: date-time

  - `parent_thread_id: Optional[str]`

    Parent thread that spawned this thread. Null for the primary thread.

  - `session_id: str`

    The session this thread belongs to.

  - `stats: Optional[BetaManagedAgentsSessionThreadStats]`

    Timing statistics for this thread. Null until the thread's first status transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds the thread spent actively running. Excludes idle time.

      format: double

    - `duration_seconds: Optional[float]`

      Elapsed time since thread creation in seconds. For archived threads, frozen at the final update.

      format: double

    - `startup_seconds: Optional[float]`

      Time in seconds for the thread to begin running. Zero for child threads, which start immediately.

      format: double

  - `status: BetaManagedAgentsSessionThreadStatus`

    Current execution status of the thread.

    - `"running"`

    - `"idle"`

    - `"rescheduling"`

    - `"terminated"`

  - `updated_at: datetime`

    When the thread was last updated.

    format: date-time

  - `usage: Optional[BetaManagedAgentsSessionThreadUsage]`

    Cumulative token usage for this thread. Null until the thread's first idle transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds this thread spent in running status. Equal to `stats.active_seconds`; surfaced here so a thread's usage carries every quantity its cost is priced on.

      format: double

    - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

      Tokens used to create prompt cache entries, broken down by cache TTL.

      - `ephemeral_1h_input_tokens: Optional[int]`

        Tokens used to create 1-hour ephemeral cache entries.

        format: int64

      - `ephemeral_5m_input_tokens: Optional[int]`

        Tokens used to create 5-minute ephemeral cache entries.

        format: int64

    - `cache_read_input_tokens: Optional[int]`

      Total tokens read from prompt cache.

      format: int64

    - `input_tokens: Optional[int]`

      Total input tokens consumed across all turns.

      format: int64

    - `list_cost: Optional[BetaMonetaryAmount]`

      Cumulative list cost of this thread across all turns, priced at public list rates. Absent until cost tracking is available for the thread. Each figure is rounded to the nearest cent independently and the session's aggregate `usage.list_cost` additionally includes session runtime, so per-thread costs do not sum exactly to the session figure; the session figure is authoritative and is what a budget is enforced against.

      - `amount: str`

        Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

        maxLength: 19, pattern: ^(0|[1-9]\d*)$

      - `currency: BetaCurrency`

        Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `output_tokens: Optional[int]`

      Total output tokens generated across all turns.

      format: int64

    - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

      Cumulative server-executed tool usage across all turns of this thread. Absent until server-tool tracking is available for the thread.

      - `web_fetch_requests: Optional[int]`

        Number of server-executed web fetch requests.

        format: int32

      - `web_search_requests: Optional[int]`

        Number of server-executed web search requests.

        format: int32

  - `workflow_run_id: Optional[str]`

    Identifier of the workflow run that created the thread, or `null` for any other thread.

### Example

```python
import os
from anthropic import Anthropic

client = Anthropic(
    api_key=os.environ.get(
        "ANTHROPIC_API_KEY"
    ),  # This is the default and can be omitted
)
page = client.beta.sessions.threads.list(
    session_id="sesn_011CZkZAtmR3yMPDzynEDxu7",
)
page = page.data[0]
print(page.id)
```

#### Response (200)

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

## Get Session Thread

`beta.sessions.threads.retrieve(thread_id, **kwargs) -> BetaManagedAgentsSessionThread`

**GET** `/v1/sessions/{session_id}/threads/{thread_id}`

Get Session Thread

### Parameters

- `session_id: str` (path parameter)

- `thread_id: str` (path parameter)

- `betas: Optional[List[AnthropicBetaParam]]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `str`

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

- `workspace_id: Optional[str]` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaManagedAgentsSessionThread`

  An execution thread within a `session`. Each session has one primary thread plus zero or more child threads.

  - `type: Literal["session_thread"]`

  - `id: str`

    Unique identifier for this thread.

  - `agent: Agent`

    Resolved agent definition for this thread. Snapshot of the agent at thread creation time.

    - `class BetaManagedAgentsSessionThreadAgent`

      Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

      - `type: Literal["agent"]`

      - `id: str`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: Literal["aws_role"]`

          - `role_arn: str`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: Literal["service_account"]`

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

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

          - `str`

        - `effort: Optional[Effort]`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: Literal["low"]`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: Literal["medium"]`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: Literal["high"]`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: Literal["xhigh"]`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: Literal["max"]`

        - `inference_geo: Optional[str]`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: Optional[Literal["standard", "fast"]]`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `"standard"`

          - `"fast"`

      - `name: str`

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

          - `type: Literal["anthropic"]`

          - `skill_id: str`

          - `version: str`

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

          - `type: Literal["custom"]`

          - `skill_id: str`

          - `version: str`

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

          - `type: Literal["agent_toolset_20260401"]`

          - `configs: List[BetaManagedAgentsAgentToolConfig]`

            - `class BetaManagedAgentsBashToolConfig`

              Configuration for the bash tool.

              - `type: Literal["bash"]`

              - `enabled: bool`

              - `name: Literal["bash"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                  - `type: Literal["always_allow"]`

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                  - `type: Literal["always_ask"]`

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `type: Literal["auto"]`

            - `class BetaManagedAgentsEditToolConfig`

              Configuration for the edit tool.

              - `type: Literal["edit"]`

              - `enabled: bool`

              - `name: Literal["edit"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsReadToolConfig`

              Configuration for the read tool.

              - `type: Literal["read"]`

              - `enabled: bool`

              - `name: Literal["read"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWriteToolConfig`

              Configuration for the write tool.

              - `type: Literal["write"]`

              - `enabled: bool`

              - `name: Literal["write"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGlobToolConfig`

              Configuration for the glob tool.

              - `type: Literal["glob"]`

              - `enabled: bool`

              - `name: Literal["glob"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGrepToolConfig`

              Configuration for the grep tool.

              - `type: Literal["grep"]`

              - `enabled: bool`

              - `name: Literal["grep"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWebFetchToolConfig`

              Configuration for the web_fetch tool.

              - `type: Literal["web_fetch"]`

              - `enabled: bool`

              - `name: Literal["web_fetch"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

                Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                    - `type: Literal["all"]`

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

                    - `type: Literal["none"]`

                  - `class BetaManagedAgentsWebFetchURLSourceOnly`

                    Only the named tools' results contribute URLs that may be fetched.

                    - `type: Literal["only"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                  - `class BetaManagedAgentsWebFetchURLSourceExcept`

                    Every tool's results contribute URLs that may be fetched, except the named tools' results.

                    - `type: Literal["except"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

                  Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `max_content_tokens: Optional[int]`

                format: int32

            - `class BetaManagedAgentsWebSearchToolConfig`

              Configuration for the web_search tool.

              - `type: Literal["web_search"]`

              - `enabled: bool`

              - `name: Literal["web_search"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `user_location: Optional[BetaManagedAgentsUserLocation]`

                Approximate user location for search result localization.

                - `type: Literal["approximate"]`

                  Location precision. Only "approximate" is supported.

                - `city: Optional[str]`

                  City name.

                  minLength: 1, maxLength: 255

                - `country: Optional[str]`

                  Two-letter ISO 3166-1 country code, uppercase.

                  pattern: ^[A-Z]{2}$

                - `region: Optional[str]`

                  Region or state name.

                  minLength: 1, maxLength: 255

                - `timezone: Optional[str]`

                  IANA timezone identifier, e.g. "America/Los_Angeles".

                  minLength: 1, maxLength: 255

          - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

            Resolved default configuration for agent tools.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsMCPToolset`

          - `type: Literal["mcp_toolset"]`

          - `configs: List[BetaManagedAgentsMCPToolConfig]`

            - `enabled: bool`

            - `name: str`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

            Resolved default configuration for all tools from an MCP server.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `mcp_server_name: str`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

          - `type: Literal["custom"]`

          - `description: str`

          - `input_schema: BetaManagedAgentsCustomToolInputSchema`

            JSON Schema for custom tool input parameters.

            - `type: Literal["object"]`

            - `properties: Optional[Dict[str, object]]`

            - `required: Optional[List[str]]`

          - `name: str`

          - `permission_policy: Optional[PermissionPolicy]`

            Permission policy for this tool. Can be absent when none was set, which means always_allow.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `version: int`

        format: int32

    - `class BetaManagedAgentsAdvisor`

      Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

      - `type: Literal["advisor"]`

      - `model: str`

        The advisor model id.

    - `class BetaManagedAgentsInlineAgent`

      An agent that has no Agent resource, and so no `id` or `version`. It is defined inline, in a workflow run's plan or when a session thread is spawned, and is not saved.

      - `type: Literal["inline"]`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        The session's execution principal.

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

      - `name: str`

        The name that the agent's definition gave, or one that the server assigned.

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

  - `archived_at: Optional[datetime]`

    When the thread was archived. Null if not archived.

    format: date-time

  - `created_at: datetime`

    When the thread was created.

    format: date-time

  - `parent_thread_id: Optional[str]`

    Parent thread that spawned this thread. Null for the primary thread.

  - `session_id: str`

    The session this thread belongs to.

  - `stats: Optional[BetaManagedAgentsSessionThreadStats]`

    Timing statistics for this thread. Null until the thread's first status transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds the thread spent actively running. Excludes idle time.

      format: double

    - `duration_seconds: Optional[float]`

      Elapsed time since thread creation in seconds. For archived threads, frozen at the final update.

      format: double

    - `startup_seconds: Optional[float]`

      Time in seconds for the thread to begin running. Zero for child threads, which start immediately.

      format: double

  - `status: BetaManagedAgentsSessionThreadStatus`

    Current execution status of the thread.

    - `"running"`

    - `"idle"`

    - `"rescheduling"`

    - `"terminated"`

  - `updated_at: datetime`

    When the thread was last updated.

    format: date-time

  - `usage: Optional[BetaManagedAgentsSessionThreadUsage]`

    Cumulative token usage for this thread. Null until the thread's first idle transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds this thread spent in running status. Equal to `stats.active_seconds`; surfaced here so a thread's usage carries every quantity its cost is priced on.

      format: double

    - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

      Tokens used to create prompt cache entries, broken down by cache TTL.

      - `ephemeral_1h_input_tokens: Optional[int]`

        Tokens used to create 1-hour ephemeral cache entries.

        format: int64

      - `ephemeral_5m_input_tokens: Optional[int]`

        Tokens used to create 5-minute ephemeral cache entries.

        format: int64

    - `cache_read_input_tokens: Optional[int]`

      Total tokens read from prompt cache.

      format: int64

    - `input_tokens: Optional[int]`

      Total input tokens consumed across all turns.

      format: int64

    - `list_cost: Optional[BetaMonetaryAmount]`

      Cumulative list cost of this thread across all turns, priced at public list rates. Absent until cost tracking is available for the thread. Each figure is rounded to the nearest cent independently and the session's aggregate `usage.list_cost` additionally includes session runtime, so per-thread costs do not sum exactly to the session figure; the session figure is authoritative and is what a budget is enforced against.

      - `amount: str`

        Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

        maxLength: 19, pattern: ^(0|[1-9]\d*)$

      - `currency: BetaCurrency`

        Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `output_tokens: Optional[int]`

      Total output tokens generated across all turns.

      format: int64

    - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

      Cumulative server-executed tool usage across all turns of this thread. Absent until server-tool tracking is available for the thread.

      - `web_fetch_requests: Optional[int]`

        Number of server-executed web fetch requests.

        format: int32

      - `web_search_requests: Optional[int]`

        Number of server-executed web search requests.

        format: int32

  - `workflow_run_id: Optional[str]`

    Identifier of the workflow run that created the thread, or `null` for any other thread.

### Example

```python
import os
from anthropic import Anthropic

client = Anthropic(
    api_key=os.environ.get(
        "ANTHROPIC_API_KEY"
    ),  # This is the default and can be omitted
)
beta_managed_agents_session_thread = client.beta.sessions.threads.retrieve(
    thread_id="sthr_011CZkZVWa6oJjw1rgXZpnBt",
    session_id="sesn_011CZkZAtmR3yMPDzynEDxu7",
)
print(beta_managed_agents_session_thread.id)
```

#### Response (200)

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

## Archive Session Thread

`beta.sessions.threads.archive(thread_id, **kwargs) -> BetaManagedAgentsSessionThread`

**POST** `/v1/sessions/{session_id}/threads/{thread_id}/archive`

Archive Session Thread

### Parameters

- `session_id: str` (path parameter)

- `thread_id: str` (path parameter)

- `betas: Optional[List[AnthropicBetaParam]]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `str`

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

- `workspace_id: Optional[str]` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaManagedAgentsSessionThread`

  An execution thread within a `session`. Each session has one primary thread plus zero or more child threads.

  - `type: Literal["session_thread"]`

  - `id: str`

    Unique identifier for this thread.

  - `agent: Agent`

    Resolved agent definition for this thread. Snapshot of the agent at thread creation time.

    - `class BetaManagedAgentsSessionThreadAgent`

      Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

      - `type: Literal["agent"]`

      - `id: str`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: Literal["aws_role"]`

          - `role_arn: str`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: Literal["service_account"]`

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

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

          - `str`

        - `effort: Optional[Effort]`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: Literal["low"]`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: Literal["medium"]`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: Literal["high"]`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: Literal["xhigh"]`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: Literal["max"]`

        - `inference_geo: Optional[str]`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: Optional[Literal["standard", "fast"]]`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `"standard"`

          - `"fast"`

      - `name: str`

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

          - `type: Literal["anthropic"]`

          - `skill_id: str`

          - `version: str`

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

          - `type: Literal["custom"]`

          - `skill_id: str`

          - `version: str`

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

          - `type: Literal["agent_toolset_20260401"]`

          - `configs: List[BetaManagedAgentsAgentToolConfig]`

            - `class BetaManagedAgentsBashToolConfig`

              Configuration for the bash tool.

              - `type: Literal["bash"]`

              - `enabled: bool`

              - `name: Literal["bash"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                  - `type: Literal["always_allow"]`

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                  - `type: Literal["always_ask"]`

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `type: Literal["auto"]`

            - `class BetaManagedAgentsEditToolConfig`

              Configuration for the edit tool.

              - `type: Literal["edit"]`

              - `enabled: bool`

              - `name: Literal["edit"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsReadToolConfig`

              Configuration for the read tool.

              - `type: Literal["read"]`

              - `enabled: bool`

              - `name: Literal["read"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWriteToolConfig`

              Configuration for the write tool.

              - `type: Literal["write"]`

              - `enabled: bool`

              - `name: Literal["write"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGlobToolConfig`

              Configuration for the glob tool.

              - `type: Literal["glob"]`

              - `enabled: bool`

              - `name: Literal["glob"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGrepToolConfig`

              Configuration for the grep tool.

              - `type: Literal["grep"]`

              - `enabled: bool`

              - `name: Literal["grep"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWebFetchToolConfig`

              Configuration for the web_fetch tool.

              - `type: Literal["web_fetch"]`

              - `enabled: bool`

              - `name: Literal["web_fetch"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

                Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                    - `type: Literal["all"]`

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

                    - `type: Literal["none"]`

                  - `class BetaManagedAgentsWebFetchURLSourceOnly`

                    Only the named tools' results contribute URLs that may be fetched.

                    - `type: Literal["only"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                  - `class BetaManagedAgentsWebFetchURLSourceExcept`

                    Every tool's results contribute URLs that may be fetched, except the named tools' results.

                    - `type: Literal["except"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

                  Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `max_content_tokens: Optional[int]`

                format: int32

            - `class BetaManagedAgentsWebSearchToolConfig`

              Configuration for the web_search tool.

              - `type: Literal["web_search"]`

              - `enabled: bool`

              - `name: Literal["web_search"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `user_location: Optional[BetaManagedAgentsUserLocation]`

                Approximate user location for search result localization.

                - `type: Literal["approximate"]`

                  Location precision. Only "approximate" is supported.

                - `city: Optional[str]`

                  City name.

                  minLength: 1, maxLength: 255

                - `country: Optional[str]`

                  Two-letter ISO 3166-1 country code, uppercase.

                  pattern: ^[A-Z]{2}$

                - `region: Optional[str]`

                  Region or state name.

                  minLength: 1, maxLength: 255

                - `timezone: Optional[str]`

                  IANA timezone identifier, e.g. "America/Los_Angeles".

                  minLength: 1, maxLength: 255

          - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

            Resolved default configuration for agent tools.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsMCPToolset`

          - `type: Literal["mcp_toolset"]`

          - `configs: List[BetaManagedAgentsMCPToolConfig]`

            - `enabled: bool`

            - `name: str`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

            Resolved default configuration for all tools from an MCP server.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `mcp_server_name: str`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

          - `type: Literal["custom"]`

          - `description: str`

          - `input_schema: BetaManagedAgentsCustomToolInputSchema`

            JSON Schema for custom tool input parameters.

            - `type: Literal["object"]`

            - `properties: Optional[Dict[str, object]]`

            - `required: Optional[List[str]]`

          - `name: str`

          - `permission_policy: Optional[PermissionPolicy]`

            Permission policy for this tool. Can be absent when none was set, which means always_allow.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `version: int`

        format: int32

    - `class BetaManagedAgentsAdvisor`

      Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

      - `type: Literal["advisor"]`

      - `model: str`

        The advisor model id.

    - `class BetaManagedAgentsInlineAgent`

      An agent that has no Agent resource, and so no `id` or `version`. It is defined inline, in a workflow run's plan or when a session thread is spawned, and is not saved.

      - `type: Literal["inline"]`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        The session's execution principal.

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

      - `name: str`

        The name that the agent's definition gave, or one that the server assigned.

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

  - `archived_at: Optional[datetime]`

    When the thread was archived. Null if not archived.

    format: date-time

  - `created_at: datetime`

    When the thread was created.

    format: date-time

  - `parent_thread_id: Optional[str]`

    Parent thread that spawned this thread. Null for the primary thread.

  - `session_id: str`

    The session this thread belongs to.

  - `stats: Optional[BetaManagedAgentsSessionThreadStats]`

    Timing statistics for this thread. Null until the thread's first status transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds the thread spent actively running. Excludes idle time.

      format: double

    - `duration_seconds: Optional[float]`

      Elapsed time since thread creation in seconds. For archived threads, frozen at the final update.

      format: double

    - `startup_seconds: Optional[float]`

      Time in seconds for the thread to begin running. Zero for child threads, which start immediately.

      format: double

  - `status: BetaManagedAgentsSessionThreadStatus`

    Current execution status of the thread.

    - `"running"`

    - `"idle"`

    - `"rescheduling"`

    - `"terminated"`

  - `updated_at: datetime`

    When the thread was last updated.

    format: date-time

  - `usage: Optional[BetaManagedAgentsSessionThreadUsage]`

    Cumulative token usage for this thread. Null until the thread's first idle transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds this thread spent in running status. Equal to `stats.active_seconds`; surfaced here so a thread's usage carries every quantity its cost is priced on.

      format: double

    - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

      Tokens used to create prompt cache entries, broken down by cache TTL.

      - `ephemeral_1h_input_tokens: Optional[int]`

        Tokens used to create 1-hour ephemeral cache entries.

        format: int64

      - `ephemeral_5m_input_tokens: Optional[int]`

        Tokens used to create 5-minute ephemeral cache entries.

        format: int64

    - `cache_read_input_tokens: Optional[int]`

      Total tokens read from prompt cache.

      format: int64

    - `input_tokens: Optional[int]`

      Total input tokens consumed across all turns.

      format: int64

    - `list_cost: Optional[BetaMonetaryAmount]`

      Cumulative list cost of this thread across all turns, priced at public list rates. Absent until cost tracking is available for the thread. Each figure is rounded to the nearest cent independently and the session's aggregate `usage.list_cost` additionally includes session runtime, so per-thread costs do not sum exactly to the session figure; the session figure is authoritative and is what a budget is enforced against.

      - `amount: str`

        Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

        maxLength: 19, pattern: ^(0|[1-9]\d*)$

      - `currency: BetaCurrency`

        Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `output_tokens: Optional[int]`

      Total output tokens generated across all turns.

      format: int64

    - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

      Cumulative server-executed tool usage across all turns of this thread. Absent until server-tool tracking is available for the thread.

      - `web_fetch_requests: Optional[int]`

        Number of server-executed web fetch requests.

        format: int32

      - `web_search_requests: Optional[int]`

        Number of server-executed web search requests.

        format: int32

  - `workflow_run_id: Optional[str]`

    Identifier of the workflow run that created the thread, or `null` for any other thread.

### Example

```python
import os
from anthropic import Anthropic

client = Anthropic(
    api_key=os.environ.get(
        "ANTHROPIC_API_KEY"
    ),  # This is the default and can be omitted
)
beta_managed_agents_session_thread = client.beta.sessions.threads.archive(
    thread_id="sthr_011CZkZVWa6oJjw1rgXZpnBt",
    session_id="sesn_011CZkZAtmR3yMPDzynEDxu7",
)
print(beta_managed_agents_session_thread.id)
```

#### Response (200)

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

## Domain types

### Beta Managed Agents Inline Agent

- `class BetaManagedAgentsInlineAgent`

  An agent that has no Agent resource, and so no `id` or `version`. It is defined inline, in a workflow run's plan or when a session thread is spawned, and is not saved.

  - `type: Literal["inline"]`

  - `description: Optional[str]`

  - `execution_identity: BetaManagedAgentsExecutionIdentity`

    The session's execution principal.

    - `class BetaManagedAgentsAWSRoleExecutionIdentity`

      An AWS IAM role principal as returned in API responses.

      - `type: Literal["aws_role"]`

      - `role_arn: str`

        The IAM role's ARN.

    - `class BetaManagedAgentsServiceAccountExecutionIdentity`

      The Anthropic-managed service account as returned in API responses.

      - `type: Literal["service_account"]`

  - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

    - `type: Literal["url"]`

    - `name: str`

    - `url: str`

  - `model: BetaManagedAgentsModelConfig`

    Model identifier and configuration.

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

      - `str`

    - `effort: Optional[Effort]`

      How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

      - `class BetaManagedAgentsEffortLow`

        Low effort. Favors latency over reasoning depth.

        - `type: Literal["low"]`

      - `class BetaManagedAgentsEffortMedium`

        Medium effort. Balances latency and reasoning depth.

        - `type: Literal["medium"]`

      - `class BetaManagedAgentsEffortHigh`

        High effort. Favors reasoning depth.

        - `type: Literal["high"]`

      - `class BetaManagedAgentsEffortXhigh`

        Extra-high effort. Not all models accept this level.

        - `type: Literal["xhigh"]`

      - `class BetaManagedAgentsEffortMax`

        Maximum effort. Favors reasoning depth over latency.

        - `type: Literal["max"]`

    - `inference_geo: Optional[str]`

      Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

    - `speed: Optional[Literal["standard", "fast"]]`

      Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

      - `"standard"`

      - `"fast"`

  - `name: str`

    The name that the agent's definition gave, or one that the server assigned.

  - `skills: List[Skill]`

    - `class BetaManagedAgentsAnthropicSkill`

      A resolved Anthropic-managed skill.

      - `type: Literal["anthropic"]`

      - `skill_id: str`

      - `version: str`

    - `class BetaManagedAgentsCustomSkill`

      A resolved user-created custom skill.

      - `type: Literal["custom"]`

      - `skill_id: str`

      - `version: str`

  - `system: Optional[str]`

  - `tools: List[Tool]`

    - `class BetaManagedAgentsAgentToolset20260401`

      - `type: Literal["agent_toolset_20260401"]`

      - `configs: List[BetaManagedAgentsAgentToolConfig]`

        - `class BetaManagedAgentsBashToolConfig`

          Configuration for the bash tool.

          - `type: Literal["bash"]`

          - `enabled: bool`

          - `name: Literal["bash"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

              - `type: Literal["always_allow"]`

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

              - `type: Literal["always_ask"]`

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `type: Literal["auto"]`

        - `class BetaManagedAgentsEditToolConfig`

          Configuration for the edit tool.

          - `type: Literal["edit"]`

          - `enabled: bool`

          - `name: Literal["edit"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsReadToolConfig`

          Configuration for the read tool.

          - `type: Literal["read"]`

          - `enabled: bool`

          - `name: Literal["read"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsWriteToolConfig`

          Configuration for the write tool.

          - `type: Literal["write"]`

          - `enabled: bool`

          - `name: Literal["write"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsGlobToolConfig`

          Configuration for the glob tool.

          - `type: Literal["glob"]`

          - `enabled: bool`

          - `name: Literal["glob"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsGrepToolConfig`

          Configuration for the grep tool.

          - `type: Literal["grep"]`

          - `enabled: bool`

          - `name: Literal["grep"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsWebFetchToolConfig`

          Configuration for the web_fetch tool.

          - `type: Literal["web_fetch"]`

          - `enabled: bool`

          - `name: Literal["web_fetch"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

            Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

            - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

              Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

              - `class BetaManagedAgentsWebFetchURLSourceAll`

                Every URL from this source may be fetched. This is the default.

                - `type: Literal["all"]`

              - `class BetaManagedAgentsWebFetchURLSourceNone`

                This source contributes no URLs that may be fetched.

                - `type: Literal["none"]`

              - `class BetaManagedAgentsWebFetchURLSourceOnly`

                Only the named tools' results contribute URLs that may be fetched.

                - `type: Literal["only"]`

                - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                  The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                  - `type: Literal["tool_reference"]`

                    Must be "tool_reference".

                  - `name: str`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

              - `class BetaManagedAgentsWebFetchURLSourceExcept`

                Every tool's results contribute URLs that may be fetched, except the named tools' results.

                - `type: Literal["except"]`

                - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                  The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                  - `type: Literal["tool_reference"]`

                    Must be "tool_reference".

                  - `name: str`

                    Name of the tool. Compared exactly, so upper and lower case letters are different.

                    minLength: 1, maxLength: 128

            - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

              Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

            - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

              Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

              - `class BetaManagedAgentsWebFetchURLSourceAll`

                Every URL from this source may be fetched. This is the default.

              - `class BetaManagedAgentsWebFetchURLSourceNone`

                This source contributes no URLs that may be fetched.

          - `allowed_domains: Optional[List[str]]`

          - `blocked_domains: Optional[List[str]]`

          - `max_content_tokens: Optional[int]`

            format: int32

        - `class BetaManagedAgentsWebSearchToolConfig`

          Configuration for the web_search tool.

          - `type: Literal["web_search"]`

          - `enabled: bool`

          - `name: Literal["web_search"]`

          - `permission_policy: PermissionPolicy`

            Permission policy for tool execution.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `allowed_domains: Optional[List[str]]`

          - `blocked_domains: Optional[List[str]]`

          - `user_location: Optional[BetaManagedAgentsUserLocation]`

            Approximate user location for search result localization.

            - `type: Literal["approximate"]`

              Location precision. Only "approximate" is supported.

            - `city: Optional[str]`

              City name.

              minLength: 1, maxLength: 255

            - `country: Optional[str]`

              Two-letter ISO 3166-1 country code, uppercase.

              pattern: ^[A-Z]{2}$

            - `region: Optional[str]`

              Region or state name.

              minLength: 1, maxLength: 255

            - `timezone: Optional[str]`

              IANA timezone identifier, e.g. "America/Los_Angeles".

              minLength: 1, maxLength: 255

      - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

        Resolved default configuration for agent tools.

        - `enabled: bool`

        - `permission_policy: PermissionPolicy`

          Permission policy for tool execution.

          - `class BetaManagedAgentsAlwaysAllowPolicy`

            Tool calls are automatically approved without user confirmation.

          - `class BetaManagedAgentsAlwaysAskPolicy`

            Tool calls require user confirmation before execution.

          - `class BetaManagedAgentsAutoPolicy`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

    - `class BetaManagedAgentsMCPToolset`

      - `type: Literal["mcp_toolset"]`

      - `configs: List[BetaManagedAgentsMCPToolConfig]`

        - `enabled: bool`

        - `name: str`

        - `permission_policy: PermissionPolicy`

          Permission policy for tool execution.

          - `class BetaManagedAgentsAlwaysAllowPolicy`

            Tool calls are automatically approved without user confirmation.

          - `class BetaManagedAgentsAlwaysAskPolicy`

            Tool calls require user confirmation before execution.

          - `class BetaManagedAgentsAutoPolicy`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

        Resolved default configuration for all tools from an MCP server.

        - `enabled: bool`

        - `permission_policy: PermissionPolicy`

          Permission policy for tool execution.

          - `class BetaManagedAgentsAlwaysAllowPolicy`

            Tool calls are automatically approved without user confirmation.

          - `class BetaManagedAgentsAlwaysAskPolicy`

            Tool calls require user confirmation before execution.

          - `class BetaManagedAgentsAutoPolicy`

            The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `mcp_server_name: str`

    - `class BetaManagedAgentsCustomTool`

      A custom tool as returned in API responses.

      - `type: Literal["custom"]`

      - `description: str`

      - `input_schema: BetaManagedAgentsCustomToolInputSchema`

        JSON Schema for custom tool input parameters.

        - `type: Literal["object"]`

        - `properties: Optional[Dict[str, object]]`

        - `required: Optional[List[str]]`

      - `name: str`

      - `permission_policy: Optional[PermissionPolicy]`

        Permission policy for this tool. Can be absent when none was set, which means always_allow.

        - `class BetaManagedAgentsAlwaysAllowPolicy`

          Tool calls are automatically approved without user confirmation.

        - `class BetaManagedAgentsAlwaysAskPolicy`

          Tool calls require user confirmation before execution.

        - `class BetaManagedAgentsAutoPolicy`

          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

### Beta Managed Agents Session Thread

- `class BetaManagedAgentsSessionThread`

  An execution thread within a `session`. Each session has one primary thread plus zero or more child threads.

  - `type: Literal["session_thread"]`

  - `id: str`

    Unique identifier for this thread.

  - `agent: Agent`

    Resolved agent definition for this thread. Snapshot of the agent at thread creation time.

    - `class BetaManagedAgentsSessionThreadAgent`

      Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

      - `type: Literal["agent"]`

      - `id: str`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: Literal["aws_role"]`

          - `role_arn: str`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: Literal["service_account"]`

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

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

          - `str`

        - `effort: Optional[Effort]`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: Literal["low"]`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: Literal["medium"]`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: Literal["high"]`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: Literal["xhigh"]`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: Literal["max"]`

        - `inference_geo: Optional[str]`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: Optional[Literal["standard", "fast"]]`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `"standard"`

          - `"fast"`

      - `name: str`

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

          - `type: Literal["anthropic"]`

          - `skill_id: str`

          - `version: str`

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

          - `type: Literal["custom"]`

          - `skill_id: str`

          - `version: str`

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

          - `type: Literal["agent_toolset_20260401"]`

          - `configs: List[BetaManagedAgentsAgentToolConfig]`

            - `class BetaManagedAgentsBashToolConfig`

              Configuration for the bash tool.

              - `type: Literal["bash"]`

              - `enabled: bool`

              - `name: Literal["bash"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                  - `type: Literal["always_allow"]`

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                  - `type: Literal["always_ask"]`

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `type: Literal["auto"]`

            - `class BetaManagedAgentsEditToolConfig`

              Configuration for the edit tool.

              - `type: Literal["edit"]`

              - `enabled: bool`

              - `name: Literal["edit"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsReadToolConfig`

              Configuration for the read tool.

              - `type: Literal["read"]`

              - `enabled: bool`

              - `name: Literal["read"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWriteToolConfig`

              Configuration for the write tool.

              - `type: Literal["write"]`

              - `enabled: bool`

              - `name: Literal["write"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGlobToolConfig`

              Configuration for the glob tool.

              - `type: Literal["glob"]`

              - `enabled: bool`

              - `name: Literal["glob"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGrepToolConfig`

              Configuration for the grep tool.

              - `type: Literal["grep"]`

              - `enabled: bool`

              - `name: Literal["grep"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWebFetchToolConfig`

              Configuration for the web_fetch tool.

              - `type: Literal["web_fetch"]`

              - `enabled: bool`

              - `name: Literal["web_fetch"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

                Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                    - `type: Literal["all"]`

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

                    - `type: Literal["none"]`

                  - `class BetaManagedAgentsWebFetchURLSourceOnly`

                    Only the named tools' results contribute URLs that may be fetched.

                    - `type: Literal["only"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                  - `class BetaManagedAgentsWebFetchURLSourceExcept`

                    Every tool's results contribute URLs that may be fetched, except the named tools' results.

                    - `type: Literal["except"]`

                    - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                      The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                      - `type: Literal["tool_reference"]`

                        Must be "tool_reference".

                      - `name: str`

                        Name of the tool. Compared exactly, so upper and lower case letters are different.

                        minLength: 1, maxLength: 128

                - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                  Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

                  Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                  - `class BetaManagedAgentsWebFetchURLSourceAll`

                    Every URL from this source may be fetched. This is the default.

                  - `class BetaManagedAgentsWebFetchURLSourceNone`

                    This source contributes no URLs that may be fetched.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `max_content_tokens: Optional[int]`

                format: int32

            - `class BetaManagedAgentsWebSearchToolConfig`

              Configuration for the web_search tool.

              - `type: Literal["web_search"]`

              - `enabled: bool`

              - `name: Literal["web_search"]`

              - `permission_policy: PermissionPolicy`

                Permission policy for tool execution.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `allowed_domains: Optional[List[str]]`

              - `blocked_domains: Optional[List[str]]`

              - `user_location: Optional[BetaManagedAgentsUserLocation]`

                Approximate user location for search result localization.

                - `type: Literal["approximate"]`

                  Location precision. Only "approximate" is supported.

                - `city: Optional[str]`

                  City name.

                  minLength: 1, maxLength: 255

                - `country: Optional[str]`

                  Two-letter ISO 3166-1 country code, uppercase.

                  pattern: ^[A-Z]{2}$

                - `region: Optional[str]`

                  Region or state name.

                  minLength: 1, maxLength: 255

                - `timezone: Optional[str]`

                  IANA timezone identifier, e.g. "America/Los_Angeles".

                  minLength: 1, maxLength: 255

          - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

            Resolved default configuration for agent tools.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsMCPToolset`

          - `type: Literal["mcp_toolset"]`

          - `configs: List[BetaManagedAgentsMCPToolConfig]`

            - `enabled: bool`

            - `name: str`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

            Resolved default configuration for all tools from an MCP server.

            - `enabled: bool`

            - `permission_policy: PermissionPolicy`

              Permission policy for tool execution.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `mcp_server_name: str`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

          - `type: Literal["custom"]`

          - `description: str`

          - `input_schema: BetaManagedAgentsCustomToolInputSchema`

            JSON Schema for custom tool input parameters.

            - `type: Literal["object"]`

            - `properties: Optional[Dict[str, object]]`

            - `required: Optional[List[str]]`

          - `name: str`

          - `permission_policy: Optional[PermissionPolicy]`

            Permission policy for this tool. Can be absent when none was set, which means always_allow.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `version: int`

        format: int32

    - `class BetaManagedAgentsAdvisor`

      Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

      - `type: Literal["advisor"]`

      - `model: str`

        The advisor model id.

    - `class BetaManagedAgentsInlineAgent`

      An agent that has no Agent resource, and so no `id` or `version`. It is defined inline, in a workflow run's plan or when a session thread is spawned, and is not saved.

      - `type: Literal["inline"]`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        The session's execution principal.

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

      - `name: str`

        The name that the agent's definition gave, or one that the server assigned.

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

  - `archived_at: Optional[datetime]`

    When the thread was archived. Null if not archived.

    format: date-time

  - `created_at: datetime`

    When the thread was created.

    format: date-time

  - `parent_thread_id: Optional[str]`

    Parent thread that spawned this thread. Null for the primary thread.

  - `session_id: str`

    The session this thread belongs to.

  - `stats: Optional[BetaManagedAgentsSessionThreadStats]`

    Timing statistics for this thread. Null until the thread's first status transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds the thread spent actively running. Excludes idle time.

      format: double

    - `duration_seconds: Optional[float]`

      Elapsed time since thread creation in seconds. For archived threads, frozen at the final update.

      format: double

    - `startup_seconds: Optional[float]`

      Time in seconds for the thread to begin running. Zero for child threads, which start immediately.

      format: double

  - `status: BetaManagedAgentsSessionThreadStatus`

    Current execution status of the thread.

    - `"running"`

    - `"idle"`

    - `"rescheduling"`

    - `"terminated"`

  - `updated_at: datetime`

    When the thread was last updated.

    format: date-time

  - `usage: Optional[BetaManagedAgentsSessionThreadUsage]`

    Cumulative token usage for this thread. Null until the thread's first idle transition.

    - `active_seconds: Optional[float]`

      Cumulative time in seconds this thread spent in running status. Equal to `stats.active_seconds`; surfaced here so a thread's usage carries every quantity its cost is priced on.

      format: double

    - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

      Tokens used to create prompt cache entries, broken down by cache TTL.

      - `ephemeral_1h_input_tokens: Optional[int]`

        Tokens used to create 1-hour ephemeral cache entries.

        format: int64

      - `ephemeral_5m_input_tokens: Optional[int]`

        Tokens used to create 5-minute ephemeral cache entries.

        format: int64

    - `cache_read_input_tokens: Optional[int]`

      Total tokens read from prompt cache.

      format: int64

    - `input_tokens: Optional[int]`

      Total input tokens consumed across all turns.

      format: int64

    - `list_cost: Optional[BetaMonetaryAmount]`

      Cumulative list cost of this thread across all turns, priced at public list rates. Absent until cost tracking is available for the thread. Each figure is rounded to the nearest cent independently and the session's aggregate `usage.list_cost` additionally includes session runtime, so per-thread costs do not sum exactly to the session figure; the session figure is authoritative and is what a budget is enforced against.

      - `amount: str`

        Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

        maxLength: 19, pattern: ^(0|[1-9]\d*)$

      - `currency: BetaCurrency`

        Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `output_tokens: Optional[int]`

      Total output tokens generated across all turns.

      format: int64

    - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

      Cumulative server-executed tool usage across all turns of this thread. Absent until server-tool tracking is available for the thread.

      - `web_fetch_requests: Optional[int]`

        Number of server-executed web fetch requests.

        format: int32

      - `web_search_requests: Optional[int]`

        Number of server-executed web search requests.

        format: int32

  - `workflow_run_id: Optional[str]`

    Identifier of the workflow run that created the thread, or `null` for any other thread.

### Beta Managed Agents Session Thread Stats

- `class BetaManagedAgentsSessionThreadStats`

  Timing statistics for a session thread.

  - `active_seconds: Optional[float]`

    Cumulative time in seconds the thread spent actively running. Excludes idle time.

    format: double

  - `duration_seconds: Optional[float]`

    Elapsed time since thread creation in seconds. For archived threads, frozen at the final update.

    format: double

  - `startup_seconds: Optional[float]`

    Time in seconds for the thread to begin running. Zero for child threads, which start immediately.

    format: double

### Beta Managed Agents Session Thread Status

- `type BetaManagedAgentsSessionThreadStatus = Literal["running", "idle", "rescheduling", "terminated"]`

  - `"running"`

  - `"idle"`

  - `"rescheduling"`

  - `"terminated"`

### Beta Managed Agents Session Thread Usage

- `class BetaManagedAgentsSessionThreadUsage`

  Cumulative token usage for a session thread across all turns.

  - `active_seconds: Optional[float]`

    Cumulative time in seconds this thread spent in running status. Equal to `stats.active_seconds`; surfaced here so a thread's usage carries every quantity its cost is priced on.

    format: double

  - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

    Tokens used to create prompt cache entries, broken down by cache TTL.

    - `ephemeral_1h_input_tokens: Optional[int]`

      Tokens used to create 1-hour ephemeral cache entries.

      format: int64

    - `ephemeral_5m_input_tokens: Optional[int]`

      Tokens used to create 5-minute ephemeral cache entries.

      format: int64

  - `cache_read_input_tokens: Optional[int]`

    Total tokens read from prompt cache.

    format: int64

  - `input_tokens: Optional[int]`

    Total input tokens consumed across all turns.

    format: int64

  - `list_cost: Optional[BetaMonetaryAmount]`

    Cumulative list cost of this thread across all turns, priced at public list rates. Absent until cost tracking is available for the thread. Each figure is rounded to the nearest cent independently and the session's aggregate `usage.list_cost` additionally includes session runtime, so per-thread costs do not sum exactly to the session figure; the session figure is authoritative and is what a budget is enforced against.

    - `amount: str`

      Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

      maxLength: 19, pattern: ^(0|[1-9]\d*)$

    - `currency: BetaCurrency`

      Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

  - `output_tokens: Optional[int]`

    Total output tokens generated across all turns.

    format: int64

  - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

    Cumulative server-executed tool usage across all turns of this thread. Absent until server-tool tracking is available for the thread.

    - `web_fetch_requests: Optional[int]`

      Number of server-executed web fetch requests.

      format: int32

    - `web_search_requests: Optional[int]`

      Number of server-executed web search requests.

      format: int32

### Beta Managed Agents Stream Session Thread Events

- `type BetaManagedAgentsStreamSessionThreadEvents = ...`

  Server-sent event in a single thread's stream.

  - `class BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `type: Literal["user.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Array of content blocks comprising the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: Literal["text"]`

        - `text: str`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: Literal["image"]`

        - `source: Source`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: Literal["base64"]`

            - `data: str`

              Base64-encoded image data.

              minLength: 1

            - `media_type: str`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: Literal["url"]`

            - `url: str`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: Literal["file"]`

            - `file_id: str`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: Literal["document"]`

        - `source: Source`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: Literal["base64"]`

            - `data: str`

              Base64-encoded document data.

              minLength: 1

            - `media_type: str`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: Literal["text"]`

            - `data: str`

              The plain text content.

              minLength: 1

            - `media_type: Literal["text/plain"]`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: Literal["url"]`

            - `url: str`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: Literal["file"]`

            - `file_id: str`

              ID of a previously uploaded file.

              minLength: 1

        - `context: Optional[str]`

          Additional context about the document for the model.

        - `title: Optional[str]`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: Literal["redacted"]`

    - `processed_at: Optional[datetime]`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `class BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `type: Literal["user.interrupt"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: Optional[datetime]`

      Timestamp when the interrupt was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `type: Literal["user.tool_confirmation"]`

    - `id: str`

      Unique identifier for this event.

    - `result: Literal["allow", "deny"]`

      The confirmation result: 'allow' or 'deny'.

      - `"allow"`

      - `"deny"`

    - `tool_use_id: str`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `deny_message: Optional[str]`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `processed_at: Optional[datetime]`

      Timestamp when the confirmation was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `type: Literal["user.custom_tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `custom_tool_use_id: str`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: Literal["search_result"]`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: List[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: Literal["text"]`

          - `text: str`

            The text content.

            minLength: 1

        - `source: str`

          The URL source of the search result.

          minLength: 1

        - `title: str`

          The title of the search result.

          minLength: 1

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

    - `processed_at: Optional[datetime]`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `type: Literal["agent.custom_tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `name: str`

      Name of the custom tool being called.

    - `processed_at: datetime`

      Timestamp when this tool use was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `"allow"`

      - `"ask"`

      - `"deny"`

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `type: Literal["always_allow"]`

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `type: Literal["always_ask"]`

      - `class BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `type: Literal["auto"]`

        - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

          The server's judgement for this invocation.

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `type: Literal["allow"]`

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `type: Literal["ask"]`

            - `reason_code: str`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `type: Literal["deny"]`

            - `reason_code: str`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `type: Literal["agent.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Array of text blocks comprising the agent response.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: datetime`

      Timestamp when this response was generated.

      format: date-time

  - `class BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `type: Literal["agent.thinking"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this thinking was produced.

      format: date-time

  - `class BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `type: Literal["agent.mcp_tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `mcp_server_name: str`

      Name of the MCP server providing the tool.

    - `name: str`

      Name of the MCP tool being used.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The evaluated permission policy for this tool invocation.

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `type: Literal["agent.mcp_tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `mcp_tool_use_id: str`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `type: Literal["agent.tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `name: str`

      Name of the agent tool being used.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The evaluated permission policy for this tool invocation.

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `type: Literal["agent.tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `tool_use_id: str`

      The id of the `agent.tool_use` event this result corresponds to.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `type: Literal["agent.thread_message_received"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `from_session_thread_id: str`

      Public `sthr_` ID of the thread that sent the message.

    - `processed_at: datetime`

      Timestamp when the message was received.

      format: date-time

    - `from_agent_name: Optional[str]`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `class BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `type: Literal["agent.thread_message_sent"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: datetime`

      Timestamp when the message was sent.

      format: date-time

    - `to_session_thread_id: str`

      Public `sthr_` ID of the thread the message was sent to.

    - `to_agent_name: Optional[str]`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `class BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `type: Literal["agent.thread_context_compacted"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when compaction was processed.

      format: date-time

  - `class BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `type: Literal["session.error"]`

    - `id: str`

      Unique identifier for this event.

    - `error: Error`

      - `class BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `type: Literal["unknown_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `type: Literal["retrying"]`

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `type: Literal["exhausted"]`

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `type: Literal["terminal"]`

      - `class BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `type: Literal["model_overloaded_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `type: Literal["model_rate_limited_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `type: Literal["model_request_failed_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `type: Literal["mcp_connection_failed_error"]`

        - `mcp_server_name: str`

          Name of the MCP server that failed to connect.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `type: Literal["mcp_authentication_failed_error"]`

        - `mcp_server_name: str`

          Name of the MCP server that failed authentication.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `type: Literal["billing_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `type: Literal["credential_host_unreachable_error"]`

        - `credential_id: str`

          ID of the affected credential.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `vault_id: str`

          ID of the vault containing the affected credential.

      - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: Literal["tool_use_limit_reached_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: Literal["compaction_limit_reached_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `type: Literal["repository_authentication_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `type: Literal["repository_forbidden_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `type: Literal["repository_not_found_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `type: Literal["repository_checkout_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `type: Literal["repository_clone_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `type: Literal["media_download_failed_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `type: Literal["media_processing_failed_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `type: Literal["image_dimensions_too_large_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `type: Literal["file_not_found_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `type: Literal["media_rejected_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `processed_at: datetime`

      Timestamp when the error occurred.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `type: Literal["session.status_rescheduled"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `type: Literal["session.status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `type: Literal["session.status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

    - `stop_details: Optional[BetaManagedAgentsSessionRefusalStopDetails]`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `type: Literal["refusal"]`

      - `category: Optional[Literal["cyber", "bio", "frontier_llm", 3 more]]`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `"cyber"`

        - `"bio"`

        - `"frontier_llm"`

        - `"reasoning_extraction"`

        - `"general_harms"`

        - `"cryptanalysis"`

      - `explanation: Optional[str]`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `stop_reason: StopReason`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `type: Literal["end_turn"]`

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `type: Literal["requires_action"]`

        - `event_ids: List[str]`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `type: Literal["retries_exhausted"]`

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `type: Literal["budget_reached"]`

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `type: Literal["refusal"]`

  - `class BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `type: Literal["session.status_terminated"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `type: Literal["session.thread_created"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the callable agent the thread runs.

    - `processed_at: datetime`

      Timestamp when the thread was created.

      format: date-time

    - `session_thread_id: str`

      Public `sthr_` ID of the newly created thread.

    - `workflow_run_id: Optional[str]`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `type: Literal["span.outcome_evaluation_start"]`

    - `id: str`

      Unique identifier for this event.

    - `iteration: int`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when outcome evaluation started.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `type: Literal["span.outcome_evaluation_end"]`

    - `id: str`

      Unique identifier for this event.

    - `explanation: str`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `iteration: int`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_evaluation_start_id: str`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `result: str`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `usage: BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `cache_creation_input_tokens: int`

        Tokens used to create prompt cache in this request.

        format: int32

      - `cache_read_input_tokens: int`

        Tokens read from prompt cache in this request.

        format: int32

      - `input_tokens: int`

        Input tokens consumed by this request.

        format: int32

      - `output_tokens: int`

        Output tokens generated by this request.

        format: int32

      - `speed: Optional[Literal["standard", "fast"]]`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `"standard"`

        - `"fast"`

  - `class BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `type: Literal["span.model_request_start"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the model request started.

      format: date-time

  - `class BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `type: Literal["span.model_request_end"]`

    - `id: str`

      Unique identifier for this event.

    - `is_error: Optional[bool]`

      Whether the model request resulted in an error.

    - `model_request_start_id: str`

      The id of the corresponding `span.model_request_start` event.

    - `model_usage: BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `processed_at: datetime`

      Timestamp when the model request completed.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `type: Literal["span.outcome_evaluation_ongoing"]`

    - `id: str`

      Unique identifier for this event.

    - `iteration: int`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `class BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `type: Literal["user.define_outcome"]`

    - `id: str`

      Unique identifier for this event.

    - `description: str`

      What the agent should produce. Copied from the input event.

    - `max_iterations: Optional[int]`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `outcome_id: str`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `processed_at: datetime`

      Timestamp when the outcome was accepted.

      format: date-time

    - `rubric: Rubric`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

      - `class BetaManagedAgentsFileRubric`

        Rubric referenced by a file uploaded via the Files API.

        - `type: Literal["file"]`

        - `file_id: str`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubric`

        Rubric content provided inline as text.

        - `type: Literal["text"]`

        - `content: str`

          Rubric content. Plain text or markdown — the grader treats it as freeform text.

  - `class BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `type: Literal["session.deleted"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the session was deleted.

      format: date-time

  - `class BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that started running.

  - `class BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that went idle.

    - `stop_details: Optional[BetaManagedAgentsSessionRefusalStopDetails]`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `stop_reason: StopReason`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_terminated"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that terminated.

  - `class BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: Literal["user.tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `tool_use_id: str`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

    - `processed_at: Optional[datetime]`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_rescheduled"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that is retrying.

  - `class BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `type: Literal["session.updated"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the update was applied.

      format: date-time

    - `agent: Optional[BetaManagedAgentsSessionAgent]`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `type: Literal["agent"]`

      - `id: str`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: Literal["aws_role"]`

          - `role_arn: str`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: Literal["service_account"]`

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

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

          - `str`

        - `effort: Optional[Effort]`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: Literal["low"]`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: Literal["medium"]`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: Literal["high"]`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: Literal["xhigh"]`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: Literal["max"]`

        - `inference_geo: Optional[str]`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: Optional[Literal["standard", "fast"]]`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `"standard"`

          - `"fast"`

      - `multiagent: Optional[BetaManagedAgentsSessionMultiagent]`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `class BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `type: Literal["coordinator"]`

          - `agents: List[Agent]`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `class BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `type: Literal["agent"]`

              - `id: str`

              - `description: Optional[str]`

              - `execution_identity: BetaManagedAgentsExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `type: Literal["url"]`

                - `name: str`

                - `url: str`

              - `model: BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `name: str`

              - `skills: List[Skill]`

                - `class BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `type: Literal["anthropic"]`

                  - `skill_id: str`

                  - `version: str`

                - `class BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `type: Literal["custom"]`

                  - `skill_id: str`

                  - `version: str`

              - `system: Optional[str]`

              - `tools: List[Tool]`

                - `class BetaManagedAgentsAgentToolset20260401`

                  - `type: Literal["agent_toolset_20260401"]`

                  - `configs: List[BetaManagedAgentsAgentToolConfig]`

                    - `class BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `type: Literal["bash"]`

                      - `enabled: bool`

                      - `name: Literal["bash"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `type: Literal["always_allow"]`

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `type: Literal["always_ask"]`

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `type: Literal["auto"]`

                    - `class BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `type: Literal["edit"]`

                      - `enabled: bool`

                      - `name: Literal["edit"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `type: Literal["read"]`

                      - `enabled: bool`

                      - `name: Literal["read"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `type: Literal["write"]`

                      - `enabled: bool`

                      - `name: Literal["write"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `type: Literal["glob"]`

                      - `enabled: bool`

                      - `name: Literal["glob"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `type: Literal["grep"]`

                      - `enabled: bool`

                      - `name: Literal["grep"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `type: Literal["web_fetch"]`

                      - `enabled: bool`

                      - `name: Literal["web_fetch"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `type: Literal["all"]`

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `type: Literal["none"]`

                          - `class BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `type: Literal["only"]`

                            - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `type: Literal["tool_reference"]`

                                Must be "tool_reference".

                              - `name: str`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `class BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `type: Literal["except"]`

                            - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `type: Literal["tool_reference"]`

                                Must be "tool_reference".

                              - `name: str`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `allowed_domains: Optional[List[str]]`

                      - `blocked_domains: Optional[List[str]]`

                      - `max_content_tokens: Optional[int]`

                        format: int32

                    - `class BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `type: Literal["web_search"]`

                      - `enabled: bool`

                      - `name: Literal["web_search"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `allowed_domains: Optional[List[str]]`

                      - `blocked_domains: Optional[List[str]]`

                      - `user_location: Optional[BetaManagedAgentsUserLocation]`

                        Approximate user location for search result localization.

                        - `type: Literal["approximate"]`

                          Location precision. Only "approximate" is supported.

                        - `city: Optional[str]`

                          City name.

                          minLength: 1, maxLength: 255

                        - `country: Optional[str]`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `region: Optional[str]`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `timezone: Optional[str]`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `enabled: bool`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `class BetaManagedAgentsMCPToolset`

                  - `type: Literal["mcp_toolset"]`

                  - `configs: List[BetaManagedAgentsMCPToolConfig]`

                    - `enabled: bool`

                    - `name: str`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `enabled: bool`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `mcp_server_name: str`

                - `class BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `type: Literal["custom"]`

                  - `description: str`

                  - `input_schema: BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `type: Literal["object"]`

                    - `properties: Optional[Dict[str, object]]`

                    - `required: Optional[List[str]]`

                  - `name: str`

                  - `permission_policy: Optional[PermissionPolicy]`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `version: int`

                format: int32

            - `class BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `type: Literal["advisor"]`

              - `model: str`

                The advisor model id.

        - `class BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `type: Literal["multiagent_20261001"]`

          - `advisor: BetaManagedAgentsMultiagentAdvisor`

            Whether the session's primary thread can consult an advisor model.

            - `class BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `type: Literal["enabled"]`

              - `model: str`

                The advisor model id.

            - `class BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `type: Literal["disabled"]`

          - `subagents: BetaManagedAgentsSessionMultiagentSubagents`

            Whether the agent can spawn session threads.

            - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `type: Literal["enabled"]`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `type: Literal["enabled"]`

                - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `type: Literal["disabled"]`

              - `predefined_agents: List[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `type: Literal["agent"]`

                - `id: str`

                - `description: Optional[str]`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: str`

                - `skills: List[Skill]`

                - `system: Optional[str]`

                - `tools: List[Tool]`

                - `version: int`

                  format: int32

            - `class BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `type: Literal["disabled"]`

          - `workflows: BetaManagedAgentsSessionMultiagentWorkflows`

            Whether the agent can start workflow runs.

            - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `type: Literal["enabled"]`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether a run's plan can define inline agents, which are not saved.

              - `predefined_agents: List[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `type: Literal["agent"]`

                - `id: str`

                - `description: Optional[str]`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: str`

                - `skills: List[Skill]`

                - `system: Optional[str]`

                - `tools: List[Tool]`

                - `version: int`

                  format: int32

            - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `type: Literal["disabled"]`

      - `name: str`

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `version: int`

        format: int32

    - `budget: Optional[BetaManagedAgentsBudgetLimit]`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `type: Literal["limit"]`

      - `max_list_cost: BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `amount: str`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `currency: BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `metadata: Optional[Dict[str, str]]`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `title: Optional[str]`

      The session's new title. Present only when the update changed it.

  - `class BetaManagedAgentsStartEvent`

    Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: Literal["event_start"]`

    - `event: BetaManagedAgentsStartEventPreview`

      The previewed event's type and id. The event type determines which delta types the preview's event_delta events carry: agent.message events stream content_delta fragments; agent.thinking previews are start-only — no deltas follow, and the buffered agent.thinking with the same id concludes them.

      - `class BetaManagedAgentsAgentMessagePreview`

        - `type: Literal["agent.message"]`

        - `id: str`

          The id the buffered agent.message will carry if it is emitted. Matches the event_id on this preview's event_delta events.

      - `class BetaManagedAgentsAgentThinkingPreview`

        - `type: Literal["agent.thinking"]`

        - `id: str`

          The id the buffered agent.thinking will carry if it is emitted. Start-only — no event_delta events follow.

  - `class BetaManagedAgentsDeltaEvent`

    An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: Literal["event_delta"]`

    - `delta: BetaManagedAgentsDeltaContent`

      One fragment of the previewed event. The delta type is named for the previewed event's field it streams into: agent.message events stream content_delta fragments, each a partial element of the content array.

      - `type: Literal["content_delta"]`

      - `content: BetaManagedAgentsTextBlock`

        A partial element of the content array at index, typed like the element itself — the same shape the buffered agent.message carries in content.

      - `index: Optional[int]`

        Which entry in the previewed event's content array this fragment lands in. Insert content as that entry when the index is new; append to the existing entry otherwise.

    - `event_id: str`

      The id of the event being previewed. Matches event.id on the corresponding event_start and the buffered event that reconciles the preview.

  - `class BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `type: Literal["system.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[BetaManagedAgentsSystemContentBlock]`

      System content blocks. Text-only.

      - `type: Literal["text"]`

      - `text: str`

        The text content.

        minLength: 1

    - `processed_at: Optional[datetime]`

      Timestamp when this system message was processed.

      format: date-time

  - `class BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `type: Literal["session.usage"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the snapshot was taken.

      format: date-time

    - `usage: BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `active_seconds: Optional[float]`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `ephemeral_1h_input_tokens: Optional[int]`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `ephemeral_5m_input_tokens: Optional[int]`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `cache_read_input_tokens: Optional[int]`

        Total tokens read from prompt cache.

        format: int64

      - `input_tokens: Optional[int]`

        Total input tokens consumed across all turns.

        format: int64

      - `list_cost: Optional[BetaMonetaryAmount]`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `output_tokens: Optional[int]`

        Total output tokens generated across all turns.

        format: int64

      - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

        Cumulative server-executed tool usage across all turns.

        - `web_fetch_requests: Optional[int]`

          Number of server-executed web fetch requests.

          format: int32

        - `web_search_requests: Optional[int]`

          Number of server-executed web search requests.

          format: int32

    - `budget: Optional[BetaManagedAgentsBudgetLimit]`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `class BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `type: Literal["workflow_run.created"]`

    - `id: str`

      Unique identifier for this event.

    - `description: Optional[str]`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `name: str`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `phases: List[BetaManagedAgentsWorkflowRunPhase]`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `id: str`

        Unique identifier for the phase.

      - `description: Optional[str]`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `name: str`

        Name that the agent gave the phase, passed on as written.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `type: Literal["workflow_run.status_ended"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `result: BetaManagedAgentsWorkflowRunResult`

      How the run ended.

      - `class BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `type: Literal["completed"]`

      - `class BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `type: Literal["error"]`

        - `error: BetaManagedAgentsWorkflowRunErrorObject`

          Why the run did not finish.

          - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `type: Literal["timeout_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `type: Literal["program_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `type: Literal["unknown_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `type: Literal["thread_limit_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `type: Literal["max_workflow_runs_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `type: Literal["stopped"]`

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `type: Literal["workflow_run.phase_started"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: str`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `type: Literal["workflow_run.phase_ended"]`

    - `id: str`

      Unique identifier for this event.

    - `phase_started_id: str`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: str`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `type: Literal["workflow_run.status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `type: Literal["workflow_run.status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `type: Literal["workflow_run.error"]`

    - `id: str`

      Unique identifier for this event.

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish, or was not created.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: Optional[str]`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

## Threads › Events

### List Session Thread Events

`beta.sessions.threads.events.list(thread_id, **kwargs) -> SyncPageCursor[BetaManagedAgentsSessionEvent]`

**GET** `/v1/sessions/{session_id}/threads/{thread_id}/events`

List Session Thread Events

#### Parameters

- `session_id: str` (path parameter)

- `thread_id: str` (path parameter)

- `limit: Optional[int]` (query parameter)

  format: int32

- `page: Optional[str]` (query parameter)

- `betas: Optional[List[AnthropicBetaParam]]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `str`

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

- `workspace_id: Optional[str]` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `type BetaManagedAgentsSessionEvent = ...`

  Union type for all event types in a session.

  - `class BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `type: Literal["user.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Array of content blocks comprising the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: Literal["text"]`

        - `text: str`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: Literal["image"]`

        - `source: Source`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: Literal["base64"]`

            - `data: str`

              Base64-encoded image data.

              minLength: 1

            - `media_type: str`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: Literal["url"]`

            - `url: str`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: Literal["file"]`

            - `file_id: str`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: Literal["document"]`

        - `source: Source`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: Literal["base64"]`

            - `data: str`

              Base64-encoded document data.

              minLength: 1

            - `media_type: str`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: Literal["text"]`

            - `data: str`

              The plain text content.

              minLength: 1

            - `media_type: Literal["text/plain"]`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: Literal["url"]`

            - `url: str`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: Literal["file"]`

            - `file_id: str`

              ID of a previously uploaded file.

              minLength: 1

        - `context: Optional[str]`

          Additional context about the document for the model.

        - `title: Optional[str]`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: Literal["redacted"]`

    - `processed_at: Optional[datetime]`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `class BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `type: Literal["user.interrupt"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: Optional[datetime]`

      Timestamp when the interrupt was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `type: Literal["user.tool_confirmation"]`

    - `id: str`

      Unique identifier for this event.

    - `result: Literal["allow", "deny"]`

      The confirmation result: 'allow' or 'deny'.

      - `"allow"`

      - `"deny"`

    - `tool_use_id: str`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `deny_message: Optional[str]`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `processed_at: Optional[datetime]`

      Timestamp when the confirmation was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `type: Literal["user.custom_tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `custom_tool_use_id: str`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: Literal["search_result"]`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: List[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: Literal["text"]`

          - `text: str`

            The text content.

            minLength: 1

        - `source: str`

          The URL source of the search result.

          minLength: 1

        - `title: str`

          The title of the search result.

          minLength: 1

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

    - `processed_at: Optional[datetime]`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `type: Literal["agent.custom_tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `name: str`

      Name of the custom tool being called.

    - `processed_at: datetime`

      Timestamp when this tool use was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `"allow"`

      - `"ask"`

      - `"deny"`

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `type: Literal["always_allow"]`

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `type: Literal["always_ask"]`

      - `class BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `type: Literal["auto"]`

        - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

          The server's judgement for this invocation.

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `type: Literal["allow"]`

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `type: Literal["ask"]`

            - `reason_code: str`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `type: Literal["deny"]`

            - `reason_code: str`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `type: Literal["agent.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Array of text blocks comprising the agent response.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: datetime`

      Timestamp when this response was generated.

      format: date-time

  - `class BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `type: Literal["agent.thinking"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this thinking was produced.

      format: date-time

  - `class BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `type: Literal["agent.mcp_tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `mcp_server_name: str`

      Name of the MCP server providing the tool.

    - `name: str`

      Name of the MCP tool being used.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The evaluated permission policy for this tool invocation.

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `type: Literal["agent.mcp_tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `mcp_tool_use_id: str`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `type: Literal["agent.tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `name: str`

      Name of the agent tool being used.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The evaluated permission policy for this tool invocation.

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `type: Literal["agent.tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `tool_use_id: str`

      The id of the `agent.tool_use` event this result corresponds to.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `type: Literal["agent.thread_message_received"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `from_session_thread_id: str`

      Public `sthr_` ID of the thread that sent the message.

    - `processed_at: datetime`

      Timestamp when the message was received.

      format: date-time

    - `from_agent_name: Optional[str]`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `class BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `type: Literal["agent.thread_message_sent"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: datetime`

      Timestamp when the message was sent.

      format: date-time

    - `to_session_thread_id: str`

      Public `sthr_` ID of the thread the message was sent to.

    - `to_agent_name: Optional[str]`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `class BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `type: Literal["agent.thread_context_compacted"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when compaction was processed.

      format: date-time

  - `class BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `type: Literal["session.error"]`

    - `id: str`

      Unique identifier for this event.

    - `error: Error`

      - `class BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `type: Literal["unknown_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `type: Literal["retrying"]`

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `type: Literal["exhausted"]`

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `type: Literal["terminal"]`

      - `class BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `type: Literal["model_overloaded_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `type: Literal["model_rate_limited_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `type: Literal["model_request_failed_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `type: Literal["mcp_connection_failed_error"]`

        - `mcp_server_name: str`

          Name of the MCP server that failed to connect.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `type: Literal["mcp_authentication_failed_error"]`

        - `mcp_server_name: str`

          Name of the MCP server that failed authentication.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `type: Literal["billing_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `type: Literal["credential_host_unreachable_error"]`

        - `credential_id: str`

          ID of the affected credential.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `vault_id: str`

          ID of the vault containing the affected credential.

      - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: Literal["tool_use_limit_reached_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: Literal["compaction_limit_reached_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `type: Literal["repository_authentication_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `type: Literal["repository_forbidden_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `type: Literal["repository_not_found_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `type: Literal["repository_checkout_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `type: Literal["repository_clone_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `type: Literal["media_download_failed_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `type: Literal["media_processing_failed_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `type: Literal["image_dimensions_too_large_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `type: Literal["file_not_found_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `type: Literal["media_rejected_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `processed_at: datetime`

      Timestamp when the error occurred.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `type: Literal["session.status_rescheduled"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `type: Literal["session.status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `type: Literal["session.status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

    - `stop_details: Optional[BetaManagedAgentsSessionRefusalStopDetails]`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `type: Literal["refusal"]`

      - `category: Optional[Literal["cyber", "bio", "frontier_llm", 3 more]]`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `"cyber"`

        - `"bio"`

        - `"frontier_llm"`

        - `"reasoning_extraction"`

        - `"general_harms"`

        - `"cryptanalysis"`

      - `explanation: Optional[str]`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `stop_reason: StopReason`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `type: Literal["end_turn"]`

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `type: Literal["requires_action"]`

        - `event_ids: List[str]`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `type: Literal["retries_exhausted"]`

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `type: Literal["budget_reached"]`

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `type: Literal["refusal"]`

  - `class BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `type: Literal["session.status_terminated"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `type: Literal["session.thread_created"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the callable agent the thread runs.

    - `processed_at: datetime`

      Timestamp when the thread was created.

      format: date-time

    - `session_thread_id: str`

      Public `sthr_` ID of the newly created thread.

    - `workflow_run_id: Optional[str]`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `type: Literal["span.outcome_evaluation_start"]`

    - `id: str`

      Unique identifier for this event.

    - `iteration: int`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when outcome evaluation started.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `type: Literal["span.outcome_evaluation_end"]`

    - `id: str`

      Unique identifier for this event.

    - `explanation: str`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `iteration: int`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_evaluation_start_id: str`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `result: str`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `usage: BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `cache_creation_input_tokens: int`

        Tokens used to create prompt cache in this request.

        format: int32

      - `cache_read_input_tokens: int`

        Tokens read from prompt cache in this request.

        format: int32

      - `input_tokens: int`

        Input tokens consumed by this request.

        format: int32

      - `output_tokens: int`

        Output tokens generated by this request.

        format: int32

      - `speed: Optional[Literal["standard", "fast"]]`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `"standard"`

        - `"fast"`

  - `class BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `type: Literal["span.model_request_start"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the model request started.

      format: date-time

  - `class BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `type: Literal["span.model_request_end"]`

    - `id: str`

      Unique identifier for this event.

    - `is_error: Optional[bool]`

      Whether the model request resulted in an error.

    - `model_request_start_id: str`

      The id of the corresponding `span.model_request_start` event.

    - `model_usage: BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `processed_at: datetime`

      Timestamp when the model request completed.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `type: Literal["span.outcome_evaluation_ongoing"]`

    - `id: str`

      Unique identifier for this event.

    - `iteration: int`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `class BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `type: Literal["user.define_outcome"]`

    - `id: str`

      Unique identifier for this event.

    - `description: str`

      What the agent should produce. Copied from the input event.

    - `max_iterations: Optional[int]`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `outcome_id: str`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `processed_at: datetime`

      Timestamp when the outcome was accepted.

      format: date-time

    - `rubric: Rubric`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

      - `class BetaManagedAgentsFileRubric`

        Rubric referenced by a file uploaded via the Files API.

        - `type: Literal["file"]`

        - `file_id: str`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubric`

        Rubric content provided inline as text.

        - `type: Literal["text"]`

        - `content: str`

          Rubric content. Plain text or markdown — the grader treats it as freeform text.

  - `class BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `type: Literal["session.deleted"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the session was deleted.

      format: date-time

  - `class BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that started running.

  - `class BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that went idle.

    - `stop_details: Optional[BetaManagedAgentsSessionRefusalStopDetails]`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `stop_reason: StopReason`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_terminated"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that terminated.

  - `class BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: Literal["user.tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `tool_use_id: str`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

    - `processed_at: Optional[datetime]`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_rescheduled"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that is retrying.

  - `class BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `type: Literal["session.updated"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the update was applied.

      format: date-time

    - `agent: Optional[BetaManagedAgentsSessionAgent]`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `type: Literal["agent"]`

      - `id: str`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: Literal["aws_role"]`

          - `role_arn: str`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: Literal["service_account"]`

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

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

          - `str`

        - `effort: Optional[Effort]`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: Literal["low"]`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: Literal["medium"]`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: Literal["high"]`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: Literal["xhigh"]`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: Literal["max"]`

        - `inference_geo: Optional[str]`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: Optional[Literal["standard", "fast"]]`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `"standard"`

          - `"fast"`

      - `multiagent: Optional[BetaManagedAgentsSessionMultiagent]`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `class BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `type: Literal["coordinator"]`

          - `agents: List[Agent]`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `class BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `type: Literal["agent"]`

              - `id: str`

              - `description: Optional[str]`

              - `execution_identity: BetaManagedAgentsExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `type: Literal["url"]`

                - `name: str`

                - `url: str`

              - `model: BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `name: str`

              - `skills: List[Skill]`

                - `class BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `type: Literal["anthropic"]`

                  - `skill_id: str`

                  - `version: str`

                - `class BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `type: Literal["custom"]`

                  - `skill_id: str`

                  - `version: str`

              - `system: Optional[str]`

              - `tools: List[Tool]`

                - `class BetaManagedAgentsAgentToolset20260401`

                  - `type: Literal["agent_toolset_20260401"]`

                  - `configs: List[BetaManagedAgentsAgentToolConfig]`

                    - `class BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `type: Literal["bash"]`

                      - `enabled: bool`

                      - `name: Literal["bash"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `type: Literal["always_allow"]`

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `type: Literal["always_ask"]`

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `type: Literal["auto"]`

                    - `class BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `type: Literal["edit"]`

                      - `enabled: bool`

                      - `name: Literal["edit"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `type: Literal["read"]`

                      - `enabled: bool`

                      - `name: Literal["read"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `type: Literal["write"]`

                      - `enabled: bool`

                      - `name: Literal["write"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `type: Literal["glob"]`

                      - `enabled: bool`

                      - `name: Literal["glob"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `type: Literal["grep"]`

                      - `enabled: bool`

                      - `name: Literal["grep"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `type: Literal["web_fetch"]`

                      - `enabled: bool`

                      - `name: Literal["web_fetch"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `type: Literal["all"]`

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `type: Literal["none"]`

                          - `class BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `type: Literal["only"]`

                            - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `type: Literal["tool_reference"]`

                                Must be "tool_reference".

                              - `name: str`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `class BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `type: Literal["except"]`

                            - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `type: Literal["tool_reference"]`

                                Must be "tool_reference".

                              - `name: str`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `allowed_domains: Optional[List[str]]`

                      - `blocked_domains: Optional[List[str]]`

                      - `max_content_tokens: Optional[int]`

                        format: int32

                    - `class BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `type: Literal["web_search"]`

                      - `enabled: bool`

                      - `name: Literal["web_search"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `allowed_domains: Optional[List[str]]`

                      - `blocked_domains: Optional[List[str]]`

                      - `user_location: Optional[BetaManagedAgentsUserLocation]`

                        Approximate user location for search result localization.

                        - `type: Literal["approximate"]`

                          Location precision. Only "approximate" is supported.

                        - `city: Optional[str]`

                          City name.

                          minLength: 1, maxLength: 255

                        - `country: Optional[str]`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `region: Optional[str]`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `timezone: Optional[str]`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `enabled: bool`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `class BetaManagedAgentsMCPToolset`

                  - `type: Literal["mcp_toolset"]`

                  - `configs: List[BetaManagedAgentsMCPToolConfig]`

                    - `enabled: bool`

                    - `name: str`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `enabled: bool`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `mcp_server_name: str`

                - `class BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `type: Literal["custom"]`

                  - `description: str`

                  - `input_schema: BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `type: Literal["object"]`

                    - `properties: Optional[Dict[str, object]]`

                    - `required: Optional[List[str]]`

                  - `name: str`

                  - `permission_policy: Optional[PermissionPolicy]`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `version: int`

                format: int32

            - `class BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `type: Literal["advisor"]`

              - `model: str`

                The advisor model id.

        - `class BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `type: Literal["multiagent_20261001"]`

          - `advisor: BetaManagedAgentsMultiagentAdvisor`

            Whether the session's primary thread can consult an advisor model.

            - `class BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `type: Literal["enabled"]`

              - `model: str`

                The advisor model id.

            - `class BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `type: Literal["disabled"]`

          - `subagents: BetaManagedAgentsSessionMultiagentSubagents`

            Whether the agent can spawn session threads.

            - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `type: Literal["enabled"]`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `type: Literal["enabled"]`

                - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `type: Literal["disabled"]`

              - `predefined_agents: List[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `type: Literal["agent"]`

                - `id: str`

                - `description: Optional[str]`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: str`

                - `skills: List[Skill]`

                - `system: Optional[str]`

                - `tools: List[Tool]`

                - `version: int`

                  format: int32

            - `class BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `type: Literal["disabled"]`

          - `workflows: BetaManagedAgentsSessionMultiagentWorkflows`

            Whether the agent can start workflow runs.

            - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `type: Literal["enabled"]`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether a run's plan can define inline agents, which are not saved.

              - `predefined_agents: List[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `type: Literal["agent"]`

                - `id: str`

                - `description: Optional[str]`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: str`

                - `skills: List[Skill]`

                - `system: Optional[str]`

                - `tools: List[Tool]`

                - `version: int`

                  format: int32

            - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `type: Literal["disabled"]`

      - `name: str`

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `version: int`

        format: int32

    - `budget: Optional[BetaManagedAgentsBudgetLimit]`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `type: Literal["limit"]`

      - `max_list_cost: BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `amount: str`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `currency: BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `metadata: Optional[Dict[str, str]]`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `title: Optional[str]`

      The session's new title. Present only when the update changed it.

  - `class BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `type: Literal["system.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[BetaManagedAgentsSystemContentBlock]`

      System content blocks. Text-only.

      - `type: Literal["text"]`

      - `text: str`

        The text content.

        minLength: 1

    - `processed_at: Optional[datetime]`

      Timestamp when this system message was processed.

      format: date-time

  - `class BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `type: Literal["session.usage"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the snapshot was taken.

      format: date-time

    - `usage: BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `active_seconds: Optional[float]`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `ephemeral_1h_input_tokens: Optional[int]`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `ephemeral_5m_input_tokens: Optional[int]`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `cache_read_input_tokens: Optional[int]`

        Total tokens read from prompt cache.

        format: int64

      - `input_tokens: Optional[int]`

        Total input tokens consumed across all turns.

        format: int64

      - `list_cost: Optional[BetaMonetaryAmount]`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `output_tokens: Optional[int]`

        Total output tokens generated across all turns.

        format: int64

      - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

        Cumulative server-executed tool usage across all turns.

        - `web_fetch_requests: Optional[int]`

          Number of server-executed web fetch requests.

          format: int32

        - `web_search_requests: Optional[int]`

          Number of server-executed web search requests.

          format: int32

    - `budget: Optional[BetaManagedAgentsBudgetLimit]`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `class BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `type: Literal["workflow_run.created"]`

    - `id: str`

      Unique identifier for this event.

    - `description: Optional[str]`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `name: str`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `phases: List[BetaManagedAgentsWorkflowRunPhase]`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `id: str`

        Unique identifier for the phase.

      - `description: Optional[str]`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `name: str`

        Name that the agent gave the phase, passed on as written.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `type: Literal["workflow_run.status_ended"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `result: BetaManagedAgentsWorkflowRunResult`

      How the run ended.

      - `class BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `type: Literal["completed"]`

      - `class BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `type: Literal["error"]`

        - `error: BetaManagedAgentsWorkflowRunErrorObject`

          Why the run did not finish.

          - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `type: Literal["timeout_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `type: Literal["program_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `type: Literal["unknown_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `type: Literal["thread_limit_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `type: Literal["max_workflow_runs_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `type: Literal["stopped"]`

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `type: Literal["workflow_run.phase_started"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: str`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `type: Literal["workflow_run.phase_ended"]`

    - `id: str`

      Unique identifier for this event.

    - `phase_started_id: str`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: str`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `type: Literal["workflow_run.status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `type: Literal["workflow_run.status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `type: Literal["workflow_run.error"]`

    - `id: str`

      Unique identifier for this event.

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish, or was not created.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: Optional[str]`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

#### Example

```python
import os
from anthropic import Anthropic

client = Anthropic(
    api_key=os.environ.get(
        "ANTHROPIC_API_KEY"
    ),  # This is the default and can be omitted
)
page = client.beta.sessions.threads.events.list(
    thread_id="sthr_011CZkZVWa6oJjw1rgXZpnBt",
    session_id="sesn_011CZkZAtmR3yMPDzynEDxu7",
)
page = page.data[0]
print(page)
```

##### Response (200)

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

### Stream Session Thread Events

`beta.sessions.threads.events.stream(thread_id, **kwargs) -> Stream[BetaManagedAgentsStreamSessionThreadEvents]`

**GET** `/v1/sessions/{session_id}/threads/{thread_id}/stream`

Stream Session Thread Events

#### Parameters

- `session_id: str` (path parameter)

- `thread_id: str` (path parameter)

- `event_deltas: Optional[List[BetaManagedAgentsDeltaType]]` (query parameter)

  When set, this connection also receives streaming deltas (`event_start`, `event_delta`) while an event is being produced, before the event itself arrives. Deltas are best-effort; when the final event is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no final event — its terminal `span.model_request_end` closes the preview. Accepts one or more event types to preview and may be repeated: `agent.message` streams `content_delta` fragments; `agent.thinking` is start-only — a signal that the agent has begun extended thinking, concluded by the `agent.thinking` event itself. Only previews of the requested event types are sent.

  - `"agent.message"`

  - `"agent.thinking"`

- `betas: Optional[List[AnthropicBetaParam]]` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `str`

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

- `workspace_id: Optional[str]` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `type BetaManagedAgentsStreamSessionThreadEvents = ...`

  Server-sent event in a single thread's stream.

  - `class BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `type: Literal["user.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Array of content blocks comprising the user message.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

        - `type: Literal["text"]`

        - `text: str`

          The text content.

          minLength: 1

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

        - `type: Literal["image"]`

        - `source: Source`

          The source of the image data.

          - `class BetaManagedAgentsBase64ImageSource`

            Base64-encoded image data.

            - `type: Literal["base64"]`

            - `data: str`

              Base64-encoded image data.

              minLength: 1

            - `media_type: str`

              MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

              minLength: 1

          - `class BetaManagedAgentsURLImageSource`

            Image referenced by URL.

            - `type: Literal["url"]`

            - `url: str`

              URL of the image to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileImageSource`

            Image referenced by file ID.

            - `type: Literal["file"]`

            - `file_id: str`

              ID of a previously uploaded file.

              minLength: 1

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type: Literal["document"]`

        - `source: Source`

          The source of the document data.

          - `class BetaManagedAgentsBase64DocumentSource`

            Base64-encoded document data.

            - `type: Literal["base64"]`

            - `data: str`

              Base64-encoded document data.

              minLength: 1

            - `media_type: str`

              MIME type of the document (e.g., "application/pdf").

              minLength: 1

          - `class BetaManagedAgentsPlainTextDocumentSource`

            Plain text document content.

            - `type: Literal["text"]`

            - `data: str`

              The plain text content.

              minLength: 1

            - `media_type: Literal["text/plain"]`

              MIME type of the text content. Must be "text/plain".

          - `class BetaManagedAgentsURLDocumentSource`

            Document referenced by URL.

            - `type: Literal["url"]`

            - `url: str`

              URL of the document to fetch.

              minLength: 1

          - `class BetaManagedAgentsFileDocumentSource`

            Document referenced by file ID.

            - `type: Literal["file"]`

            - `file_id: str`

              ID of a previously uploaded file.

              minLength: 1

        - `context: Optional[str]`

          Additional context about the document for the model.

        - `title: Optional[str]`

          The title of the document.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

        - `type: Literal["redacted"]`

    - `processed_at: Optional[datetime]`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `class BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `type: Literal["user.interrupt"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: Optional[datetime]`

      Timestamp when the interrupt was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `class BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `type: Literal["user.tool_confirmation"]`

    - `id: str`

      Unique identifier for this event.

    - `result: Literal["allow", "deny"]`

      The confirmation result: 'allow' or 'deny'.

      - `"allow"`

      - `"deny"`

    - `tool_use_id: str`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `deny_message: Optional[str]`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `processed_at: Optional[datetime]`

      Timestamp when the confirmation was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `type: Literal["user.custom_tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `custom_tool_use_id: str`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `type: Literal["search_result"]`

        - `citations: BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `enabled: bool`

            Whether citations are enabled for this search result.

        - `content: List[BetaManagedAgentsSearchResultContent]`

          Array of text content blocks from the search result.

          - `type: Literal["text"]`

          - `text: str`

            The text content.

            minLength: 1

        - `source: str`

          The URL source of the search result.

          minLength: 1

        - `title: str`

          The title of the search result.

          minLength: 1

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

    - `processed_at: Optional[datetime]`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `type: Literal["agent.custom_tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `name: str`

      Name of the custom tool being called.

    - `processed_at: datetime`

      Timestamp when this tool use was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `"allow"`

      - `"ask"`

      - `"deny"`

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `type: Literal["always_allow"]`

      - `class BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `type: Literal["always_ask"]`

      - `class BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `type: Literal["auto"]`

        - `evaluated_permission: BetaManagedAgentsAgentAutoEvaluatedPermission`

          The server's judgement for this invocation.

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `type: Literal["allow"]`

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `type: Literal["ask"]`

            - `reason_code: str`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `class BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `type: Literal["deny"]`

            - `reason_code: str`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `type: Literal["agent.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Array of text blocks comprising the agent response.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: datetime`

      Timestamp when this response was generated.

      format: date-time

  - `class BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `type: Literal["agent.thinking"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this thinking was produced.

      format: date-time

  - `class BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `type: Literal["agent.mcp_tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `mcp_server_name: str`

      Name of the MCP server providing the tool.

    - `name: str`

      Name of the MCP tool being used.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The evaluated permission policy for this tool invocation.

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `type: Literal["agent.mcp_tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `mcp_tool_use_id: str`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `type: Literal["agent.tool_use"]`

    - `id: str`

      Unique identifier for this event.

    - `input: Dict[str, object]`

      Input parameters for the tool call.

    - `name: str`

      Name of the agent tool being used.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `evaluated_permission: Optional[BetaManagedAgentsAgentEvaluatedPermission]`

      The evaluated permission policy for this tool invocation.

    - `evaluation: Optional[BetaManagedAgentsAgentToolEvaluation]`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `session_thread_id: Optional[str]`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `class BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `type: Literal["agent.tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `tool_use_id: str`

      The id of the `agent.tool_use` event this result corresponds to.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

  - `class BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `type: Literal["agent.thread_message_received"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `from_session_thread_id: str`

      Public `sthr_` ID of the thread that sent the message.

    - `processed_at: datetime`

      Timestamp when the message was received.

      format: date-time

    - `from_agent_name: Optional[str]`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `class BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `type: Literal["agent.thread_message_sent"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[Content]`

      Message content blocks.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `processed_at: datetime`

      Timestamp when the message was sent.

      format: date-time

    - `to_session_thread_id: str`

      Public `sthr_` ID of the thread the message was sent to.

    - `to_agent_name: Optional[str]`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `class BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `type: Literal["agent.thread_context_compacted"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when compaction was processed.

      format: date-time

  - `class BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `type: Literal["session.error"]`

    - `id: str`

      Unique identifier for this event.

    - `error: Error`

      - `class BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `type: Literal["unknown_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `type: Literal["retrying"]`

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `type: Literal["exhausted"]`

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `type: Literal["terminal"]`

      - `class BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `type: Literal["model_overloaded_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `type: Literal["model_rate_limited_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `type: Literal["model_request_failed_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `type: Literal["mcp_connection_failed_error"]`

        - `mcp_server_name: str`

          Name of the MCP server that failed to connect.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `type: Literal["mcp_authentication_failed_error"]`

        - `mcp_server_name: str`

          Name of the MCP server that failed authentication.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `type: Literal["billing_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `type: Literal["credential_host_unreachable_error"]`

        - `credential_id: str`

          ID of the affected credential.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `vault_id: str`

          ID of the vault containing the affected credential.

      - `class BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: Literal["tool_use_limit_reached_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `type: Literal["compaction_limit_reached_error"]`

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `type: Literal["repository_authentication_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `type: Literal["repository_forbidden_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `type: Literal["repository_not_found_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `type: Literal["repository_checkout_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `type: Literal["repository_clone_error"]`

        - `message: str`

          Human-readable error description.

        - `repository_url: Optional[str]`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `type: Literal["media_download_failed_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `type: Literal["media_processing_failed_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `type: Literal["image_dimensions_too_large_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `type: Literal["file_not_found_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `class BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `type: Literal["media_rejected_error"]`

        - `content_index: Optional[int]`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `event_id: Optional[str]`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `message: str`

          Human-readable error description.

        - `retry_status: RetryStatus`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `class BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `class BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `class BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `processed_at: datetime`

      Timestamp when the error occurred.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `type: Literal["session.status_rescheduled"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `type: Literal["session.status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `type: Literal["session.status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

    - `stop_details: Optional[BetaManagedAgentsSessionRefusalStopDetails]`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `type: Literal["refusal"]`

      - `category: Optional[Literal["cyber", "bio", "frontier_llm", 3 more]]`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `"cyber"`

        - `"bio"`

        - `"frontier_llm"`

        - `"reasoning_extraction"`

        - `"general_harms"`

        - `"cryptanalysis"`

      - `explanation: Optional[str]`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `stop_reason: StopReason`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `type: Literal["end_turn"]`

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `type: Literal["requires_action"]`

        - `event_ids: List[str]`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `type: Literal["retries_exhausted"]`

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `type: Literal["budget_reached"]`

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `type: Literal["refusal"]`

  - `class BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `type: Literal["session.status_terminated"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp of status change.

      format: date-time

  - `class BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `type: Literal["session.thread_created"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the callable agent the thread runs.

    - `processed_at: datetime`

      Timestamp when the thread was created.

      format: date-time

    - `session_thread_id: str`

      Public `sthr_` ID of the newly created thread.

    - `workflow_run_id: Optional[str]`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `class BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `type: Literal["span.outcome_evaluation_start"]`

    - `id: str`

      Unique identifier for this event.

    - `iteration: int`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when outcome evaluation started.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `type: Literal["span.outcome_evaluation_end"]`

    - `id: str`

      Unique identifier for this event.

    - `explanation: str`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `iteration: int`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_evaluation_start_id: str`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `result: str`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `usage: BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `cache_creation_input_tokens: int`

        Tokens used to create prompt cache in this request.

        format: int32

      - `cache_read_input_tokens: int`

        Tokens read from prompt cache in this request.

        format: int32

      - `input_tokens: int`

        Input tokens consumed by this request.

        format: int32

      - `output_tokens: int`

        Output tokens generated by this request.

        format: int32

      - `speed: Optional[Literal["standard", "fast"]]`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `"standard"`

        - `"fast"`

  - `class BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `type: Literal["span.model_request_start"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the model request started.

      format: date-time

  - `class BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `type: Literal["span.model_request_end"]`

    - `id: str`

      Unique identifier for this event.

    - `is_error: Optional[bool]`

      Whether the model request resulted in an error.

    - `model_request_start_id: str`

      The id of the corresponding `span.model_request_start` event.

    - `model_usage: BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `processed_at: datetime`

      Timestamp when the model request completed.

      format: date-time

  - `class BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `type: Literal["span.outcome_evaluation_ongoing"]`

    - `id: str`

      Unique identifier for this event.

    - `iteration: int`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `outcome_id: str`

      The `outc_` ID of the outcome being evaluated.

    - `processed_at: datetime`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `class BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `type: Literal["user.define_outcome"]`

    - `id: str`

      Unique identifier for this event.

    - `description: str`

      What the agent should produce. Copied from the input event.

    - `max_iterations: Optional[int]`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `outcome_id: str`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `processed_at: datetime`

      Timestamp when the outcome was accepted.

      format: date-time

    - `rubric: Rubric`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

      - `class BetaManagedAgentsFileRubric`

        Rubric referenced by a file uploaded via the Files API.

        - `type: Literal["file"]`

        - `file_id: str`

          ID of the rubric file.

      - `class BetaManagedAgentsTextRubric`

        Rubric content provided inline as text.

        - `type: Literal["text"]`

        - `content: str`

          Rubric content. Plain text or markdown — the grader treats it as freeform text.

  - `class BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `type: Literal["session.deleted"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the session was deleted.

      format: date-time

  - `class BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that started running.

  - `class BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that went idle.

    - `stop_details: Optional[BetaManagedAgentsSessionRefusalStopDetails]`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `stop_reason: StopReason`

      - `class BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `class BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `class BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `class BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `class BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `class BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_terminated"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that terminated.

  - `class BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `type: Literal["user.tool_result"]`

    - `id: str`

      Unique identifier for this event.

    - `tool_use_id: str`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=python#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `content: Optional[List[Content]]`

      The result content returned by the tool.

      - `class BetaManagedAgentsTextBlock`

        Regular text content.

      - `class BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `class BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `class BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `is_error: Optional[bool]`

      Whether the tool execution resulted in an error.

    - `processed_at: Optional[datetime]`

      Timestamp when this result was processed.

      format: date-time

    - `session_thread_id: Optional[str]`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `class BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `type: Literal["session.thread_status_rescheduled"]`

    - `id: str`

      Unique identifier for this event.

    - `agent_name: str`

      Name of the agent the thread runs.

    - `processed_at: datetime`

      Timestamp of the status transition.

      format: date-time

    - `session_thread_id: str`

      Public sthr_ ID of the thread that is retrying.

  - `class BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `type: Literal["session.updated"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the update was applied.

      format: date-time

    - `agent: Optional[BetaManagedAgentsSessionAgent]`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `type: Literal["agent"]`

      - `id: str`

      - `description: Optional[str]`

      - `execution_identity: BetaManagedAgentsExecutionIdentity`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `class BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `type: Literal["aws_role"]`

          - `role_arn: str`

            The IAM role's ARN.

        - `class BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `type: Literal["service_account"]`

      - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

        - `type: Literal["url"]`

        - `name: str`

        - `url: str`

      - `model: BetaManagedAgentsModelConfig`

        Model identifier and configuration.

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

          - `str`

        - `effort: Optional[Effort]`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `class BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `type: Literal["low"]`

          - `class BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `type: Literal["medium"]`

          - `class BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `type: Literal["high"]`

          - `class BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `type: Literal["xhigh"]`

          - `class BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `type: Literal["max"]`

        - `inference_geo: Optional[str]`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `speed: Optional[Literal["standard", "fast"]]`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `"standard"`

          - `"fast"`

      - `multiagent: Optional[BetaManagedAgentsSessionMultiagent]`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `class BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `type: Literal["coordinator"]`

          - `agents: List[Agent]`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `class BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `type: Literal["agent"]`

              - `id: str`

              - `description: Optional[str]`

              - `execution_identity: BetaManagedAgentsExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `type: Literal["url"]`

                - `name: str`

                - `url: str`

              - `model: BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `name: str`

              - `skills: List[Skill]`

                - `class BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `type: Literal["anthropic"]`

                  - `skill_id: str`

                  - `version: str`

                - `class BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `type: Literal["custom"]`

                  - `skill_id: str`

                  - `version: str`

              - `system: Optional[str]`

              - `tools: List[Tool]`

                - `class BetaManagedAgentsAgentToolset20260401`

                  - `type: Literal["agent_toolset_20260401"]`

                  - `configs: List[BetaManagedAgentsAgentToolConfig]`

                    - `class BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `type: Literal["bash"]`

                      - `enabled: bool`

                      - `name: Literal["bash"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `type: Literal["always_allow"]`

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `type: Literal["always_ask"]`

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `type: Literal["auto"]`

                    - `class BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `type: Literal["edit"]`

                      - `enabled: bool`

                      - `name: Literal["edit"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `type: Literal["read"]`

                      - `enabled: bool`

                      - `name: Literal["read"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `type: Literal["write"]`

                      - `enabled: bool`

                      - `name: Literal["write"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `type: Literal["glob"]`

                      - `enabled: bool`

                      - `name: Literal["glob"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `type: Literal["grep"]`

                      - `enabled: bool`

                      - `name: Literal["grep"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `class BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `type: Literal["web_fetch"]`

                      - `enabled: bool`

                      - `name: Literal["web_fetch"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `url_sources: Optional[BetaManagedAgentsWebFetchURLSources]`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `client_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `type: Literal["all"]`

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `type: Literal["none"]`

                          - `class BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `type: Literal["only"]`

                            - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `type: Literal["tool_reference"]`

                                Must be "tool_reference".

                              - `name: str`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `class BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `type: Literal["except"]`

                            - `tools: List[BetaManagedAgentsWebFetchURLSourceToolReference]`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `type: Literal["tool_reference"]`

                                Must be "tool_reference".

                              - `name: str`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `server_tool_results: Optional[BetaManagedAgentsWebFetchURLSourceToolFilter]`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `user_input: Optional[BetaManagedAgentsWebFetchURLSourceUserInput]`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `class BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `class BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `allowed_domains: Optional[List[str]]`

                      - `blocked_domains: Optional[List[str]]`

                      - `max_content_tokens: Optional[int]`

                        format: int32

                    - `class BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `type: Literal["web_search"]`

                      - `enabled: bool`

                      - `name: Literal["web_search"]`

                      - `permission_policy: PermissionPolicy`

                        Permission policy for tool execution.

                        - `class BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `class BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `class BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `allowed_domains: Optional[List[str]]`

                      - `blocked_domains: Optional[List[str]]`

                      - `user_location: Optional[BetaManagedAgentsUserLocation]`

                        Approximate user location for search result localization.

                        - `type: Literal["approximate"]`

                          Location precision. Only "approximate" is supported.

                        - `city: Optional[str]`

                          City name.

                          minLength: 1, maxLength: 255

                        - `country: Optional[str]`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `region: Optional[str]`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `timezone: Optional[str]`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `default_config: BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `enabled: bool`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `class BetaManagedAgentsMCPToolset`

                  - `type: Literal["mcp_toolset"]`

                  - `configs: List[BetaManagedAgentsMCPToolConfig]`

                    - `enabled: bool`

                    - `name: str`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `default_config: BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `enabled: bool`

                    - `permission_policy: PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `mcp_server_name: str`

                - `class BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `type: Literal["custom"]`

                  - `description: str`

                  - `input_schema: BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `type: Literal["object"]`

                    - `properties: Optional[Dict[str, object]]`

                    - `required: Optional[List[str]]`

                  - `name: str`

                  - `permission_policy: Optional[PermissionPolicy]`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `version: int`

                format: int32

            - `class BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `type: Literal["advisor"]`

              - `model: str`

                The advisor model id.

        - `class BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `type: Literal["multiagent_20261001"]`

          - `advisor: BetaManagedAgentsMultiagentAdvisor`

            Whether the session's primary thread can consult an advisor model.

            - `class BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `type: Literal["enabled"]`

              - `model: str`

                The advisor model id.

            - `class BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `type: Literal["disabled"]`

          - `subagents: BetaManagedAgentsSessionMultiagentSubagents`

            Whether the agent can spawn session threads.

            - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `type: Literal["enabled"]`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `type: Literal["enabled"]`

                - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `type: Literal["disabled"]`

              - `predefined_agents: List[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `type: Literal["agent"]`

                - `id: str`

                - `description: Optional[str]`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: str`

                - `skills: List[Skill]`

                - `system: Optional[str]`

                - `tools: List[Tool]`

                - `version: int`

                  format: int32

            - `class BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `type: Literal["disabled"]`

          - `workflows: BetaManagedAgentsSessionMultiagentWorkflows`

            Whether the agent can start workflow runs.

            - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `type: Literal["enabled"]`

              - `inline_agents: BetaManagedAgentsMultiagentInlineAgents`

                Whether a run's plan can define inline agents, which are not saved.

              - `predefined_agents: List[BetaManagedAgentsSessionThreadAgent]`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `type: Literal["agent"]`

                - `id: str`

                - `description: Optional[str]`

                - `execution_identity: BetaManagedAgentsExecutionIdentity`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `mcp_servers: List[BetaManagedAgentsMCPServerURLDefinition]`

                - `model: BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `name: str`

                - `skills: List[Skill]`

                - `system: Optional[str]`

                - `tools: List[Tool]`

                - `version: int`

                  format: int32

            - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `type: Literal["disabled"]`

      - `name: str`

      - `skills: List[Skill]`

        - `class BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `class BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `system: Optional[str]`

      - `tools: List[Tool]`

        - `class BetaManagedAgentsAgentToolset20260401`

        - `class BetaManagedAgentsMCPToolset`

        - `class BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `version: int`

        format: int32

    - `budget: Optional[BetaManagedAgentsBudgetLimit]`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `type: Literal["limit"]`

      - `max_list_cost: BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `amount: str`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `currency: BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `metadata: Optional[Dict[str, str]]`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `title: Optional[str]`

      The session's new title. Present only when the update changed it.

  - `class BetaManagedAgentsStartEvent`

    Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: Literal["event_start"]`

    - `event: BetaManagedAgentsStartEventPreview`

      The previewed event's type and id. The event type determines which delta types the preview's event_delta events carry: agent.message events stream content_delta fragments; agent.thinking previews are start-only — no deltas follow, and the buffered agent.thinking with the same id concludes them.

      - `class BetaManagedAgentsAgentMessagePreview`

        - `type: Literal["agent.message"]`

        - `id: str`

          The id the buffered agent.message will carry if it is emitted. Matches the event_id on this preview's event_delta events.

      - `class BetaManagedAgentsAgentThinkingPreview`

        - `type: Literal["agent.thinking"]`

        - `id: str`

          The id the buffered agent.thinking will carry if it is emitted. Start-only — no event_delta events follow.

  - `class BetaManagedAgentsDeltaEvent`

    An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `type: Literal["event_delta"]`

    - `delta: BetaManagedAgentsDeltaContent`

      One fragment of the previewed event. The delta type is named for the previewed event's field it streams into: agent.message events stream content_delta fragments, each a partial element of the content array.

      - `type: Literal["content_delta"]`

      - `content: BetaManagedAgentsTextBlock`

        A partial element of the content array at index, typed like the element itself — the same shape the buffered agent.message carries in content.

      - `index: Optional[int]`

        Which entry in the previewed event's content array this fragment lands in. Insert content as that entry when the index is new; append to the existing entry otherwise.

    - `event_id: str`

      The id of the event being previewed. Matches event.id on the corresponding event_start and the buffered event that reconciles the preview.

  - `class BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `type: Literal["system.message"]`

    - `id: str`

      Unique identifier for this event.

    - `content: List[BetaManagedAgentsSystemContentBlock]`

      System content blocks. Text-only.

      - `type: Literal["text"]`

      - `text: str`

        The text content.

        minLength: 1

    - `processed_at: Optional[datetime]`

      Timestamp when this system message was processed.

      format: date-time

  - `class BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `type: Literal["session.usage"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when the snapshot was taken.

      format: date-time

    - `usage: BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `active_seconds: Optional[float]`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `cache_creation: Optional[BetaManagedAgentsCacheCreationUsage]`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `ephemeral_1h_input_tokens: Optional[int]`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `ephemeral_5m_input_tokens: Optional[int]`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `cache_read_input_tokens: Optional[int]`

        Total tokens read from prompt cache.

        format: int64

      - `input_tokens: Optional[int]`

        Total input tokens consumed across all turns.

        format: int64

      - `list_cost: Optional[BetaMonetaryAmount]`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `output_tokens: Optional[int]`

        Total output tokens generated across all turns.

        format: int64

      - `server_tool_use: Optional[BetaManagedAgentsServerToolUsage]`

        Cumulative server-executed tool usage across all turns.

        - `web_fetch_requests: Optional[int]`

          Number of server-executed web fetch requests.

          format: int32

        - `web_search_requests: Optional[int]`

          Number of server-executed web search requests.

          format: int32

    - `budget: Optional[BetaManagedAgentsBudgetLimit]`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `class BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `type: Literal["workflow_run.created"]`

    - `id: str`

      Unique identifier for this event.

    - `description: Optional[str]`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `name: str`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `phases: List[BetaManagedAgentsWorkflowRunPhase]`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `id: str`

        Unique identifier for the phase.

      - `description: Optional[str]`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `name: str`

        Name that the agent gave the phase, passed on as written.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `type: Literal["workflow_run.status_ended"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `result: BetaManagedAgentsWorkflowRunResult`

      How the run ended.

      - `class BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `type: Literal["completed"]`

      - `class BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `type: Literal["error"]`

        - `error: BetaManagedAgentsWorkflowRunErrorObject`

          Why the run did not finish.

          - `class BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `type: Literal["timeout_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `type: Literal["program_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `type: Literal["unknown_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `type: Literal["thread_limit_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `class BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `type: Literal["max_workflow_runs_error"]`

            - `message: str`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `class BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `type: Literal["stopped"]`

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `type: Literal["workflow_run.phase_started"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: str`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `type: Literal["workflow_run.phase_ended"]`

    - `id: str`

      Unique identifier for this event.

    - `phase_started_id: str`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `workflow_run_phase_id: str`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `class BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `type: Literal["workflow_run.status_running"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `type: Literal["workflow_run.status_idle"]`

    - `id: str`

      Unique identifier for this event.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: str`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `class BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `type: Literal["workflow_run.error"]`

    - `id: str`

      Unique identifier for this event.

    - `error: BetaManagedAgentsWorkflowRunErrorObject`

      Why the run did not finish, or was not created.

    - `processed_at: datetime`

      Timestamp when this event was processed.

      format: date-time

    - `workflow_run_id: Optional[str]`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

#### Example

```python
import os
from anthropic import Anthropic

client = Anthropic(
    api_key=os.environ.get(
        "ANTHROPIC_API_KEY"
    ),  # This is the default and can be omitted
)
for event in client.beta.sessions.threads.events.stream(
    thread_id="sthr_011CZkZVWa6oJjw1rgXZpnBt",
    session_id="sesn_011CZkZAtmR3yMPDzynEDxu7",
):
    print(event)
```

##### Response (200)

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
