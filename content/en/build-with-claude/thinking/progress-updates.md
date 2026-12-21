---
title: Progress updates
url: https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates
description: Show the short notes that Claude writes between tool calls, and keep its reasoning hidden.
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

> **The display setting for progress updates is in beta:** Send the `thinking-display-updates-2026-08-18` beta with each request.

**API support**: Usage differs by product.

* **Messages API**: Set `thinking.display` to `"updates"`.
* **Managed Agents**: Not available. An agent has no `thinking` field, so it has no display setting.

Let Claude help you with this page

Add to my project:

```text
/claude-api show progress updates in this project's agent, as https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates describes
```

Explain it:

```text
Read https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates and explain how progress updates would help my app
```

Progress updates are short notes that Claude writes between tool calls, on what it found and what it does next. They’re written for the person who’s watching the agent, and aren’t reasoning. Show them as a status line so that a long task doesn’t look stalled.

## When to use progress updates

Use progress updates when you:

* Have an agent interface that goes quiet during long runs of tool calls
* Want a status line for each step, with no reasoning on screen
* Switched models, and the notes between tool calls stopped showing as text

[Show a summary of the thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#show-a-summary-of-the-thinking) when you want to show the reasoning too. Use [thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles) when you want a status line while Claude thinks. Give Claude a [custom tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools) that sends a message when people need exact text partway through, such as code.

The display setting for progress updates is available only on the Messages API. With Managed Agents, follow an agent’s progress with [session events](https://platform.claude.com/docs/en/managed-agents/events-and-streaming).

## What progress updates do

A progress update comes back as its own thinking block, right before the tool call that it introduces. By default, that block is empty, so an app that shows only text blocks looks silent. One value of `thinking.display` fills in the updates and leaves the reasoning blocks empty.

![Conversation: between two tool calls, Claude writes a progress update that the app shows as a status line](https://platform.claude.com/docs/images/progress-updates-conversation.svg)

A conversation with two tool calls. The user asks why logins fail after an hour. Claude calls read\_file on auth.py, your app runs it, and the result says that tokens last 3,600 seconds. Claude then writes a progress update, which the app shows as a status line: tokens in auth.py last an hour, and Claude is checking whether session.py refreshes them. Claude calls read\_file on session.py, and the result shows no refresh call. Claude answers that the retry path never refreshes the expired token.

Available on models including Claude Fable 5.2 and Claude Opus 5.6. See [Availability](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates#feature-availability) for all supported models.

## Show progress updates

Set `display` to `"updates"`, send the beta, and show every thinking block that has text. This request returns a tool result, and its system prompt asks for a note before each call.

<CodeGroup>
  ```bash cURL wrap
  # The token comes from ant auth login. A workload or key holder sends its own credential.
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: thinking-display-updates-2026-08-18" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-5",
      "max_tokens": 16000,
      "thinking": {"type": "adaptive", "display": "updates"},
      "system": "Before each tool call, say what you found and what comes next.",
      "tools": [{
        "name": "read_file",
        "description": "Read a file in the repository.",
        "input_schema": {
          "type": "object",
          "properties": {"path": {"type": "string"}},
          "required": ["path"]
        }
      }],
      "messages": [
        {"role": "user", "content": "Logins fail after an hour. Find out why."},
        {"role": "assistant", "content": [{
          "type": "tool_use",
          "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
          "name": "read_file",
          "input": {"path": "auth.py"}
        }]},
        {"role": "user", "content": [{
          "type": "tool_result",
          "tool_use_id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
          "content": "from session import retry  # tokens last 3600s"
        }]}
      ]
    }'
  ```

  ```bash CLI
  ant beta:messages create \
    --beta thinking-display-updates-2026-08-18 <<'YAML'
  model: claude-opus-5-5
  max_tokens: 16000
  thinking:
    type: adaptive
    display: updates
  system: Before each tool call, say what you found and what comes next.
  tools:
    - name: read_file
      description: Read a file in the repository.
      input_schema:
        type: object
        properties:
          path: {type: string}
        required: [path]
  messages:
    - role: user
      content: Logins fail after an hour. Find out why.
    - role: assistant
      content:
        - type: tool_use
          id: toolu_01D7FLrfh4GYq7yT1ULFeyMV
          name: read_file
          input: {path: auth.py}
    - role: user
      content:
        - type: tool_result
          tool_use_id: toolu_01D7FLrfh4GYq7yT1ULFeyMV
          content: "from session import retry  # tokens last 3600s"
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  tool_use_id = "toolu_01D7FLrfh4GYq7yT1ULFeyMV"

  response = client.beta.messages.create(
      model="claude-opus-5-5",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "updates"},
      betas=["thinking-display-updates-2026-08-18"],
      system="Before each tool call, say what you found and what comes next.",
      tools=[
          {
              "name": "read_file",
              "description": "Read a file in the repository.",
              "input_schema": {
                  "type": "object",
                  "properties": {"path": {"type": "string"}},
                  "required": ["path"],
              },
          }
      ],
      messages=[
          {
              "role": "user",
              "content": "Logins fail after an hour. Find out why.",
          },
          # Claude's first response. Send it back whole, with
          # any thinking blocks.
          {
              "role": "assistant",
              "content": [
                  {
                      "type": "tool_use",
                      "id": tool_use_id,
                      "name": "read_file",
                      "input": {"path": "auth.py"},
                  }
              ],
          },
          {
              "role": "user",
              "content": [
                  {
                      "type": "tool_result",
                      "tool_use_id": tool_use_id,
                      "content": ("from session import retry  # tokens last 3600s"),
                  }
              ],
          },
      ],
  )

  for block in response.content:
      match block.type:
          case "thinking" if block.thinking:
              print(f"Update: {block.thinking}")
          case "tool_use":
              print(f"Tool call: {block.name}")
          case "text":
              print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const toolUseId = "toolu_01D7FLrfh4GYq7yT1ULFeyMV";

  const response = await client.beta.messages.create({
    model: "claude-opus-5-5",
    max_tokens: 16000,
    thinking: { type: "adaptive", display: "updates" },
    betas: ["thinking-display-updates-2026-08-18"],
    system: "Before each tool call, say what you found and what comes next.",
    tools: [
      {
        name: "read_file",
        description: "Read a file in the repository.",
        input_schema: {
          type: "object",
          properties: { path: { type: "string" } },
          required: ["path"]
        }
      }
    ],
    messages: [
      { role: "user", content: "Logins fail after an hour. Find out why." },
      // Claude's first response. Send it back whole, with any thinking blocks.
      {
        role: "assistant",
        content: [
          {
            type: "tool_use",
            id: toolUseId,
            name: "read_file",
            input: { path: "auth.py" }
          }
        ]
      },
      {
        role: "user",
        content: [
          {
            type: "tool_result",
            tool_use_id: toolUseId,
            content: "from session import retry  # tokens last 3600s"
          }
        ]
      }
    ]
  });

  for (const block of response.content) {
    switch (block.type) {
      case "thinking":
        if (block.thinking) {
          console.log(`Update: ${block.thinking}`);
        }
        break;
      case "tool_use":
        console.log(`Tool call: ${block.name}`);
        break;
      case "text":
        console.log(block.text);
        break;
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var toolUseId = "toolu_01D7FLrfh4GYq7yT1ULFeyMV";

  var response = await client.Beta.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_5,
      MaxTokens = 16000,
      Thinking = new BetaThinkingConfigAdaptive { Display = Display.Updates },
      Betas = [AnthropicBeta.ThinkingDisplayUpdates2026_08_18],
      System = "Before each tool call, say what you found and what comes next.",
      Tools =
      [
          new BetaTool
          {
              Name = "read_file",
              Description = "Read a file in the repository.",
              InputSchema = new InputSchema
              {
                  Properties = new Dictionary<string, JsonElement>
                  {
                      ["path"] = JsonSerializer.SerializeToElement(
                          new { type = "string" }),
                  },
                  Required = ["path"],
              },
          },
      ],
      Messages =
      [
          new BetaUserMessageParam
          {
              Content = "Logins fail after an hour. Find out why.",
          },
          // Claude's first response. Send it back whole, with
          // any thinking blocks.
          new BetaAssistantMessageParam
          {
              Content = new List<BetaContentBlockParam>
              {
                  new BetaToolUseBlockParam
                  {
                      ID = toolUseId,
                      Name = "read_file",
                      Input = new Dictionary<string, JsonElement>
                      {
                          ["path"] =
                              JsonSerializer.SerializeToElement("auth.py"),
                      },
                  },
              },
          },
          new BetaUserMessageParam
          {
              Content = new List<BetaContentBlockParam>
              {
                  new BetaToolResultBlockParam(toolUseId)
                  {
                      Content = "from session import retry  # tokens last 3600s",
                  },
              },
          },
      ],
  });

  foreach (var block in response.Content)
  {
      if (block.TryPickThinking(out var thinking) && thinking.Thinking != "")
      {
          Console.WriteLine($"Update: {thinking.Thinking}");
      }
      else if (block.TryPickToolUse(out var toolUse))
      {
          Console.WriteLine($"Tool call: {toolUse.Name}");
      }
      else if (block.TryPickText(out var text))
      {
          Console.WriteLine(text.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  question := "Logins fail after an hour. Find out why."
  toolUseID := "toolu_01D7FLrfh4GYq7yT1ULFeyMV"
  toolInput := map[string]any{"path": "auth.py"}
  toolResult := "from session import retry  # tokens last 3600s"

  params := anthropic.BetaMessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_5,
  	MaxTokens: 16000,
  	Thinking: anthropic.BetaThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.BetaThinkingConfigAdaptiveParam{
  			Display: anthropic.BetaThinkingConfigAdaptiveDisplayUpdates,
  		},
  	},
  	Betas: []anthropic.AnthropicBeta{
  		anthropic.AnthropicBetaThinkingDisplayUpdates2026_08_18,
  	},
  	System: []anthropic.BetaTextBlockParam{{
  		Text: "Before each tool call, say what you found " +
  			"and what comes next.",
  	}},
  	Tools: []anthropic.BetaToolUnionParam{{
  		OfTool: &anthropic.BetaToolParam{
  			Name: "read_file",
  			Description: anthropic.String(
  				"Read a file in the repository.",
  			),
  			InputSchema: anthropic.BetaToolInputSchemaParam{
  				Properties: map[string]any{
  					"path": map[string]any{"type": "string"},
  				},
  				Required: []string{"path"},
  			},
  		},
  	}},
  	Messages: []anthropic.BetaMessageParam{
  		anthropic.NewBetaUserMessage(anthropic.NewBetaTextBlock(question)),
  		// Claude's first response. Send it back whole, with
  		// any thinking blocks.
  		{OfAssistant: &anthropic.BetaAssistantMessageParam{
  			Content: []anthropic.BetaContentBlockParamUnion{
  				anthropic.NewBetaToolUseBlock(
  					toolUseID, toolInput, "read_file",
  				),
  			},
  		}},
  		anthropic.NewBetaUserMessage(
  			anthropic.NewBetaToolResultBlock(toolUseID, toolResult, false),
  		),
  	},
  }
  response, err := client.Beta.Messages.New(context.Background(), params)
  if err != nil {
  	log.Fatal(err)
  }

  for _, block := range response.Content {
  	switch block := block.AsAny().(type) {
  	case anthropic.BetaThinkingBlock:
  		if block.Thinking != "" {
  			fmt.Println("Update:", block.Thinking)
  		}
  	case anthropic.BetaToolUseBlock:
  		fmt.Println("Tool call:", block.Name)
  	case anthropic.BetaTextBlock:
  		fmt.Println(block.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  String toolUseId = "toolu_01D7FLrfh4GYq7yT1ULFeyMV";

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_5)
      .maxTokens(16000L)
      .thinking(BetaThinkingConfigAdaptive.builder()
          .display(BetaThinkingConfigAdaptive.Display.UPDATES)
          .build())
      .addBeta(AnthropicBeta.THINKING_DISPLAY_UPDATES_2026_08_18)
      .system(
          "Before each tool call, say what you found and what comes next.")
      .addTool(BetaTool.builder()
          .name("read_file")
          .description("Read a file in the repository.")
          .inputSchema(BetaTool.InputSchema.builder()
              .properties(
                  JsonValue.from(Map.of("path", Map.of("type", "string"))))
              .required(List.of("path"))
              .build())
          .build())
      .addUserMessage("Logins fail after an hour. Find out why.")
      // Claude's first response. Send it back whole, with
      // any thinking blocks.
      .addAssistantMessageOfContentBlockParams(List.of(
          BetaContentBlockParam.ofToolUse(BetaToolUseBlockParam.builder()
              .id(toolUseId)
              .name("read_file")
              .input(BetaToolUseBlockParam.Input.builder()
                  .putAdditionalProperty("path", JsonValue.from("auth.py"))
                  .build())
              .build())))
      .addUserMessageOfContentBlockParams(List.of(
          BetaContentBlockParam.ofToolResult(
              BetaToolResultBlockParam.builder()
                  .toolUseId(toolUseId)
                  .content("from session import retry  # tokens last 3600s")
                  .build())))
      .build();

  BetaMessage response = client.beta().messages().create(params);

  for (var block : response.content()) {
      block.thinking()
          .filter(thinking -> !thinking.thinking().isEmpty())
          .ifPresent(
              thinking -> IO.println("Update: " + thinking.thinking()));
      block.toolUse().ifPresent(
          toolUse -> IO.println("Tool call: " + toolUse.name()));
      block.text().ifPresent(text -> IO.println(text.text()));
  }
  ```

  ```php PHP
  $client = new Client();

  $toolUseId = 'toolu_01D7FLrfh4GYq7yT1ULFeyMV';

  $response = $client->beta->messages->create(
      model: Model::CLAUDE_OPUS_5_5,
      maxTokens: 16000,
      thinking: ['type' => 'adaptive', 'display' => 'updates'],
      betas: [AnthropicBeta::THINKING_DISPLAY_UPDATES_2026_08_18],
      system: 'Before each tool call, say what you found and what comes next.',
      tools: [[
          'name' => 'read_file',
          'description' => 'Read a file in the repository.',
          'inputSchema' => [
              'type' => 'object',
              'properties' => ['path' => ['type' => 'string']],
              'required' => ['path'],
          ],
      ]],
      messages: [
          [
              'role' => 'user',
              'content' => 'Logins fail after an hour. Find out why.',
          ],
          // Claude's first response. Send it back whole, with
          // any thinking blocks.
          ['role' => 'assistant', 'content' => [[
              'type' => 'tool_use',
              'id' => $toolUseId,
              'name' => 'read_file',
              'input' => ['path' => 'auth.py'],
          ]]],
          ['role' => 'user', 'content' => [[
              'type' => 'tool_result',
              'toolUseID' => $toolUseId,
              'content' => 'from session import retry  # tokens last 3600s',
          ]]],
      ],
  );

  foreach ($response->content as $block) {
      switch (true) {
          case $block instanceof \Anthropic\Beta\Messages\BetaThinkingBlock:
              if ($block->thinking !== '') {
                  echo "Update: {$block->thinking}\n";
              }
              break;
          case $block instanceof \Anthropic\Beta\Messages\BetaToolUseBlock:
              echo "Tool call: {$block->name}\n";
              break;
          case $block instanceof \Anthropic\Beta\Messages\BetaTextBlock:
              echo $block->text, PHP_EOL;
              break;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  tool_use_id = "toolu_01D7FLrfh4GYq7yT1ULFeyMV"

  response = client.beta.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_5,
    max_tokens: 16_000,
    thinking: {type: :adaptive, display: :updates},
    betas: [Anthropic::AnthropicBeta::THINKING_DISPLAY_UPDATES_2026_08_18],
    system_: "Before each tool call, say what you found and what comes next.",
    tools: [
      {
        name: "read_file",
        description: "Read a file in the repository.",
        input_schema: {
          type: "object",
          properties: {path: {type: "string"}},
          required: ["path"]
        }
      }
    ],
    messages: [
      {role: "user", content: "Logins fail after an hour. Find out why."},
      # Claude's first response. Send it back whole, with any thinking blocks.
      {
        role: "assistant",
        content: [
          {
            type: "tool_use",
            id: tool_use_id,
            name: "read_file",
            input: {path: "auth.py"}
          }
        ]
      },
      {
        role: "user",
        content: [
          {
            type: "tool_result",
            tool_use_id: tool_use_id,
            content: "from session import retry  # tokens last 3600s"
          }
        ]
      }
    ]
  )

  response.content.each do |block|
    case block
    when Anthropic::Models::Beta::BetaThinkingBlock
      puts "Update: #{block.thinking}" unless block.thinking.empty?
    when Anthropic::Models::Beta::BetaToolUseBlock
      puts "Tool call: #{block.name}"
    when Anthropic::Models::Beta::BetaTextBlock
      puts block.text
    end
  end
  ```

  ```rust Rust
  // cargo add anthropic schemars serde_json --features anthropic/schemars
  // ...
  #[derive(JsonSchema)]
  struct ReadFile {
      path: String,
  }

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let tool_use_id = "toolu_01D7FLrfh4GYq7yT1ULFeyMV";

      let tool =
          BetaTool::for_type::<ReadFile>("read_file").description("Read a file in the repository.");

      let tool_use = BetaToolUseBlockParam::builder()
          .id(tool_use_id)
          .name("read_file")
          .input(json!({"path": "auth.py"}))
          .build();
      let tool_result = BetaToolResultBlockParam::new(tool_use_id)
          .content("from session import retry  # tokens last 3600s");

      let thinking = BetaThinkingConfigAdaptive::new().display(BetaThinkingDisplayMode::Updates);
      let params = MessageCreateParams::builder()
          .model(Model::ClaudeOpus5_5)
          .max_tokens(16_000)
          .thinking(thinking)
          .add_beta(AnthropicBeta::ThinkingDisplayUpdates2026_08_18)
          .system("Before each tool call, say what you found and what comes next.")
          .add_tool(tool)
          .messages([
              BetaMessageParam::user("Logins fail after an hour. Find out why."),
              // Claude's first response. Send it back whole, with
              // any thinking blocks.
              BetaMessageParam::assistant(vec![tool_use]),
              BetaMessageParam::user(vec![tool_result]),
          ])
          .build();
      let response = client.beta().messages().create(params).await?;

      for block in &response.content {
          match block {
              BetaContentBlock::Thinking(block) if !block.thinking.is_empty() => {
                  println!("Update: {}", block.thinking)
              }
              BetaContentBlock::ToolUse(block) => {
                  println!("Tool call: {}", block.name)
              }
              BetaContentBlock::Text(block) => println!("{}", block.text),
              _ => {}
          }
      }
      Ok(())
  }
  ```
</CodeGroup>

Claude can skip a progress update or write a short remark as a text block, so handle both cases.

## Send the updates back

Add the whole response to `messages`, as with any thinking block. The text of a progress update is a summary, and the block gives Claude its full note on the next request.

## Ask for more updates

Say in the system prompt when you want progress updates, such as before the first tool call and at the end. Claude writes fewer at higher [effort](https://platform.claude.com/docs/en/build-with-claude/effort) and in long chains of calls. If a turn still goes quiet, follow [Reminding a quiet agent to send progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/examples/reminding-a-quiet-agent-to-send-progress-updates).

## Considerations

* **Cost:** Progress updates are billed as output tokens at their full length, whether or not you show them. [Thinking pricing](https://platform.claude.com/docs/en/build-with-claude/thinking/pricing) has the usage fields.
* **Timing:** In a stream, a pause of several seconds before a progress update is normal.
* **Interrupted responses:** A response that’s cut off can end with a progress update that says so. [Progress updates reference](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates/reference) shows how to continue.
* **Related feature:** [Interleaved thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/interleaved) is reasoning between tool calls. A response can have interleaved thinking, progress updates, or both.

## Reference

<CardGroup cols={2}>
  <Card title="Progress updates reference" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates/reference">
    Which models write progress updates, where the blocks sit, how they stream, and how to handle responses that stop early.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Reminding a quiet agent to send progress updates" icon="message" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/reminding-a-quiet-agent-to-send-progress-updates">
    Count silent tool-calling steps, and send a turn-scoped system message that asks Claude for an update.
  </Card>
</CardGroup>

## Availability

Progress updates are in beta on select models and eligible for zero data retention.

### API support

* **[Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages)**: Set `thinking.display` to `"updates"`.
* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Not available. An agent has no `thinking` field, so it has no display setting.

#### Claude API, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry (hosted on Anthropic)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview) |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Opus 5.5, Claude Sonnet 5.5 |

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5 |

1. Send the beta in the `anthropic_beta` array of the request body.

#### [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5 |

#### [Microsoft Foundry (hosted on Azure)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5 |

### Required beta headers

[Beta headers overview](https://platform.claude.com/docs/en/api/beta-headers)

Beta headers allow you to access experimental features and new model capabilities before they become part of the standard API.

* `thinking-display-updates-2026-08-18`

### Data handling

[Data handling overview](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility)

| Item | Zero data retention |
| ----- | ----- |
| Status | Eligible (restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements)) |

Applicable endpoints:

* `/v1/messages` with `thinking`
