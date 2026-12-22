---
title: Create Session
url: https://platform.claude.com/docs/en/api/csharp/beta/sessions/create
---

# Create Session

See the [Amazon Bedrock version](/docs/en/api/csharp/beta/bedrock/sessions/create.md) of this page.

`BetaManagedAgentsSession Beta.Sessions.Create(parameters, cancellationToken = default)`

**POST** `/v1/sessions`

Create Session

## Parameters

- `SessionCreateParams parameters`

  - `required Agent agent`

    Agent identifier. Accepts the `agent` ID string, which pins the latest version for the session, or an `agent` object with both id and version specified.

    - `string`

    - `class BetaManagedAgentsAgentParams`

      Specification for an Agent. Provide a specific `version` or use the short-form `agent="agent_id"` for the most recent version

      - `JsonElement Type = "agent"`

      - `required string ID`

        The `agent` ID.

        minLength: 1, maxLength: 128

      - `int Version`

        The specific `agent` version to use. Omit to use the latest version. Must be at least 1 if specified.

        format: int32

    - `class BetaManagedAgentsAgentWithOverridesParams`

      Reference to an `agent` plus optional configuration overrides. Each provided field replaces the agent's value for the caller's use; the agent resource is unchanged.

      - `JsonElement Type = "agent_with_overrides"`

      - `required string ID`

        The `agent` ID.

        minLength: 1, maxLength: 128

      - `IReadOnlyList<BetaManagedAgentsUrlMcpServerParams> McpServers`

        Replacement MCP server list. Full replacement: the provided array becomes the MCP servers. Send an empty array to clear; omit to preserve the agent's servers.

        - `JsonElement Type = "url"`

        - `required string Name`

          Unique name for this server, referenced by mcp_toolset configurations. 1-255 characters.

          minLength: 1, maxLength: 255

        - `required string Url`

          Endpoint URL for the MCP server.

          maxLength: 2048

      - `Model Model`

        Replacement model. Accepts the model string, e.g. `claude-opus-5-5`, or a `model_config` object. Omit to use the agent's model.

        - `enum BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `ClaudeOpus5_6("claude-opus-5-6")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `ClaudeSonnet5_6("claude-sonnet-5-6")`

            Efficient model for coding and agents

          - `ClaudeFable5_2("claude-fable-5-2")`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `ClaudeHaiku5_5("claude-haiku-5-5")`

            Fastest model for high-volume, real-time tasks

          - `ClaudeSonnet5_5("claude-sonnet-5-5")`

            Efficient model for coding and agents

          - `ClaudeOpus5_5("claude-opus-5-5")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `ClaudeFable5_1("claude-fable-5-1")`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `ClaudeSonnet5("claude-sonnet-5")`

            Efficient model for coding and agents

          - `ClaudeFable5("claude-fable-5")`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `ClaudeOpus5("claude-opus-5")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_8("claude-opus-4-8")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_7("claude-opus-4-7")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_6("claude-opus-4-6")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeSonnet4_6("claude-sonnet-4-6")`

            Best combination of speed and intelligence

          - `ClaudeHaiku4_5("claude-haiku-4-5")`

          - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

          - `ClaudeOpus4_5("claude-opus-4-5")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `class BetaManagedAgentsModelConfigParams`

          An object that defines additional configuration control over model use

          - `required BetaManagedAgentsModel ID`

            The model that will power your agent.

            See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

            - `ClaudeOpus5_6("claude-opus-5-6")`

              Powerful intelligence for coding, knowledge work, and long-running agents

            - `ClaudeSonnet5_6("claude-sonnet-5-6")`

              Efficient model for coding and agents

            - `ClaudeFable5_2("claude-fable-5-2")`

              Built for the most ambitious work in coding, enterprise workflows, and the sciences

            - `ClaudeHaiku5_5("claude-haiku-5-5")`

              Fastest model for high-volume, real-time tasks

            - `ClaudeSonnet5_5("claude-sonnet-5-5")`

              Efficient model for coding and agents

            - `ClaudeOpus5_5("claude-opus-5-5")`

              Powerful intelligence for coding, knowledge work, and long-running agents

            - `ClaudeFable5_1("claude-fable-5-1")`

              Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

            - `ClaudeSonnet5("claude-sonnet-5")`

              Efficient model for coding and agents

            - `ClaudeFable5("claude-fable-5")`

              Next generation of intelligence for the hardest knowledge work and coding problems

            - `ClaudeOpus5("claude-opus-5")`

              Powerful intelligence for long-running agents and coding

            - `ClaudeOpus4_8("claude-opus-4-8")`

              Powerful intelligence for long-running agents and coding

            - `ClaudeOpus4_7("claude-opus-4-7")`

              Powerful intelligence for long-running agents and coding

            - `ClaudeOpus4_6("claude-opus-4-6")`

              Powerful intelligence for long-running agents and coding

            - `ClaudeSonnet4_6("claude-sonnet-4-6")`

              Best combination of speed and intelligence

            - `ClaudeHaiku4_5("claude-haiku-4-5")`

            - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

            - `ClaudeOpus4_5("claude-opus-4-5")`

              **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

              Powerful intelligence for long-running agents and coding

            - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

              **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

              Powerful intelligence for long-running agents and coding

          - `BetaManagedAgentsModelConfigParamsEffort? Effort`

            How hard Claude works on each inference call. Accepts a bare level string (`"high"`) or `{"type": "high"}`. On create, omitting it resolves the per-model default; on update, omitting it leaves the stored value unchanged.

            - `enum BetaManagedAgentsEffortLevel`

              How hard Claude works on each turn. Higher levels favor reasoning depth over latency. Not all models accept every level; invalid combinations are rejected at create time.

              - `Low("low")`

                Low effort. Favors latency over reasoning depth.

              - `Medium("medium")`

                Medium effort. Balances latency and reasoning depth.

              - `High("high")`

                High effort. Favors reasoning depth.

              - `Xhigh("xhigh")`

                Extra-high effort. Not all models accept this level.

              - `Max("max")`

                Maximum effort. Favors reasoning depth over latency.

            - `class BetaManagedAgentsEffortLow`

              Low effort. Favors latency over reasoning depth.

              - `JsonElement Type = "low"`

            - `class BetaManagedAgentsEffortMedium`

              Medium effort. Balances latency and reasoning depth.

              - `JsonElement Type = "medium"`

            - `class BetaManagedAgentsEffortHigh`

              High effort. Favors reasoning depth.

              - `JsonElement Type = "high"`

            - `class BetaManagedAgentsEffortXhigh`

              Extra-high effort. Not all models accept this level.

              - `JsonElement Type = "xhigh"`

            - `class BetaManagedAgentsEffortMax`

              Maximum effort. Favors reasoning depth over latency.

              - `JsonElement Type = "max"`

          - `string? InferenceGeo`

            Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo. On update, `model` is whole-object replacement — omitting inference_geo clears it.

          - `BetaManagedAgentsModelConfigParamsSpeed? Speed`

            Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

            - `Standard("standard")`

            - `Fast("fast")`

      - `IReadOnlyList<BetaManagedAgentsSkillParams> Skills`

        Replacement skill list. Full replacement: the provided array becomes the skills. Send an empty array to clear; omit to preserve the agent's skills.

        - `class BetaManagedAgentsAnthropicSkillParams`

          An Anthropic-managed skill.

          - `JsonElement Type = "anthropic"`

          - `required string SkillID`

            Identifier of the Anthropic skill (e.g., "xlsx").

            minLength: 1, maxLength: 64

          - `string? Version`

            Version to pin. Defaults to latest if omitted.

            minLength: 1, maxLength: 64

        - `class BetaManagedAgentsCustomSkillParams`

          A user-created custom skill.

          - `JsonElement Type = "custom"`

          - `required string SkillID`

            Tagged ID of the custom skill (e.g., "skill_01XJ5...").

            minLength: 1, maxLength: 64

          - `string? Version`

            Version to pin. Defaults to latest if omitted.

            minLength: 1, maxLength: 64

      - `string? System`

        Replacement system prompt. Up to 100,000 characters. Set to null to clear the agent's system prompt; omit to preserve it.

        maxLength: 100000

      - `IReadOnlyList<Tool> Tools`

        Replacement tool list. Full replacement: the provided array becomes the tool configuration. Send an empty array to clear; omit to preserve the agent's tools.

        - `class BetaManagedAgentsAgentToolset20260401Params`

          Configuration for built-in agent tools. Use this to enable or disable groups of tools available to the agent.

          - `JsonElement Type = "agent_toolset_20260401"`

          - `IReadOnlyList<BetaManagedAgentsAgentToolConfigParams> Configs`

            Per-tool configuration overrides.

            - `class BetaManagedAgentsBashToolConfigParams`

              Configuration override for the bash tool.

              - `Type Type`

              - `JsonElement Name = "bash"`

                Must be "bash".

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `BetaManagedAgentsBashToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                  - `JsonElement Type = "always_allow"`

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                  - `JsonElement Type = "always_ask"`

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `JsonElement Type = "auto"`

            - `class BetaManagedAgentsEditToolConfigParams`

              Configuration override for the edit tool.

              - `BetaManagedAgentsEditToolConfigParamsType Type`

              - `JsonElement Name = "edit"`

                Must be "edit".

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `BetaManagedAgentsEditToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsReadToolConfigParams`

              Configuration override for the read tool.

              - `BetaManagedAgentsReadToolConfigParamsType Type`

              - `JsonElement Name = "read"`

                Must be "read".

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `BetaManagedAgentsReadToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWriteToolConfigParams`

              Configuration override for the write tool.

              - `BetaManagedAgentsWriteToolConfigParamsType Type`

              - `JsonElement Name = "write"`

                Must be "write".

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `BetaManagedAgentsWriteToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGlobToolConfigParams`

              Configuration override for the glob tool.

              - `BetaManagedAgentsGlobToolConfigParamsType Type`

              - `JsonElement Name = "glob"`

                Must be "glob".

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `BetaManagedAgentsGlobToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsGrepToolConfigParams`

              Configuration override for the grep tool.

              - `BetaManagedAgentsGrepToolConfigParamsType Type`

              - `JsonElement Name = "grep"`

                Must be "grep".

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `BetaManagedAgentsGrepToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `class BetaManagedAgentsWebFetchToolConfigParams`

              Configuration override for the web_fetch tool.

              - `BetaManagedAgentsWebFetchToolConfigParamsType Type`

              - `JsonElement Name = "web_fetch"`

                Must be "web_fetch".

              - `IReadOnlyList<string> AllowedDomains`

                Only fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

              - `IReadOnlyList<string> BlockedDomains`

                Never fetch URLs whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme, port, or path). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `int? MaxContentTokens`

                Maximum number of tokens of fetched text content to include in context per call. Does not apply to binary content such as PDFs.

                format: int32

              - `BetaManagedAgentsWebFetchToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `BetaManagedAgentsWebFetchUrlSourcesParams? UrlSources`

                Which sources contribute URLs the tool may fetch. Omit to allow every source.

                - `BetaManagedAgentsWebFetchUrlSourceToolFilterParams? ClientToolResults`

                  Which custom tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be a custom tool in the same tools array.

                  - `enum BetaManagedAgentsWebFetchUrlSourceShorthand`

                    String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

                    - `All("all")`

                    - `None("none")`

                  - `class BetaManagedAgentsWebFetchUrlSourceToolFilter: union`

                    Which tools' results contribute URLs that may be fetched.

                    - `class BetaManagedAgentsWebFetchUrlSourceAll`

                      Every URL from this source may be fetched. This is the default.

                      - `JsonElement Type = "all"`

                    - `class BetaManagedAgentsWebFetchUrlSourceNone`

                      This source contributes no URLs that may be fetched.

                      - `JsonElement Type = "none"`

                    - `class BetaManagedAgentsWebFetchUrlSourceOnly`

                      Only the named tools' results contribute URLs that may be fetched.

                      - `JsonElement Type = "only"`

                      - `required IReadOnlyList<BetaManagedAgentsWebFetchUrlSourceToolReference> Tools`

                        The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                        - `JsonElement Type = "tool_reference"`

                          Must be "tool_reference".

                        - `required string Name`

                          Name of the tool. Compared exactly, so upper and lower case letters are different.

                          minLength: 1, maxLength: 128

                    - `class BetaManagedAgentsWebFetchUrlSourceExcept`

                      Every tool's results contribute URLs that may be fetched, except the named tools' results.

                      - `JsonElement Type = "except"`

                      - `required IReadOnlyList<BetaManagedAgentsWebFetchUrlSourceToolReference> Tools`

                        The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                        - `JsonElement Type = "tool_reference"`

                          Must be "tool_reference".

                        - `required string Name`

                          Name of the tool. Compared exactly, so upper and lower case letters are different.

                          minLength: 1, maxLength: 128

                - `BetaManagedAgentsWebFetchUrlSourceToolFilterParams? ServerToolResults`

                  Which of the web_search and web_fetch tools' results contribute URLs that may be fetched: "all" (the default), "none", or an only or except list. Each name in a list must be "web_search" or "web_fetch".

                - `BetaManagedAgentsWebFetchUrlSourceUserInputParams? UserInput`

                  Whether URLs in the text of user messages may be fetched: "all" (the default) or "none".

                  - `enum BetaManagedAgentsWebFetchUrlSourceShorthand`

                    String form of a url_sources value that has no field other than its type: "all" means {"type": "all"} and "none" means {"type": "none"}.

                  - `class BetaManagedAgentsWebFetchUrlSourceUserInput: union`

                    Whether URLs in the text of user messages may be fetched.

                    - `class BetaManagedAgentsWebFetchUrlSourceAll`

                      Every URL from this source may be fetched. This is the default.

                    - `class BetaManagedAgentsWebFetchUrlSourceNone`

                      This source contributes no URLs that may be fetched.

            - `class BetaManagedAgentsWebSearchToolConfigParams`

              Configuration override for the web_search tool.

              - `BetaManagedAgentsWebSearchToolConfigParamsType Type`

              - `JsonElement Name = "web_search"`

                Must be "web_search".

              - `IReadOnlyList<string> AllowedDomains`

                Only return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "docs.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with blocked_domains.

              - `IReadOnlyList<string> BlockedDomains`

                Never return search results whose host is one of these domains or a subdomain of one. Each entry is a plain hostname like "ads.example.com" (no scheme or port; an optional path suffix is accepted). At most 64 entries; an empty list is rejected (omit the field instead). Cannot be combined with allowed_domains.

              - `bool? Enabled`

                Whether this tool is enabled and available to Claude. Overrides the default_config setting.

              - `BetaManagedAgentsWebSearchToolConfigParamsPermissionPolicy? PermissionPolicy`

                Permission policy for this tool. Controls whether tool calls are auto-approved or require confirmation.

                - `class BetaManagedAgentsAlwaysAllowPolicy`

                  Tool calls are automatically approved without user confirmation.

                - `class BetaManagedAgentsAlwaysAskPolicy`

                  Tool calls require user confirmation before execution.

                - `class BetaManagedAgentsAutoPolicy`

                  The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `BetaManagedAgentsUserLocation? UserLocation`

                Approximate user location for search result localization.

                - `JsonElement Type = "approximate"`

                  Location precision. Only "approximate" is supported.

                - `string? City`

                  City name.

                  minLength: 1, maxLength: 255

                - `string? Country`

                  Two-letter ISO 3166-1 country code, uppercase.

                  pattern: ^[A-Z]{2}$

                - `string? Region`

                  Region or state name.

                  minLength: 1, maxLength: 255

                - `string? Timezone`

                  IANA timezone identifier, e.g. "America/Los_Angeles".

                  minLength: 1, maxLength: 255

          - `BetaManagedAgentsAgentToolsetDefaultConfigParams? DefaultConfig`

            Default configuration applied to all tools in this set.

            - `bool? Enabled`

              Whether tools are enabled and available to Claude by default. Defaults to true if not specified.

            - `BetaManagedAgentsAgentToolsetDefaultConfigParamsPermissionPolicy? PermissionPolicy`

              Default permission policy for tools. Controls whether tool calls are auto-approved or require confirmation.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsMcpToolsetParams`

          Configuration for tools from an MCP server defined in `mcp_servers`.

          - `JsonElement Type = "mcp_toolset"`

          - `required string McpServerName`

            Name of the MCP server. Must match a server name from the mcp_servers array. 1-255 characters.

            minLength: 1, maxLength: 255

          - `IReadOnlyList<BetaManagedAgentsMcpToolConfigParams> Configs`

            Per-tool configuration overrides.

            - `required string Name`

              Name of the MCP tool to configure. 1-128 characters.

              minLength: 1, maxLength: 128

            - `bool? Enabled`

              Whether this tool is enabled. Overrides the `default_config` setting.

            - `BetaManagedAgentsMcpToolConfigParamsPermissionPolicy? PermissionPolicy`

              Permission policy for this tool. Overrides the `default_config` setting.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

          - `BetaManagedAgentsMcpToolsetDefaultConfigParams? DefaultConfig`

            Default configuration for all tools from this server.

            - `bool? Enabled`

              Whether tools are enabled by default. Defaults to true if not specified.

            - `BetaManagedAgentsMcpToolsetDefaultConfigParamsPermissionPolicy? PermissionPolicy`

              Default permission policy for tools from this server.

              - `class BetaManagedAgentsAlwaysAllowPolicy`

                Tool calls are automatically approved without user confirmation.

              - `class BetaManagedAgentsAlwaysAskPolicy`

                Tool calls require user confirmation before execution.

              - `class BetaManagedAgentsAutoPolicy`

                The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

        - `class BetaManagedAgentsCustomToolParams`

          A custom tool that the API client runs rather than the agent. Calls reach the client as `agent.custom_tool_use` events, and each event says what the client does next. The tool's `permission_policy` sets how the server decides each call: it allows the call (`always_allow`), asks for a `user.tool_confirmation` first (`always_ask`), or judges each call and can allow it, ask or refuse it (`auto`).

          - `JsonElement Type = "custom"`

          - `required string Description`

            Description of what the tool does, shown to the agent to help it decide when to use the tool.

            minLength: 1

          - `required BetaManagedAgentsCustomToolInputSchema InputSchema`

            JSON Schema defining the expected input parameters for the tool.

            - `JsonElement Type = "object"`

            - `IReadOnlyDictionary<string, JsonElement>? Properties`

            - `IReadOnlyList<string>? Required`

          - `required string Name`

            Unique name for the tool. 1-128 characters; letters, digits, underscores, and hyphens.

            minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

          - `BetaManagedAgentsCustomToolParamsPermissionPolicy? PermissionPolicy`

            Permission policy for this tool, evaluated by the server for each call. The decision is in `evaluated_permission` on the call's `agent.custom_tool_use` event. On allow the client runs the tool and sends `user.custom_tool_result`. On ask the client first answers with `user.tool_confirmation` naming the event id and, if it allowed the call, runs the tool and sends `user.custom_tool_result` for the same id. On deny the client does not run the tool: the server closes the call with an error result itself, any result the client sends for that id has no effect, and the agent continues. Defaults to always_allow.

            - `class BetaManagedAgentsAlwaysAllowPolicy`

              Tool calls are automatically approved without user confirmation.

            - `class BetaManagedAgentsAlwaysAskPolicy`

              Tool calls require user confirmation before execution.

            - `class BetaManagedAgentsAutoPolicy`

              The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

      - `int Version`

        The specific `agent` version to use. Omit to use the latest version.

        format: int32

  - `required string environmentID`

    ID of the `environment` defining the container configuration for this session.

    minLength: 1, maxLength: 128

  - `BetaManagedAgentsSessionAsyncToolsParams asyncTools`

    Whether the agent can keep working and respond to messages while its tool calls run. Defaults to disabled. Supported on select models; with `enabled`, session creation fails with an error if the model does not support async tools.

  - `BetaManagedAgentsBudgetLimit budget`

    Enforced spend ceiling for the session. Omit to create an uncapped session. Every model the session can run — the agent's model and each callable agent's model — must have a public list price, or the request is rejected with reason `model_not_budgetable`.

  - `IReadOnlyList<InitialEvent> initialEvents`

    Initial events to send to the `session` at creation, processed in order. Supports `user.message` and `user.define_outcome` events. Maximum 50 events.

    - `class BetaManagedAgentsUserMessageEventParams`

      Parameters for sending a user message to the session.

      - `JsonElement Type = "user.message"`

      - `required IReadOnlyList<BetaManagedAgentsUserMessageEventParamsContent> Content`

        Array of content blocks for the user message.

        - `class BetaManagedAgentsTextBlock`

          Regular text content.

          - `JsonElement Type = "text"`

          - `required string Text`

            The text content.

            minLength: 1

        - `class BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

          - `JsonElement Type = "image"`

          - `required BetaManagedAgentsImageBlockSource Source`

            The source of the image data.

            - `class BetaManagedAgentsBase64ImageSource`

              Base64-encoded image data.

              - `JsonElement Type = "base64"`

              - `required string Data`

                Base64-encoded image data.

                minLength: 1

              - `required string MediaType`

                MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

                minLength: 1

            - `class BetaManagedAgentsUrlImageSource`

              Image referenced by URL.

              - `JsonElement Type = "url"`

              - `required string Url`

                URL of the image to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileImageSource`

              Image referenced by file ID.

              - `JsonElement Type = "file"`

              - `required string FileID`

                ID of a previously uploaded file.

                minLength: 1

        - `class BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

          - `JsonElement Type = "document"`

          - `required Source Source`

            The source of the document data.

            - `class BetaManagedAgentsBase64DocumentSource`

              Base64-encoded document data.

              - `JsonElement Type = "base64"`

              - `required string Data`

                Base64-encoded document data.

                minLength: 1

              - `required string MediaType`

                MIME type of the document (e.g., "application/pdf").

                minLength: 1

            - `class BetaManagedAgentsPlainTextDocumentSource`

              Plain text document content.

              - `JsonElement Type = "text"`

              - `required string Data`

                The plain text content.

                minLength: 1

              - `JsonElement MediaType = "text/plain"`

                MIME type of the text content. Must be "text/plain".

            - `class BetaManagedAgentsUrlDocumentSource`

              Document referenced by URL.

              - `JsonElement Type = "url"`

              - `required string Url`

                URL of the document to fetch.

                minLength: 1

            - `class BetaManagedAgentsFileDocumentSource`

              Document referenced by file ID.

              - `JsonElement Type = "file"`

              - `required string FileID`

                ID of a previously uploaded file.

                minLength: 1

          - `string? Context`

            Additional context about the document for the model.

          - `string? Title`

            The title of the document.

        - `class BetaManagedAgentsRedactedBlock`

          Placeholder for content withheld by Anthropic model policy.

          - `JsonElement Type = "redacted"`

    - `class BetaManagedAgentsUserDefineOutcomeEventParams`

      Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

      - `JsonElement Type = "user.define_outcome"`

      - `required string Description`

        What the agent should produce. This is the task specification.

      - `required BetaManagedAgentsUserDefineOutcomeEventParamsRubric Rubric`

        How to grade the outcome. Text or file reference.

        - `class BetaManagedAgentsFileRubricParams`

          Rubric referenced by a file uploaded via the Files API.

          - `JsonElement Type = "file"`

          - `required string FileID`

            ID of the rubric file.

        - `class BetaManagedAgentsTextRubricParams`

          Rubric content provided inline as text.

          - `JsonElement Type = "text"`

          - `required string Content`

            Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

            maxLength: 262144

      - `int? MaxIterations`

        Eval→revision cycles before giving up. Default 3, max 20.

        format: int32

  - `IReadOnlyDictionary<string, string> metadata`

    Arbitrary key-value metadata attached to the session. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `IReadOnlyList<Resource> resources`

    Resources (e.g. repositories, files) to mount into the session's container.

    - `class BetaManagedAgentsGitHubRepositoryResourceParams`

      Mount a GitHub repository into the session's container.

      - `JsonElement Type = "github_repository"`

      - `required string Url`

        Github URL of the repository

        minLength: 1, maxLength: 2048

      - `string AuthorizationToken`

        GitHub authorization token used to clone the repository. Required for private repositories; optional for public ones.

        minLength: 1, maxLength: 4096

      - `Checkout? Checkout`

        Branch or commit to check out. Defaults to the repository's default branch.

        - `class BetaManagedAgentsBranchCheckout`

          - `JsonElement Type = "branch"`

          - `required string Name`

            Branch name to check out.

            minLength: 1, maxLength: 255

        - `class BetaManagedAgentsCommitCheckout`

          - `JsonElement Type = "commit"`

          - `required string Sha`

            Full commit SHA to check out.

            minLength: 7, maxLength: 64, pattern: ^[0-9a-fA-F]+$

      - `string? MountPath`

        Mount path in the container. Defaults to `/workspace/<repo-name>`.

        minLength: 1, maxLength: 4096

    - `class BetaManagedAgentsFileResourceParams`

      Mount a file uploaded via the Files API into the session.

      - `JsonElement Type = "file"`

      - `required string FileID`

        ID of a previously uploaded file.

        minLength: 1, maxLength: 128

      - `string? MountPath`

        Mount path in the container. Defaults to `/mnt/session/uploads/<file_id>`.

        minLength: 1, maxLength: 4096

    - `class BetaManagedAgentsMemoryStoreResourceParam`

      Parameters for attaching a memory store to an agent session.

      - `JsonElement Type = "memory_store"`

      - `required string MemoryStoreID`

        The memory store ID (memstore_...). Must belong to the caller's organization and workspace.

        pattern: ^memstore_[a-zA-Z0-9_]+$

      - `Access? Access`

        Access mode for the mounted store. Defaults to read_write. read_only mounts the store as a read-only filesystem.

        - `ReadWrite("read_write")`

        - `ReadOnly("read_only")`

      - `string? Instructions`

        Per-attachment guidance for the agent on how to use this store. Rendered into the memory section of the system prompt. Max 4096 chars.

        maxLength: 4096

  - `string? title`

    Human-readable session title.

    maxLength: 500

  - `IReadOnlyList<string> vaultIds`

    Vault IDs for stored credentials the agent can use during the session.

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `McpClient2026_11_21("mcp-client-2026-11-21")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `ThinkingDisplayTitles2026_12_01("thinking-display-titles-2026-12-01")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `Resumption2026_10_08("resumption-2026-10-08")`

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

## Returns

- `class BetaManagedAgentsSession`

  A Managed Agents `session`.

  - `JsonElement Type = "session"`

  - `required string ID`

  - `required BetaManagedAgentsSessionAgent Agent`

    Resolved `agent` definition for a `session`. Snapshot of the `agent` at `session` creation time.

    - `JsonElement Type = "agent"`

    - `required string ID`

    - `required string? Description`

    - `required BetaManagedAgentsExecutionIdentity ExecutionIdentity`

      Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

      - `class BetaManagedAgentsAwsRoleExecutionIdentity`

        An AWS IAM role principal as returned in API responses.

        - `JsonElement Type = "aws_role"`

        - `required string RoleArn`

          The IAM role's ARN.

      - `class BetaManagedAgentsServiceAccountExecutionIdentity`

        The Anthropic-managed service account as returned in API responses.

        - `JsonElement Type = "service_account"`

    - `required IReadOnlyList<BetaManagedAgentsMcpServerUrlDefinition> McpServers`

      - `JsonElement Type = "url"`

      - `required string Name`

      - `required string Url`

    - `required BetaManagedAgentsModelConfig Model`

      Model identifier and configuration.

      - `required BetaManagedAgentsModel ID`

        The model that will power your agent.

        See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `ClaudeOpus5_6("claude-opus-5-6")`

          Powerful intelligence for coding, knowledge work, and long-running agents

        - `ClaudeSonnet5_6("claude-sonnet-5-6")`

          Efficient model for coding and agents

        - `ClaudeFable5_2("claude-fable-5-2")`

          Built for the most ambitious work in coding, enterprise workflows, and the sciences

        - `ClaudeHaiku5_5("claude-haiku-5-5")`

          Fastest model for high-volume, real-time tasks

        - `ClaudeSonnet5_5("claude-sonnet-5-5")`

          Efficient model for coding and agents

        - `ClaudeOpus5_5("claude-opus-5-5")`

          Powerful intelligence for coding, knowledge work, and long-running agents

        - `ClaudeFable5_1("claude-fable-5-1")`

          Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

        - `ClaudeSonnet5("claude-sonnet-5")`

          Efficient model for coding and agents

        - `ClaudeFable5("claude-fable-5")`

          Next generation of intelligence for the hardest knowledge work and coding problems

        - `ClaudeOpus5("claude-opus-5")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_8("claude-opus-4-8")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_7("claude-opus-4-7")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_6("claude-opus-4-6")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeSonnet4_6("claude-sonnet-4-6")`

          Best combination of speed and intelligence

        - `ClaudeHaiku4_5("claude-haiku-4-5")`

        - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

        - `ClaudeOpus4_5("claude-opus-4-5")`

          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

          Powerful intelligence for long-running agents and coding

      - `Effort Effort`

        How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

        - `class BetaManagedAgentsEffortLow`

          Low effort. Favors latency over reasoning depth.

          - `JsonElement Type = "low"`

        - `class BetaManagedAgentsEffortMedium`

          Medium effort. Balances latency and reasoning depth.

          - `JsonElement Type = "medium"`

        - `class BetaManagedAgentsEffortHigh`

          High effort. Favors reasoning depth.

          - `JsonElement Type = "high"`

        - `class BetaManagedAgentsEffortXhigh`

          Extra-high effort. Not all models accept this level.

          - `JsonElement Type = "xhigh"`

        - `class BetaManagedAgentsEffortMax`

          Maximum effort. Favors reasoning depth over latency.

          - `JsonElement Type = "max"`

      - `string InferenceGeo`

        Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

      - `Speed Speed`

        Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

        - `Standard("standard")`

        - `Fast("fast")`

    - `required BetaManagedAgentsSessionMultiagent? Multiagent`

      Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

      - `class BetaManagedAgentsSessionMultiagentCoordinator`

        Resolved coordinator topology with full agent definitions for each roster member.

        - `JsonElement Type = "coordinator"`

        - `required IReadOnlyList<BetaManagedAgentsSessionMultiagentCoordinatorAgent> Agents`

          Full `agent` definitions the coordinator may spawn as session threads.

          - `class BetaManagedAgentsSessionThreadAgent`

            Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

            - `JsonElement Type = "agent"`

            - `required string ID`

            - `required string? Description`

            - `required BetaManagedAgentsExecutionIdentity ExecutionIdentity`

              Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

            - `required IReadOnlyList<BetaManagedAgentsMcpServerUrlDefinition> McpServers`

              - `JsonElement Type = "url"`

              - `required string Name`

              - `required string Url`

            - `required BetaManagedAgentsModelConfig Model`

              Model identifier and configuration.

            - `required string Name`

            - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgentSkill> Skills`

              - `class BetaManagedAgentsAnthropicSkill`

                A resolved Anthropic-managed skill.

                - `JsonElement Type = "anthropic"`

                - `required string SkillID`

                - `required string Version`

              - `class BetaManagedAgentsCustomSkill`

                A resolved user-created custom skill.

                - `JsonElement Type = "custom"`

                - `required string SkillID`

                - `required string Version`

            - `required string? System`

            - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgentTool> Tools`

              - `class BetaManagedAgentsAgentToolset20260401`

                - `JsonElement Type = "agent_toolset_20260401"`

                - `required IReadOnlyList<BetaManagedAgentsAgentToolConfig> Configs`

                  - `class BetaManagedAgentsBashToolConfig`

                    Configuration for the bash tool.

                    - `JsonElement Type = "bash"`

                    - `required bool Enabled`

                    - `JsonElement Name = "bash"`

                    - `required BetaManagedAgentsBashToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                        - `JsonElement Type = "always_allow"`

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                        - `JsonElement Type = "always_ask"`

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                        - `JsonElement Type = "auto"`

                  - `class BetaManagedAgentsEditToolConfig`

                    Configuration for the edit tool.

                    - `JsonElement Type = "edit"`

                    - `required bool Enabled`

                    - `JsonElement Name = "edit"`

                    - `required BetaManagedAgentsEditToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `class BetaManagedAgentsReadToolConfig`

                    Configuration for the read tool.

                    - `JsonElement Type = "read"`

                    - `required bool Enabled`

                    - `JsonElement Name = "read"`

                    - `required BetaManagedAgentsReadToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `class BetaManagedAgentsWriteToolConfig`

                    Configuration for the write tool.

                    - `JsonElement Type = "write"`

                    - `required bool Enabled`

                    - `JsonElement Name = "write"`

                    - `required BetaManagedAgentsWriteToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `class BetaManagedAgentsGlobToolConfig`

                    Configuration for the glob tool.

                    - `JsonElement Type = "glob"`

                    - `required bool Enabled`

                    - `JsonElement Name = "glob"`

                    - `required BetaManagedAgentsGlobToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `class BetaManagedAgentsGrepToolConfig`

                    Configuration for the grep tool.

                    - `JsonElement Type = "grep"`

                    - `required bool Enabled`

                    - `JsonElement Name = "grep"`

                    - `required BetaManagedAgentsGrepToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `class BetaManagedAgentsWebFetchToolConfig`

                    Configuration for the web_fetch tool.

                    - `JsonElement Type = "web_fetch"`

                    - `required bool Enabled`

                    - `JsonElement Name = "web_fetch"`

                    - `required BetaManagedAgentsWebFetchToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `required BetaManagedAgentsWebFetchUrlSources? UrlSources`

                      Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                      - `required BetaManagedAgentsWebFetchUrlSourceToolFilter? ClientToolResults`

                        Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                        - `class BetaManagedAgentsWebFetchUrlSourceAll`

                          Every URL from this source may be fetched. This is the default.

                          - `JsonElement Type = "all"`

                        - `class BetaManagedAgentsWebFetchUrlSourceNone`

                          This source contributes no URLs that may be fetched.

                          - `JsonElement Type = "none"`

                        - `class BetaManagedAgentsWebFetchUrlSourceOnly`

                          Only the named tools' results contribute URLs that may be fetched.

                          - `JsonElement Type = "only"`

                          - `required IReadOnlyList<BetaManagedAgentsWebFetchUrlSourceToolReference> Tools`

                            The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                            - `JsonElement Type = "tool_reference"`

                              Must be "tool_reference".

                            - `required string Name`

                              Name of the tool. Compared exactly, so upper and lower case letters are different.

                              minLength: 1, maxLength: 128

                        - `class BetaManagedAgentsWebFetchUrlSourceExcept`

                          Every tool's results contribute URLs that may be fetched, except the named tools' results.

                          - `JsonElement Type = "except"`

                          - `required IReadOnlyList<BetaManagedAgentsWebFetchUrlSourceToolReference> Tools`

                            The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                            - `JsonElement Type = "tool_reference"`

                              Must be "tool_reference".

                            - `required string Name`

                              Name of the tool. Compared exactly, so upper and lower case letters are different.

                              minLength: 1, maxLength: 128

                      - `required BetaManagedAgentsWebFetchUrlSourceToolFilter? ServerToolResults`

                        Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                      - `required BetaManagedAgentsWebFetchUrlSourceUserInput? UserInput`

                        Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                        - `class BetaManagedAgentsWebFetchUrlSourceAll`

                          Every URL from this source may be fetched. This is the default.

                        - `class BetaManagedAgentsWebFetchUrlSourceNone`

                          This source contributes no URLs that may be fetched.

                    - `IReadOnlyList<string> AllowedDomains`

                    - `IReadOnlyList<string> BlockedDomains`

                    - `int? MaxContentTokens`

                      format: int32

                  - `class BetaManagedAgentsWebSearchToolConfig`

                    Configuration for the web_search tool.

                    - `JsonElement Type = "web_search"`

                    - `required bool Enabled`

                    - `JsonElement Name = "web_search"`

                    - `required BetaManagedAgentsWebSearchToolConfigPermissionPolicy PermissionPolicy`

                      Permission policy for tool execution.

                      - `class BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `class BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `class BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `IReadOnlyList<string> AllowedDomains`

                    - `IReadOnlyList<string> BlockedDomains`

                    - `BetaManagedAgentsUserLocation? UserLocation`

                      Approximate user location for search result localization.

                      - `JsonElement Type = "approximate"`

                        Location precision. Only "approximate" is supported.

                      - `string? City`

                        City name.

                        minLength: 1, maxLength: 255

                      - `string? Country`

                        Two-letter ISO 3166-1 country code, uppercase.

                        pattern: ^[A-Z]{2}$

                      - `string? Region`

                        Region or state name.

                        minLength: 1, maxLength: 255

                      - `string? Timezone`

                        IANA timezone identifier, e.g. "America/Los_Angeles".

                        minLength: 1, maxLength: 255

                - `required BetaManagedAgentsAgentToolsetDefaultConfig DefaultConfig`

                  Resolved default configuration for agent tools.

                  - `required bool Enabled`

                  - `required PermissionPolicy PermissionPolicy`

                    Permission policy for tool execution.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `class BetaManagedAgentsMcpToolset`

                - `JsonElement Type = "mcp_toolset"`

                - `required IReadOnlyList<BetaManagedAgentsMcpToolConfig> Configs`

                  - `required bool Enabled`

                  - `required string Name`

                  - `required BetaManagedAgentsMcpToolConfigPermissionPolicy PermissionPolicy`

                    Permission policy for tool execution.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `required BetaManagedAgentsMcpToolsetDefaultConfig DefaultConfig`

                  Resolved default configuration for all tools from an MCP server.

                  - `required bool Enabled`

                  - `required BetaManagedAgentsMcpToolsetDefaultConfigPermissionPolicy PermissionPolicy`

                    Permission policy for tool execution.

                    - `class BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `class BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `class BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `required string McpServerName`

              - `class BetaManagedAgentsCustomTool`

                A custom tool as returned in API responses.

                - `JsonElement Type = "custom"`

                - `required string Description`

                - `required BetaManagedAgentsCustomToolInputSchema InputSchema`

                  JSON Schema for custom tool input parameters.

                  - `JsonElement Type = "object"`

                  - `IReadOnlyDictionary<string, JsonElement>? Properties`

                  - `IReadOnlyList<string>? Required`

                - `required string Name`

                - `BetaManagedAgentsCustomToolPermissionPolicy PermissionPolicy`

                  Permission policy for this tool. Can be absent when none was set, which means always_allow.

                  - `class BetaManagedAgentsAlwaysAllowPolicy`

                    Tool calls are automatically approved without user confirmation.

                  - `class BetaManagedAgentsAlwaysAskPolicy`

                    Tool calls require user confirmation before execution.

                  - `class BetaManagedAgentsAutoPolicy`

                    The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

            - `required int Version`

              format: int32

          - `class BetaManagedAgentsAdvisor`

            Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

            - `JsonElement Type = "advisor"`

            - `required string Model`

              The advisor model id.

      - `class BetaManagedAgentsSessionMultiagent20261001`

        Resolved multiagent configuration with three members, as copied to the `session` at creation.

        - `JsonElement Type = "multiagent_20261001"`

        - `required BetaManagedAgentsMultiagentAdvisor Advisor`

          Whether the session's primary thread can consult an advisor model.

          - `class BetaManagedAgentsMultiagentAdvisorEnabled`

            The session's primary thread can consult `model` mid-turn.

            - `JsonElement Type = "enabled"`

            - `required string Model`

              The advisor model id.

          - `class BetaManagedAgentsMultiagentAdvisorDisabled`

            The agent has no advisor.

            - `JsonElement Type = "disabled"`

        - `required BetaManagedAgentsSessionMultiagentSubagents Subagents`

          Whether the agent can spawn session threads.

          - `class BetaManagedAgentsSessionMultiagentSubagentsEnabled`

            The agent can spawn session threads.

            - `JsonElement Type = "enabled"`

            - `required BetaManagedAgentsMultiagentInlineAgents InlineAgents`

              Whether the agent can define inline agents, which are not saved, when it spawns session threads.

              - `class BetaManagedAgentsMultiagentInlineAgentsEnabled`

                The agent can define inline agents.

                - `JsonElement Type = "enabled"`

              - `class BetaManagedAgentsMultiagentInlineAgentsDisabled`

                The agent cannot define inline agents.

                - `JsonElement Type = "disabled"`

            - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgent> PredefinedAgents`

              Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

              - `JsonElement Type = "agent"`

              - `required string ID`

              - `required string? Description`

              - `required BetaManagedAgentsExecutionIdentity ExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `required IReadOnlyList<BetaManagedAgentsMcpServerUrlDefinition> McpServers`

              - `required BetaManagedAgentsModelConfig Model`

                Model identifier and configuration.

              - `required string Name`

              - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgentSkill> Skills`

              - `required string? System`

              - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgentTool> Tools`

              - `required int Version`

                format: int32

          - `class BetaManagedAgentsMultiagentSubagentsDisabled`

            The agent cannot spawn session threads.

            - `JsonElement Type = "disabled"`

        - `required BetaManagedAgentsSessionMultiagentWorkflows Workflows`

          Whether the agent can start workflow runs.

          - `class BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

            The agent can start workflow runs.

            - `JsonElement Type = "enabled"`

            - `required BetaManagedAgentsMultiagentInlineAgents InlineAgents`

              Whether a run's plan can define inline agents, which are not saved.

            - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgent> PredefinedAgents`

              Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

              - `JsonElement Type = "agent"`

              - `required string ID`

              - `required string? Description`

              - `required BetaManagedAgentsExecutionIdentity ExecutionIdentity`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `required IReadOnlyList<BetaManagedAgentsMcpServerUrlDefinition> McpServers`

              - `required BetaManagedAgentsModelConfig Model`

                Model identifier and configuration.

              - `required string Name`

              - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgentSkill> Skills`

              - `required string? System`

              - `required IReadOnlyList<BetaManagedAgentsSessionThreadAgentTool> Tools`

              - `required int Version`

                format: int32

          - `class BetaManagedAgentsMultiagentWorkflowsDisabled`

            The agent cannot start workflow runs.

            - `JsonElement Type = "disabled"`

    - `required string Name`

    - `required IReadOnlyList<Skill> Skills`

      - `class BetaManagedAgentsAnthropicSkill`

        A resolved Anthropic-managed skill.

      - `class BetaManagedAgentsCustomSkill`

        A resolved user-created custom skill.

    - `required string? System`

    - `required IReadOnlyList<BetaManagedAgentsSessionAgentTool> Tools`

      - `class BetaManagedAgentsAgentToolset20260401`

      - `class BetaManagedAgentsMcpToolset`

      - `class BetaManagedAgentsCustomTool`

        A custom tool as returned in API responses.

    - `required int Version`

      format: int32

  - `required DateTimeOffset? ArchivedAt`

    When the session was archived. Null if not archived.

    format: date-time

  - `required BetaManagedAgentsSessionAsyncTools AsyncTools`

    Whether the agent can keep working and respond to messages while its tool calls run.

    - `class BetaManagedAgentsSessionAsyncToolsEnabled`

      The agent can keep working while its tool calls run.

      - `JsonElement Type = "enabled"`

    - `class BetaManagedAgentsSessionAsyncToolsDisabled`

      The agent waits for the results of its tool calls before resuming work.

      - `JsonElement Type = "disabled"`

  - `required BetaManagedAgentsBudgetLimit? Budget`

    The session's enforced spend ceiling, or null when no budget is set.

    - `JsonElement Type = "limit"`

    - `required BetaMonetaryAmount MaxListCost`

      Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

      - `required string Amount`

        Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

        maxLength: 19, pattern: ^(0|[1-9]\d*)$

      - `required BetaCurrency Currency`

        Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

  - `required DateTimeOffset CreatedAt`

    A timestamp in RFC 3339 format

    format: date-time

  - `required string EnvironmentID`

  - `required IReadOnlyDictionary<string, string> Metadata`

  - `required IReadOnlyList<BetaManagedAgentsOutcomeEvaluationResource> OutcomeEvaluations`

    Per-outcome evaluation state. One entry per `define_outcome` event sent to the session.

    - `JsonElement Type = "outcome_evaluation"`

    - `required DateTimeOffset? CompletedAt`

      When the outcome reached a terminal result. Null while `pending`/`running`/`evaluating`.

      format: date-time

    - `required string Description`

      What the agent should produce.

    - `required string? Explanation`

      Grader's verdict text from the most recent evaluation. For `satisfied`, explains why criteria are met; for `needs_revision` (intermediate), what's missing; for `failed`, why unrecoverable.

    - `required int Iteration`

      0-indexed revision cycle the outcome is currently on.

      format: int32

    - `required string OutcomeID`

      Server-generated outc_ ID for this outcome.

    - `required string Result`

      Current evaluation state. `pending` before the agent begins work; `running` while producing or revising; `evaluating` while the grader scores; `satisfied`/`max_iterations_reached`/`failed`/`interrupted` are terminal.

  - `required IReadOnlyList<BetaManagedAgentsSessionResource> Resources`

    - `class BetaManagedAgentsGitHubRepositoryResource`

      - `JsonElement Type = "github_repository"`

      - `required string ID`

      - `required DateTimeOffset CreatedAt`

        A timestamp in RFC 3339 format

        format: date-time

      - `required string MountPath`

      - `required DateTimeOffset UpdatedAt`

        A timestamp in RFC 3339 format

        format: date-time

      - `required string Url`

      - `Checkout? Checkout`

        - `class BetaManagedAgentsBranchCheckout`

          - `JsonElement Type = "branch"`

          - `required string Name`

            Branch name to check out.

            minLength: 1, maxLength: 255

        - `class BetaManagedAgentsCommitCheckout`

          - `JsonElement Type = "commit"`

          - `required string Sha`

            Full commit SHA to check out.

            minLength: 7, maxLength: 64, pattern: ^[0-9a-fA-F]+$

    - `class BetaManagedAgentsFileResource`

      - `JsonElement Type = "file"`

      - `required string ID`

      - `required DateTimeOffset CreatedAt`

        A timestamp in RFC 3339 format

        format: date-time

      - `required string FileID`

      - `required string MountPath`

      - `required DateTimeOffset UpdatedAt`

        A timestamp in RFC 3339 format

        format: date-time

    - `class BetaManagedAgentsMemoryStoreResource`

      A memory store attached to an agent session.

      - `JsonElement Type = "memory_store"`

      - `required string MemoryStoreID`

        The memory store ID (memstore_...). Must belong to the caller's organization and workspace.

        pattern: ^memstore_[a-zA-Z0-9_]+$

      - `Access? Access`

        Access mode for the mounted store. Defaults to `read_write`. `read_only` mounts the store as a read-only filesystem.

        - `ReadWrite("read_write")`

        - `ReadOnly("read_only")`

      - `string Description`

        Description of the memory store, snapshotted at attach time. Rendered into the agent's system prompt. Empty string when the store has no description.

      - `string? Instructions`

        Per-attachment guidance for the agent on how to use this store. Rendered into the memory section of the system prompt. Max 4096 chars.

        maxLength: 4096

      - `string? MountPath`

        Filesystem path where the store is mounted in the session container, e.g. /mnt/memory/user-preferences. Derived from the store's name. Output-only.

      - `string? Name`

        Display name of the memory store, snapshotted at attach time. Later edits to the store's name do not propagate to this resource.

  - `required BetaManagedAgentsSessionStats Stats`

    Timing statistics for the session.

    - `double ActiveSeconds`

      Cumulative time in seconds the session spent in `running` status. Excludes idle time.

      format: double

    - `double DurationSeconds`

      Elapsed time since session creation in seconds. For terminated sessions, frozen at the final update.

      format: double

  - `required BetaManagedAgentsSessionStatus Status`

    - `Rescheduling("rescheduling")`

      Transient error occurred, retrying automatically.

    - `Running("running")`

      Agent is actively executing.

    - `Idle("idle")`

      Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.

    - `Terminated("terminated")`

      Session has ended, either due to an error or completion.

  - `required string? Title`

  - `required DateTimeOffset UpdatedAt`

    A timestamp in RFC 3339 format

    format: date-time

  - `required BetaManagedAgentsSessionUsage Usage`

    Cumulative token usage for the session.

    - `double ActiveSeconds`

      Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once, unlike `stats.active_seconds`, which sums each thread's own active time. This is the duration the session's runtime cost is priced on.

      format: double

    - `BetaManagedAgentsCacheCreationUsage CacheCreation`

      Tokens used to create prompt cache entries, broken down by cache TTL.

      - `long Ephemeral1hInputTokens`

        Tokens used to create 1-hour ephemeral cache entries.

        format: int64

      - `long Ephemeral5mInputTokens`

        Tokens used to create 5-minute ephemeral cache entries.

        format: int64

    - `long CacheReadInputTokens`

      Total tokens read from prompt cache.

      format: int64

    - `long InputTokens`

      Total input tokens consumed across all turns.

      format: int64

    - `BetaMonetaryAmount? ListCost`

      Cumulative list cost of the session across all turns, priced at public list rates. Absent until cost tracking is available for the session.

    - `long OutputTokens`

      Total output tokens generated across all turns.

      format: int64

    - `BetaManagedAgentsServerToolUsage? ServerToolUse`

      Cumulative server-executed tool usage across all turns. Absent until server-tool tracking is available for the session.

      - `int WebFetchRequests`

        Number of server-executed web fetch requests.

        format: int32

      - `int WebSearchRequests`

        Number of server-executed web search requests.

        format: int32

  - `required IReadOnlyList<string> VaultIds`

    Vault IDs attached to the session at creation. Empty when no vaults were supplied.

  - `string? DeploymentID`

    Deployment ID when the session was created from a deployment reference. Null otherwise.

## Example

```csharp
using System;
using Anthropic.Models.Beta.Sessions;

SessionCreateParams parameters = new()
{
    Agent = "agent_011CZkYpogX7uDKUyvBTophP",
    EnvironmentID = "env_011CZkZ9X2dpNyB7HsEFoRfW",
};

var betaManagedAgentsSession = await client.Beta.Sessions.Create(parameters);

Console.WriteLine(betaManagedAgentsSession);
```

### Response (200)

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

## Example (Claude Platform on AWS)

```csharp
using System;
using Anthropic.Models.Beta.Sessions;

using Anthropic.Aws;

var client = new AnthropicAwsClient();

SessionCreateParams parameters = new()
{
    Agent = "agent_011CZkYpogX7uDKUyvBTophP",
    EnvironmentID = "env_011CZkZ9X2dpNyB7HsEFoRfW",
};

var betaManagedAgentsSession = await client.Beta.Sessions.Create(parameters);

Console.WriteLine(betaManagedAgentsSession);
```

## Example (Google Cloud, Anthropic managed)

```csharp
using System;
using Anthropic.Models.Beta.Sessions;

using Anthropic.GoogleCloud;

var client = new AnthropicGoogleCloudClient();

SessionCreateParams parameters = new()
{
    Agent = "agent_011CZkYpogX7uDKUyvBTophP",
    EnvironmentID = "env_011CZkZ9X2dpNyB7HsEFoRfW",
};

var betaManagedAgentsSession = await client.Beta.Sessions.Create(parameters);

Console.WriteLine(betaManagedAgentsSession);
```
