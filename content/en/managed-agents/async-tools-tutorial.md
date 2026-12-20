---
title: Build a client for async tools
url: https://platform.claude.com/docs/en/managed-agents/async-tools-tutorial
description: Write a complete program that runs a slow custom tool in the background and messages the agent while the tool runs.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

Suppose you ask your release agent to deploy, and then remember that the release note is due. You want the draft now, not after the deploy ends.

In this tutorial, you’ll build a client that gets both from one session with [async tools](https://platform.claude.com/docs/en/managed-agents/async-tools). You’ll learn how to run a custom tool in the background, send a message while it runs, and tell when the turn is over. It takes about 10 minutes.

## Before you begin

You need the following:

* The [latest version of the SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions)
* A credential that the SDK can find, such as your [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli)
* An [agent environment](https://platform.claude.com/docs/en/managed-agents/environments)

## Create the agent

Create an agent with one [custom tool](https://platform.claude.com/docs/en/managed-agents/tools#custom-tools), `deploy`. Async tools need no change to a tool’s definition:

<CodeGroup defaultLanguage="CLI">
  <CodeGroupItem>
    This request sends the access token from your [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli). A workload, such as a CI job, uses a token from [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead. If you have a Developer API key, [send the key in place of the token](https://platform.claude.com/docs/en/manage-claude/api-keys#run-the-docs-samples-with-a-key).

    ```bash cURL
    curl -fsSL https://api.anthropic.com/v1/agents \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -H "anthropic-beta: managed-agents-2026-04-01" \
      -H "content-type: application/json" \
      -d '{
        "name": "Release Agent",
        "model": "claude-opus-5-5",
        "tools": [
          {
            "type": "custom",
            "name": "deploy",
            "description": "Deploy a Git branch to staging",
            "input_schema": {
              "type": "object",
              "properties": {
                "branch": {"type": "string", "description": "Branch name"}
              },
              "required": ["branch"]
            }
          }
        ]
      }'
    ```
  </CodeGroupItem>

  <CodeGroupItem>
    ```bash CLI
    ant apply agent.md
    ```

    <File filename="agent.md">
      ```markdown
      ---
      name: Release Agent
      model: claude-opus-5-5
      tools:
        - type: custom
          name: deploy
          description: Deploy a Git branch to staging
          input_schema:
            type: object
            properties:
              branch:
                type: string
                description: Branch name
            required:
              - branch
      ---
      ```
    </File>

    The agent’s ID is in `claude-lock.json`.
  </CodeGroupItem>

  ```python Python
  from anthropic import Anthropic

  client = Anthropic()

  agent = client.beta.agents.create(
      name="Release Agent",
      model="claude-opus-5-5",
      tools=[
          {
              "type": "custom",
              "name": "deploy",
              "description": "Deploy a Git branch to staging",
              "input_schema": {
                  "type": "object",
                  "properties": {
                      "branch": {"type": "string", "description": "Branch name"},
                  },
                  "required": ["branch"],
              },
          },
      ],
  )
  print(agent.id)
  ```

  ```typescript TypeScript
  import Anthropic from "@anthropic-ai/sdk";

  const client = new Anthropic();

  const agent = await client.beta.agents.create({
    name: "Release Agent",
    model: "claude-opus-5-5",
    tools: [
      {
        type: "custom",
        name: "deploy",
        description: "Deploy a Git branch to staging",
        input_schema: {
          type: "object",
          properties: { branch: { type: "string", description: "Branch name" } },
          required: ["branch"]
        }
      }
    ]
  });
  console.log(agent.id);
  ```

  ```csharp C#
  using System.Text.Json;
  using Anthropic;
  using Anthropic.Models.Beta.Agents;

  var client = new AnthropicClient();

  var agent = await client.Beta.Agents.Create(new()
  {
      Name = "Release Agent",
      Model = BetaManagedAgentsModel.ClaudeOpus5_5,
      Tools =
      [
          new BetaManagedAgentsCustomToolParams
          {
              Name = "deploy",
              Description = "Deploy a Git branch to staging",
              InputSchema = new()
              {
                  Properties = new Dictionary<string, JsonElement>
                  {
                      ["branch"] = JsonSerializer.SerializeToElement(
                          new { type = "string", description = "Branch name" }
                      ),
                  },
                  Required = ["branch"],
              },
          },
      ],
  });
  Console.WriteLine(agent.ID);
  ```

  ```go Go
  package main

  import (
  	"context"
  	"fmt"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  )

  func main() {
  	client := anthropic.NewClient()
  	ctx := context.Background()

  	agent, err := client.Beta.Agents.New(ctx, anthropic.BetaAgentNewParams{
  		Name: "Release Agent",
  		Model: anthropic.BetaManagedAgentsModelConfigParams{
  			ID: anthropic.BetaManagedAgentsModelClaudeOpus5_5,
  		},
  		Tools: []anthropic.BetaAgentNewParamsToolUnion{{
  			OfCustom: &anthropic.BetaManagedAgentsCustomToolParams{
  				Name:        "deploy",
  				Description: "Deploy a Git branch to staging",
  				InputSchema: anthropic.BetaManagedAgentsCustomToolInputSchemaParam{
  					Properties: map[string]any{
  						"branch": map[string]any{
  							"type":        "string",
  							"description": "Branch name",
  						},
  					},
  					Required: []string{"branch"},
  				},
  			},
  		}},
  	})
  	if err != nil {
  		panic(err)
  	}
  	fmt.Println(agent.ID)
  }
  ```

  ```java Java
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.beta.agents.*;
  import java.util.Map;

  void main() {
      var client = AnthropicOkHttpClient.fromEnv();

      var agent = client.beta().agents().create(AgentCreateParams.builder()
          .name("Release Agent")
          .model(BetaManagedAgentsModel.CLAUDE_OPUS_5_5)
          .addTool(BetaManagedAgentsCustomToolParams.builder()
              .name("deploy")
              .description("Deploy a Git branch to staging")
              .inputSchema(BetaManagedAgentsCustomToolInputSchema.builder()
                  .properties(BetaManagedAgentsCustomToolInputSchema.Properties.builder()
                      .putAdditionalProperty("branch", JsonValue.from(Map.of(
                          "type", "string",
                          "description", "Branch name")))
                      .build())
                  .addRequired("branch")
                  .build())
              .build())
          .build());
      IO.println(agent.id());
  }
  ```

  ```php PHP
  use Anthropic\Beta\Agents\BetaManagedAgentsCustomToolInputSchema;
  use Anthropic\Beta\Agents\BetaManagedAgentsCustomToolParams;
  use Anthropic\Beta\Agents\BetaManagedAgentsModel;
  use Anthropic\Client;

  require_once __DIR__ . '/vendor/autoload.php';

  $client = new Client();

  $agent = $client->beta->agents->create(
      name: 'Release Agent',
      model: BetaManagedAgentsModel::CLAUDE_OPUS_5_5,
      tools: [
          BetaManagedAgentsCustomToolParams::with(
              name: 'deploy',
              description: 'Deploy a Git branch to staging',
              inputSchema: BetaManagedAgentsCustomToolInputSchema::with(
                  properties: ['branch' => ['type' => 'string', 'description' => 'Branch name']],
                  required: ['branch'],
              ),
          ),
      ],
  );
  echo $agent->id, PHP_EOL;
  ```

  ```ruby Ruby
  require "anthropic"

  client = Anthropic::Client.new

  agent = client.beta.agents.create(
    name: "Release Agent",
    model: Anthropic::Beta::BetaManagedAgentsModel::CLAUDE_OPUS_5_5,
    tools: [
      {
        type: :custom,
        name: "deploy",
        description: "Deploy a Git branch to staging",
        input_schema: {
          type: :object,
          properties: { branch: { type: "string", description: "Branch name" } },
          required: ["branch"]
        }
      }
    ]
  )
  puts agent.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::agents::{
          AgentCreateParams, BetaManagedAgentsCustomToolInputSchema,
          BetaManagedAgentsCustomToolParams, BetaManagedAgentsModel,
      },
  };
  use serde_json::json;

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let schema = BetaManagedAgentsCustomToolInputSchema::try_from(json!({
          "type": "object",
          "properties": {
              "branch": { "type": "string", "description": "Branch name" },
          },
          "required": ["branch"],
      }))?;
      let deploy = BetaManagedAgentsCustomToolParams::builder()
          .name("deploy")
          .description("Deploy a Git branch to staging")
          .input_schema(schema)
          .build();
      let params = AgentCreateParams::builder()
          .name("Release Agent")
          .model(BetaManagedAgentsModel::ClaudeOpus5_5)
          .add_tool(deploy)
          .build();
      let agent = client.beta().agents().create(params).await?;
      println!("{}", agent.id);
      Ok(())
  }
  ```
</CodeGroup>

Keep the agent’s ID, which starts with `agent_`.

## Create the session

Create a session for that agent, as [Turn on async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-run#turn-on-async-tools) shows. Keep the session’s ID, which starts with `sesn_`. If the request returns a 400 error, see the [errors for creating a session](https://platform.claude.com/docs/en/managed-agents/async-tools-errors#while-you-create-a-session).

## Set up the program

This section and the next two each add one part of a single program. Put the parts for your language in order in one new file. The program prints nothing until you add the last part.

The first part creates the client and defines a stand-in for your deployment code, which sleeps for 2 seconds. Replace `sesn_...` with your session’s ID:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  import threading
  import time

  from anthropic import Anthropic

  client = Anthropic()

  session_id = "sesn_..."


  def run_deploy(tool_input: dict[str, object]) -> str:
      time.sleep(2)
      if "branch" not in tool_input:
          raise ValueError("branch is required")
      return "Deployed to staging."
  ```

  ```typescript TypeScript
  import Anthropic from "@anthropic-ai/sdk";

  const client = new Anthropic();

  const sessionId = "sesn_...";

  async function runDeploy(input: Record<string, unknown>): Promise<string> {
    await new Promise((resolve) => setTimeout(resolve, 2000));
    if (!("branch" in input)) {
      throw new Error("branch is required");
    }
    return "Deployed to staging.";
  }
  ```

  ```csharp C#
  using System.Text.Json;
  using Anthropic;
  using Anthropic.Models.Beta.Sessions.Events;

  var client = new AnthropicClient();

  var sessionId = "sesn_...";

  static async Task<string> RunDeploy(IReadOnlyDictionary<string, JsonElement> input)
  {
      await Task.Delay(TimeSpan.FromSeconds(2));
      return input.ContainsKey("branch")
          ? "Deployed to staging."
          : throw new ArgumentException("branch is required");
  }
  ```

  ```go Go
  package main

  import (
  	"context"
  	"errors"
  	"fmt"
  	"log"
  	"sync"
  	"time"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  )

  func runDeploy(input map[string]any) (string, error) {
  	time.Sleep(2 * time.Second)
  	if _, ok := input["branch"]; !ok {
  		return "", errors.New("branch is required")
  	}
  	return "Deployed to staging.", nil
  }

  func main() {
  	ctx := context.Background()
  	client := anthropic.NewClient()

  	sessionID := "sesn_..."
  ```

  ```java Java
  import com.anthropic.client.AnthropicClient;
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.models.beta.sessions.events.BetaManagedAgentsAgentCustomToolUseEvent;
  import com.anthropic.models.beta.sessions.events.BetaManagedAgentsUserCustomToolResultEventParams;
  import com.anthropic.models.beta.sessions.events.BetaManagedAgentsUserMessageEventParams;
  import com.anthropic.models.beta.sessions.events.EventSendParams;

  final AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  final String sessionId = "sesn_...";

  String runDeploy(BetaManagedAgentsAgentCustomToolUseEvent.Input input) throws InterruptedException {
      Thread.sleep(Duration.ofSeconds(2));
      if (!input._additionalProperties().containsKey("branch")) {
          throw new IllegalArgumentException("branch is required");
      }
      return "Deployed to staging.";
  }
  ```

  ```php PHP
  // Start the file with the opening PHP tag
  use Anthropic\Beta\Sessions\Events\ManagedAgentsTextBlock;
  use Anthropic\Beta\Sessions\Events\ManagedAgentsUserCustomToolResultEventParams;
  use Anthropic\Beta\Sessions\Events\ManagedAgentsUserMessageEventParams;
  use Anthropic\Client;

  require_once __DIR__ . '/vendor/autoload.php';

  $client = new Client();

  $sessionId = 'sesn_...';

  $runDeploy = function (mixed $input): string {
      sleep(2);
      if (!is_array($input) || !array_key_exists('branch', $input)) {
          throw new \InvalidArgumentException('branch is required');
      }
      return 'Deployed to staging.';
  };
  ```

  ```ruby Ruby
  require "anthropic"

  client = Anthropic::Client.new

  session_id = "sesn_..."

  run_deploy = lambda do |input|
    sleep 2
    raise ArgumentError, "branch is required" unless input.key?(:branch)
    "Deployed to staging."
  end
  ```

  ```rust Rust
  use std::time::Duration;

  use anthropic::{
      Client,
      types::beta::sessions::events::{
          BetaManagedAgentsAgentCustomToolUseEvent,
          BetaManagedAgentsAgentMessageContentBlock as Block, BetaManagedAgentsEventParams,
          BetaManagedAgentsSessionStatusIdleEventStopReason as StopReason,
          BetaManagedAgentsStreamSessionEvents as Event,
          BetaManagedAgentsUserCustomToolResultEventParams, EventSendParams,
      },
  };
  use serde_json::Value;

  const SESSION_ID: &str = "sesn_...";

  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      let client = Client::from_env()?;
      serve(&client).await
  }

  async fn run_deploy(input: &Value) -> anyhow::Result<&'static str> {
      tokio::time::sleep(Duration::from_secs(2)).await;
      anyhow::ensure!(input.get("branch").is_some(), "branch is required");
      Ok("Deployed to staging.")
  }
  ```
</CodeGroup>

## Run the tool and send its result

Next, add the code that sends a message and the code that runs the tool. If the deploy fails, the program sends an error result, because a call stays open until it has a result:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  def send_message(text: str) -> None:
      client.beta.sessions.events.send(
          session_id,
          events=[{"type": "user.message", "content": [{"type": "text", "text": text}]}],
      )


  def deploy(call_id: str, tool_input: dict[str, object]) -> None:
      try:
          text, is_error = run_deploy(tool_input), False  # Your own code
      except Exception as error:
          text, is_error = f"Deploy failed: {error}", True
      client.beta.sessions.events.send(
          session_id,
          events=[
              {
                  "type": "user.custom_tool_result",
                  "custom_tool_use_id": call_id,
                  "content": [{"type": "text", "text": text}],
                  "is_error": is_error,
              },
          ],
      )
  ```

  ```typescript TypeScript
  async function sendMessage(text: string): Promise<void> {
    await client.beta.sessions.events.send(sessionId, {
      events: [{ type: "user.message", content: [{ type: "text", text }] }]
    });
  }

  async function deploy(callId: string, input: Record<string, unknown>): Promise<void> {
    let text: string;
    let isError = false;
    try {
      text = await runDeploy(input); // Your own code
    } catch (error) {
      text = `Deploy failed: ${error instanceof Error ? error.message : error}`;
      isError = true;
    }
    await client.beta.sessions.events.send(sessionId, {
      events: [
        {
          type: "user.custom_tool_result",
          custom_tool_use_id: callId,
          content: [{ type: "text", text }],
          is_error: isError
        }
      ]
    });
  }
  ```

  ```csharp C#
  Task SendMessage(string text) => client.Beta.Sessions.Events.Send(sessionId, new()
  {
      Events =
      [
          new BetaManagedAgentsUserMessageEventParams
          {
              Content = [new BetaManagedAgentsTextBlock { Text = text }],
          },
      ],
  });

  async Task Deploy(string callId, IReadOnlyDictionary<string, JsonElement> input)
  {
      var (text, isError) = ("", false);
      try
      {
          text = await RunDeploy(input);  // Your own code
      }
      catch (Exception error)
      {
          (text, isError) = ($"Deploy failed: {error.Message}", true);
      }
      try
      {
          await client.Beta.Sessions.Events.Send(sessionId, new()
          {
              Events =
              [
                  new BetaManagedAgentsUserCustomToolResultEventParams
                  {
                      CustomToolUseID = callId,
                      Content = [new BetaManagedAgentsTextBlock { Text = text }],
                      IsError = isError,
                  },
              ],
          });
      }
      catch (Exception error)
      {
          Console.Error.WriteLine(error);
      }
  }
  ```

  ```go Go
  send := func(event anthropic.BetaManagedAgentsEventParamsUnion) error {
  	_, err := client.Beta.Sessions.Events.Send(ctx, sessionID, anthropic.BetaSessionEventSendParams{
  		Events: []anthropic.BetaManagedAgentsEventParamsUnion{event},
  	})
  	return err
  }
  sendMessage := func(text string) {
  	if err := send(anthropic.BetaManagedAgentsEventParamsUnion{
  		OfUserMessage: &anthropic.BetaManagedAgentsUserMessageEventParams{
  			Content: []anthropic.BetaManagedAgentsUserMessageEventParamsContentUnion{{
  				OfText: &anthropic.BetaManagedAgentsTextBlockParam{Text: text},
  			}},
  		},
  	}); err != nil {
  		panic(err)
  	}
  }
  deploy := func(callID string, input map[string]any) {
  	text, deployErr := runDeploy(input) // Your own code
  	if deployErr != nil {
  		text = "Deploy failed: " + deployErr.Error()
  	}
  	if err := send(anthropic.BetaManagedAgentsEventParamsUnion{
  		OfUserCustomToolResult: &anthropic.BetaManagedAgentsUserCustomToolResultEventParams{
  			CustomToolUseID: callID,
  			Content: []anthropic.BetaManagedAgentsUserCustomToolResultEventParamsContentUnion{{
  				OfText: &anthropic.BetaManagedAgentsTextBlockParam{Text: text},
  			}},
  			IsError: anthropic.Bool(deployErr != nil),
  		},
  	}); err != nil {
  		log.Print(err)
  	}
  }
  ```

  ```java Java
  void sendMessage(String text) {
      client.beta().sessions().events().send(
          sessionId,
          EventSendParams.builder()
              .addEvent(BetaManagedAgentsUserMessageEventParams.builder()
                  .addTextContent(text)
                  .build())
              .build());
  }

  void deploy(String callId, BetaManagedAgentsAgentCustomToolUseEvent.Input input) {
      var result = BetaManagedAgentsUserCustomToolResultEventParams.builder()
          .customToolUseId(callId);
      try {
          var output = runDeploy(input);  // Your own code
          result.addTextContent(output)
              .isError(false);
      } catch (Exception error) {
          result.addTextContent("Deploy failed: " + error.getMessage())
              .isError(true);
      }
      client.beta().sessions().events().send(
          sessionId,
          EventSendParams.builder()
              .addEvent(result.build())
              .build());
  }
  ```

  ```php PHP
  // PHP has no built-in threads, so each call runs this command-line script again
  // in its own process. Put this block above any code that creates API resources.
  if (isset($argv[3])) {
      [, $sessionId, $callId, $input] = $argv;
      try {
          [$text, $isError] = [$runDeploy(json_decode($input, true)), false]; // Your own code
      } catch (\Throwable $error) {
          [$text, $isError] = ["Deploy failed: {$error->getMessage()}", true];
      }
      $client->beta->sessions->events->send($sessionId, events: [
          ManagedAgentsUserCustomToolResultEventParams::with(
              customToolUseID: $callId,
              content: [ManagedAgentsTextBlock::with(text: $text)],
              isError: $isError,
          ),
      ]);
      exit;
  }

  $sendMessage = fn (string $text) => $client->beta->sessions->events->send($sessionId, events: [
      ManagedAgentsUserMessageEventParams::with(content: [ManagedAgentsTextBlock::with(text: $text)]),
  ]);
  ```

  ```ruby Ruby
  send_message = lambda do |text|
    client.beta.sessions.events.send_(
      session_id,
      events: [{ type: "user.message", content: [{ type: "text", text: text }] }]
    )
  end

  deploy = lambda do |call_id, input|
    text, is_error = begin
      [run_deploy.call(input), false] # Your own code
    rescue => error
      ["Deploy failed: #{error.message}", true]
    end
    client.beta.sessions.events.send_(
      session_id,
      events: [{
        type: "user.custom_tool_result",
        custom_tool_use_id: call_id,
        content: [{ type: "text", text: text }],
        is_error: is_error
      }]
    )
  end
  ```

  ```rust Rust
  async fn send(client: &Client, event: BetaManagedAgentsEventParams) -> anyhow::Result<()> {
      let params = EventSendParams::builder()
          .session_id(SESSION_ID)
          .events([event])
          .build();
      client.beta().sessions().events().send(params).await?;
      Ok(())
  }

  async fn send_message(client: &Client, text: &str) -> anyhow::Result<()> {
      send(client, BetaManagedAgentsEventParams::user_message(text)).await
  }

  async fn deploy(
      client: Client,
      call: BetaManagedAgentsAgentCustomToolUseEvent,
  ) -> anyhow::Result<()> {
      let result = BetaManagedAgentsUserCustomToolResultEventParams::new(call.id);
      // Your own code
      let result = match run_deploy(&call.input).await {
          Ok(text) => result.content(text),
          Err(error) => result
              .content(format!("Deploy failed: {error}"))
              .is_error(true),
      };
      send(&client, result.into()).await
  }
  ```
</CodeGroup>

## Read the event stream

The last part opens the event stream and asks for a deploy. When the call’s event arrives, the program starts `deploy` in the background and asks for the release note. It keeps reading at `requires_action`, because the turn isn’t over while a call [waits on you](https://platform.claude.com/docs/en/managed-agents/async-tools#terms).

The program doesn’t check each call’s [permission outcome](https://platform.claude.com/docs/en/managed-agents/permission-policies#act-on-the-outcome-of-each-call), so use it only with tools on `always_allow`. That’s the default for a custom tool that you create through the API.

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  # Open the stream first, then send the user message
  with client.beta.sessions.events.stream(session_id) as stream:
      send_message("Deploy main to staging.")
      for event in stream:
          match event.type:
              case "agent.custom_tool_use" if event.name == "deploy":
                  # Run the tool in the background
                  threading.Thread(target=deploy, args=(event.id, event.input)).start()
                  send_message("While that runs, draft the release note.")
              case "agent.message":
                  for block in event.content:
                      if block.type == "text":
                          print(block.text)
              case "session.status_idle":
                  # At requires_action, a call waits on you, so keep reading
                  if event.stop_reason.type != "requires_action":
                      print(f"Session idle: {event.stop_reason.type}")
                      break
              case "session.status_terminated":
                  break
  ```

  ```typescript TypeScript
  // Open the stream first, then send the user message
  const stream = await client.beta.sessions.events.stream(sessionId);
  await sendMessage("Deploy main to staging.");

  events: for await (const event of stream) {
    switch (event.type) {
      case "agent.custom_tool_use":
        if (event.name === "deploy") {
          // Run the tool in the background
          deploy(event.id, event.input).catch(console.error);
          await sendMessage("While that runs, draft the release note.");
        }
        break;
      case "agent.message":
        for (const block of event.content) {
          if (block.type === "text") {
            console.log(block.text);
          }
        }
        break;
      case "session.status_idle":
        // At requires_action, a call waits on you, so keep reading
        if (event.stop_reason.type !== "requires_action") {
          console.log(`Session idle: ${event.stop_reason.type}`);
          break events;
        }
        break;
      case "session.status_terminated":
        break events;
    }
  }
  ```

  ```csharp C#
  var deploys = new List<Task>();

  // Open the stream first, then send the user message. The raw-response call
  // opens the stream now. The plain call would wait for the first read.
  using var stream = await client.Beta.Sessions.Events.WithRawResponse.StreamStreaming(sessionId);
  await SendMessage("Deploy main to staging.");

  await foreach (var streamEvent in stream.Enumerate())
  {
      if (streamEvent.Value is BetaManagedAgentsAgentCustomToolUseEvent { Name: "deploy" } call)
      {
          // Run the tool in the background
          deploys.Add(Task.Run(() => Deploy(call.ID, call.Input)));
          await SendMessage("While that runs, draft the release note.");
      }
      else if (streamEvent.Value is BetaManagedAgentsAgentMessageEvent message)
      {
          foreach (var block in message.Content)
          {
              if (block.Value is BetaManagedAgentsTextBlock textBlock)
              {
                  Console.WriteLine(textBlock.Text);
              }
          }
      }
      else if (streamEvent.Value is BetaManagedAgentsSessionStatusIdleEvent idle)
      {
          // At requires_action, a call waits on you, so keep reading
          if (idle.StopReason.Value is not BetaManagedAgentsSessionRequiresAction)
          {
              Console.WriteLine($"Session idle: {idle.StopReason.Type.Raw()}");
              break;
          }
      }
      else if (streamEvent.Value is BetaManagedAgentsSessionStatusTerminatedEvent)
      {
          break;
      }
  }
  await Task.WhenAll(deploys);
  ```

  ```go Go
  	var deploys sync.WaitGroup
  	defer deploys.Wait()

  	// Open the stream first, then send the user message
  	stream := client.Beta.Sessions.Events.StreamEvents(ctx, sessionID, anthropic.BetaSessionEventStreamParams{})
  	defer stream.Close()
  	if err := stream.Err(); err != nil {
  		panic(err)
  	}
  	sendMessage("Deploy main to staging.")

  events:
  	for stream.Next() {
  		switch event := stream.Current().AsAny().(type) {
  		case anthropic.BetaManagedAgentsAgentCustomToolUseEvent:
  			if event.Name == "deploy" {
  				// Run the tool in the background
  				deploys.Go(func() { deploy(event.ID, event.Input) })
  				sendMessage("While that runs, draft the release note.")
  			}
  		case anthropic.BetaManagedAgentsAgentMessageEvent:
  			for _, block := range event.Content {
  				if block.Type == "text" {
  					fmt.Println(block.Text)
  				}
  			}
  		case anthropic.BetaManagedAgentsSessionStatusIdleEvent:
  			// At requires_action, a call waits on you, so keep reading
  			if event.StopReason.Type != "requires_action" {
  				fmt.Printf("Session idle: %s\n", event.StopReason.Type)
  				break events
  			}
  		case anthropic.BetaManagedAgentsSessionStatusTerminatedEvent:
  			break events
  		}
  	}
  	if err := stream.Err(); err != nil {
  		panic(err)
  	}
  }
  ```

  ```java Java
  void main() {
      // Open the stream first, then send the user message
      try (var deploys = Executors.newVirtualThreadPerTaskExecutor();
          var stream = client.beta().sessions().events().streamStreaming(sessionId)) {
          sendMessage("Deploy main to staging.");

          events:
          for (var event : stream) {
              switch (event.type().value()) {
                  case AGENT_CUSTOM_TOOL_USE -> {
                      var call = event.asAgentCustomToolUse();
                      if (call.name().equals("deploy")) {
                          // Run the tool in the background
                          deploys.execute(() -> deploy(call.id(), call.input()));
                          sendMessage("While that runs, draft the release note.");
                      }
                  }
                  case AGENT_MESSAGE -> event.asAgentMessage().content().forEach(block ->
                      block.text().ifPresent(textBlock -> IO.println(textBlock.text())));
                  case SESSION_STATUS_IDLE -> {
                      // At requires_action, a call waits on you, so keep reading
                      var stopReason = event.asSessionStatusIdle().stopReason();
                      if (!stopReason.isRequiresAction()) {
                          IO.println("Session idle: " + stopReason.type().asString());
                          break events;
                      }
                  }
                  case SESSION_STATUS_TERMINATED -> {
                      break events;
                  }
                  default -> {}
              }
          }
      }
  }
  ```

  ```php PHP
  $deploys = [];

  // Open the stream first, then send the user message
  $stream = $client->beta->sessions->events->streamStream($sessionId);
  $sendMessage('Deploy main to staging.');

  foreach ($stream as $event) {
      switch (true) {
          case $event instanceof \Anthropic\Beta\Sessions\Events\ManagedAgentsAgentCustomToolUseEvent:
              if ($event->name === 'deploy') {
                  // Run the tool in the background
                  $input = json_encode($event->input, JSON_THROW_ON_ERROR);
                  $command = [PHP_BINARY, __FILE__, $sessionId, $event->id, $input];
                  $deploys[] = proc_open($command, [], $pipes)
                      ?: throw new \RuntimeException('Could not start the deploy process');
                  $sendMessage('While that runs, draft the release note.');
              }
              break;
          case $event instanceof \Anthropic\Beta\Sessions\Events\ManagedAgentsAgentMessageEvent:
              foreach ($event->content as $block) {
                  if ($block instanceof \Anthropic\Beta\Sessions\Events\ManagedAgentsTextBlock) {
                      echo $block->text, PHP_EOL;
                  }
              }
              break;
          case $event instanceof \Anthropic\Beta\Sessions\Events\ManagedAgentsSessionStatusIdleEvent:
              // At requires_action, a call waits on you, so keep reading
              if (!$event->stopReason instanceof \Anthropic\Beta\Sessions\Events\ManagedAgentsSessionRequiresAction) {
                  echo "Session idle: {$event->stopReason->type}", PHP_EOL;
                  break 2; // Break foreach loop
              }
              break;
          case $event instanceof \Anthropic\Beta\Sessions\Events\ManagedAgentsSessionStatusTerminatedEvent:
              break 2; // Break foreach loop
      }
  }
  $stream->close();
  array_map(proc_close(...), $deploys);
  ```

  ```ruby Ruby
  deploys = []

  # Open the stream first, then send the user message
  stream = client.beta.sessions.events.stream_events(session_id)
  send_message.call("Deploy main to staging.")

  stream.each do |event|
    case event
    when Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent
      next unless event.name == "deploy"
      # Run the tool in the background
      deploys << Thread.new { deploy.call(event.id, event.input) }
      send_message.call("While that runs, draft the release note.")
    when Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent
      event.content.each do |block|
        puts block.text if block.is_a?(Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock)
      end
    when Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent
      # At requires_action, a call waits on you, so keep reading
      stop_reason = event.stop_reason
      next if stop_reason.is_a?(Anthropic::Beta::Sessions::BetaManagedAgentsSessionRequiresAction)
      puts "Session idle: #{stop_reason.type}"
      break
    when Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent
      break
    end
  end
  deploys.each(&:join)
  ```

  ```rust Rust
  async fn serve(client: &Client) -> anyhow::Result<()> {
      // Open the stream first, then send the user message
      let events = client.beta().sessions().events();
      let mut stream = events.stream(SESSION_ID).await?;
      send_message(client, "Deploy main to staging.").await?;

      let mut deploys = tokio::task::JoinSet::new();
      while let Some(event) = stream.try_next().await? {
          match event {
              Event::AgentCustomToolUse(call) if call.name == "deploy" => {
                  // Run the tool in the background
                  let deploy = deploy(client.clone(), call);
                  deploys.spawn(async move {
                      if let Err(error) = deploy.await {
                          eprintln!("{error}");
                      }
                  });
                  send_message(client, "While that runs, draft the release note.").await?;
              }
              Event::AgentMessage(message) => {
                  for block in message.content {
                      if let Block::Text(block) = block {
                          println!("{}", block.text);
                      }
                  }
              }
              // At requires_action, a call waits on you, so keep reading
              Event::SessionStatusIdle(idle) => match idle.stop_reason {
                  StopReason::RequiresAction(_) => {}
                  reason => {
                      println!("Session idle: {}", reason.kind());
                      break;
                  }
              },
              Event::SessionStatusTerminated(_) => break,
              _ => {}
          }
      }
      deploys.join_all().await;
      Ok(())
  }
  ```
</CodeGroup>

## Run the program

Run the program. It prints the agent’s messages, which usually hold the draft and the outcome of the deploy. Their wording and order differ from run to run. The last line shows that the turn is over:

```text Output wrap
Session idle: end_turn
```

The stand-in can finish before the agent writes the draft. To give the draft time to arrive first, make the stand-in sleep for 60 seconds, and run the program again with a new session.

If the last line names another stop reason, see [how a thread goes idle after a stop](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-a-thread-goes-idle-after-a-stop).

## What you built

You built a client that starts a tool when its call’s event arrives, messages the agent in the meantime, and sends the result when it’s ready.

The program assumes one `deploy` call, no budget, and no other call that waits on you. To use it in your own application, replace the stand-in with your own code and [handle failures](https://platform.claude.com/docs/en/managed-agents/async-tools-run#handle-failures), such as a stream that ends early.

## Next steps

<CardGroup cols={2}>
  <Card title="Use async tools safely" icon="lock" href="https://platform.claude.com/docs/en/managed-agents/async-tools-safety">
    Keep a risky step from running before its approval.
  </Card>

  <Card title="Manage a session with async tools" icon="settings" href="https://platform.claude.com/docs/en/managed-agents/async-tools-manage">
    Send a message, end work early, or reconnect.
  </Card>
</CardGroup>
