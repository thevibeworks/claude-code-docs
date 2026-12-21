---
title: Build an async tool loop
url: https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-loop
description: Write a complete Messages API loop that runs a slow tool in the background, answers wait calls, and ends each call that it stops.
---

In this tutorial, you’ll build a complete loop for [async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools) that calls the Messages API directly. You’ll learn how to run a slow tool in the background, answer wait calls, send late results, and end the calls that you stop. It takes about 15 minutes.

Read the async tools page first. Start at [How async tools work](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#how-async-tools-work). The page explains running results, wait calls, and late results, and it lists the [models that support async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#availability-feature-support). The SDK’s [tool runner](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) doesn’t support async tools, so the loop calls the API itself.

The program has a slow tool, `run_tests`, which it runs in the background. It also has a quick tool, `list_packages`, which it answers right away. Both are stand-ins: the slow one sleeps for 10 seconds and returns a fixed summary. The program sends no [progress updates](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#send-progress-updates).

The five sections from “Declare the tools” to “Start the loop and end the calls” each add one part of a single program. Put the parts for your language in order in one file. Nothing runs until you add the last part, so the earlier parts have no output to check.

## Before you begin

You need the following:

* The [latest version of the SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions)
* A credential that the SDK can find
* For the C# program, .NET 9 or later

On your own computer, [sign in with the CLI](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli) to get a credential. [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication) lists other credentials.

## Declare the tools

Start by creating the client and declaring the tools. The client [retries a failed request](https://platform.claude.com/docs/en/api/errors#retries) up to 10 times, where the SDK’s default is 2. That way, a short API overload doesn’t end the loop while a call is running.

The wait tool is the last entry:

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  import threading
  import time
  from concurrent import futures

  import anthropic
  from anthropic.types import (
      ContentBlock,
      MessageParam,
      ToolResultBlockParam,
      ToolUnionParam,
  )

  client = anthropic.Anthropic(max_retries=10)

  MAX_WAIT_SECONDS = 600

  tools: list[ToolUnionParam] = [
      {
          "name": "run_tests",
          "description": "Run the test suite of one package. A run takes minutes.",
          "input_schema": {
              "type": "object",
              "properties": {
                  "package": {"type": "string", "description": "The name of the package"}
              },
              "required": ["package"],
          },
      },
      {
          "name": "list_packages",
          "description": "List the packages in the repository.",
          "input_schema": {"type": "object", "properties": {}},
      },
      {"type": "wait_20261101", "name": "wait", "max_wait_seconds": MAX_WAIT_SECONDS},
  ]
  ```

  ```typescript TypeScript
  import Anthropic from "@anthropic-ai/sdk";

  type ToolResult = Anthropic.ToolResultBlockParam;

  const client = new Anthropic({ maxRetries: 10 });

  const MAX_WAIT_SECONDS = 600;

  const tools: Anthropic.ToolUnion[] = [
    {
      name: "run_tests",
      description: "Run the test suite of one package. A run takes minutes.",
      input_schema: {
        type: "object",
        properties: { package: { type: "string", description: "The name of the package" } },
        required: ["package"]
      }
    },
    {
      name: "list_packages",
      description: "List the packages in the repository.",
      input_schema: { type: "object", properties: {} }
    },
    { type: "wait_20261101", name: "wait", max_wait_seconds: MAX_WAIT_SECONDS }
  ];
  ```

  ```csharp C#
  using System.Text.Json;
  using Anthropic;
  using Anthropic.Models.Messages;

  AnthropicClient client = new() { MaxRetries = 10 };

  const int MaxWaitSeconds = 600;

  List<ToolUnion> tools =
  [
      new Tool
      {
          Name = "run_tests",
          Description = "Run the test suite of one package. A run takes minutes.",
          InputSchema = new()
          {
              Properties = new Dictionary<string, JsonElement>
              {
                  ["package"] = JsonSerializer.SerializeToElement(
                      new { type = "string", description = "The name of the package" }
                  ),
              },
              Required = ["package"],
          },
      },
      new Tool
      {
          Name = "list_packages",
          Description = "List the packages in the repository.",
          InputSchema = new() { Properties = new Dictionary<string, JsonElement>() },
      },
      new WaitTool20261101 { MaxWaitSeconds = MaxWaitSeconds },
  ];
  ```

  ```go Go
  package main

  import (
  	"context"
  	"encoding/json"
  	"fmt"
  	"log"
  	"slices"
  	"sync"
  	"time"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/option"
  )

  type toolResult = anthropic.ToolResultBlockParam

  func textContent(text string) []anthropic.ToolResultBlockParamContentUnion {
  	return []anthropic.ToolResultBlockParamContentUnion{
  		{OfText: &anthropic.TextBlockParam{Text: text}},
  	}
  }

  var client = anthropic.NewClient(option.WithMaxRetries(10))

  const maxWaitSeconds = 600

  var tools = []anthropic.ToolUnionParam{
  	{OfTool: &anthropic.ToolParam{
  		Name:        "run_tests",
  		Description: anthropic.String("Run the test suite of one package. A run takes minutes."),
  		InputSchema: anthropic.ToolInputSchemaParam{
  			Properties: map[string]any{
  				"package": map[string]any{"type": "string", "description": "The name of the package"},
  			},
  			Required: []string{"package"},
  		},
  	}},
  	{OfTool: &anthropic.ToolParam{
  		Name:        "list_packages",
  		Description: anthropic.String("List the packages in the repository."),
  		InputSchema: anthropic.ToolInputSchemaParam{Properties: map[string]any{}},
  	}},
  	{OfWaitTool20261101: &anthropic.WaitTool20261101Param{
  		MaxWaitSeconds: anthropic.Int(maxWaitSeconds),
  	}},
  }
  ```

  ```java Java
  import com.anthropic.client.AnthropicClient;
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.core.JsonNumber;
  import com.anthropic.core.JsonObject;
  import com.anthropic.core.JsonString;
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.messages.ContentBlockParam;
  import com.anthropic.models.messages.Message;
  import com.anthropic.models.messages.MessageCreateParams;
  import com.anthropic.models.messages.MessageParam;
  import com.anthropic.models.messages.Model;
  import com.anthropic.models.messages.StopReason;
  import com.anthropic.models.messages.Tool;
  import com.anthropic.models.messages.ToolResultBlockParam;
  import com.anthropic.models.messages.ToolUnion;
  import com.anthropic.models.messages.ToolUseBlock;
  import com.anthropic.models.messages.WaitTool20261101;
  import java.time.Duration;
  import java.util.ArrayList;
  import java.util.LinkedHashMap;
  import java.util.List;
  import java.util.Map;
  import java.util.concurrent.CompletableFuture;
  import java.util.concurrent.ExecutorService;
  import java.util.concurrent.Executors;
  import java.util.concurrent.TimeUnit;
  import java.util.stream.Stream;

  AnthropicClient client = AnthropicOkHttpClient.builder().fromEnv().maxRetries(10).build();

  static final long MAX_WAIT_SECONDS = 600;

  List<ToolUnion> tools = List.of(
      ToolUnion.ofTool(Tool.builder()
          .name("run_tests")
          .description("Run the test suite of one package. A run takes minutes.")
          .inputSchema(Tool.InputSchema.builder()
              .properties(Tool.InputSchema.Properties.builder()
                  .putAdditionalProperty("package", JsonValue.from(Map.of(
                      "type", "string",
                      "description", "The name of the package")))
                  .build())
              .addRequired("package")
              .build())
          .build()),
      ToolUnion.ofTool(Tool.builder()
          .name("list_packages")
          .description("List the packages in the repository.")
          .inputSchema(Tool.InputSchema.builder()
              .properties(Tool.InputSchema.Properties.builder()
                  .build())
              .build())
          .build()),
      ToolUnion.ofWaitTool20261101(WaitTool20261101.builder()
          .maxWaitSeconds(MAX_WAIT_SECONDS)
          .build()));
  ```

  ```php PHP
  // Start the file with `<?php` and `require 'vendor/autoload.php';`.
  use Anthropic\Client;
  use Anthropic\Messages\AssistantMessageParam;
  use Anthropic\Messages\Message;
  use Anthropic\Messages\Model;
  use Anthropic\Messages\Tool;
  use Anthropic\Messages\ToolResultBlockParam;
  use Anthropic\Messages\ToolResultBlockParam\Status;
  use Anthropic\Messages\UserMessageParam;
  use Anthropic\Messages\WaitTool20261101;

  $client = new Client(requestOptions: ['maxRetries' => 10]);

  const MAX_WAIT_SECONDS = 600;

  $tools = [
      Tool::with(
          name: 'run_tests',
          description: 'Run the test suite of one package. A run takes minutes.',
          inputSchema: [
              'type' => 'object',
              'properties' => ['package' => ['type' => 'string', 'description' => 'The name of the package']],
              'required' => ['package'],
          ],
      ),
      Tool::with(
          name: 'list_packages',
          description: 'List the packages in the repository.',
          inputSchema: ['type' => 'object', 'properties' => []],
      ),
      WaitTool20261101::with(maxWaitSeconds: MAX_WAIT_SECONDS),
  ];
  ```

  ```ruby Ruby
  require "anthropic"

  CLIENT = Anthropic::Client.new(max_retries: 10)

  MAX_WAIT_SECONDS = 600

  TOOLS = [
    {
      name: "run_tests",
      description: "Run the test suite of one package. A run takes minutes.",
      input_schema: {
        type: "object",
        properties: {package: {type: "string", description: "The name of the package"}},
        required: ["package"]
      }
    },
    {
      name: "list_packages",
      description: "List the packages in the repository.",
      input_schema: {type: "object", properties: {}}
    },
    {type: "wait_20261101", name: "wait", max_wait_seconds: MAX_WAIT_SECONDS}
  ]
  ```

  ```rust Rust
  // cargo add anthropic schemars serde --features anthropic/schemars,serde/derive
  use std::{
      collections::HashMap,
      time::{Duration, Instant},
  };

  use anthropic::{
      Client, ClientBuilder,
      types::messages::{
          ContentBlock, Message, MessageCreateParams, MessageParam, Model, StopReason, Tool,
          ToolResultBlockParam, ToolResultBlockParamStatus as Status, ToolUnion, ToolUseBlock,
          WaitTool20261101,
      },
  };
  use schemars::JsonSchema;
  use serde::Deserialize;
  use tokio::task::{self, JoinSet};

  const MAX_WAIT_SECONDS: u64 = 600;

  #[derive(Deserialize, JsonSchema)]
  struct RunTests {
      /// The name of the package
      package: String,
  }

  #[derive(JsonSchema)]
  struct ListPackages {}

  #[derive(Deserialize)]
  struct Wait {
      timeout_seconds: Option<u64>,
  }

  fn tools() -> [ToolUnion; 3] {
      let run_tests = Tool::for_type::<RunTests>("run_tests")
          .description("Run the test suite of one package. A run takes minutes.");
      let list_packages = Tool::for_type::<ListPackages>("list_packages")
          .description("List the packages in the repository.");
      let wait = WaitTool20261101::new().max_wait_seconds(MAX_WAIT_SECONDS as i64);
      [run_tests.into(), list_packages.into(), wait.into()]
  }

  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      let client = ClientBuilder::from_env().max_retries(10).build()?;
      start_loop(&client).await
  }
  ```
</CodeGroup>

## Track the running calls

Next, add the code that starts the work, keeps track of the running calls, waits until one of them finishes, and collects the final results. It keeps each running call with the package’s name, which goes in the result if the call fails or you stop it:

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  executor = futures.ThreadPoolExecutor()
  running: dict[str, futures.Future[str]] = {}
  packages: dict[str, str] = {}
  stop = threading.Event()


  def run_tests(package: str) -> str:
      if stop.wait(timeout=10):
          raise RuntimeError("The test run was stopped.")
      # Real output is untrusted: escape its angle brackets.
      return f"{package}: 227 passed, 1 failed (test_login)"


  def start_tests(
      tool_use_id: str, tool_input: dict[str, object]
  ) -> ToolResultBlockParam:
      package = tool_input.get("package")
      if not isinstance(package, str):
          return {
              "type": "tool_result",
              "tool_use_id": tool_use_id,
              "content": "Missing input: package",
              "status": "failed",
          }
      packages[tool_use_id] = package
      running[tool_use_id] = executor.submit(run_tests, package)
      return {
          "type": "tool_result",
          "tool_use_id": tool_use_id,
          "content": f"Started the tests of {package}. They are still running.",
          "status": "running",
      }


  def take_finished(seconds: float) -> list[ToolResultBlockParam]:
      futures.wait(running.values(), timeout=seconds, return_when=futures.FIRST_COMPLETED)
      results: list[ToolResultBlockParam] = []
      for tool_use_id, future in list(running.items()):
          if not future.done():
              continue
          del running[tool_use_id]
          package = packages.pop(tool_use_id)
          error = future.exception()
          if error is None:
              results.append(
                  {
                      "type": "tool_result",
                      "tool_use_id": tool_use_id,
                      "content": future.result(),
                  }
              )
          else:
              results.append(
                  {
                      "type": "tool_result",
                      "tool_use_id": tool_use_id,
                      "content": f"{package}: {type(error).__name__}: {error}",
                      "status": "failed",
                  }
              )
      return results
  ```

  ```typescript TypeScript
  const running = new Map<string, Promise<void>>();
  const packages = new Map<string, string>();
  const finished: ToolResult[] = [];
  const stop = new AbortController();

  async function runTests(packageName: string): Promise<string> {
    await new Promise<void>((resolve, reject) => {
      const timer = setTimeout(resolve, 10_000);
      stop.signal.addEventListener("abort", () => {
        clearTimeout(timer);
        reject(new Error("The test run was stopped."));
      });
    });
    // Real output is untrusted: escape its angle brackets.
    return `${packageName}: 227 passed, 1 failed (test_login)`;
  }

  function startTests(toolUseId: string, input: unknown): ToolResult {
    const packageName = (input as { package?: unknown }).package;
    if (typeof packageName !== "string") {
      return {
        type: "tool_result",
        tool_use_id: toolUseId,
        content: "Missing input: package",
        status: "failed"
      };
    }
    const settled = runTests(packageName)
      .then(
        (output): ToolResult => ({
          type: "tool_result",
          tool_use_id: toolUseId,
          content: output
        }),
        (error: unknown): ToolResult => ({
          type: "tool_result",
          tool_use_id: toolUseId,
          content: `${packageName}: ${String(error)}`,
          status: "failed"
        })
      )
      .then((result) => {
        if (running.delete(toolUseId)) {
          packages.delete(toolUseId);
          finished.push(result);
        }
      });
    packages.set(toolUseId, packageName);
    running.set(toolUseId, settled);
    return {
      type: "tool_result",
      tool_use_id: toolUseId,
      content: `Started the tests of ${packageName}. They are still running.`,
      status: "running"
    };
  }

  async function waitForResult(seconds: number) {
    if (finished.length > 0 || running.size === 0) {
      return;
    }
    let timer: ReturnType<typeof setTimeout> | undefined;
    const timeout = new Promise<void>((resolve) => {
      timer = setTimeout(resolve, seconds * 1000);
    });
    await Promise.race([...running.values(), timeout]);
    clearTimeout(timer);
  }
  ```

  ```csharp C#
  Dictionary<string, Task<string>> running = [];

  Dictionary<string, string> packages = [];

  CancellationTokenSource stop = new();

  async Task<string> RunTests(string package)
  {
      await Task.Delay(TimeSpan.FromSeconds(10), stop.Token);
      // Real output is untrusted: escape its angle brackets.
      return $"{package}: 227 passed, 1 failed (test_login)";
  }

  ToolResultBlockParam StartTests(string toolUseId, IReadOnlyDictionary<string, JsonElement> input)
  {
      var value = input.GetValueOrDefault("package");
      if (value.ValueKind != JsonValueKind.String)
      {
          return new ToolResultBlockParam(toolUseId)
          {
              Content = "Missing input: package",
              Status = ToolResultBlockParamStatus.Failed,
          };
      }
      var package = value.GetString()!;
      packages[toolUseId] = package;
      running[toolUseId] = Task.Run(() => RunTests(package));
      return new ToolResultBlockParam(toolUseId)
      {
          Content = $"Started the tests of {package}. They are still running.",
          Status = ToolResultBlockParamStatus.Running,
      };
  }

  async Task<List<ToolResultBlockParam>> TakeFinished(double seconds)
  {
      if (running.Count > 0)
      {
          using CancellationTokenSource timer = new();
          var timeout = Task.Delay(TimeSpan.FromSeconds(seconds), timer.Token);
          await Task.WhenAny([.. running.Values, timeout]);
          timer.Cancel();
      }
      List<ToolResultBlockParam> results = [];
      foreach (var (toolUseId, task) in running.Where(call => call.Value.IsCompleted).ToList())
      {
          running.Remove(toolUseId);
          packages.Remove(toolUseId, out var package);
          try
          {
              results.Add(new ToolResultBlockParam(toolUseId) { Content = await task });
          }
          catch (Exception error)
          {
              results.Add(
                  new ToolResultBlockParam(toolUseId)
                  {
                      Content = $"{package}: {error.GetType().Name}: {error.Message}",
                      Status = ToolResultBlockParamStatus.Failed,
                  }
              );
          }
      }
      return results;
  }
  ```

  ```go Go
  var running = map[string]string{}

  var finished = make(chan toolResult)

  var workCtx, stop = context.WithCancel(context.Background())

  var work sync.WaitGroup

  func runTests(ctx context.Context, packageName string) (string, error) {
  	select {
  	case <-time.After(10 * time.Second):
  		// Real output is untrusted: escape its angle brackets.
  		return packageName + ": 227 passed, 1 failed (test_login)", nil
  	case <-ctx.Done():
  		return "", ctx.Err()
  	}
  }

  func startTests(toolUseID string, rawInput json.RawMessage) toolResult {
  	var input struct {
  		Package *string `json:"package"`
  	}
  	if err := json.Unmarshal(rawInput, &input); err != nil || input.Package == nil {
  		return toolResult{
  			ToolUseID: toolUseID,
  			Content:   textContent("Missing input: package"),
  			Status:    anthropic.ToolResultBlockParamStatusFailed,
  		}
  	}
  	packageName := *input.Package
  	running[toolUseID] = packageName
  	work.Go(func() {
  		output, err := runTests(workCtx, packageName)
  		result := toolResult{ToolUseID: toolUseID, Content: textContent(output)}
  		if err != nil {
  			result.Content = textContent(packageName + ": " + err.Error())
  			result.Status = anthropic.ToolResultBlockParamStatusFailed
  		}
  		select {
  		case finished <- result:
  		case <-workCtx.Done():
  		}
  	})
  	return toolResult{
  		ToolUseID: toolUseID,
  		Content:   textContent(fmt.Sprintf("Started the tests of %s. They are still running.", packageName)),
  		Status:    anthropic.ToolResultBlockParamStatusRunning,
  	}
  }

  func takeFinished(ctx context.Context, seconds int) []toolResult {
  	var results []toolResult
  	if len(running) > 0 {
  		select {
  		case result := <-finished:
  			results = append(results, result)
  		case <-time.After(time.Duration(seconds) * time.Second):
  		case <-ctx.Done():
  		}
  	}
  	for {
  		select {
  		case result := <-finished:
  			results = append(results, result)
  		default:
  			for _, result := range results {
  				delete(running, result.ToolUseID)
  			}
  			return results
  		}
  	}
  }
  ```

  ```java Java
  ExecutorService executor = Executors.newVirtualThreadPerTaskExecutor();
  Map<String, CompletableFuture<String>> running = new LinkedHashMap<>();
  Map<String, String> packages = new LinkedHashMap<>();

  String runTests(String packageName) {
      try {
          Thread.sleep(Duration.ofSeconds(10));
      } catch (InterruptedException e) {
          throw new IllegalStateException("The test run was stopped.", e);
      }
      // Real output is untrusted: escape its angle brackets.
      return packageName + ": 227 passed, 1 failed (test_login)";
  }

  ToolResultBlockParam startTests(ToolUseBlock call) {
      if (!(call._input() instanceof JsonObject input
              && input.values().get("package") instanceof JsonString packageInput)) {
          return ToolResultBlockParam.builder()
              .toolUseId(call.id())
              .content("Missing input: package")
              .status(ToolResultBlockParam.Status.FAILED)
              .build();
      }
      String packageName = packageInput.value();
      packages.put(call.id(), packageName);
      running.put(call.id(), CompletableFuture.supplyAsync(() -> runTests(packageName), executor));
      return ToolResultBlockParam.builder()
          .toolUseId(call.id())
          .content("Started the tests of " + packageName + ". They are still running.")
          .status(ToolResultBlockParam.Status.RUNNING)
          .build();
  }

  List<ToolResultBlockParam> takeFinished(long seconds) {
      if (!running.isEmpty()) {
          CompletableFuture.anyOf(running.values().toArray(CompletableFuture<?>[]::new))
              .completeOnTimeout(null, seconds, TimeUnit.SECONDS)
              .exceptionally(_ -> null)
              .join();
      }
      List<ToolResultBlockParam> results = new ArrayList<>();
      for (String toolUseId : List.copyOf(running.keySet())) {
          CompletableFuture<String> future = running.get(toolUseId);
          if (!future.isDone()) {
              continue;
          }
          running.remove(toolUseId);
          String packageName = packages.remove(toolUseId);
          ToolResultBlockParam.Builder result = ToolResultBlockParam.builder()
              .toolUseId(toolUseId);
          if (future.isCompletedExceptionally()) {
              result.content(packageName + ": " + future.exceptionNow())
                  .status(ToolResultBlockParam.Status.FAILED);
          } else {
              result.content(future.resultNow());
          }
          results.add(result.build());
      }
      return results;
  }
  ```

  ```php PHP
  /** @return list<string> */
  function testCommand(string $package): array
  {
      $code = 'sleep(10); echo $argv[1], ": 227 passed, 1 failed (test_login)";';

      // List form runs without a shell, and "--" ends the options,
      // so the input can't add commands or options.
      return [PHP_BINARY, '-r', $code, '--', $package];
  }

  final class BackgroundTests
  {
      /** @var array<string, array{resource, resource, string}> */
      public array $running = [];

      /** @param array<string, mixed> $input */
      public function start(string $toolUseId, array $input): ToolResultBlockParam
      {
          $package = $input['package'] ?? null;
          if (!is_string($package)) {
              return ToolResultBlockParam::with(
                  toolUseID: $toolUseId,
                  content: 'Missing input: package',
                  status: Status::FAILED,
              );
          }
          $output = tmpfile();
          try {
              $process = $output ? proc_open(testCommand($package), [1 => $output, 2 => $output], $pipes) : false;
          } catch (\ValueError) {
              $process = false; // For example, the input contains a null byte
          }
          if (!$output || !$process) {
              return ToolResultBlockParam::with(
                  toolUseID: $toolUseId,
                  content: "The tests of {$package} didn't start.",
                  status: Status::FAILED,
              );
          }
          $this->running[$toolUseId] = [$process, $output, $package];

          return ToolResultBlockParam::with(
              toolUseID: $toolUseId,
              content: "Started the tests of {$package}. They are still running.",
              status: Status::RUNNING,
          );
      }

      /** @return list<ToolResultBlockParam> */
      public function takeFinished(float $seconds): array
      {
          $results = [];
          $deadline = hrtime(true) + $seconds * 1e9; // A monotonic clock in nanoseconds
          while ($this->running !== []) {
              foreach ($this->running as $toolUseId => [$process, $output, $package]) {
                  $status = proc_get_status($process);
                  if ($status['running']) {
                      continue;
                  }
                  unset($this->running[$toolUseId]);
                  rewind($output);
                  // A request can't carry bytes that aren't valid UTF-8, so replace them.
                  // mb_scrub needs the mbstring extension.
                  $text = mb_scrub(trim((string) stream_get_contents($output)), 'UTF-8');
                  // Real output is untrusted: escape its angle brackets.
                  $results[] = $status['exitcode'] === 0
                      ? ToolResultBlockParam::with(toolUseID: $toolUseId, content: $text)
                      : ToolResultBlockParam::with(
                          toolUseID: $toolUseId,
                          content: "{$package}: exit code {$status['exitcode']}: {$text}",
                          status: Status::FAILED,
                      );
              }
              if ($results !== [] || hrtime(true) >= $deadline) {
                  break;
              }
              usleep(100_000);
          }

          return $results;
      }
  }

  $tests = new BackgroundTests();
  ```

  ```ruby Ruby
  @running = {}
  @finished = Queue.new

  def run_tests(package)
    sleep 10
    # Real output is untrusted: escape its angle brackets.
    "#{package}: 227 passed, 1 failed (test_login)"
  end

  def start_tests(tool_use_id, input)
    package = input[:package]
    unless package.is_a?(String)
      return {
        type: "tool_result",
        tool_use_id:,
        content: "Missing input: package",
        status: "failed"
      }
    end
    thread = Thread.new do
      @finished << {type: "tool_result", tool_use_id:, content: run_tests(package)}
    rescue StandardError, ScriptError => error
      @finished << {
        type: "tool_result",
        tool_use_id:,
        content: "#{package}: #{error.class}: #{error.message}",
        status: "failed"
      }
    end
    @running[tool_use_id] = [thread, package]
    {
      type: "tool_result",
      tool_use_id:,
      content: "Started the tests of #{package}. They are still running.",
      status: "running"
    }
  end

  def take_finished(seconds)
    results = []
    results << @finished.pop(timeout: seconds) unless @running.empty?
    results << @finished.pop until @finished.empty?
    results.compact.select { |result| @running.delete(result[:tool_use_id]) }
  end
  ```

  ```rust Rust
  #[derive(Default)]
  struct RunningCalls {
      tasks: JoinSet<anyhow::Result<String>>,
      // The tool use ID and the package of each task
      calls: HashMap<task::Id, (String, String)>,
  }

  async fn run_tests(package: String) -> anyhow::Result<String> {
      tokio::time::sleep(Duration::from_secs(10)).await;
      // Real output is untrusted: escape its angle brackets.
      Ok(format!("{package}: 227 passed, 1 failed (test_login)"))
  }

  impl RunningCalls {
      fn start_tests(&mut self, call: &ToolUseBlock) -> ToolResultBlockParam {
          let Ok(RunTests { package }) = call.parse_input() else {
              return call.result("Missing input: package").status(Status::Failed);
          };
          let started = format!("Started the tests of {package}. They are still running.");
          let task = self.tasks.spawn(run_tests(package.clone()));
          self.calls.insert(task.id(), (call.id.clone(), package));
          call.result(started).status(Status::Running)
      }

      async fn take_finished(&mut self, seconds: u64) -> Vec<ToolResultBlockParam> {
          let mut results = Vec::new();
          let limit = Duration::from_secs(seconds);
          let first = self.tasks.join_next_with_id();
          let mut next = tokio::time::timeout(limit, first).await.unwrap_or(None);
          while let Some(finished) = next {
              let (task, output) = match finished {
                  Ok((task, output)) => (task, output),
                  Err(error) => (error.id(), Err(error.into())),
              };
              if let Some((tool_use_id, package)) = self.calls.remove(&task) {
                  let result = ToolResultBlockParam::new(tool_use_id);
                  results.push(match output {
                      Ok(text) => result.content(text),
                      Err(error) => result
                          .content(format!("{package}: {error}"))
                          .status(Status::Failed),
                  });
              }
              next = self.tasks.try_join_next_with_id();
          }
          results
      }
  }
  ```
</CodeGroup>

## Store the conversation history

Next, add two helpers that store the conversation history. One adds a response, and the other adds results. Both follow the rules in [Send a late result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#send-a-late-result). Where the results go depends on the last message:

* If a response from Claude follows the last results, the results helper adds a new `user` message.
* If no response follows them, the results helper puts the new results in that same message. A newer result of a call replaces the older one there.

The second case comes up when [the response was empty](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#if-the-response-is-empty). The response helper leaves that response out, so no response follows the results. The loop continues. The second case also comes up when the loop stops before it stores a response: after an error or after a response that stopped early. The last part then ends the running calls.

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  messages: list[MessageParam] = [
      {
          "role": "user",
          "content": "Run the tests of the api package and tell me what failed.",
      }
  ]
  last_results: dict[str, ToolResultBlockParam] = {}


  def add_response(content: list[ContentBlock]) -> None:
      if content:
          messages.append({"role": "assistant", "content": content})
          last_results.clear()


  def add_results(results: list[ToolResultBlockParam]) -> None:
      if last_results:
          messages.pop()
      for result in results:
          last_results[result["tool_use_id"]] = result
      messages.append({"role": "user", "content": list(last_results.values())})
  ```

  ```typescript TypeScript
  const messages: Anthropic.MessageParam[] = [
    { role: "user", content: "Run the tests of the api package and tell me what failed." }
  ];
  const lastResults = new Map<string, ToolResult>();

  function addResponse(content: Anthropic.ContentBlock[]) {
    if (content.length > 0) {
      messages.push({ role: "assistant", content });
      lastResults.clear();
    }
  }

  function addResults(results: ToolResult[]) {
    if (lastResults.size > 0) {
      messages.pop();
    }
    for (const result of results) {
      lastResults.set(result.tool_use_id, result);
    }
    messages.push({ role: "user", content: [...lastResults.values()] });
  }
  ```

  ```csharp C#
  List<MessageParam> messages =
  [
      new UserMessageParam { Content = "Run the tests of the api package and tell me what failed." },
  ];

  OrderedDictionary<string, ToolResultBlockParam> lastResults = [];

  void AddResponse(IReadOnlyList<ContentBlock> content)
  {
      if (content.Count > 0)
      {
          messages.Add(
              new AssistantMessageParam
              {
                  Content = content.Select(block => new ContentBlockParam(block.Json)).ToList(),
              }
          );
          lastResults.Clear();
      }
  }

  void AddResults(List<ToolResultBlockParam> results)
  {
      if (lastResults.Count > 0)
      {
          messages.RemoveAt(messages.Count - 1);
      }
      foreach (var result in results)
      {
          lastResults[result.ToolUseID] = result;
      }
      List<ContentBlockParam> content = [.. lastResults.Values];
      messages.Add(new UserMessageParam { Content = content });
  }
  ```

  ```go Go
  var messages = []anthropic.MessageParam{
  	anthropic.NewUserMessage(
  		anthropic.NewTextBlock("Run the tests of the api package and tell me what failed."),
  	),
  }

  var lastResults []toolResult

  func addResponse(response *anthropic.Message) {
  	if len(response.Content) > 0 {
  		messages = append(messages, response.ToParam())
  		lastResults = nil
  	}
  }

  func addResults(results []toolResult) {
  	if lastResults != nil {
  		messages = messages[:len(messages)-1]
  	}
  	for _, result := range results {
  		index := slices.IndexFunc(lastResults, func(earlier toolResult) bool {
  			return earlier.ToolUseID == result.ToolUseID
  		})
  		if index < 0 {
  			lastResults = append(lastResults, result)
  		} else {
  			lastResults[index] = result
  		}
  	}
  	var blocks []anthropic.ContentBlockParamUnion
  	for _, result := range lastResults {
  		blocks = append(blocks, anthropic.ContentBlockParamUnion{OfToolResult: &result})
  	}
  	messages = append(messages, anthropic.NewUserMessage(blocks...))
  }
  ```

  ```java Java
  List<MessageParam> messages = new ArrayList<>(List.of(
      MessageParam.ofUser("Run the tests of the api package and tell me what failed.")));
  Map<String, ToolResultBlockParam> lastResults = new LinkedHashMap<>();

  void addResponse(Message response) {
      if (!response.content().isEmpty()) {
          messages.add(response.toParam());
          lastResults.clear();
      }
  }

  void addResults(List<ToolResultBlockParam> results) {
      if (!lastResults.isEmpty()) {
          messages.removeLast();
      }
      for (ToolResultBlockParam result : results) {
          lastResults.put(result.toolUseId(), result);
      }
      messages.add(MessageParam.ofUserOfContentBlockParams(lastResults.values().stream()
          .map(ContentBlockParam::ofToolResult)
          .toList()));
  }
  ```

  ```php PHP
  final class Conversation
  {
      /** @var list<UserMessageParam|AssistantMessageParam> */
      public array $messages = [];

      /** @var array<string, ToolResultBlockParam> */
      private array $lastResults = [];

      public function __construct(string $task)
      {
          $this->messages[] = UserMessageParam::with(content: $task);
      }

      public function addResponse(Message $response): void
      {
          if ($response->content !== []) {
              $this->messages[] = AssistantMessageParam::fromArray(['content' => $response->content]);
              $this->lastResults = [];
          }
      }

      /** @param list<ToolResultBlockParam> $results */
      public function addResults(array $results): void
      {
          if ($this->lastResults !== []) {
              array_pop($this->messages);
          }
          foreach ($results as $result) {
              $this->lastResults[$result->toolUseID] = $result;
          }
          $this->messages[] = UserMessageParam::with(content: array_values($this->lastResults));
      }
  }

  $conversation = new Conversation('Run the tests of the api package and tell me what failed.');
  ```

  ```ruby Ruby
  @messages = [
    {role: "user", content: "Run the tests of the api package and tell me what failed."}
  ]
  @last_results = {}

  def add_response(content)
    return if content.empty?

    @messages << {role: "assistant", content:}
    @last_results.clear
  end

  def add_results(results)
    @messages.pop unless @last_results.empty?
    results.each { |result| @last_results[result[:tool_use_id]] = result }
    @messages << {role: "user", content: @last_results.values}
  end
  ```

  ```rust Rust
  struct Conversation {
      messages: Vec<MessageParam>,
      last_results: Vec<ToolResultBlockParam>,
  }

  impl Conversation {
      fn add_response(&mut self, response: Message) {
          if !response.content.is_empty() {
              self.messages.push(response.into());
              self.last_results.clear();
          }
      }

      fn add_results(&mut self, results: Vec<ToolResultBlockParam>) {
          let last_results = &mut self.last_results;
          if !last_results.is_empty() {
              self.messages.pop();
          }
          for result in results {
              last_results.retain(|last| last.tool_use_id != result.tool_use_id);
              last_results.push(result);
          }
          self.messages.push(MessageParam::user(last_results.clone()));
      }
  }
  ```
</CodeGroup>

## Write the loop

Now, write the loop. What it does after each response depends on the response:

| Claude’s response | What the loop does |
| ----- | ----- |
| Calls `run_tests` | Starts the tests and answers right away with a running result. |
| Calls `list_packages` | Answers right away with a final result even while the tests are running. |
| Calls only `wait` with no call running | Answers right away. |
| Calls only `wait` while a call is running | Leaves the wait call unanswered (holds it) until a running call finishes or the time limit passes. Then, it answers the wait call and sends the late results in the same message. |
| Calls `wait` and another tool | Answers every call right away. Holding the wait call would delay the other tool’s first result. |
| Ends its turn while a call is running | Waits up to 30 minutes for a running call to finish and then sends the late results. If none finishes in that time, it ends. |
| Ends its turn with no call running | Ends. |
| Stops for another reason, such as `max_tokens` | Ends and leaves the response out of `messages`. |

These rules also apply:

* When the loop answers calls, late results that are ready go in the same message.
* The time limit of a hold and the wording of the answers to wait calls come from [Answer a wait call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-wait-call).
* The loop stores a response only once each of its calls has a result, so an error during a hold can’t leave a call unanswered.

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  MAX_IDLE_SECONDS = 1800


  def run_loop() -> None:
      while True:
          response = client.messages.create(
              model="claude-opus-5-6",
              max_tokens=1024,
              tools=tools,
              messages=messages,
          )
          for block in response.content:
              if block.type == "text":
                  print(block.text)
          if response.stop_reason not in ("tool_use", "end_turn"):
              print(f"Claude stopped early: {response.stop_reason}")
              return
          calls = [block for block in response.content if block.type == "tool_use"]

          if not calls:
              add_response(response.content)
              late_results = take_finished(MAX_IDLE_SECONDS)
              if not late_results:
                  return
              add_results(late_results)
              continue

          limit = 0
          if all(call.name == "wait" for call in calls):
              limit = MAX_WAIT_SECONDS
              for call in calls:
                  timeout = call.input.get("timeout_seconds")
                  if isinstance(timeout, int):
                      limit = min(limit, timeout)

          hold_start = time.monotonic()
          late_results = take_finished(limit)
          held_seconds = int(time.monotonic() - hold_start)
          first_results: list[ToolResultBlockParam] = []
          for call in calls:
              match call.name:
                  case "run_tests":
                      first_results.append(start_tests(call.id, call.input))
                  case "list_packages":
                      first_results.append(
                          {
                              "type": "tool_result",
                              "tool_use_id": call.id,
                              "content": "api, web",
                          }
                      )
                  case "wait":
                      pass  # Answered after every new call has started
                  case _:
                      first_results.append(
                          {
                              "type": "tool_result",
                              "tool_use_id": call.id,
                              "content": f"Unknown tool: {call.name}",
                              "status": "failed",
                          }
                      )

          if late_results:
              wait_answer = "A result arrived."
          elif running:
              wait_answer = f"No news. The wait ended after {held_seconds} seconds."
          else:
              wait_answer = "No call is running."
          for call in calls:
              if call.name == "wait":
                  first_results.append(
                      {
                          "type": "tool_result",
                          "tool_use_id": call.id,
                          "content": wait_answer,
                      }
                  )

          add_response(response.content)
          add_results([*first_results, *late_results])
  ```

  ```typescript TypeScript
  const MAX_IDLE_SECONDS = 1800;

  async function runLoop() {
    while (true) {
      const response = await client.messages.create({
        model: "claude-opus-5-6",
        max_tokens: 1024,
        tools,
        messages
      });
      for (const block of response.content) {
        if (block.type === "text") {
          console.log(block.text);
        }
      }
      if (response.stop_reason !== "tool_use" && response.stop_reason !== "end_turn") {
        console.log(`Claude stopped early: ${response.stop_reason}`);
        return;
      }
      const calls = response.content.filter((block) => block.type === "tool_use");

      if (calls.length === 0) {
        addResponse(response.content);
        await waitForResult(MAX_IDLE_SECONDS);
        const lateResults = finished.splice(0);
        if (lateResults.length === 0) {
          return;
        }
        addResults(lateResults);
        continue;
      }

      const holdStart = Date.now();
      if (calls.every((call) => call.name === "wait")) {
        let limit = MAX_WAIT_SECONDS;
        for (const call of calls) {
          const { timeout_seconds: timeout } = call.input as { timeout_seconds?: number };
          if (typeof timeout === "number") {
            limit = Math.min(limit, timeout);
          }
        }
        await waitForResult(limit);
      }
      const heldSeconds = Math.floor((Date.now() - holdStart) / 1000);

      const lateResults = finished.splice(0);
      const firstResults: ToolResult[] = [];
      for (const call of calls) {
        switch (call.name) {
          case "run_tests":
            firstResults.push(startTests(call.id, call.input));
            break;
          case "list_packages":
            firstResults.push({
              type: "tool_result",
              tool_use_id: call.id,
              content: "api, web"
            });
            break;
          case "wait":
            break; // Answered after every new call has started
          default:
            firstResults.push({
              type: "tool_result",
              tool_use_id: call.id,
              content: `Unknown tool: ${call.name}`,
              status: "failed"
            });
        }
      }

      let waitAnswer = "No call is running.";
      if (lateResults.length > 0) {
        waitAnswer = "A result arrived.";
      } else if (running.size > 0) {
        waitAnswer = `No news. The wait ended after ${heldSeconds} seconds.`;
      }
      for (const call of calls) {
        if (call.name === "wait") {
          firstResults.push({ type: "tool_result", tool_use_id: call.id, content: waitAnswer });
        }
      }

      addResponse(response.content);
      addResults([...firstResults, ...lateResults]);
    }
  }
  ```

  ```csharp C#
  const int MaxIdleSeconds = 1800;

  async Task RunLoop()
  {
      while (true)
      {
          var response = await client.Messages.Create(
              new MessageCreateParams
              {
                  Model = Model.ClaudeOpus5_6,
                  MaxTokens = 1024,
                  Tools = tools,
                  Messages = messages,
              }
          );
          foreach (var block in response.Content)
          {
              if (block.TryPickText(out var textBlock))
              {
                  Console.WriteLine(textBlock.Text);
              }
          }
          if (response.StopReason != StopReason.ToolUse && response.StopReason != StopReason.EndTurn)
          {
              Console.WriteLine($"Claude stopped early: {response.StopReason?.Raw()}");
              return;
          }
          var calls = response.Content.Select(block => block.Value).OfType<ToolUseBlock>().ToList();

          if (calls.Count == 0)
          {
              AddResponse(response.Content);
              var finished = await TakeFinished(MaxIdleSeconds);
              if (finished.Count == 0)
              {
                  return;
              }
              AddResults(finished);
              continue;
          }

          double limit = 0;
          if (calls.All(call => call.Name == "wait"))
          {
              limit = MaxWaitSeconds;
              foreach (var call in calls)
              {
                  var timeout = call.Input.GetValueOrDefault("timeout_seconds");
                  if (timeout.ValueKind == JsonValueKind.Number)
                  {
                      limit = Math.Clamp(timeout.GetDouble(), 0, limit);
                  }
              }
          }

          var holdStart = Environment.TickCount64;
          var lateResults = await TakeFinished(limit);
          var heldSeconds = (Environment.TickCount64 - holdStart) / 1000;
          List<ToolResultBlockParam> firstResults = [];
          foreach (var call in calls)
          {
              switch (call.Name)
              {
                  case "run_tests":
                      firstResults.Add(StartTests(call.ID, call.Input));
                      break;
                  case "list_packages":
                      firstResults.Add(new ToolResultBlockParam(call.ID) { Content = "api, web" });
                      break;
                  case "wait":
                      break; // Answered after every new call has started
                  default:
                      firstResults.Add(
                          new ToolResultBlockParam(call.ID)
                          {
                              Content = $"Unknown tool: {call.Name}",
                              Status = ToolResultBlockParamStatus.Failed,
                          }
                      );
                      break;
              }
          }

          var waitAnswer = "No call is running.";
          if (lateResults.Count > 0)
          {
              waitAnswer = "A result arrived.";
          }
          else if (running.Count > 0)
          {
              waitAnswer = $"No news. The wait ended after {heldSeconds} seconds.";
          }
          foreach (var call in calls)
          {
              if (call.Name == "wait")
              {
                  firstResults.Add(new ToolResultBlockParam(call.ID) { Content = waitAnswer });
              }
          }

          AddResponse(response.Content);
          AddResults([.. firstResults, .. lateResults]);
      }
  }
  ```

  ```go Go
  const maxIdleSeconds = 1800

  func runLoop(ctx context.Context) error {
  	for {
  		response, err := client.Messages.New(ctx, anthropic.MessageNewParams{
  			Model:     anthropic.ModelClaudeOpus5_6,
  			MaxTokens: 1024,
  			Tools:     tools,
  			Messages:  messages,
  		})
  		if err != nil {
  			return err
  		}
  		var calls []anthropic.ToolUseBlock
  		for _, block := range response.Content {
  			switch variant := block.AsAny().(type) {
  			case anthropic.TextBlock:
  				fmt.Println(variant.Text)
  			case anthropic.ToolUseBlock:
  				calls = append(calls, variant)
  			}
  		}
  		if response.StopReason != anthropic.StopReasonToolUse &&
  			response.StopReason != anthropic.StopReasonEndTurn {
  			fmt.Println("Claude stopped early:", response.StopReason)
  			return nil
  		}

  		if len(calls) == 0 {
  			addResponse(response)
  			lateResults := takeFinished(ctx, maxIdleSeconds)
  			if len(lateResults) == 0 {
  				return nil
  			}
  			addResults(lateResults)
  			continue
  		}

  		limit := 0
  		otherTool := func(call anthropic.ToolUseBlock) bool { return call.Name != "wait" }
  		if !slices.ContainsFunc(calls, otherTool) {
  			limit = maxWaitSeconds
  			for _, call := range calls {
  				var input struct {
  					TimeoutSeconds *int `json:"timeout_seconds"`
  				}
  				if err := json.Unmarshal(call.Input, &input); err == nil && input.TimeoutSeconds != nil {
  					limit = min(limit, *input.TimeoutSeconds)
  				}
  			}
  		}

  		holdStart := time.Now()
  		lateResults := takeFinished(ctx, limit)
  		heldSeconds := int(time.Since(holdStart).Seconds())
  		var firstResults []toolResult
  		for _, call := range calls {
  			switch call.Name {
  			case "run_tests":
  				firstResults = append(firstResults, startTests(call.ID, call.Input))
  			case "list_packages":
  				firstResults = append(firstResults, toolResult{
  					ToolUseID: call.ID,
  					Content:   textContent("api, web"),
  				})
  			case "wait":
  				// Answered after every new call has started
  			default:
  				firstResults = append(firstResults, toolResult{
  					ToolUseID: call.ID,
  					Content:   textContent("Unknown tool: " + call.Name),
  					Status:    anthropic.ToolResultBlockParamStatusFailed,
  				})
  			}
  		}

  		var waitAnswer string
  		switch {
  		case len(lateResults) > 0:
  			waitAnswer = "A result arrived."
  		case len(running) > 0:
  			waitAnswer = fmt.Sprintf("No news. The wait ended after %d seconds.", heldSeconds)
  		default:
  			waitAnswer = "No call is running."
  		}
  		for _, call := range calls {
  			if call.Name == "wait" {
  				firstResults = append(firstResults, toolResult{
  					ToolUseID: call.ID,
  					Content:   textContent(waitAnswer),
  				})
  			}
  		}

  		addResponse(response)
  		addResults(append(firstResults, lateResults...))
  	}
  }
  ```

  ```java Java
  static final long MAX_IDLE_SECONDS = 1800;

  void runLoop() {
      while (true) {
          Message response = client.messages().create(MessageCreateParams.builder()
              .model(Model.CLAUDE_OPUS_5_6)
              .maxTokens(1024)
              .tools(tools)
              .messages(messages)
              .build());
          response.content().stream()
              .flatMap(block -> block.text().stream())
              .forEach(textBlock -> IO.println(textBlock.text()));
          StopReason stopReason = response.stopReason().orElseThrow();
          if (!List.of(StopReason.TOOL_USE, StopReason.END_TURN).contains(stopReason)) {
              IO.println("Claude stopped early: " + stopReason.asString());
              return;
          }
          List<ToolUseBlock> calls = response.content().stream()
              .flatMap(block -> block.toolUse().stream())
              .toList();

          if (calls.isEmpty()) {
              addResponse(response);
              List<ToolResultBlockParam> lateResults = takeFinished(MAX_IDLE_SECONDS);
              if (lateResults.isEmpty()) {
                  return;
              }
              addResults(lateResults);
              continue;
          }

          long limit = 0;
          if (calls.stream().allMatch(call -> call.name().equals("wait"))) {
              limit = MAX_WAIT_SECONDS;
              for (ToolUseBlock call : calls) {
                  if (call._input() instanceof JsonObject input
                          && input.values().get("timeout_seconds") instanceof JsonNumber timeout) {
                      limit = Math.min(limit, timeout.value().longValue());
                  }
              }
          }

          long holdStart = System.nanoTime();
          List<ToolResultBlockParam> lateResults = takeFinished(limit);
          long heldSeconds = Duration.ofNanos(System.nanoTime() - holdStart).toSeconds();
          List<ToolResultBlockParam> firstResults = new ArrayList<>();
          for (ToolUseBlock call : calls) {
              switch (call.name()) {
                  case "run_tests" -> firstResults.add(startTests(call));
                  case "list_packages" -> firstResults.add(ToolResultBlockParam.builder()
                      .toolUseId(call.id())
                      .content("api, web")
                      .build());
                  case "wait" -> {} // Answered after every new call has started
                  default -> firstResults.add(ToolResultBlockParam.builder()
                      .toolUseId(call.id())
                      .content("Unknown tool: " + call.name())
                      .status(ToolResultBlockParam.Status.FAILED)
                      .build());
              }
          }

          String waitAnswer = "No call is running.";
          if (!lateResults.isEmpty()) {
              waitAnswer = "A result arrived.";
          } else if (!running.isEmpty()) {
              waitAnswer = "No news. The wait ended after " + heldSeconds + " seconds.";
          }
          for (ToolUseBlock call : calls) {
              if (call.name().equals("wait")) {
                  firstResults.add(ToolResultBlockParam.builder()
                      .toolUseId(call.id())
                      .content(waitAnswer)
                      .build());
              }
          }

          addResponse(response);
          addResults(Stream.concat(firstResults.stream(), lateResults.stream()).toList());
      }
  }
  ```

  ```php PHP
  const MAX_IDLE_SECONDS = 1800;

  /** @param list<Tool|WaitTool20261101> $tools */
  function runLoop(Client $client, array $tools, BackgroundTests $tests, Conversation $conversation): void
  {
      while (true) {
          $response = $client->messages->create(
              model: Model::CLAUDE_OPUS_5_6,
              maxTokens: 1024,
              tools: $tools,
              messages: $conversation->messages,
          );
          foreach ($response->content as $block) {
              if ($block instanceof \Anthropic\Messages\TextBlock) {
                  echo $block->text, PHP_EOL;
              }
          }
          if ($response->stopReason !== 'tool_use' && $response->stopReason !== 'end_turn') {
              echo "Claude stopped early: {$response->stopReason}", PHP_EOL;

              return;
          }
          $calls = array_filter(
              $response->content,
              fn ($block) => $block instanceof \Anthropic\Messages\ToolUseBlock,
          );

          if ($calls === []) {
              $conversation->addResponse($response);
              $lateResults = $tests->takeFinished(MAX_IDLE_SECONDS);
              if ($lateResults === []) {
                  return;
              }
              $conversation->addResults($lateResults);
              continue;
          }

          $limit = 0;
          if (array_filter($calls, fn ($call) => $call->name !== 'wait') === []) {
              $limit = MAX_WAIT_SECONDS;
              foreach ($calls as $call) {
                  $timeout = $call->input['timeout_seconds'] ?? null;
                  if (is_int($timeout)) {
                      $limit = min($limit, $timeout);
                  }
              }
          }

          $holdStart = hrtime(true);
          $lateResults = $tests->takeFinished($limit);
          $heldSeconds = (int) ((hrtime(true) - $holdStart) / 1e9);
          $firstResults = [];
          foreach ($calls as $call) {
              switch ($call->name) {
                  case 'run_tests':
                      $firstResults[] = $tests->start($call->id, $call->input);
                      break;
                  case 'list_packages':
                      $firstResults[] = ToolResultBlockParam::with(toolUseID: $call->id, content: 'api, web');
                      break;
                  case 'wait':
                      break; // Answered after every new call has started
                  default:
                      $firstResults[] = ToolResultBlockParam::with(
                          toolUseID: $call->id,
                          content: "Unknown tool: {$call->name}",
                          status: Status::FAILED,
                      );
              }
          }

          $waitAnswer = match (true) {
              $lateResults !== [] => 'A result arrived.',
              $tests->running !== [] => "No news. The wait ended after {$heldSeconds} seconds.",
              default => 'No call is running.',
          };
          foreach ($calls as $call) {
              if ($call->name === 'wait') {
                  $firstResults[] = ToolResultBlockParam::with(toolUseID: $call->id, content: $waitAnswer);
              }
          }

          $conversation->addResponse($response);
          $conversation->addResults([...$firstResults, ...$lateResults]);
      }
  }
  ```

  ```ruby Ruby
  MAX_IDLE_SECONDS = 1800

  def run_loop
    loop do
      response = CLIENT.messages.create(
        model: Anthropic::Model::CLAUDE_OPUS_5_6,
        max_tokens: 1024,
        tools: TOOLS,
        messages: @messages
      )
      response.content.each do |block|
        puts block.text if block.is_a?(Anthropic::Models::TextBlock)
      end
      unless [:tool_use, :end_turn].include?(response.stop_reason)
        puts "Claude stopped early: #{response.stop_reason}"
        return
      end
      calls = response.content.grep(Anthropic::Models::ToolUseBlock)

      if calls.empty?
        add_response(response.content)
        late_results = take_finished(MAX_IDLE_SECONDS)
        return if late_results.empty?

        add_results(late_results)
        next
      end

      limit = 0
      if calls.all? { |call| call.name == "wait" }
        timeouts = calls.map { |call| call.input[:timeout_seconds] }.grep(Integer)
        limit = [MAX_WAIT_SECONDS, *timeouts].min
      end

      hold_start = Process.clock_gettime(Process::CLOCK_MONOTONIC)
      late_results = take_finished(limit)
      held_seconds = (Process.clock_gettime(Process::CLOCK_MONOTONIC) - hold_start).floor
      first_results = []
      calls.each do |call|
        case call.name
        when "run_tests"
          first_results << start_tests(call.id, call.input)
        when "list_packages"
          first_results << {type: "tool_result", tool_use_id: call.id, content: "api, web"}
        when "wait"
          # Answered after every new call has started
        else
          first_results << {
            type: "tool_result",
            tool_use_id: call.id,
            content: "Unknown tool: #{call.name}",
            status: "failed"
          }
        end
      end

      wait_answer =
        if late_results.any?
          "A result arrived."
        elsif @running.any?
          "No news. The wait ended after #{held_seconds} seconds."
        else
          "No call is running."
        end
      calls.each do |call|
        next unless call.name == "wait"

        first_results << {type: "tool_result", tool_use_id: call.id, content: wait_answer}
      end

      add_response(response.content)
      add_results(first_results + late_results)
    end
  end
  ```

  ```rust Rust
  const MAX_IDLE_SECONDS: u64 = 1800;

  async fn run_loop(
      client: &Client,
      conversation: &mut Conversation,
      running: &mut RunningCalls,
  ) -> anyhow::Result<()> {
      loop {
          let messages = conversation.messages.clone();
          let params = MessageCreateParams::builder()
              .model(Model::ClaudeOpus5_6)
              .max_tokens(1024)
              .messages(messages)
              .tools(tools())
              .build();
          let response = client.messages().create(params).await?;
          for block in &response.content {
              if let ContentBlock::Text(block) = block {
                  println!("{}", block.text);
              }
          }
          if let Some(reason) = &response.stop_reason
              && !matches!(reason, StopReason::ToolUse | StopReason::EndTurn)
          {
              println!("Claude stopped early: {reason}");
              return Ok(());
          }

          let calls: Vec<_> = response.tool_uses().collect();
          if calls.is_empty() {
              conversation.add_response(response);
              let late_results = running.take_finished(MAX_IDLE_SECONDS).await;
              if late_results.is_empty() {
                  return Ok(());
              }
              conversation.add_results(late_results);
              continue;
          }

          let limit = if calls.iter().all(|call| call.name == "wait") {
              calls
                  .iter()
                  .filter_map(|call| call.parse_input::<Wait>().ok()?.timeout_seconds)
                  .fold(MAX_WAIT_SECONDS, u64::min)
          } else {
              0
          };

          let hold_start = Instant::now();
          let late_results = running.take_finished(limit).await;
          let held_seconds = hold_start.elapsed().as_secs();
          let mut results = Vec::new();
          for call in &calls {
              match call.name.as_str() {
                  "run_tests" => results.push(running.start_tests(call)),
                  "list_packages" => results.push(call.result("api, web")),
                  "wait" => {} // Answered after every new call has started
                  name => {
                      let text = format!("Unknown tool: {name}");
                      results.push(call.result(text).status(Status::Failed));
                  }
              }
          }

          let wait_answer = if !late_results.is_empty() {
              "A result arrived.".to_owned()
          } else if !running.calls.is_empty() {
              format!("No news. The wait ended after {held_seconds} seconds.")
          } else {
              "No call is running.".to_owned()
          };
          results.extend(
              calls
                  .iter()
                  .filter(|call| call.name == "wait")
                  .map(|call| call.result(wait_answer.as_str())),
          );

          results.extend(late_results);
          conversation.add_response(response);
          conversation.add_results(results);
      }
  }
  ```
</CodeGroup>

## Start the loop and end the calls

Finally, start the loop. When the loop stops, even after a failed request or an error during a wait, this code does two things:

* It adds to `messages` the final results that the loop didn’t send.
* It stops the work of each running call and [ends the call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#end-a-call-early) with a `failed` result in `messages`.

It sends no request. This program then exits and discards `messages`. The results matter once you save `messages` and send the conversation again later. Your own application might do that.

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This loop needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  def end_running_calls() -> None:
      unsent = take_finished(0)
      stopped_text = (
          "This tool call was stopped before it finished. Its outcome is unknown."
      )
      for tool_use_id in running:
          unsent.append(
              {
                  "type": "tool_result",
                  "tool_use_id": tool_use_id,
                  "content": f"{packages[tool_use_id]}: {stopped_text}",
                  "status": "failed",
              }
          )
      running.clear()
      packages.clear()
      stop.set()
      executor.shutdown(wait=False, cancel_futures=True)
      if unsent:
          add_results(unsent)


  try:
      run_loop()
  finally:
      end_running_calls()
  ```

  ```typescript TypeScript
  function endRunningCalls() {
    const unsent = finished.splice(0);
    const stoppedText = "This tool call was stopped before it finished. Its outcome is unknown.";
    for (const toolUseId of running.keys()) {
      unsent.push({
        type: "tool_result",
        tool_use_id: toolUseId,
        content: `${packages.get(toolUseId)}: ${stoppedText}`,
        status: "failed"
      });
    }
    running.clear();
    packages.clear();
    stop.abort();
    if (unsent.length > 0) {
      addResults(unsent);
    }
  }

  try {
    await runLoop();
  } finally {
    endRunningCalls();
  }
  ```

  ```csharp C#
  async Task EndRunningCalls()
  {
      var unsent = await TakeFinished(0);
      List<Task> stopped = [.. running.Values];
      var stoppedText = "This tool call was stopped before it finished. Its outcome is unknown.";
      foreach (var toolUseId in running.Keys)
      {
          unsent.Add(
              new ToolResultBlockParam(toolUseId)
              {
                  Content = $"{packages[toolUseId]}: {stoppedText}",
                  Status = ToolResultBlockParamStatus.Failed,
              }
          );
      }
      running.Clear();
      packages.Clear();
      if (unsent.Count > 0)
      {
          AddResults(unsent);
      }
      stop.Cancel();
      await Task.WhenAll(stopped).ConfigureAwait(ConfigureAwaitOptions.SuppressThrowing);
  }

  try
  {
      await RunLoop();
  }
  finally
  {
      await EndRunningCalls();
  }
  ```

  ```go Go
  func endRunningCalls() {
  	unsent := takeFinished(context.Background(), 0)
  	stoppedText := "This tool call was stopped before it finished. Its outcome is unknown."
  	for toolUseID, packageName := range running {
  		unsent = append(unsent, toolResult{
  			ToolUseID: toolUseID,
  			Content:   textContent(packageName + ": " + stoppedText),
  			Status:    anthropic.ToolResultBlockParamStatusFailed,
  		})
  	}
  	clear(running)
  	stop()
  	work.Wait()
  	if len(unsent) > 0 {
  		addResults(unsent)
  	}
  }

  func main() {
  	err := runLoop(context.Background())
  	endRunningCalls()
  	if err != nil {
  		log.Fatal(err)
  	}
  }
  ```

  ```java Java
  void endRunningCalls() {
      List<ToolResultBlockParam> unsent = takeFinished(0);
      String stoppedText = "This tool call was stopped before it finished. Its outcome is unknown.";
      for (String toolUseId : running.keySet()) {
          unsent.add(ToolResultBlockParam.builder()
              .toolUseId(toolUseId)
              .content(packages.get(toolUseId) + ": " + stoppedText)
              .status(ToolResultBlockParam.Status.FAILED)
              .build());
      }
      running.clear();
      packages.clear();
      executor.shutdownNow();
      executor.close();
      if (!unsent.isEmpty()) {
          addResults(unsent);
      }
  }

  void main() {
      try {
          runLoop();
      } finally {
          endRunningCalls();
      }
  }
  ```

  ```php PHP
  function endRunningCalls(BackgroundTests $tests, Conversation $conversation): void
  {
      $unsent = $tests->takeFinished(0);
      $stoppedText = 'This tool call was stopped before it finished. Its outcome is unknown.';
      foreach ($tests->running as $toolUseId => [$process, , $package]) {
          proc_terminate($process);
          $unsent[] = ToolResultBlockParam::with(
              toolUseID: $toolUseId,
              content: "{$package}: {$stoppedText}",
              status: Status::FAILED,
          );
      }
      $tests->running = [];
      if ($unsent !== []) {
          $conversation->addResults($unsent);
      }
  }

  try {
      runLoop($client, $tools, $tests, $conversation);
  } finally {
      endRunningCalls($tests, $conversation);
  }
  ```

  ```ruby Ruby
  def end_running_calls
    unsent = take_finished(0)
    stopped_text = "This tool call was stopped before it finished. Its outcome is unknown."
    @running.each do |tool_use_id, (thread, package)|
      thread.kill
      unsent << {
        type: "tool_result",
        tool_use_id:,
        content: "#{package}: #{stopped_text}",
        status: "failed"
      }
    end
    @running.clear
    add_results(unsent) unless unsent.empty?
  end

  begin
    run_loop
  ensure
    end_running_calls
  end
  ```

  ```rust Rust
  async fn end_running_calls(conversation: &mut Conversation, running: &mut RunningCalls) {
      let mut unsent = running.take_finished(0).await;
      running.tasks.shutdown().await;
      unsent.extend(running.calls.drain().map(|(_, (tool_use_id, package))| {
          let text = format!(
              "{package}: This tool call was stopped before it finished. Its outcome is unknown."
          );
          ToolResultBlockParam::new(tool_use_id)
              .content(text)
              .status(Status::Failed)
      }));
      if !unsent.is_empty() {
          conversation.add_results(unsent);
      }
  }

  async fn start_loop(client: &Client) -> anyhow::Result<()> {
      let question = "Run the tests of the api package and tell me what failed.";
      let mut conversation = Conversation {
          messages: vec![MessageParam::user(question)],
          last_results: Vec::new(),
      };
      let mut running = RunningCalls::default();
      let outcome = run_loop(client, &mut conversation, &mut running).await;
      end_running_calls(&mut conversation, &mut running).await;
      outcome
  }
  ```
</CodeGroup>

## Run the program

Run the program. It prints Claude’s `text` blocks. In a typical run, Claude calls `run_tests`, waits for the result, and then reports the failed test. To wait, it calls `wait` or ends its turn, and it might first say that the tests are running. The loop handles both. The stand-in sleeps for 10 seconds, so the report comes after a pause.

The report’s wording differs from run to run. For example:

```text Output wrap
The api test run has finished: 227 tests passed and 1 failed. The failing test is `test_login`. The results didn't include an error message or stack trace, so I can't tell yet why it failed.
```

If the program prints `Claude stopped early: max_tokens` instead, raise `max_tokens` in the loop and run the program again. If the program exits with a 400 error, look up its message in [Async tool errors](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors).

## What you built

You built a loop that answers slow calls with running results, holds wait calls, sends late results, and ends the calls that it stops. It keeps going when Claude ends its turn while a call runs.

To use the loop in your own application, change these things:

* **The tools.** Replace `run_tests` and `list_packages` with your own tools.
* **Slow work.** Give slow work a time limit so that every call ends. Check that the last part can still stop that work, child processes included.
* **Risky steps.** If a tool takes a risky step, such as a deploy or a payment, follow [Handle async tool output safely](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-async-tool-output-safely).
* **The errors.** If a quick tool fails or a slow tool can’t start, answer the call with a `failed` result. Don’t let the error end the loop. The program would lose Claude’s response and any late results that it was about to send. The calls that those results belong to would stay `running`. Sending the conversation again can then return the [`unexpected tool_use_id` error](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#unexpected-tool-use-id-found-in-tool-result-blocks).
* **Failed requests.** The program’s 10 retries usually take under a minute, or longer if the API says how long to wait. If the last one fails too, or the SDK doesn’t retry the error, the loop ends, and the last part stops the running work. If your work has to outlast that, catch overload and connection errors. Then, send the request again while calls are running, with a delay and a limit.
* **The time limits.** The limit on one wait (in [Declare the tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-loop#declare-the-tools)) and the limit after Claude ends its turn (in [Write the loop](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-loop#write-the-loop)) are this program’s choices. Set the second one longer than your slowest tool takes.
* **The output.** The output of `run_tests` begins with the package’s name. In your own tools, repeat what identifies the work, in errors too: see [Answer a call with a running result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-call-with-a-running-result).
* **Text from outside.** Real output, such as a test log, can carry text from outside your control: follow [Treat tool output as untrusted](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-async-tool-output-safely#treat-tool-output-as-untrusted).
* **The results.** If you send progress updates, change the code that waits for and collects results. It handles only calls that finish, so make it handle new output too. Then, change the helper that adds results: follow [After a response that you leave out](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#after-a-response-that-you-leave-out). The helper has to tell a call’s first running result from a progress update, and `status` is the same in both. If the helper skips an update, keep its output and send no request.
* **The user’s messages.** The program sends one message from the user at the start. The helper that adds results expects only results in the last message, and it rebuilds that message. To accept more messages, store the user’s text apart from the results. Have the helper build each `user` message and put the text after the results.
* **Waiting.** Stop waiting when the user sends a message. Do this both in a hold and after Claude ends its turn. [Answer a wait call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-wait-call) and [Continue after Claude ends its turn](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#continue-after-claude-ends-its-turn) say what to send.
* **The conversation.** To send the conversation again later, save `messages` right after the last part ends the calls, even if the loop failed.

## Next steps

<CardGroup cols={3}>
  <Card title="Parallel tool use" icon="grid" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/parallel-tool-use">
    Handle responses in which Claude calls several tools, some of which can be async.
  </Card>

  <Card title="Handle tool calls" icon="wrench" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-tool-calls">
    Read `tool_use` blocks and format `tool_result` blocks for calls that finish right away.
  </Card>

  <Card title="Stop reasons and fallback" icon="hammer" href="https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons">
    Handle the stop reasons that end the loop early, such as `max_tokens` and `refusal`.
  </Card>
</CardGroup>
