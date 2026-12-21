---
title: Reminding a quiet agent to send progress updates
url: https://platform.claude.com/docs/en/build-with-claude/thinking/examples/reminding-a-quiet-agent-to-send-progress-updates
description: Count silent tool-calling steps, and send a turn-scoped system message that asks Claude for an update.
featureMetadata:
  status: beta
  betaHeader: thinking-display-updates-2026-08-18
  zdr:
    eligibility: eligible
    note: Restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements).
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
  supportedPlatforms:
    Claude API: beta
    Amazon Bedrock: beta
    Amazon Bedrock (bedrock-runtime):
      availability: beta
      note: Send the beta in the `anthropic_beta` array of the request body.
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed): beta
    Microsoft Foundry: beta
---

[Turn-scoped system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#turn-scoped-system-messages) give Claude an instruction that lasts until the next user message. During a long run of tool calls, an agent can go quiet while a person waits. Send a reminder only after several silent steps, so that it arrives only when it’s needed.

## Count silent steps and send the reminder

The loop asks for [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates) with `display`, counts steps that show the user nothing, and appends the reminder after the tool results.

<CodeGroup exclude="shell">
  ```python Python
  client = anthropic.Anthropic()

  REMINDER = (
      "The user hasn't heard from you in a while: "
      "say in a few words what you're doing, then continue."
  )
  QUIET_LIMIT = 5
  MAX_REMINDERS = 3
  FILES = {
      "app.py": "from db import connect\nconnect()\n",
      "db.py": "def connect():\n    raise TimeoutError\n",
  }

  tools: list[BetaToolParam] = [
      {
          "name": "read_file",
          "description": "Read a text file from the project.",
          "input_schema": {
              "type": "object",
              "properties": {"path": {"type": "string"}},
              "required": ["path"],
          },
      }
  ]
  messages: list[BetaMessageParam] = [
      {"role": "user", "content": "Find out why app.py fails at startup."}
  ]
  quiet_steps = 0
  reminders = 0

  while True:
      response = client.beta.messages.create(
          model="claude-opus-5-6",
          max_tokens=16000,
          betas=[
              "thinking-display-updates-2026-08-18",
              "mid-conversation-system-clear-at-2026-08-21",
          ],
          tools=tools,
          messages=messages,
          # Progress updates come back with text
          thinking={"type": "adaptive", "display": "updates"},
      )
      messages.append({"role": "assistant", "content": response.content})

      spoke = False
      results: list[BetaToolResultBlockParam] = []
      for block in response.content:
          match block.type:
              case "text" if block.text:
                  print(block.text)
                  spoke = True
              case "thinking" if block.thinking:
                  print(f"[update] {block.thinking}")
                  spoke = True
              case "tool_use":
                  path = str(block.input.get("path"))
                  results.append(
                      {
                          "type": "tool_result",
                          "tool_use_id": block.id,
                          "content": FILES.get(path, f"File not found: {path}"),
                          "is_error": path not in FILES,
                      }
                  )
      if response.stop_reason != "tool_use":
          break
      messages.append({"role": "user", "content": results})

      if spoke:
          quiet_steps = reminders = 0
      else:
          quiet_steps += 1
      if quiet_steps >= QUIET_LIMIT and reminders < MAX_REMINDERS:
          messages.append(
              {
                  "role": "system",
                  "content": REMINDER,
                  "clear_at": "next_user_message",
              }
          )
          quiet_steps = 0
          reminders += 1
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const REMINDER =
    "The user hasn't heard from you in a while: " +
    "say in a few words what you're doing, then continue.";
  const QUIET_LIMIT = 5;
  const MAX_REMINDERS = 3;
  const FILES = new Map([
    ["app.py", "from db import connect\nconnect()\n"],
    ["db.py", "def connect():\n    raise TimeoutError\n"]
  ]);

  const tools: Anthropic.Beta.Messages.BetaTool[] = [
    {
      name: "read_file",
      description: "Read a text file from the project.",
      input_schema: {
        type: "object",
        properties: { path: { type: "string" } },
        required: ["path"]
      }
    }
  ];
  const messages: Anthropic.Beta.Messages.BetaMessageParam[] = [
    { role: "user", content: "Find out why app.py fails at startup." }
  ];
  let quietSteps = 0;
  let reminders = 0;

  while (true) {
    const response = await client.beta.messages.create({
      model: "claude-opus-5-6",
      max_tokens: 16000,
      betas: [
        "thinking-display-updates-2026-08-18",
        "mid-conversation-system-clear-at-2026-08-21"
      ],
      tools,
      messages,
      // Progress updates come back with text
      thinking: { type: "adaptive", display: "updates" }
    });
    messages.push({ role: "assistant", content: response.content });

    let spoke = false;
    const results: Anthropic.Beta.Messages.BetaToolResultBlockParam[] = [];
    for (const block of response.content) {
      switch (block.type) {
        case "text":
          if (block.text) {
            console.log(block.text);
            spoke = true;
          }
          break;
        case "thinking":
          if (block.thinking) {
            console.log(`[update] ${block.thinking}`);
            spoke = true;
          }
          break;
        case "tool_use": {
          const { path } = block.input as { path: string };
          const text = FILES.get(path);
          results.push({
            type: "tool_result",
            tool_use_id: block.id,
            content: text ?? `File not found: ${path}`,
            is_error: text === undefined
          });
          break;
        }
      }
    }
    if (response.stop_reason !== "tool_use") {
      break;
    }
    messages.push({ role: "user", content: results });

    if (spoke) {
      quietSteps = 0;
      reminders = 0;
    } else {
      quietSteps += 1;
    }

    if (quietSteps >= QUIET_LIMIT && reminders < MAX_REMINDERS) {
      messages.push({
        role: "system",
        content: REMINDER,
        clear_at: "next_user_message"
      });
      quietSteps = 0;
      reminders += 1;
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  const string Reminder =
      "The user hasn't heard from you in a while: "
      + "say in a few words what you're doing, then continue.";
  const int QuietLimit = 5;
  const int MaxReminders = 3;
  Dictionary<string, string> files = new()
  {
      ["app.py"] = "from db import connect\nconnect()\n",
      ["db.py"] = "def connect():\n    raise TimeoutError\n",
  };

  List<BetaToolUnion> tools =
  [
      new BetaTool
      {
          Name = "read_file",
          Description = "Read a text file from the project.",
          InputSchema = new InputSchema
          {
              Properties = new Dictionary<string, JsonElement>
              {
                  ["path"] = JsonSerializer.SerializeToElement(
                      new { type = "string" }
                  ),
              },
              Required = ["path"],
          },
      },
  ];
  List<BetaMessageParam> messages =
  [
      new BetaUserMessageParam
      {
          Content = "Find out why app.py fails at startup.",
      },
  ];
  var quietSteps = 0;
  var reminders = 0;

  while (true)
  {
      var response = await client.Beta.Messages.Create(new()
      {
          Model = Model.ClaudeOpus5_6,
          MaxTokens = 16000,
          Betas =
          [
              "thinking-display-updates-2026-08-18",
              "mid-conversation-system-clear-at-2026-08-21",
          ],
          Tools = tools,
          Messages = messages,
          // Progress updates come back with text
          Thinking = new BetaThinkingConfigAdaptive
          {
              Display = Display.Updates,
          },
      });
      messages.Add(new BetaAssistantMessageParam
      {
          Content = response.Content
              .Select(block => new BetaContentBlockParam(block.Json))
              .ToList(),
      });

      var spoke = false;
      List<BetaContentBlockParam> results = [];
      foreach (var block in response.Content)
      {
          if (block.TryPickText(out var text) && text.Text != "")
          {
              Console.WriteLine(text.Text);
              spoke = true;
          }
          else if (block.TryPickThinking(out var thinking)
              && thinking.Thinking != "")
          {
              Console.WriteLine($"[update] {thinking.Thinking}");
              spoke = true;
          }
          else if (block.TryPickToolUse(out var toolUse))
          {
              var path = toolUse.Input["path"].GetString() ?? "";
              var found = files.TryGetValue(path, out var content);
              results.Add(new BetaToolResultBlockParam
              {
                  ToolUseID = toolUse.ID,
                  Content = content ?? $"File not found: {path}",
                  IsError = !found,
              });
          }
      }
      if (response.StopReason != BetaStopReason.ToolUse)
      {
          break;
      }
      messages.Add(new BetaUserMessageParam { Content = results });

      if (spoke)
      {
          quietSteps = reminders = 0;
      }
      else
      {
          quietSteps++;
      }
      if (quietSteps >= QuietLimit && reminders < MaxReminders)
      {
          messages.Add(new BetaSystemMessageParam
          {
              Content = Reminder,
              ClearAt = ClearAt.NextUserMessage,
          });
          quietSteps = 0;
          reminders++;
      }
  }
  ```

  ```go Go
  const (
  	reminder = "The user hasn't heard from you in a while: " +
  		"say in a few words what you're doing, then continue."
  	quietLimit   = 5
  	maxReminders = 3
  )

  var files = map[string]string{
  	"app.py": "from db import connect\nconnect()\n",
  	"db.py":  "def connect():\n    raise TimeoutError\n",
  }

  func main() {
  	client := anthropic.NewClient()

  	tools := []anthropic.BetaToolUnionParam{
  		{OfTool: &anthropic.BetaToolParam{
  			Name: "read_file",
  			Description: anthropic.String(
  				"Read a text file from the project.",
  			),
  			InputSchema: anthropic.BetaToolInputSchemaParam{
  				Properties: map[string]any{
  					"path": map[string]any{"type": "string"},
  				},
  				Required: []string{"path"},
  			},
  		}},
  	}
  	messages := []anthropic.BetaMessageParam{
  		anthropic.NewBetaUserMessage(
  			anthropic.NewBetaTextBlock(
  				"Find out why app.py fails at startup.",
  			),
  		),
  	}
  	quietSteps, reminders := 0, 0
  	// Progress updates come back with text
  	thinking := anthropic.BetaThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.BetaThinkingConfigAdaptiveParam{
  			Display: anthropic.BetaThinkingConfigAdaptiveDisplayUpdates,
  		},
  	}
  	reminderMessage := anthropic.BetaSystemMessageParam{
  		Content: []anthropic.BetaSystemMessageParamContentUnion{
  			{OfText: &anthropic.BetaTextBlockParam{Text: reminder}},
  		},
  		ClearAt: anthropic.BetaSystemMessageParamClearAtNextUserMessage,
  	}

  	ctx := context.Background()
  	for {
  		params := anthropic.BetaMessageNewParams{
  			Model:     anthropic.ModelClaudeOpus5_6,
  			MaxTokens: 16000,
  			Betas: []anthropic.AnthropicBeta{
  				"thinking-display-updates-2026-08-18",
  				"mid-conversation-system-clear-at-2026-08-21",
  			},
  			Tools:    tools,
  			Messages: messages,
  			Thinking: thinking,
  		}
  		response, err := client.Beta.Messages.New(ctx, params)
  		if err != nil {
  			log.Fatal(err)
  		}
  		messages = append(messages, response.ToParam())

  		spoke := false
  		var results []anthropic.BetaContentBlockParamUnion
  		for _, block := range response.Content {
  			switch b := block.AsAny().(type) {
  			case anthropic.BetaTextBlock:
  				if b.Text != "" {
  					fmt.Println(b.Text)
  					spoke = true
  				}
  			case anthropic.BetaThinkingBlock:
  				if b.Thinking != "" {
  					fmt.Println("[update]", b.Thinking)
  					spoke = true
  				}
  			case anthropic.BetaToolUseBlock:
  				var input struct {
  					Path string `json:"path"`
  				}
  				raw := []byte(b.JSON.Input.Raw())
  				if err := json.Unmarshal(raw, &input); err != nil {
  					log.Fatal(err)
  				}
  				text, found := files[input.Path]
  				if !found {
  					text = "File not found: " + input.Path
  				}
  				results = append(
  					results,
  					anthropic.NewBetaToolResultBlock(b.ID, text, !found),
  				)
  			}
  		}
  		if response.StopReason != anthropic.BetaStopReasonToolUse {
  			break
  		}
  		messages = append(
  			messages,
  			anthropic.NewBetaUserMessage(results...),
  		)

  		if spoke {
  			quietSteps, reminders = 0, 0
  		} else {
  			quietSteps++
  		}
  		if quietSteps >= quietLimit && reminders < maxReminders {
  			messages = append(messages, anthropic.BetaMessageParam{
  				OfSystem: &reminderMessage,
  			})
  			quietSteps = 0
  			reminders++
  		}
  	}
  }
  ```

  ```java Java
  static final String REMINDER =
      "The user hasn't heard from you in a while: "
          + "say in a few words what you're doing, then continue.";
  static final int QUIET_LIMIT = 5;
  static final int MAX_REMINDERS = 3;
  static final Map<String, String> FILES = Map.of(
      "app.py", "from db import connect\nconnect()\n",
      "db.py", "def connect():\n    raise TimeoutError\n");

  record ReadFile(String path) {}

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      BetaTool readFile = BetaTool.builder()
          .name("read_file")
          .description("Read a text file from the project.")
          .inputSchema(BetaTool.InputSchema.builder()
              .properties(
                  JsonValue.from(Map.of("path", Map.of("type", "string"))))
              .required(List.of("path"))
              .build())
          .build();
      List<BetaMessageParam> messages = new ArrayList<>();
      messages.add(
          BetaMessageParam.ofUser("Find out why app.py fails at startup."));
      int quietSteps = 0;
      int reminders = 0;

      while (true) {
          var params = MessageCreateParams.builder()
              .model(Model.CLAUDE_OPUS_5_6)
              .maxTokens(16000)
              .addBeta("thinking-display-updates-2026-08-18")
              .addBeta("mid-conversation-system-clear-at-2026-08-21")
              .addTool(readFile)
              .messages(messages)
              // Progress updates come back with text
              .thinking(BetaThinkingConfigAdaptive.builder()
                  .display(BetaThinkingConfigAdaptive.Display.UPDATES)
                  .build())
              .build();
          BetaMessage response = client.beta().messages().create(params);
          messages.add(response.toParam());

          boolean spoke = false;
          List<BetaContentBlockParam> results = new ArrayList<>();
          for (BetaContentBlock block : response.content()) {
              switch (block.type().value()) {
                  case TEXT -> {
                      String text = block.asText().text();
                      if (!text.isEmpty()) {
                          IO.println(text);
                          spoke = true;
                      }
                  }
                  case THINKING -> {
                      String update = block.asThinking().thinking();
                      if (!update.isEmpty()) {
                          IO.println("[update] " + update);
                          spoke = true;
                      }
                  }
                  case TOOL_USE -> {
                      BetaToolUseBlock toolUse = block.asToolUse();
                      String path =
                          toolUse._input().convert(ReadFile.class).path();
                      String text =
                          FILES.getOrDefault(path, "File not found: " + path);
                      results.add(BetaContentBlockParam.ofToolResult(
                          BetaToolResultBlockParam.builder()
                              .toolUseId(toolUse.id())
                              .content(text)
                              .isError(!FILES.containsKey(path))
                              .build()));
                  }
              }
          }
          if (!response.stopReason()
                  .map(BetaStopReason.TOOL_USE::equals)
                  .orElse(false)) {
              break;
          }
          messages.add(
              BetaMessageParam.ofUserOfContentBlockParams(results));

          if (spoke) {
              quietSteps = 0;
              reminders = 0;
          } else {
              quietSteps++;
          }
          if (quietSteps >= QUIET_LIMIT && reminders < MAX_REMINDERS) {
              var reminder = BetaSystemMessageParam.builder()
                  .content(REMINDER)
                  .clearAt(BetaSystemMessageParam.ClearAt.NEXT_USER_MESSAGE)
                  .build();
              messages.add(BetaMessageParam.ofSystem(reminder));
              quietSteps = 0;
              reminders++;
          }
      }
  }
  ```

  ```php PHP
  $client = new Client();

  const REMINDER = "The user hasn't heard from you in a while: "
      . "say in a few words what you're doing, then continue.";
  const QUIET_LIMIT = 5;
  const MAX_REMINDERS = 3;
  const FILES = [
      'app.py' => "from db import connect\nconnect()\n",
      'db.py' => "def connect():\n    raise TimeoutError\n",
  ];

  $tools = [
      [
          'name' => 'read_file',
          'description' => 'Read a text file from the project.',
          'inputSchema' => [
              'type' => 'object',
              'properties' => ['path' => ['type' => 'string']],
              'required' => ['path'],
          ],
      ],
  ];
  $messages = [
      BetaUserMessageParam::with(content: 'Find out why app.py fails at startup.'),
  ];
  $quietSteps = 0;
  $reminders = 0;

  while (true) {
      $response = $client->beta->messages->create(
          model: Model::CLAUDE_OPUS_5_6,
          maxTokens: 16000,
          betas: [
              'thinking-display-updates-2026-08-18',
              'mid-conversation-system-clear-at-2026-08-21',
          ],
          tools: $tools,
          messages: $messages,
          // Progress updates come back with text
          thinking: ['type' => 'adaptive', 'display' => 'updates'],
      );
      $messages[] = BetaAssistantMessageParam::fromArray([
          'content' => $response->content,
      ]);

      $spoke = false;
      $results = [];
      foreach ($response->content as $block) {
          switch (true) {
              case $block instanceof \Anthropic\Beta\Messages\BetaTextBlock:
                  if ($block->text !== '') {
                      echo $block->text, PHP_EOL;
                      $spoke = true;
                  }
                  break;
              case $block instanceof \Anthropic\Beta\Messages\BetaThinkingBlock:
                  if ($block->thinking !== '') {
                      echo "[update] {$block->thinking}", PHP_EOL;
                      $spoke = true;
                  }
                  break;
              case $block instanceof \Anthropic\Beta\Messages\BetaToolUseBlock:
                  /** @var array{path: string} $input */
                  $input = $block->input;
                  $path = $input['path'];
                  $results[] = BetaToolResultBlockParam::with(
                      toolUseID: $block->id,
                      content: FILES[$path] ?? "File not found: {$path}",
                      isError: !isset(FILES[$path]),
                  );
                  break;
          }
      }
      if ($response->stopReason !== BetaStopReason::TOOL_USE->value) {
          break;
      }
      $messages[] = BetaUserMessageParam::with(content: $results);

      if ($spoke) {
          $quietSteps = $reminders = 0;
      } else {
          $quietSteps++;
      }
      if ($quietSteps >= QUIET_LIMIT && $reminders < MAX_REMINDERS) {
          $messages[] = BetaSystemMessageParam::with(
              content: REMINDER,
              clearAt: 'next_user_message',
          );
          $quietSteps = 0;
          $reminders++;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  REMINDER =
    "The user hasn't heard from you in a while: " \
    "say in a few words what you're doing, then continue."
  QUIET_LIMIT = 5
  MAX_REMINDERS = 3
  FILES = {
    "app.py" => "from db import connect\nconnect()\n",
    "db.py" => "def connect():\n    raise TimeoutError\n"
  }

  tools = [
    {
      name: "read_file",
      description: "Read a text file from the project.",
      input_schema: {
        type: "object",
        properties: {path: {type: "string"}},
        required: ["path"]
      }
    }
  ]
  messages = [
    {role: "user", content: "Find out why app.py fails at startup."}
  ]
  quiet_steps = 0
  reminders = 0

  loop do
    response = client.beta.messages.create(
      model: Anthropic::Model::CLAUDE_OPUS_5_6,
      max_tokens: 16000,
      betas: [
        "thinking-display-updates-2026-08-18",
        "mid-conversation-system-clear-at-2026-08-21"
      ],
      tools: tools,
      messages: messages,
      # Progress updates come back with text
      thinking: {type: "adaptive", display: "updates"}
    )
    messages << {role: "assistant", content: response.content}

    spoke = false
    results = []
    response.content.each do |block|
      case block
      when Anthropic::Models::Beta::BetaTextBlock
        next if block.text.empty?
        puts block.text
        spoke = true
      when Anthropic::Models::Beta::BetaThinkingBlock
        next if block.thinking.empty?
        puts "[update] #{block.thinking}"
        spoke = true
      when Anthropic::Models::Beta::BetaToolUseBlock
        path = block.input[:path]
        results << {
          type: "tool_result",
          tool_use_id: block.id,
          content: FILES.fetch(path, "File not found: #{path}"),
          is_error: !FILES.key?(path)
        }
      end
    end
    break unless response.stop_reason == :tool_use

    messages << {role: "user", content: results}

    if spoke
      quiet_steps = reminders = 0
    else
      quiet_steps += 1
    end
    if quiet_steps >= QUIET_LIMIT && reminders < MAX_REMINDERS
      messages << {
        role: "system",
        content: REMINDER,
        clear_at: "next_user_message"
      }
      quiet_steps = 0
      reminders += 1
    end
  end
  ```

  ```rust Rust
  // cargo add anthropic schemars serde \
  //   --features anthropic/schemars,serde/derive
  // ...
  const REMINDER: &str = "The user hasn't heard from you in a while: \
      say in a few words what you're doing, then continue.";
  const QUIET_LIMIT: u32 = 5;
  const MAX_REMINDERS: u32 = 3;

  #[derive(Deserialize, JsonSchema)]
  struct ReadFile {
      path: String,
  }

  fn read_file(call: &BetaToolUseBlock) -> BetaToolResultBlockParam {
      match call.parse_input::<ReadFile>() {
          Ok(input) => match input.path.as_str() {
              "app.py" => call.result("from db import connect\nconnect()\n"),
              "db.py" => call.result("def connect():\n    raise TimeoutError\n"),
              path => call.error_result(format!("File not found: {path}")),
          },
          Err(error) => call.error_result(error.to_string()),
      }
  }

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let tool = BetaTool::for_type::<ReadFile>("read_file")
          .description("Read a text file from the project.");
      let question = BetaMessageParam::user("Find out why app.py fails at startup.");
      let mut params = MessageCreateParams::builder()
          .model(Model::ClaudeOpus5_6)
          .max_tokens(16_000)
          .messages([question])
          .add_beta(AnthropicBeta::ThinkingDisplayUpdates2026_08_18)
          .add_beta(AnthropicBeta::MidConversationSystemClearAt2026_08_21)
          .add_tool(tool)
          // Progress updates come back with text
          .thinking(BetaThinkingConfigAdaptive::new().display(BetaThinkingDisplayMode::Updates))
          .build();
      let (mut quiet_steps, mut reminders) = (0, 0);

      loop {
          let response = client.beta().messages().create(&params).await?;

          let mut spoke = false;
          for block in &response.content {
              match block {
                  BetaContentBlock::Text(block) if !block.text.is_empty() => {
                      println!("{}", block.text);
                      spoke = true;
                  }
                  BetaContentBlock::Thinking(block) if !block.thinking.is_empty() => {
                      println!("[update] {}", block.thinking);
                      spoke = true;
                  }
                  _ => {}
              }
          }
          if response.stop_reason != Some(BetaStopReason::ToolUse) {
              break;
          }
          let tool_results: Vec<_> = response.tool_uses().map(read_file).collect();
          params = params
              .add_message(response)
              .add_message(BetaMessageParam::user(tool_results));

          if spoke {
              (quiet_steps, reminders) = (0, 0);
          } else {
              quiet_steps += 1;
          }
          if quiet_steps >= QUIET_LIMIT && reminders < MAX_REMINDERS {
              params = params.add_message(
                  BetaSystemMessageParam::new(REMINDER)
                      .clear_at(BetaSystemMessageParamClearAt::NextUserMessage),
              );
              quiet_steps = 0;
              reminders += 1;
          }
      }
      Ok(())
  }
  ```
</CodeGroup>

## What you’ll notice

* **Display setting:** Under `"updates"`, any `thinking` block with text is a progress update. Under `"omitted"`, every block is empty, so the count would be wrong.
* **A cap on reminders:** If the turn stays quiet, stop after two or three. Claude Sonnet 5.5 can read frequent text after tool results as a prompt injection.
* **Nothing is removed:** Each reminder stays in `messages`, so the prompt cache keeps matching and later thinking blocks stay valid. [Rules and errors for turn-scoped messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#rules-and-errors-for-turn-scoped-messages) has the rules.
* **Without turn-scoped messages:** Where they aren’t available, ask for regular updates in the system prompt. [Keep users informed during long turns](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2#keep-users-informed-during-long-turns) has the line for Claude Fable 5.2.
* **Measured effect:** In Anthropic’s testing on Claude Opus 5.5, the reminder roughly halved the share of coding tasks with a long silent stretch. Cost didn’t change measurably.
