---
title: Permission policies
url: https://platform.claude.com/docs/en/managed-agents/permission-policies
description: Control which agent, MCP, and custom tool calls can run.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
  zdr:
    eligibility: not-eligible
    note: Not eligible for ZDR, except for self-hosted Managed Agents under Legacy ZDR. Sessions are stateful resources; transcripts persist until you delete them.
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-mythos-preview
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-haiku-4-5-20251001
    - claude-opus-4-8
    - claude-opus-4-7
    - claude-opus-4-6
    - claude-sonnet-4-6
    - claude-opus-4-5-20251101
  supportedPlatforms:
    Claude API: beta
    Amazon Bedrock:
      availability: beta
      note: On Amazon Bedrock, an agent toolset or MCP toolset that a request sends with no permission policy gets `auto`, or `always_ask` where `auto` isn't available. See [Permission policy defaults](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#permission-policy-defaults).
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
---

Permission policies control which tool calls can run across the agent toolset, MCP toolsets, and custom tools. Your application runs custom tools itself, so check each call’s outcome before you run it.

On Amazon Bedrock, some of what this page describes works differently: see [Claude Managed Agents for Amazon Bedrock](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock).

## Permission policy types

Use `auto` for most tools. On Anthropic-hosted Claude Managed Agents, its checks aren’t billed.

| Policy | Behavior |
| ----- | ----- |
| `auto` | The server determines whether to allow the call, deny it, or ask you. |
| `always_ask` | Each call waits for your approval. |
| `always_allow` | Calls run without a check. |

In the API, the agent toolset and custom tools default to `always_allow`, and MCP toolsets default to `always_ask`.

A permission policy controls when an enabled tool runs. To remove a tool from the agent entirely, disable it instead. See [Disabling specific tools](https://platform.claude.com/docs/en/managed-agents/tools#disabling-specific-tools).

## Set a policy for a toolset

You set permission policies in the agent’s `tools` (csharp, go: `Tools`) configuration when you create the agent, and you can change them later by [updating the agent](https://platform.claude.com/docs/en/managed-agents/agent-setup#update-an-agent). Running sessions keep the toolset configuration you created them with. Updates apply to sessions created afterward. To change an existing session’s policies, [update that session’s tools](https://platform.claude.com/docs/en/managed-agents/session-operations#updating-the-agent-configuration).

### Agent toolset permissions

When creating an agent, you can apply a policy to every tool in `agent_toolset_20260401` using `default_config.permission_policy` (java, php: `defaultConfig.permissionPolicy`; csharp, go: `DefaultConfig.PermissionPolicy`):

<CodeGroup defaultLanguage="CLI">
  ```bash cURL
  curl -fsSL https://api.anthropic.com/v1/agents \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: managed-agents-2026-04-01" \
    -H "content-type: application/json" \
    -d '{
      "name": "Coding Assistant",
      "model": "claude-opus-5-6",
      "tools": [
        {
          "type": "agent_toolset_20260401",
          "default_config": {
            "permission_policy": {"type": "always_ask"}
          }
        }
      ]
    }'
  ```

  <CodeGroupItem>
    ```bash CLI
    ant apply agent.md
    ```

    <File filename="agent.md">
      ```markdown
      ---
      name: Coding Assistant
      model: claude-opus-5-6
      tools:
        - type: agent_toolset_20260401
          default_config:
            permission_policy:
              type: always_ask
      ---
      ```
    </File>
  </CodeGroupItem>

  ```python Python
  agent = client.beta.agents.create(
      name="Coding Assistant",
      model="claude-opus-5-6",
      tools=[
          {
              "type": "agent_toolset_20260401",
              "default_config": {
                  "permission_policy": {"type": "always_ask"},
              },
          },
      ],
  )
  ```

  ```typescript TypeScript
  const agent = await client.beta.agents.create({
    name: "Coding Assistant",
    model: "claude-opus-5-6",
    tools: [
      {
        type: "agent_toolset_20260401",
        default_config: {
          permission_policy: { type: "always_ask" }
        }
      }
    ]
  });
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Agents;

  var agent = await client.Beta.Agents.Create(new()
  {
      Name = "Coding Assistant",
      Model = BetaManagedAgentsModel.ClaudeOpus5_6,
      Tools =
      [
          new BetaManagedAgentsAgentToolset20260401Params
          {
              DefaultConfig = new()
              {
                  PermissionPolicy = new BetaManagedAgentsAlwaysAskPolicy(),
              },
          },
      ],
  });
  ```

  ```go Go
  agent, err := client.Beta.Agents.New(ctx, anthropic.BetaAgentNewParams{
  	Name: "Coding Assistant",
  	Model: anthropic.BetaManagedAgentsModelConfigParams{
  		ID: anthropic.BetaManagedAgentsModelClaudeOpus5_6,
  	},
  	Tools: []anthropic.BetaAgentNewParamsToolUnion{{
  		OfAgentToolset20260401: &anthropic.BetaManagedAgentsAgentToolset20260401Params{
  			DefaultConfig: anthropic.BetaManagedAgentsAgentToolsetDefaultConfigParams{
  				PermissionPolicy: anthropic.BetaManagedAgentsAgentToolsetDefaultConfigParamsPermissionPolicyUnion{
  					OfAlwaysAsk: &anthropic.BetaManagedAgentsAlwaysAskPolicyParam{},
  				},
  			},
  		},
  	}},
  })
  if err != nil {
  	panic(err)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.agents.*;

  var agent = client.beta().agents().create(
      AgentCreateParams.builder()
          .name("Coding Assistant")
          .model(BetaManagedAgentsModel.CLAUDE_OPUS_5_6)
          .addTool(
              BetaManagedAgentsAgentToolset20260401Params.builder()
                  .defaultConfig(
                      BetaManagedAgentsAgentToolsetDefaultConfigParams.builder()
                          .permissionPolicy(BetaManagedAgentsAlwaysAskPolicy.builder().build())
                          .build()
                  )
                  .build()
          )
          .build()
  );
  ```

  ```php PHP
  use Anthropic\Beta\Agents\BetaManagedAgentsAgentToolset20260401Params;
  use Anthropic\Beta\Agents\BetaManagedAgentsAgentToolsetDefaultConfigParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsAlwaysAskPolicy;

  $agent = $client->beta->agents->create(
      name: 'Coding Assistant',
      model: 'claude-opus-5-6',
      tools: [
          BetaManagedAgentsAgentToolset20260401Params::with(
              defaultConfig: BetaManagedAgentsAgentToolsetDefaultConfigParams::with(
                  permissionPolicy: BetaManagedAgentsAlwaysAskPolicy::with(),
              ),
          ),
      ],
  );
  ```

  ```ruby Ruby
  agent = client.beta.agents.create(
    name: "Coding Assistant",
    model: "claude-opus-5-6",
    tools: [
      {
        type: "agent_toolset_20260401",
        default_config: {
          permission_policy: {type: "always_ask"}
        }
      }
    ]
  )
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::agents::{
          AgentCreateParams, BetaManagedAgentsAgentToolset20260401Params,
          BetaManagedAgentsAgentToolsetDefaultConfigParams, BetaManagedAgentsModel,
          BetaManagedAgentsPermissionPolicy,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let defaults = BetaManagedAgentsAgentToolsetDefaultConfigParams::new()
          .permission_policy(BetaManagedAgentsPermissionPolicy::always_ask());
      let params = AgentCreateParams::builder()
          .name("Coding Assistant")
          .model(BetaManagedAgentsModel::ClaudeOpus5_6)
          .add_tool(BetaManagedAgentsAgentToolset20260401Params::new().default_config(defaults))
          .build();
      let agent = client.beta().agents().create(params).await?;
      Ok(())
  }
  ```

  ```hcl Terraform
  resource "anthropic_beta_agent" "coding_assistant" {
    name  = "Coding Assistant"
    model = { id = "claude-opus-5-6" }
    tools = [
      {
        agent_toolset_20260401 = {
          default_config = {
            permission_policy = { always_ask = {} }
          }
        }
      },
    ]
  }
  ```
</CodeGroup>

`default_config` (java, php: `defaultConfig`; csharp, go: `DefaultConfig`) is optional. If you omit it, the agent toolset is enabled with the default permission policy, `always_allow`.

### MCP toolset permissions

A policy that you set in `default_config.permission_policy` (java, php: `defaultConfig.permissionPolicy`; csharp, go: `DefaultConfig.PermissionPolicy`) on the `mcp_toolset` entry covers the MCP server’s tools, including tools that it adds later.

The `mcp_server_name` (java, php: `mcpServerName`; csharp: `McpServerName`; go: `MCPServerName`) must match the `name` (csharp, go: `Name`) of a server in the `mcp_servers` (java, php: `mcpServers`; csharp: `McpServers`; go: `MCPServers`) array.

If a person must approve each call, use `always_ask`, not the [`auto` policy](https://platform.claude.com/docs/en/managed-agents/permission-policies#let-the-server-evaluate-each-call-with-auto), which can run a call without approval. Use `always_allow` only for an MCP server that you trust.

This example connects a GitHub MCP server and allows its tools to run without confirmation:

<CodeGroup defaultLanguage="CLI">
  ```bash cURL
  curl -fsSL https://api.anthropic.com/v1/agents \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: managed-agents-2026-04-01" \
    -H "content-type: application/json" \
    -d '{
      "name": "Dev Assistant",
      "model": "claude-opus-5-6",
      "mcp_servers": [
        {"type": "url", "name": "github", "url": "https://mcp.example.com/github"}
      ],
      "tools": [
        {"type": "agent_toolset_20260401"},
        {
          "type": "mcp_toolset",
          "mcp_server_name": "github",
          "default_config": {
            "permission_policy": {"type": "always_allow"}
          }
        }
      ]
    }'
  ```

  <CodeGroupItem>
    ```bash CLI
    ant apply agent.md
    ```

    <File filename="agent.md">
      ```markdown
      ---
      name: Dev Assistant
      model: claude-opus-5-6
      mcp_servers:
        - type: url
          name: github
          url: https://mcp.example.com/github
      tools:
        - type: agent_toolset_20260401
        - type: mcp_toolset
          mcp_server_name: github
          default_config:
            permission_policy:
              type: always_allow
      ---
      ```
    </File>
  </CodeGroupItem>

  ```python Python
  agent = client.beta.agents.create(
      name="Dev Assistant",
      model="claude-opus-5-6",
      mcp_servers=[
          {"type": "url", "name": "github", "url": "https://mcp.example.com/github"},
      ],
      tools=[
          {"type": "agent_toolset_20260401"},
          {
              "type": "mcp_toolset",
              "mcp_server_name": "github",
              "default_config": {
                  "permission_policy": {"type": "always_allow"},
              },
          },
      ],
  )
  ```

  ```typescript TypeScript
  const agent = await client.beta.agents.create({
    name: "Dev Assistant",
    model: "claude-opus-5-6",
    mcp_servers: [{ type: "url", name: "github", url: "https://mcp.example.com/github" }],
    tools: [
      { type: "agent_toolset_20260401" },
      {
        type: "mcp_toolset",
        mcp_server_name: "github",
        default_config: {
          permission_policy: { type: "always_allow" }
        }
      }
    ]
  });
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Agents;

  var agent = await client.Beta.Agents.Create(new()
  {
      Name = "Dev Assistant",
      Model = BetaManagedAgentsModel.ClaudeOpus5_6,
      McpServers =
      [
          new()
          {
              Name = "github",
              Url = "https://mcp.example.com/github",
          },
      ],
      Tools =
      [
          new BetaManagedAgentsAgentToolset20260401Params(),
          new BetaManagedAgentsMcpToolsetParams
          {
              McpServerName = "github",
              DefaultConfig = new()
              {
                  PermissionPolicy = new BetaManagedAgentsAlwaysAllowPolicy(),
              },
          },
      ],
  });
  ```

  ```go Go
  agent, err := client.Beta.Agents.New(ctx, anthropic.BetaAgentNewParams{
  	Name: "Dev Assistant",
  	Model: anthropic.BetaManagedAgentsModelConfigParams{
  		ID: anthropic.BetaManagedAgentsModelClaudeOpus5_6,
  	},
  	MCPServers: []anthropic.BetaManagedAgentsURLMCPServerParams{{
  		Name: "github",
  		URL:  "https://mcp.example.com/github",
  	}},
  	Tools: []anthropic.BetaAgentNewParamsToolUnion{
  		{
  			OfAgentToolset20260401: &anthropic.BetaManagedAgentsAgentToolset20260401Params{},
  		},
  		{
  			OfMCPToolset: &anthropic.BetaManagedAgentsMCPToolsetParams{
  				MCPServerName: "github",
  				DefaultConfig: anthropic.BetaManagedAgentsMCPToolsetDefaultConfigParams{
  					PermissionPolicy: anthropic.BetaManagedAgentsMCPToolsetDefaultConfigParamsPermissionPolicyUnion{
  						OfAlwaysAllow: &anthropic.BetaManagedAgentsAlwaysAllowPolicyParam{},
  					},
  				},
  			},
  		},
  	},
  })
  if err != nil {
  	panic(err)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.agents.*;

  var agent = client.beta().agents().create(
      AgentCreateParams.builder()
          .name("Dev Assistant")
          .model(BetaManagedAgentsModel.CLAUDE_OPUS_5_6)
          .addMcpServer(
              BetaManagedAgentsUrlMcpServerParams.builder()
                  .name("github")
                  .url("https://mcp.example.com/github")
                  .build()
          )
          .addTool(BetaManagedAgentsAgentToolset20260401Params.builder().build())
          .addTool(
              BetaManagedAgentsMcpToolsetParams.builder()
                  .mcpServerName("github")
                  .defaultConfig(
                      BetaManagedAgentsMcpToolsetDefaultConfigParams.builder()
                          .permissionPolicy(BetaManagedAgentsAlwaysAllowPolicy.builder().build())
                          .build()
                  )
                  .build()
          )
          .build()
  );
  ```

  ```php PHP
  use Anthropic\Beta\Agents\BetaManagedAgentsAgentToolset20260401Params;
  use Anthropic\Beta\Agents\BetaManagedAgentsAlwaysAllowPolicy;
  use Anthropic\Beta\Agents\BetaManagedAgentsMCPToolsetDefaultConfigParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsMCPToolsetParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsURLMCPServerParams;

  $agent = $client->beta->agents->create(
      name: 'Dev Assistant',
      model: 'claude-opus-5-6',
      mcpServers: [
          BetaManagedAgentsURLMCPServerParams::with(
              name: 'github',
              url: 'https://mcp.example.com/github',
          ),
      ],
      tools: [
          BetaManagedAgentsAgentToolset20260401Params::with(),
          BetaManagedAgentsMCPToolsetParams::with(
              mcpServerName: 'github',
              defaultConfig: BetaManagedAgentsMCPToolsetDefaultConfigParams::with(
                  permissionPolicy: BetaManagedAgentsAlwaysAllowPolicy::with(),
              ),
          ),
      ],
  );
  ```

  ```ruby Ruby
  agent = client.beta.agents.create(
    name: "Dev Assistant",
    model: "claude-opus-5-6",
    mcp_servers: [
      {type: "url", name: "github", url: "https://mcp.example.com/github"}
    ],
    tools: [
      {type: "agent_toolset_20260401"},
      {
        type: "mcp_toolset",
        mcp_server_name: "github",
        default_config: {
          permission_policy: {type: "always_allow"}
        }
      }
    ]
  )
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::agents::{
          AgentCreateParams, BetaManagedAgentsAgentToolset20260401Params,
          BetaManagedAgentsMcpToolsetDefaultConfigParams, BetaManagedAgentsMcpToolsetParams,
          BetaManagedAgentsModel, BetaManagedAgentsPermissionPolicy,
          BetaManagedAgentsUrlMcpServerParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let server = BetaManagedAgentsUrlMcpServerParams::builder()
          .name("github")
          .url("https://mcp.example.com/github")
          .build();
      let defaults = BetaManagedAgentsMcpToolsetDefaultConfigParams::new()
          .permission_policy(BetaManagedAgentsPermissionPolicy::always_allow());

      let params = AgentCreateParams::builder()
          .name("Dev Assistant")
          .model(BetaManagedAgentsModel::ClaudeOpus5_6)
          .add_mcp_server(server)
          .add_tool(BetaManagedAgentsAgentToolset20260401Params::new())
          .add_tool(BetaManagedAgentsMcpToolsetParams::new("github").default_config(defaults))
          .build();
      let agent = client.beta().agents().create(params).await?;
      Ok(())
  }
  ```

  ```hcl Terraform
  resource "anthropic_beta_agent" "dev_assistant" {
    name  = "Dev Assistant"
    model = { id = "claude-opus-5-6" }
    mcp_servers = [
      { url = { name = "github", url = "https://mcp.example.com/github" } },
    ]
    tools = [
      { agent_toolset_20260401 = {} },
      {
        mcp_toolset = {
          mcp_server_name = "github"
          default_config = {
            permission_policy = { always_allow = {} }
          }
        }
      },
    ]
  }
  ```
</CodeGroup>

## Override an individual tool policy

Use the `configs` (csharp, go: `Configs`) array to override the default for individual tools. The `name` (csharp, go: `Name`) values for the agent toolset are listed in [Available tools](https://platform.claude.com/docs/en/managed-agents/tools#available-tools). This example allows the full agent toolset by default but requires confirmation before any bash command runs:

<CodeGroup defaultLanguage="CLI">
  ```bash cURL
  curl -fsSL https://api.anthropic.com/v1/agents \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: managed-agents-2026-04-01" \
    -H "content-type: application/json" \
    -d '{
      "name": "Coding Assistant",
      "model": "claude-opus-5-6",
      "tools": [
        {
          "type": "agent_toolset_20260401",
          "default_config": {
            "permission_policy": {"type": "always_allow"}
          },
          "configs": [
            {
              "name": "bash",
              "permission_policy": {"type": "always_ask"}
            }
          ]
        }
      ]
    }'
  ```

  <CodeGroupItem>
    ```bash CLI
    ant apply agent.md
    ```

    <File filename="agent.md">
      ```markdown
      ---
      name: Coding Assistant
      model: claude-opus-5-6
      tools:
        - type: agent_toolset_20260401
          default_config:
            permission_policy:
              type: always_allow
          configs:
            - name: bash
              permission_policy:
                type: always_ask
      ---
      ```
    </File>
  </CodeGroupItem>

  ```python Python
  tools = [
      {
          "type": "agent_toolset_20260401",
          "default_config": {
              "permission_policy": {"type": "always_allow"},
          },
          "configs": [
              {
                  "name": "bash",
                  "permission_policy": {"type": "always_ask"},
              },
          ],
      },
  ]
  ```

  ```typescript TypeScript
  const tools = [
    {
      type: "agent_toolset_20260401",
      default_config: {
        permission_policy: { type: "always_allow" }
      },
      configs: [
        {
          name: "bash",
          permission_policy: { type: "always_ask" }
        }
      ]
    }
  ] satisfies Anthropic.Beta.AgentCreateParams["tools"];
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Agents;
  using Tool = Anthropic.Models.Beta.Agents.Tool;

  Tool[] tools =
  [
      new BetaManagedAgentsAgentToolset20260401Params
      {
          DefaultConfig = new()
          {
              PermissionPolicy = new BetaManagedAgentsAlwaysAllowPolicy(),
          },
          Configs =
          [
              new BetaManagedAgentsBashToolConfigParams
              {
                  PermissionPolicy = new BetaManagedAgentsAlwaysAskPolicy(),
              },
          ],
      },
  ];
  ```

  ```go Go
  tools := []anthropic.BetaAgentNewParamsToolUnion{{
  	OfAgentToolset20260401: &anthropic.BetaManagedAgentsAgentToolset20260401Params{
  		DefaultConfig: anthropic.BetaManagedAgentsAgentToolsetDefaultConfigParams{
  			PermissionPolicy: anthropic.BetaManagedAgentsAgentToolsetDefaultConfigParamsPermissionPolicyUnion{
  				OfAlwaysAllow: &anthropic.BetaManagedAgentsAlwaysAllowPolicyParam{},
  			},
  		},
  		Configs: []anthropic.BetaManagedAgentsAgentToolConfigParamsUnion{{
  			OfBash: &anthropic.BetaManagedAgentsBashToolConfigParams{
  				PermissionPolicy: anthropic.BetaManagedAgentsBashToolConfigParamsPermissionPolicyUnion{
  					OfAlwaysAsk: &anthropic.BetaManagedAgentsAlwaysAskPolicyParam{},
  				},
  			},
  		}},
  	},
  }}
  ```

  ```java Java
  import com.anthropic.models.beta.agents.*;
  import java.util.List;

  var tools = List.of(
      AgentCreateParams.Tool.ofAgentToolset20260401(
          BetaManagedAgentsAgentToolset20260401Params.builder()
              .defaultConfig(
                  BetaManagedAgentsAgentToolsetDefaultConfigParams.builder()
                      .permissionPolicy(BetaManagedAgentsAlwaysAllowPolicy.builder().build())
                      .build()
              )
              .addConfig(
                  BetaManagedAgentsBashToolConfigParams.builder()
                      .permissionPolicy(BetaManagedAgentsAlwaysAskPolicy.builder().build())
                      .build()
              )
              .build()
      )
  );
  ```

  ```php PHP
  use Anthropic\Beta\Agents\BetaManagedAgentsBashToolConfigParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsAgentToolset20260401Params;
  use Anthropic\Beta\Agents\BetaManagedAgentsAgentToolsetDefaultConfigParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsAlwaysAllowPolicy;
  use Anthropic\Beta\Agents\BetaManagedAgentsAlwaysAskPolicy;

  $tools = [
      BetaManagedAgentsAgentToolset20260401Params::with(
          defaultConfig: BetaManagedAgentsAgentToolsetDefaultConfigParams::with(
              permissionPolicy: BetaManagedAgentsAlwaysAllowPolicy::with(),
          ),
          configs: [
              BetaManagedAgentsBashToolConfigParams::with(
                  permissionPolicy: BetaManagedAgentsAlwaysAskPolicy::with(),
              ),
          ],
      ),
  ];
  ```

  ```ruby Ruby
  tools = [
    {
      type: "agent_toolset_20260401",
      default_config: {
        permission_policy: {type: "always_allow"}
      },
      configs: [
        {
          name: "bash",
          permission_policy: {type: "always_ask"}
        }
      ]
    }
  ]
  ```

  ```rust Rust
  use anthropic::types::beta::agents::{
      BetaManagedAgentsAgentToolset20260401Params, BetaManagedAgentsAgentToolsetDefaultConfigParams,
      BetaManagedAgentsBashToolConfigParams, BetaManagedAgentsPermissionPolicy,
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let defaults = BetaManagedAgentsAgentToolsetDefaultConfigParams::new()
          .permission_policy(BetaManagedAgentsPermissionPolicy::always_allow());
      let bash = BetaManagedAgentsBashToolConfigParams::new()
          .permission_policy(BetaManagedAgentsPermissionPolicy::always_ask());
      let toolset = BetaManagedAgentsAgentToolset20260401Params::new()
          .default_config(defaults)
          .add_config(bash);
      Ok(())
  }
  ```

  ```hcl Terraform
  resource "anthropic_beta_agent" "bash_review_assistant" {
    name  = "Coding Assistant"
    model = { id = "claude-opus-5-6" }
    tools = [
      {
        agent_toolset_20260401 = {
          default_config = {
            permission_policy = { always_allow = {} }
          }
          configs = [
            { bash = { permission_policy = { always_ask = {} } } },
          ]
        }
      },
    ]
  }
  ```
</CodeGroup>

Pass this `tools` (csharp, go: `Tools`) configuration when you create the agent. MCP toolsets support the same per-tool overrides, with `name` (csharp, go: `Name`) set to the tool name reported by the MCP server. See [Configure which MCP tools are available](https://platform.claude.com/docs/en/managed-agents/mcp-connector#configure-which-mcp-tools-are-available).

## Let the server evaluate each call with `auto`

With the `auto` permission policy, the server evaluates each call before it runs. The evaluation considers context such as the tool, the call’s input, the agent’s earlier calls, and your intent, meaning what you have asked for. As a result, the server can treat two calls to the same tool differently. Each call has one of three outcomes:

* **The call is allowed.** When the server determines that the call is safe, it allows the call as it would under `always_allow`.
* **The call is denied.** When the server evaluates the call as high-risk, it denies the call. The agent receives an error tool result with the content `Permission to use {tool_name} has been denied.` and `is_error` (java, php: `isError`; csharp, go: `IsError`) set to `true`. The session keeps running, and your client cannot override the denial.
* **The call pauses for your approval.** When the server reaches no determination, the call waits as it does under `always_ask`. See [Respond to confirmation requests](https://platform.claude.com/docs/en/managed-agents/permission-policies#respond-to-confirmation-requests).

To turn on `auto`, set `permission_policy` (java, php: `permissionPolicy`; csharp, go: `PermissionPolicy`) to `{"type": "auto"}`. It goes in the same places as the other policies: a [toolset’s `default_config` (java, php: `defaultConfig`; csharp, go: `DefaultConfig`)](https://platform.claude.com/docs/en/managed-agents/permission-policies#set-a-policy-for-a-toolset) for the whole toolset or a [`configs` (csharp, go: `Configs`) entry](https://platform.claude.com/docs/en/managed-agents/permission-policies#override-an-individual-tool-policy) for one tool. The agent toolset and MCP toolsets both accept it. A custom tool takes it in its definition: see [Custom tools](https://platform.claude.com/docs/en/managed-agents/permission-policies#custom-tools). No toolset uses `auto` by default in the API.

The following example sets `auto` as the default for the agent toolset and for the `github` MCP toolset, and overrides `bash` to `always_ask`:

<CodeGroup defaultLanguage="CLI">
  ```bash cURL
  curl -fsSL https://api.anthropic.com/v1/agents \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: managed-agents-2026-04-01" \
    -H "content-type: application/json" \
    -d '{
      "name": "Ops Agent",
      "model": "claude-opus-5-6",
      "mcp_servers": [
        {"type": "url", "name": "github", "url": "https://mcp.example.com/github"}
      ],
      "tools": [
        {
          "type": "agent_toolset_20260401",
          "default_config": {
            "permission_policy": {"type": "auto"}
          },
          "configs": [
            {"name": "bash", "permission_policy": {"type": "always_ask"}}
          ]
        },
        {
          "type": "mcp_toolset",
          "mcp_server_name": "github",
          "default_config": {
            "permission_policy": {"type": "auto"}
          }
        }
      ]
    }'
  ```

  <CodeGroupItem>
    ```bash CLI
    ant apply agent.md
    ```

    <File filename="agent.md">
      ```markdown
      ---
      name: Ops Agent
      model: claude-opus-5-6
      mcp_servers:
        - type: url
          name: github
          url: https://mcp.example.com/github
      tools:
        - type: agent_toolset_20260401
          default_config:
            permission_policy:
              type: auto
          configs:
            - name: bash
              permission_policy:
                type: always_ask
        - type: mcp_toolset
          mcp_server_name: github
          default_config:
            permission_policy:
              type: auto
      ---
      ```
    </File>
  </CodeGroupItem>

  ```python Python
  agent = client.beta.agents.create(
      name="Ops Agent",
      model="claude-opus-5-6",
      mcp_servers=[
          {"type": "url", "name": "github", "url": "https://mcp.example.com/github"},
      ],
      tools=[
          {
              "type": "agent_toolset_20260401",
              "default_config": {
                  "permission_policy": {"type": "auto"},
              },
              "configs": [
                  {"name": "bash", "permission_policy": {"type": "always_ask"}},
              ],
          },
          {
              "type": "mcp_toolset",
              "mcp_server_name": "github",
              "default_config": {
                  "permission_policy": {"type": "auto"},
              },
          },
      ],
  )
  ```

  ```typescript TypeScript
  const agent = await client.beta.agents.create({
    name: "Ops Agent",
    model: "claude-opus-5-6",
    mcp_servers: [{ type: "url", name: "github", url: "https://mcp.example.com/github" }],
    tools: [
      {
        type: "agent_toolset_20260401",
        default_config: {
          permission_policy: { type: "auto" }
        },
        configs: [{ name: "bash", permission_policy: { type: "always_ask" } }]
      },
      {
        type: "mcp_toolset",
        mcp_server_name: "github",
        default_config: {
          permission_policy: { type: "auto" }
        }
      }
    ]
  });
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Agents;

  var agent = await client.Beta.Agents.Create(new()
  {
      Name = "Ops Agent",
      Model = BetaManagedAgentsModel.ClaudeOpus5_6,
      McpServers =
      [
          new()
          {
              Name = "github",
              Url = "https://mcp.example.com/github",
          },
      ],
      Tools =
      [
          new BetaManagedAgentsAgentToolset20260401Params
          {
              DefaultConfig = new()
              {
                  PermissionPolicy = new BetaManagedAgentsAutoPolicy(),
              },
              Configs =
              [
                  new BetaManagedAgentsBashToolConfigParams
                  {
                      PermissionPolicy = new BetaManagedAgentsAlwaysAskPolicy(),
                  },
              ],
          },
          new BetaManagedAgentsMcpToolsetParams
          {
              McpServerName = "github",
              DefaultConfig = new()
              {
                  PermissionPolicy = new BetaManagedAgentsAutoPolicy(),
              },
          },
      ],
  });
  ```

  ```go Go
  agent, err := client.Beta.Agents.New(ctx, anthropic.BetaAgentNewParams{
  	Name: "Ops Agent",
  	Model: anthropic.BetaManagedAgentsModelConfigParams{
  		ID: anthropic.BetaManagedAgentsModelClaudeOpus5_6,
  	},
  	MCPServers: []anthropic.BetaManagedAgentsURLMCPServerParams{{
  		Name: "github",
  		URL:  "https://mcp.example.com/github",
  	}},
  	Tools: []anthropic.BetaAgentNewParamsToolUnion{
  		{
  			OfAgentToolset20260401: &anthropic.BetaManagedAgentsAgentToolset20260401Params{
  				DefaultConfig: anthropic.BetaManagedAgentsAgentToolsetDefaultConfigParams{
  					PermissionPolicy: anthropic.BetaManagedAgentsAgentToolsetDefaultConfigParamsPermissionPolicyUnion{
  						OfAuto: &anthropic.BetaManagedAgentsAutoPolicyParam{},
  					},
  				},
  				Configs: []anthropic.BetaManagedAgentsAgentToolConfigParamsUnion{{
  					OfBash: &anthropic.BetaManagedAgentsBashToolConfigParams{
  						PermissionPolicy: anthropic.BetaManagedAgentsBashToolConfigParamsPermissionPolicyUnion{
  							OfAlwaysAsk: &anthropic.BetaManagedAgentsAlwaysAskPolicyParam{},
  						},
  					},
  				}},
  			},
  		},
  		{
  			OfMCPToolset: &anthropic.BetaManagedAgentsMCPToolsetParams{
  				MCPServerName: "github",
  				DefaultConfig: anthropic.BetaManagedAgentsMCPToolsetDefaultConfigParams{
  					PermissionPolicy: anthropic.BetaManagedAgentsMCPToolsetDefaultConfigParamsPermissionPolicyUnion{
  						OfAuto: &anthropic.BetaManagedAgentsAutoPolicyParam{},
  					},
  				},
  			},
  		},
  	},
  })
  if err != nil {
  	panic(err)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.agents.*;

  var agent = client.beta().agents().create(
      AgentCreateParams.builder()
          .name("Ops Agent")
          .model(BetaManagedAgentsModel.CLAUDE_OPUS_5_6)
          .addMcpServer(
              BetaManagedAgentsUrlMcpServerParams.builder()
                  .name("github")
                  .url("https://mcp.example.com/github")
                  .build()
          )
          .addTool(
              BetaManagedAgentsAgentToolset20260401Params.builder()
                  .defaultConfig(
                      BetaManagedAgentsAgentToolsetDefaultConfigParams.builder()
                          .permissionPolicy(BetaManagedAgentsAutoPolicy.builder().build())
                          .build()
                  )
                  .addConfig(
                      BetaManagedAgentsBashToolConfigParams.builder()
                          .permissionPolicy(BetaManagedAgentsAlwaysAskPolicy.builder().build())
                          .build()
                  )
                  .build()
          )
          .addTool(
              BetaManagedAgentsMcpToolsetParams.builder()
                  .mcpServerName("github")
                  .defaultConfig(
                      BetaManagedAgentsMcpToolsetDefaultConfigParams.builder()
                          .permissionPolicy(BetaManagedAgentsAutoPolicy.builder().build())
                          .build()
                  )
                  .build()
          )
          .build()
  );
  ```

  ```php PHP
  use Anthropic\Beta\Agents\BetaManagedAgentsAgentToolset20260401Params;
  use Anthropic\Beta\Agents\BetaManagedAgentsAgentToolsetDefaultConfigParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsAlwaysAskPolicy;
  use Anthropic\Beta\Agents\BetaManagedAgentsAutoPolicy;
  use Anthropic\Beta\Agents\BetaManagedAgentsBashToolConfigParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsMCPToolsetDefaultConfigParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsMCPToolsetParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsURLMCPServerParams;

  $agent = $client->beta->agents->create(
      name: 'Ops Agent',
      model: 'claude-opus-5-6',
      mcpServers: [
          BetaManagedAgentsURLMCPServerParams::with(
              name: 'github',
              url: 'https://mcp.example.com/github',
          ),
      ],
      tools: [
          BetaManagedAgentsAgentToolset20260401Params::with(
              defaultConfig: BetaManagedAgentsAgentToolsetDefaultConfigParams::with(
                  permissionPolicy: BetaManagedAgentsAutoPolicy::with(),
              ),
              configs: [
                  BetaManagedAgentsBashToolConfigParams::with(
                      permissionPolicy: BetaManagedAgentsAlwaysAskPolicy::with(),
                  ),
              ],
          ),
          BetaManagedAgentsMCPToolsetParams::with(
              mcpServerName: 'github',
              defaultConfig: BetaManagedAgentsMCPToolsetDefaultConfigParams::with(
                  permissionPolicy: BetaManagedAgentsAutoPolicy::with(),
              ),
          ),
      ],
  );
  ```

  ```ruby Ruby
  agent = client.beta.agents.create(
    name: "Ops Agent",
    model: "claude-opus-5-6",
    mcp_servers: [
      {type: "url", name: "github", url: "https://mcp.example.com/github"}
    ],
    tools: [
      {
        type: "agent_toolset_20260401",
        default_config: {
          permission_policy: {type: "auto"}
        },
        configs: [
          {name: "bash", permission_policy: {type: "always_ask"}}
        ]
      },
      {
        type: "mcp_toolset",
        mcp_server_name: "github",
        default_config: {
          permission_policy: {type: "auto"}
        }
      }
    ]
  )
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::agents::{
          AgentCreateParams, BetaManagedAgentsAgentToolset20260401Params,
          BetaManagedAgentsAgentToolsetDefaultConfigParams, BetaManagedAgentsBashToolConfigParams,
          BetaManagedAgentsMcpToolsetDefaultConfigParams, BetaManagedAgentsMcpToolsetParams,
          BetaManagedAgentsModel, BetaManagedAgentsPermissionPolicy,
          BetaManagedAgentsUrlMcpServerParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let server = BetaManagedAgentsUrlMcpServerParams::builder()
          .name("github")
          .url("https://mcp.example.com/github")
          .build();

      let defaults = BetaManagedAgentsAgentToolsetDefaultConfigParams::new()
          .permission_policy(BetaManagedAgentsPermissionPolicy::auto());
      let bash = BetaManagedAgentsBashToolConfigParams::new()
          .permission_policy(BetaManagedAgentsPermissionPolicy::always_ask());
      let toolset = BetaManagedAgentsAgentToolset20260401Params::new()
          .default_config(defaults)
          .add_config(bash);

      let mcp_defaults = BetaManagedAgentsMcpToolsetDefaultConfigParams::new()
          .permission_policy(BetaManagedAgentsPermissionPolicy::auto());
      let mcp_toolset = BetaManagedAgentsMcpToolsetParams::new("github").default_config(mcp_defaults);

      let params = AgentCreateParams::builder()
          .name("Ops Agent")
          .model(BetaManagedAgentsModel::ClaudeOpus5_6)
          .add_mcp_server(server)
          .add_tool(toolset)
          .add_tool(mcp_toolset)
          .build();
      let agent = client.beta().agents().create(params).await?;
      Ok(())
  }
  ```

  ```hcl Terraform
  resource "anthropic_beta_agent" "ops_agent" {
    name  = "Ops Agent"
    model = { id = "claude-opus-5-6" }
    mcp_servers = [
      { url = { name = "github", url = "https://mcp.example.com/github" } },
    ]
    tools = [
      {
        agent_toolset_20260401 = {
          default_config = {
            permission_policy = { auto = {} }
          }
          configs = [
            { bash = { permission_policy = { always_ask = {} } } },
          ]
        }
      },
      {
        mcp_toolset = {
          mcp_server_name = "github"
          default_config = {
            permission_policy = { auto = {} }
          }
        }
      },
    ]
  }
  ```
</CodeGroup>

What you post in `user.message` events counts as your intent, and it can lead the server to allow a call it would otherwise deny. The server doesn’t count a tool result, a fetched webpage, an MCP server’s response, or a message between [session threads](https://platform.claude.com/docs/en/managed-agents/session-threads#tool-permissions-and-custom-tools) as your intent. The server can still read them as part of the session, and what they say can influence a later decision. The server evaluates some calls as high-risk no matter who asks.

Untrusted end-user input that you relay in `user.message` events also counts as your intent, so it can lead the server to allow a call. Configure `always_ask` on the tools you would not let that end user run without review.

If a `user.message` event sets a condition for a call, a tool result can still count as evidence that the condition is met. A false result can lead the server to allow the call.

<Warning>
  `auto` is not a human checkpoint. No person reviews a call that the server allows, and its effects might not be reversible. If a person must review a tool’s calls before they run, configure `always_ask` on that tool. See [Approve risky actions](https://platform.claude.com/docs/en/managed-agents/secure-deployment#approve-risky-actions).
</Warning>

## See how each call was evaluated

Under any permission policy, each `agent.tool_use`, `agent.mcp_tool_use`, and `agent.custom_tool_use` event records the call’s permission check in two fields:

* **`evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`):** The outcome, which is `"allow"`, `"ask"`, or `"deny"`.
* **`evaluation` (csharp, go: `Evaluation`):** An object whose `type` (csharp, go: `Type`) names the policy that produced the outcome. Under `auto`, it also records the server’s determination plus a `reason_code` (java, php: `reasonCode`; csharp, go: `ReasonCode`) when the outcome is `ask` or `deny`.

For example, when `bash` is under `auto` and the server evaluates a call as high-risk, the denied call appears on the event stream as follows:

```json
{
  "type": "agent.tool_use",
  "id": "sevt_01pqr...",
  "name": "bash",
  "input": {
    "command": "rm -rf /workspace/reports"
  },
  "evaluated_permission": "deny",
  "evaluation": {
    "type": "auto",
    "evaluated_permission": {
      "type": "deny",
      "reason_code": "high_risk"
    }
  },
  "processed_at": "2026-03-25T14:05:12Z"
}
```

The `evaluation` object takes one of the forms in the following table.

| `evaluation` | Top-level `evaluated_permission` | Meaning |
| ----- | ----- | ----- |
| `{"type": "always_allow"}` | `"allow"` | The resolved policy is `always_allow`, so it allowed the call. |
| `{"type": "always_ask"}` | `"ask"` | The resolved policy is `always_ask`, so the call paused for your approval. |
| `{"type": "auto", "evaluated_permission": {"type": "allow"}}` | `"allow"` | Under `auto`, the server allowed the call. |
| `{"type": "auto", "evaluated_permission": {"type": "ask", "reason_code": "indeterminate"}}` | `"ask"` | Under `auto`, the server reached no determination, so the call paused for your approval. |
| `{"type": "auto", "evaluated_permission": {"type": "deny", "reason_code": "high_risk"}}` | `"deny"` | Under `auto`, the server evaluated the call as high-risk and denied it. |
| `{"type": "auto", "evaluated_permission": {"type": "deny", "reason_code": "indeterminate"}}` | `"deny"` | Under `auto`, the server denied the call without a determination, such as when the organization is out of credits or at a spend limit. |

When `evaluation.type` is `"auto"`, its nested `evaluated_permission.type` repeats the event’s top-level `evaluated_permission`, so you can read the outcome from either field. A `reason_code` is a value for your client to branch on and keep in audit records, not text to display to end users.

`evaluation` is absent in two cases. When the agent names a tool that is not enabled in the session, the server denies the call without evaluating a policy: the event carries `evaluated_permission: "deny"` and no `evaluation`. Events recorded before `evaluation` was introduced also omit it: read those as `always_allow` when `evaluated_permission` is `"allow"` and as `always_ask` when it is `"ask"`. In a session with async tools, see [How scripts run](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-scripts-run) for which calls to a tool that is not enabled have an event.

On [Amazon Bedrock](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#permission-policy-defaults), an `agent.custom_tool_use` event has `evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`) only if one of the agent’s custom tools sets a `permission_policy` (java, php: `permissionPolicy`; csharp, go: `PermissionPolicy`).

Write your client to tolerate a `type` (csharp, go: `Type`) in `evaluation` (csharp, go: `Evaluation`) or a `reason_code` (java, php: `reasonCode`; csharp, go: `ReasonCode`) it does not recognize.

## Respond to confirmation requests

A tool call evaluates to `ask` under an `always_ask` policy, or under `auto` when the server reaches no determination. When that occurs:

1. The session emits an `agent.tool_use`, `agent.mcp_tool_use`, or `agent.custom_tool_use` event.
2. Send a `user.tool_confirmation` for each call whose `evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`) is `"ask"`, passing the event ID in the `tool_use_id` (java: `toolUseId`; php: `toolUseID`; csharp, go: `ToolUseID`) parameter. Set `result` (csharp, go: `Result`) to `"allow"` or `"deny"`. Use `deny_message` (java, php: `denyMessage`; csharp, go: `DenyMessage`) to explain a denial. You can send several confirmations in a single `events` request.
3. Allowed tools run, and your application runs allowed custom tools and sends their results. Denied tools do not run, and the agent receives a tool result saying the call was rejected, including your `deny_message` (java, php: `denyMessage`; csharp, go: `DenyMessage`). Once you resolve all blocking calls, the session continues.

If a call is still waiting when the session has nothing else to do, the session emits a `session.status_idle` event whose `stop_reason.type` is `requires_action`. Its `stop_reason.event_ids` lists the calls still waiting on you, including custom tool calls that need a [custom tool result](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#return-a-custom-tool-result).

For example, a `bash` call paused under an `always_ask` policy appears on the stream as follows:

```json
{
  "type": "agent.tool_use",
  "id": "sevt_01def...",
  "name": "bash",
  "input": {
    "command": "pip install -r requirements.txt"
  },
  "evaluated_permission": "ask",
  "evaluation": {
    "type": "always_ask"
  },
  "processed_at": "2026-03-25T14:01:45Z"
}
```

If you send a `user.tool_confirmation` for an event whose `evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`) is not `ask`, the API rejects it with a 400 error. That includes calls the server denied under `auto`: your client cannot override them.

To answer interactively instead, use `ant beta:sessions connect`, which shows the waiting call and sends this event when you allow or deny it. See [Connect to a Managed Agents session from your terminal](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/sessions-connect#follow-and-steer-the-session).

In a session with async tools, the agent’s other work can continue while a call waits for confirmation. A call that you allow can start while an earlier call still waits. The `session.status_idle` event might never come. When the call’s tool-use event arrives, answer the call with that event’s ID. See [how approvals work with async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-safety#approvals-hold-one-call).

In the following examples, the tool-use event IDs come from the `stop_reason.event_ids` array of the `session.status_idle` event for calls whose `evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`) is `ask`. Learn more about [receiving events](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#stream-events) in the Session event stream guide, or [subscribe to webhooks](https://platform.claude.com/docs/en/managed-agents/webhooks) to receive a notification when a session pauses for input.

<CodeGroup>
  ```bash cURL
  # Allow the tool to run
  curl -fsSL https://api.anthropic.com/v1/sessions/sesn_011CZkZAtmR3yMPDzynEDxu7/events \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: managed-agents-2026-04-01" \
    -H "content-type: application/json" \
    -d '{
      "events": [
        {
          "type": "user.tool_confirmation",
          "tool_use_id": "sevt_011CZkZbMpR8aS3Wtv5Yq2Ln",
          "result": "allow"
        }
      ]
    }'

  # Deny another call with an explanation
  curl -fsSL https://api.anthropic.com/v1/sessions/sesn_011CZkZAtmR3yMPDzynEDxu7/events \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: managed-agents-2026-04-01" \
    -H "content-type: application/json" \
    -d '{
      "events": [
        {
          "type": "user.tool_confirmation",
          "tool_use_id": "sevt_011CZkZcNqT9bT4Xuw6Zr3Mo",
          "result": "deny",
          "deny_message": "Do not create issues in the production project. Use the staging project."
        }
      ]
    }'
  ```

  ```bash CLI
  # Allow the tool to run
  ant beta:sessions:events send \
    --session-id sesn_011CZkZAtmR3yMPDzynEDxu7 \
    --event '{type: user.tool_confirmation, tool_use_id: sevt_011CZkZbMpR8aS3Wtv5Yq2Ln, result: allow}'

  # Deny another call with an explanation
  ant beta:sessions:events send \
    --session-id sesn_011CZkZAtmR3yMPDzynEDxu7 \
    --event '{type: user.tool_confirmation, tool_use_id: sevt_011CZkZcNqT9bT4Xuw6Zr3Mo, result: deny, deny_message: "Do not create issues in the production project. Use the staging project."}'
  ```

  ```python Python
  # Allow the tool to run
  client.beta.sessions.events.send(
      "sesn_011CZkZAtmR3yMPDzynEDxu7",
      events=[
          {
              "type": "user.tool_confirmation",
              "tool_use_id": "sevt_011CZkZbMpR8aS3Wtv5Yq2Ln",
              "result": "allow",
          },
      ],
  )

  # Deny another call with an explanation
  client.beta.sessions.events.send(
      "sesn_011CZkZAtmR3yMPDzynEDxu7",
      events=[
          {
              "type": "user.tool_confirmation",
              "tool_use_id": "sevt_011CZkZcNqT9bT4Xuw6Zr3Mo",
              "result": "deny",
              "deny_message": "Do not create issues in the production project. Use the staging project.",
          },
      ],
  )
  ```

  ```typescript TypeScript
  // Allow the tool to run
  await client.beta.sessions.events.send("sesn_011CZkZAtmR3yMPDzynEDxu7", {
    events: [
      {
        type: "user.tool_confirmation",
        tool_use_id: "sevt_011CZkZbMpR8aS3Wtv5Yq2Ln",
        result: "allow"
      }
    ]
  });

  // Deny another call with an explanation
  await client.beta.sessions.events.send("sesn_011CZkZAtmR3yMPDzynEDxu7", {
    events: [
      {
        type: "user.tool_confirmation",
        tool_use_id: "sevt_011CZkZcNqT9bT4Xuw6Zr3Mo",
        result: "deny",
        deny_message: "Do not create issues in the production project. Use the staging project."
      }
    ]
  });
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Sessions.Events;

  // Allow the tool to run
  await client.Beta.Sessions.Events.Send("sesn_011CZkZAtmR3yMPDzynEDxu7", new()
  {
      Events =
      [
          new BetaManagedAgentsUserToolConfirmationEventParams
          {
              ToolUseID = "sevt_011CZkZbMpR8aS3Wtv5Yq2Ln",
              Result = "allow",
          },
      ],
  });

  // Deny another call with an explanation
  await client.Beta.Sessions.Events.Send("sesn_011CZkZAtmR3yMPDzynEDxu7", new()
  {
      Events =
      [
          new BetaManagedAgentsUserToolConfirmationEventParams
          {
              ToolUseID = "sevt_011CZkZcNqT9bT4Xuw6Zr3Mo",
              Result = "deny",
              DenyMessage = "Do not create issues in the production project. Use the staging project.",
          },
      ],
  });
  ```

  ```go Go
  // Allow the tool to run
  _, err := client.Beta.Sessions.Events.Send(ctx, "sesn_011CZkZAtmR3yMPDzynEDxu7", anthropic.BetaSessionEventSendParams{
  	Events: []anthropic.BetaManagedAgentsEventParamsUnion{{
  		OfUserToolConfirmation: &anthropic.BetaManagedAgentsUserToolConfirmationEventParams{
  			ToolUseID: "sevt_011CZkZbMpR8aS3Wtv5Yq2Ln",
  			Result:    anthropic.BetaManagedAgentsUserToolConfirmationEventParamsResultAllow,
  		},
  	}},
  })
  if err != nil {
  	panic(err)
  }

  // Deny another call with an explanation
  _, err = client.Beta.Sessions.Events.Send(ctx, "sesn_011CZkZAtmR3yMPDzynEDxu7", anthropic.BetaSessionEventSendParams{
  	Events: []anthropic.BetaManagedAgentsEventParamsUnion{{
  		OfUserToolConfirmation: &anthropic.BetaManagedAgentsUserToolConfirmationEventParams{
  			ToolUseID:   "sevt_011CZkZcNqT9bT4Xuw6Zr3Mo",
  			Result:      anthropic.BetaManagedAgentsUserToolConfirmationEventParamsResultDeny,
  			DenyMessage: anthropic.String("Do not create issues in the production project. Use the staging project."),
  		},
  	}},
  })
  if err != nil {
  	panic(err)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.sessions.events.BetaManagedAgentsUserToolConfirmationEventParams;
  import com.anthropic.models.beta.sessions.events.EventSendParams;

  // Allow the tool to run
  client.beta().sessions().events().send(
      "sesn_011CZkZAtmR3yMPDzynEDxu7",
      EventSendParams.builder()
          .addEvent(
              BetaManagedAgentsUserToolConfirmationEventParams.builder()
                  .toolUseId("sevt_011CZkZbMpR8aS3Wtv5Yq2Ln")
                  .result(BetaManagedAgentsUserToolConfirmationEventParams.Result.ALLOW)
                  .build()
          )
          .build()
  );

  // Deny another call with an explanation
  client.beta().sessions().events().send(
      "sesn_011CZkZAtmR3yMPDzynEDxu7",
      EventSendParams.builder()
          .addEvent(
              BetaManagedAgentsUserToolConfirmationEventParams.builder()
                  .toolUseId("sevt_011CZkZcNqT9bT4Xuw6Zr3Mo")
                  .result(BetaManagedAgentsUserToolConfirmationEventParams.Result.DENY)
                  .denyMessage("Do not create issues in the production project. Use the staging project.")
                  .build()
          )
          .build()
  );
  ```

  ```php PHP
  use Anthropic\Beta\Sessions\Events\ManagedAgentsUserToolConfirmationEventParams;

  // Allow the tool to run
  $client->beta->sessions->events->send(
      'sesn_011CZkZAtmR3yMPDzynEDxu7',
      events: [
          ManagedAgentsUserToolConfirmationEventParams::with(
              toolUseID: 'sevt_011CZkZbMpR8aS3Wtv5Yq2Ln',
              result: 'allow',
          ),
      ],
  );

  // Deny another call with an explanation
  $client->beta->sessions->events->send(
      'sesn_011CZkZAtmR3yMPDzynEDxu7',
      events: [
          ManagedAgentsUserToolConfirmationEventParams::with(
              toolUseID: 'sevt_011CZkZcNqT9bT4Xuw6Zr3Mo',
              result: 'deny',
              denyMessage: 'Do not create issues in the production project. Use the staging project.',
          ),
      ],
  );
  ```

  ```ruby Ruby
  # Allow the tool to run
  client.beta.sessions.events.send_(
    "sesn_011CZkZAtmR3yMPDzynEDxu7",
    events: [
      {
        type: "user.tool_confirmation",
        tool_use_id: "sevt_011CZkZbMpR8aS3Wtv5Yq2Ln",
        result: "allow"
      }
    ]
  )

  # Deny another call with an explanation
  client.beta.sessions.events.send_(
    "sesn_011CZkZAtmR3yMPDzynEDxu7",
    events: [
      {
        type: "user.tool_confirmation",
        tool_use_id: "sevt_011CZkZcNqT9bT4Xuw6Zr3Mo",
        result: "deny",
        deny_message: "Do not create issues in the production project. Use the staging project."
      }
    ]
  )
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::sessions::events::{
          BetaManagedAgentsUserToolConfirmationEventParams,
          BetaManagedAgentsUserToolConfirmationResult, EventSendParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      // Allow the tool to run
      let allow = BetaManagedAgentsUserToolConfirmationEventParams::builder()
          .tool_use_id("sevt_011CZkZbMpR8aS3Wtv5Yq2Ln")
          .result(BetaManagedAgentsUserToolConfirmationResult::Allow)
          .build();
      let params = EventSendParams::builder()
          .session_id("sesn_011CZkZAtmR3yMPDzynEDxu7")
          .add_event(allow)
          .build();
      client.beta().sessions().events().send(params).await?;

      // Deny another call with an explanation
      let deny = BetaManagedAgentsUserToolConfirmationEventParams::builder()
          .tool_use_id("sevt_011CZkZcNqT9bT4Xuw6Zr3Mo")
          .result(BetaManagedAgentsUserToolConfirmationResult::Deny)
          .deny_message("Do not create issues in the production project. Use the staging project.")
          .build();
      let params = EventSendParams::builder()
          .session_id("sesn_011CZkZAtmR3yMPDzynEDxu7")
          .add_event(deny)
          .build();
      client.beta().sessions().events().send(params).await?;
      Ok(())
  }
  ```
</CodeGroup>

## Custom tools

Before you set a policy on a custom tool, make sure your application acts on each call’s outcome. Otherwise, it can run denied calls or calls that are waiting for approval. Older tool runners and environment workers can run denied calls too, so update to the latest SDK version first.

To set the policy, add `permission_policy` (java, php: `permissionPolicy`; csharp, go: `PermissionPolicy`) to the [custom tool definition](https://platform.claude.com/docs/en/managed-agents/tools#custom-tools). With `auto`, the server relies on the tool’s name and description, so describe what the tool changes.

The following example sets `auto` on a tool that adds a note to a support ticket:

<CodeGroup defaultLanguage="CLI">
  ```bash cURL
  curl -fsSL https://api.anthropic.com/v1/agents \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: managed-agents-2026-04-01" \
    -H "content-type: application/json" \
    -d '{
      "name": "Support Agent",
      "model": "claude-opus-5-6",
      "tools": [
        {
          "type": "custom",
          "name": "add_ticket_note",
          "description": "Add an internal note to one support ticket and return the note ID.",
          "input_schema": {
            "type": "object",
            "properties": {
              "ticket_id": {"type": "string", "description": "The ticket ID"},
              "note": {"type": "string", "description": "The text of the note"}
            },
            "required": ["ticket_id", "note"]
          },
          "permission_policy": {"type": "auto"}
        }
      ]
    }'
  ```

  <CodeGroupItem>
    ```bash CLI
    ant apply agent.md
    ```

    <File filename="agent.md">
      ```markdown
      ---
      name: Support Agent
      model: claude-opus-5-6
      tools:
        - type: custom
          name: add_ticket_note
          description: Add an internal note to one support ticket and return the note ID.
          input_schema:
            type: object
            properties:
              ticket_id:
                type: string
                description: The ticket ID
              note:
                type: string
                description: The text of the note
            required:
              - ticket_id
              - note
          permission_policy:
            type: auto
      ---
      ```
    </File>
  </CodeGroupItem>

  ```python Python
  agent = client.beta.agents.create(
      name="Support Agent",
      model="claude-opus-5-6",
      tools=[
          {
              "type": "custom",
              "name": "add_ticket_note",
              "description": "Add an internal note to one support ticket and return the note ID.",
              "input_schema": {
                  "type": "object",
                  "properties": {
                      "ticket_id": {"type": "string", "description": "The ticket ID"},
                      "note": {"type": "string", "description": "The text of the note"},
                  },
                  "required": ["ticket_id", "note"],
              },
              "permission_policy": {"type": "auto"},
          },
      ],
  )
  ```

  ```typescript TypeScript
  const agent = await client.beta.agents.create({
    name: "Support Agent",
    model: "claude-opus-5-6",
    tools: [
      {
        type: "custom",
        name: "add_ticket_note",
        description: "Add an internal note to one support ticket and return the note ID.",
        input_schema: {
          type: "object",
          properties: {
            ticket_id: { type: "string", description: "The ticket ID" },
            note: { type: "string", description: "The text of the note" }
          },
          required: ["ticket_id", "note"]
        },
        permission_policy: { type: "auto" }
      }
    ]
  });
  ```

  ```csharp C#
  using System.Collections.Generic;
  using System.Text.Json;
  using Anthropic.Models.Beta.Agents;

  var agent = await client.Beta.Agents.Create(new()
  {
      Name = "Support Agent",
      Model = BetaManagedAgentsModel.ClaudeOpus5_6,
      Tools =
      [
          new BetaManagedAgentsCustomToolParams
          {
              Name = "add_ticket_note",
              Description = "Add an internal note to one support ticket and return the note ID.",
              InputSchema = new()
              {
                  Properties = new Dictionary<string, JsonElement>
                  {
                      ["ticket_id"] = JsonSerializer.SerializeToElement(
                          new { type = "string", description = "The ticket ID" }
                      ),
                      ["note"] = JsonSerializer.SerializeToElement(
                          new { type = "string", description = "The text of the note" }
                      ),
                  },
                  Required = ["ticket_id", "note"],
              },
              PermissionPolicy = new BetaManagedAgentsAutoPolicy(),
          },
      ],
  });
  ```

  ```go Go
  agent, err := client.Beta.Agents.New(ctx, anthropic.BetaAgentNewParams{
  	Name: "Support Agent",
  	Model: anthropic.BetaManagedAgentsModelConfigParams{
  		ID: anthropic.BetaManagedAgentsModelClaudeOpus5_6,
  	},
  	Tools: []anthropic.BetaAgentNewParamsToolUnion{{
  		OfCustom: &anthropic.BetaManagedAgentsCustomToolParams{
  			Name:        "add_ticket_note",
  			Description: "Add an internal note to one support ticket and return the note ID.",
  			InputSchema: anthropic.BetaManagedAgentsCustomToolInputSchemaParam{
  				Properties: map[string]any{
  					"ticket_id": map[string]any{
  						"type":        "string",
  						"description": "The ticket ID",
  					},
  					"note": map[string]any{
  						"type":        "string",
  						"description": "The text of the note",
  					},
  				},
  				Required: []string{"ticket_id", "note"},
  			},
  			PermissionPolicy: anthropic.BetaManagedAgentsCustomToolParamsPermissionPolicyUnion{
  				OfAuto: &anthropic.BetaManagedAgentsAutoPolicyParam{},
  			},
  		},
  	}},
  })
  if err != nil {
  	panic(err)
  }
  ```

  ```java Java
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.beta.agents.*;
  import java.util.Map;

  void main() {
      // ...
      var agent = client.beta().agents().create(
          AgentCreateParams.builder()
              .name("Support Agent")
              .model(BetaManagedAgentsModel.CLAUDE_OPUS_5_6)
              .addTool(
                  BetaManagedAgentsCustomToolParams.builder()
                      .name("add_ticket_note")
                      .description("Add an internal note to one support ticket and return the note ID.")
                      .inputSchema(
                          BetaManagedAgentsCustomToolInputSchema.builder()
                              .properties(
                                  BetaManagedAgentsCustomToolInputSchema.Properties.builder()
                                      .putAdditionalProperty(
                                          "ticket_id",
                                          JsonValue.from(Map.of("type", "string", "description", "The ticket ID"))
                                      )
                                      .putAdditionalProperty(
                                          "note",
                                          JsonValue.from(Map.of("type", "string", "description", "The text of the note"))
                                      )
                                      .build()
                              )
                              .addRequired("ticket_id")
                              .addRequired("note")
                              .build()
                      )
                      .permissionPolicy(BetaManagedAgentsAutoPolicy.builder().build())
                      .build()
              )
              .build()
      );
  }
  ```

  ```php PHP
  use Anthropic\Beta\Agents\BetaManagedAgentsAutoPolicy;
  use Anthropic\Beta\Agents\BetaManagedAgentsCustomToolInputSchema;
  use Anthropic\Beta\Agents\BetaManagedAgentsCustomToolParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsModel;

  $agent = $client->beta->agents->create(
      name: 'Support Agent',
      model: BetaManagedAgentsModel::CLAUDE_OPUS_5_6,
      tools: [
          BetaManagedAgentsCustomToolParams::with(
              name: 'add_ticket_note',
              description: 'Add an internal note to one support ticket and return the note ID.',
              inputSchema: BetaManagedAgentsCustomToolInputSchema::with(
                  properties: [
                      'ticket_id' => ['type' => 'string', 'description' => 'The ticket ID'],
                      'note' => ['type' => 'string', 'description' => 'The text of the note'],
                  ],
                  required: ['ticket_id', 'note'],
              ),
              permissionPolicy: BetaManagedAgentsAutoPolicy::with(),
          ),
      ],
  );
  ```

  ```ruby Ruby
  agent = client.beta.agents.create(
    name: "Support Agent",
    model: Anthropic::Beta::BetaManagedAgentsModel::CLAUDE_OPUS_5_6,
    tools: [
      {
        type: "custom",
        name: "add_ticket_note",
        description: "Add an internal note to one support ticket and return the note ID.",
        input_schema: {
          type: "object",
          properties: {
            ticket_id: { type: "string", description: "The ticket ID" },
            note: { type: "string", description: "The text of the note" }
          },
          required: ["ticket_id", "note"]
        },
        permission_policy: { type: "auto" }
      }
    ]
  )
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::agents::{
          AgentCreateParams, BetaManagedAgentsCustomToolInputSchema,
          BetaManagedAgentsCustomToolParams, BetaManagedAgentsModel,
          BetaManagedAgentsPermissionPolicy,
      },
  };
  use serde_json::json;

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let schema = BetaManagedAgentsCustomToolInputSchema::try_from(json!({
          "type": "object",
          "properties": {
              "ticket_id": { "type": "string", "description": "The ticket ID" },
              "note": { "type": "string", "description": "The text of the note" },
          },
          "required": ["ticket_id", "note"],
      }))?;
      let tool = BetaManagedAgentsCustomToolParams::builder()
          .name("add_ticket_note")
          .description("Add an internal note to one support ticket and return the note ID.")
          .input_schema(schema)
          .permission_policy(BetaManagedAgentsPermissionPolicy::auto())
          .build();

      let params = AgentCreateParams::builder()
          .name("Support Agent")
          .model(BetaManagedAgentsModel::ClaudeOpus5_6)
          .add_tool(tool)
          .build();
      let agent = client.beta().agents().create(params).await?;
      Ok(())
  }
  ```
</CodeGroup>

### Act on the outcome of each call

In your application, check the [`evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`) value](https://platform.claude.com/docs/en/managed-agents/permission-policies#see-how-each-call-was-evaluated) on each call before you run it:

* **`allow`:** Run the tool and [send the result](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#return-a-custom-tool-result).
* **`ask`:** [Approve or deny the call](https://platform.claude.com/docs/en/managed-agents/permission-policies#respond-to-confirmation-requests) first, and run it only if you approved it.
* **`deny`:** Skip the call. The agent receives a tool result saying the call was denied.

Skip any call that closed before you ran it, such as after an interrupt. See [Return a custom tool result](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#return-a-custom-tool-result).

You can use the [tool runners](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-reference#session-tool-runner) in Python SDK 2.16.0, TypeScript SDK 1.16.0, Go SDK 2.17.0, and later versions to handle this logic for you. [Environment workers](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-reference#sdk-helpers) in those versions handle it too. Your application still sends the confirmation for an `ask` call.

## Next steps

<CardGroup cols={2}>
  <Card title="Skills" icon="books" href="https://platform.claude.com/docs/en/managed-agents/skills">
    Attach reusable, filesystem-based expertise to your agent for domain-specific workflows.
  </Card>

  <Card title="Session event stream" icon="lightning" href="https://platform.claude.com/docs/en/managed-agents/events-and-streaming">
    Send events, stream responses, and interrupt or redirect your session while it runs.
  </Card>
</CardGroup>

## Availability

Permission policies are in beta on every model.

### API support

* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Always on.

#### Claude API, [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Beta | [All models](https://platform.claude.com/docs/en/models/overview) |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)

| API | Status | Models |
| ----- | ----- | ----- |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Beta<sup>1</sup> | All models |

1. On Amazon Bedrock, an agent toolset or MCP toolset that a request sends with no permission policy gets `auto`, or `always_ask` where `auto` isn’t available. See [Permission policy defaults](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#permission-policy-defaults).

### Required beta headers

[Beta headers overview](https://platform.claude.com/docs/en/api/beta-headers)

Beta headers allow you to access experimental features and new model capabilities before they become part of the standard API.

* `managed-agents-2026-04-01`

### Data handling

[Data handling overview](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility)

| Item | Zero data retention | HIPAA |
| ----- | ----- | ----- |
| Status | Not eligible | Not eligible |
| Details | Not eligible for ZDR, except for self-hosted Managed Agents under Legacy ZDR. Sessions are stateful resources; transcripts persist until you delete them. [Learn more](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#how-long-data-is-kept) | Not eligible for HIPAA. Applies to all Managed Agents sub-features. |

Applicable endpoints:

* `/v1/agents`
* `/v1/sessions`
* `/v1/environments`
