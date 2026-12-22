---
title: Claude Sonnet 5.6 migration guide
url: https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide
description: Switch to Claude Sonnet 5.6 from earlier Sonnet models or a Haiku model with this migration guide. The guidance to enable Claude Sonnet 5.6 includes the new model ID, settings that return errors, thinking changes, and a checklist for each starting model.
---

Let Claude help you migrate your code

Migrate an existing project:

```text
/claude-api migrate this project to claude-sonnet-5-6
```

Check what would break:

```text
/claude-api list what breaks moving to claude-sonnet-5-6. Don’t edit code.
```

Explain it:

```text
Read https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide and explain what changes moving to Claude Sonnet 5.6
```

<Note>
  This guide covers migrating [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) code. If you use [Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview), follow the [steps for moving an agent to a new model](https://platform.claude.com/docs/en/managed-agents/migration#prepare-for-the-new-model).
</Note>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

The biggest changes from Claude Sonnet 5.5 are that [thinking can’t be disabled](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking) and that [edits to earlier turns](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged) return errors by default. The default effort also drops from `high` to `medium`. The [price per token](https://platform.claude.com/docs/en/about-claude/pricing) is the same.

Other starting models need more steps, so select yours under **Migrating from**. For a Sonnet model before Claude Sonnet 4, select Claude Sonnet 4.

</Where>

<Where from-model="sonnet-5" label="Claude Sonnet 5">

The biggest changes from Claude Sonnet 5 are that [thinking can’t be disabled](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking) and that [forced tool use](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#forced-tool-use) and [edits to earlier turns](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged) return errors. The default effort also drops from `high` to `medium`. [Input and output prices](https://platform.claude.com/docs/en/about-claude/pricing) are the same.

</Where>

<Where from-model="sonnet-4-6" label="Claude Sonnet 4.6">

The biggest change from Claude Sonnet 4.6 is that [thinking is always on](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking), even in requests that don’t ask for it. Thinking budgets, sampling parameters, and forced tool use return errors. The [price per token](https://platform.claude.com/docs/en/about-claude/pricing) is lower, but the same text produces about 30 percent more tokens.

</Where>

<Where from-model="sonnet-4-5" label="Claude Sonnet 4.5">

The biggest change from Claude Sonnet 4.5 is that [thinking is always on](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking), even in requests that don’t ask for it. Thinking budgets, sampling parameters, prefill, and forced tool use return errors. The [price per token](https://platform.claude.com/docs/en/about-claude/pricing) is lower, but the same text produces about 30 percent more tokens.

</Where>

<Where from-model="sonnet-4" label="Claude Sonnet 4">

The biggest change from Claude Sonnet 4 is that [thinking is always on](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking), even in requests that don’t ask for it. Thinking budgets, sampling parameters, prefill, and forced tool use return errors. The [price per token](https://platform.claude.com/docs/en/about-claude/pricing) is lower, but the same text produces about 30 percent more tokens. These steps also cover earlier Sonnet models, such as Claude Sonnet 3.7.

</Where>

<Where from-model="haiku-5-5" label="Claude Haiku 5.5">

The biggest changes from Claude Haiku 5.5 are that [thinking can’t be disabled](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking) and that [forced tool use](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#forced-tool-use) and [edits to earlier turns](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged) return errors. The [price per token](https://platform.claude.com/docs/en/about-claude/pricing) is higher.

</Where>

<Where from-model="haiku-4-5" label="Claude Haiku 4.5">

The biggest change from Claude Haiku 4.5 is that [thinking is always on](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking), even in requests that don’t ask for it. Thinking budgets, sampling parameters, prefill, and forced tool use return errors. The [price per token](https://platform.claude.com/docs/en/about-claude/pricing) is higher, and the same text produces about 30 percent more tokens.

</Where>

Use the [migration checklist](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#migration-checklist) to track your changes. To plan the move, read [What’s new in Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6) and check [how long your model stays available](https://platform.claude.com/docs/en/about-claude/model-deprecations).

## Update the model ID

Replace your current model ID, such as <Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">`claude-sonnet-5-5`</Where> <Where from-model="sonnet-5" label="Claude Sonnet 5">`claude-sonnet-5`</Where> <Where from-model="sonnet-4-6" label="Claude Sonnet 4.6">`claude-sonnet-4-6`</Where> <Where from-model="sonnet-4-5" label="Claude Sonnet 4.5">`claude-sonnet-4-5`</Where> <Where from-model="sonnet-4" label="Claude Sonnet 4">`claude-sonnet-4-20250514`</Where> <Where from-model="haiku-5-5" label="Claude Haiku 5.5">`claude-haiku-5-5`</Where> <Where from-model="haiku-4-5" label="Claude Haiku 4.5">`claude-haiku-4-5`</Where>, with the ID for your platform:

| Platform | Claude Sonnet 5.6 |
| ----- | ----- |
| Claude API | `claude-sonnet-5-6` |
| Amazon Bedrock (`bedrock-runtime`) | `global.anthropic.claude-sonnet-5-6` |
| Claude Platform on AWS | `claude-sonnet-5-6` |
| Claude Models on Google Cloud (Anthropic managed) | `claude-sonnet-5-6` |
| Claude Models on Google Cloud (Google managed) | `claude-sonnet-5-6` |
| Microsoft Foundry | `claude-sonnet-5-6` |

The new ID is fixed, with no date suffix or separate alias. Check that the rest of your setup supports it:

* **SDK constants:** To get the model’s constant, update to the [latest version of your SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions).
* **Frameworks and gateways:** If yours adapts requests by model ID, use a release that recognizes the new one. Otherwise, it might send settings that the model rejects.
* **Amazon Bedrock endpoints:** The ID is for `bedrock-runtime` (the `InvokeModel` and `Converse` APIs). If you call `bedrock-mantle` and its [supported models](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#supported-models) don’t include Claude Sonnet 5.6, call `bedrock-runtime` instead. Before you change endpoints, check [support for the features you use](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#feature-support), such as token counting.
* **Amazon Bedrock regions:** The `global` prefix lets AWS route your requests worldwide. To keep them in one geography, you need that geography’s prefix. Before you switch, [check which prefixes Claude Sonnet 5.6 takes](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#api-model-ids), because it might not take yours.
* **Microsoft Foundry:** Deploy the model with **Custom settings**, and choose its [hosting option](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options), which determines where your prompts are processed. The default, **Hosted on Azure**, [doesn’t support some features](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#additional-features-not-supported-when-hosted-on-azure) and isn’t available to every Azure subscription.

## Request requirements

A request that breaks one of these rules can return a 400 error:

* **Thinking:** Omit `thinking` (csharp, go: `Thinking`), or set its type to [`"adaptive"`](https://platform.claude.com/docs/en/build-with-claude/thinking). You can’t [turn thinking off](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking) or set a thinking budget.
* **Earlier turns:** When you send thinking blocks back, [keep everything before them unchanged](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged).
* **Tool choice:** Use `auto` or `none`. In place of `any` or `tool`, use an [alternative to forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#alternatives-to-forced-tool-use).
* **Sampling parameters:** Omit [`temperature`, `top_p`, and `top_k`](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#sampling-parameters).
* **Prefill:** Don’t end `messages` (csharp, go: `Messages`) with a prefilled assistant turn.

This request follows the rules and sets [effort](https://platform.claude.com/docs/en/build-with-claude/effort), the only request parameter that controls how much the model thinks:

<CodeGroup>
  <CodeGroupItem>
    This request sends the access token from your [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli). A workload, such as a CI job, uses a token from [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead. If you have a Developer API key, [send the key in place of the token](https://platform.claude.com/docs/en/manage-claude/api-keys#run-the-docs-samples-with-a-key).

    ```bash cURL
    curl https://api.anthropic.com/v1/messages \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -H "content-type: application/json" \
      -d '{
        "model": "claude-sonnet-5-6",
        "max_tokens": 4096,
        "messages": [{
          "role": "user",
          "content": "Analyze the trade-offs between microservices and monolithic architectures"
        }],
        "output_config": {
          "effort": "medium"
        }
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant messages create \
    --model claude-sonnet-5-6 \
    --max-tokens 4096 \
    --output-config '{effort: medium}' \
    --message '{role: user, content: "Analyze the trade-offs between microservices and monolithic architectures"}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-sonnet-5-6",
      max_tokens=4096,
      messages=[
          {
              "role": "user",
              "content": "Analyze the trade-offs between microservices and monolithic architectures",
          }
      ],
      output_config={"effort": "medium"},
  )

  print(f"Stop reason: {response.stop_reason}")
  for block in response.content:
      if block.type == "text":
          print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.messages.create({
    model: "claude-sonnet-5-6",
    max_tokens: 4096,
    messages: [
      {
        role: "user",
        content: "Analyze the trade-offs between microservices and monolithic architectures"
      }
    ],
    output_config: {
      effort: "medium"
    }
  });

  console.log(`Stop reason: ${response.stop_reason}`);
  const textBlock = response.content.find((block) => block.type === "text");
  console.log(textBlock?.text);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5_6,
      MaxTokens = 4096,
      Messages = [
          new UserMessageParam
          {
              Content = "Analyze the trade-offs between microservices and monolithic architectures"
          }
      ],
      OutputConfig = new OutputConfig
      {
          Effort = Effort.Medium
      }
  };

  var message = await client.Messages.Create(parameters);
  Console.WriteLine($"Stop reason: {message.StopReason?.Raw()}");
  foreach (var block in message.Content)
  {
      if (block.TryPickText(out var textBlock))
      {
          Console.WriteLine(textBlock.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet5_6,
  	MaxTokens: 4096,
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Analyze the trade-offs between microservices and monolithic architectures")),
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortMedium,
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  fmt.Println("Stop reason:", response.StopReason)
  for _, block := range response.Content {
  	if textBlock, ok := block.AsAny().(anthropic.TextBlock); ok {
  		fmt.Println(textBlock.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_5_6)
      .maxTokens(4096L)
      .addUserMessage("Analyze the trade-offs between microservices and monolithic architectures")
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.MEDIUM)
          .build())
      .build();

  Message response = client.messages().create(params);
  response.stopReason().ifPresent(reason -> IO.println("Stop reason: " + reason));
  response.content().stream()
      .flatMap(block -> block.text().stream())
      .forEach(textBlock -> IO.println(textBlock.text()));
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 4096,
      messages: [
          ['role' => 'user', 'content' => 'Analyze the trade-offs between microservices and monolithic architectures']
      ],
      model: Model::CLAUDE_SONNET_5_6,
      outputConfig: ['effort' => 'medium'],
  );

  echo "Stop reason: {$message->stopReason}", PHP_EOL;
  foreach ($message->content as $block) {
      if ($block instanceof \Anthropic\Messages\TextBlock) {
          echo $block->text, PHP_EOL;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5_6,
    max_tokens: 4096,
    messages: [
      { role: "user", content: "Analyze the trade-offs between microservices and monolithic architectures" }
    ],
    output_config: {
      effort: "medium"
    }
  )

  puts "Stop reason: #{message.stop_reason}"
  message.content.each do |block|
    puts block.text if block.is_a?(Anthropic::Models::TextBlock)
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let question = MessageParam::user(
      "Analyze the trade-offs between microservices and monolithic architectures",
  );
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet5_6)
      .max_tokens(4096)
      .messages([question])
      .output_config(OutputConfig::new().effort(EffortLevel::Medium))
      .build();
  let response = client.messages().create(params).await?;

  if let Some(stop_reason) = &response.stop_reason {
      println!("Stop reason: {stop_reason}");
  }
  println!("{}", response.text());
  ```
</CodeGroup>

## Breaking changes

These changes can make a request fail or break the code that handles its response.

### Thinking can’t be disabled

Claude Sonnet 5.6 [accepts only adaptive thinking](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#thinking-cant-be-disabled), in which the model determines when and how much to think. A request that turns thinking off returns a 400 `invalid_request_error`:

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

```text wrap
"thinking.type.between_tools" is not supported for this model. Use "thinking.type.adaptive" and to minimize thinking, set "output_config.effort" to "low".
```

</Where>

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-5-5 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 5.5 or Claude Haiku 4.5">

```text wrap
"thinking.type.disabled" is not supported for this model. Use "thinking.type.adaptive" and to minimize thinking, set "output_config.effort" to "low".
```

</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

A request that omits `thinking` (csharp, go: `Thinking`) runs without thinking on your current model. On Claude Sonnet 5.6, it runs with thinking and returns no error.

</Where>

If your code runs without thinking, follow these steps:

1. Send `thinking: {"type": "adaptive"}`, or omit the field.
2. Start at `low` effort. At that level, the model thinks less, can skip thinking on simpler requests, and checks its work less.
3. Raise `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) by [the amount for your use case](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#thinking-off-use-cases).
4. [Handle thinking blocks](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#thinking-in-responses) in responses.

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

Before, on Claude Sonnet 5.5:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-5-5",
      "max_tokens": 4096,
      "thinking": {"type": "between_tools"},
      "output_config": {"effort": "high"},
      "messages": [{"role": "user", "content": "..."}]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-sonnet-5-5 \
    --max-tokens 4096 \
    --thinking '{type: between_tools}' \
    --output-config '{effort: high}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-sonnet-5-5",
      max_tokens=4096,
      thinking={"type": "between_tools"},
      output_config={"effort": "high"},
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-sonnet-5-5",
    max_tokens: 4096,
    thinking: { type: "between_tools" },
    output_config: { effort: "high" },
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5_5,
      MaxTokens = 4096,
      Thinking = new ThinkingConfigBetweenTools(),
      OutputConfig = new() { Effort = Effort.High },
      Messages = [new UserMessageParam { Content = "..." }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet5_5,
  	MaxTokens: 4096,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfBetweenTools: &anthropic.ThinkingConfigBetweenToolsParam{},
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortHigh,
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_5_5)
      .maxTokens(4096L)
      .thinking(ThinkingConfigBetweenTools.builder().build())
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.HIGH)
          .build())
      .addUserMessage("...")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_SONNET_5_5,
      maxTokens: 4096,
      thinking: ThinkingConfigBetweenTools::with(),
      outputConfig: OutputConfig::with(effort: Effort::HIGH),
      messages: [['role' => 'user', 'content' => '...']],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5_5,
    max_tokens: 4096,
    thinking: Anthropic::ThinkingConfigBetweenTools.new,
    output_config: { effort: Anthropic::OutputConfig::Effort::HIGH },
    messages: [{ role: "user", content: "..." }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet5_5)
      .max_tokens(4096)
      .thinking(ThinkingConfigParam::between_tools())
      .output_config(OutputConfig::new().effort(EffortLevel::High))
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

</Where>

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-5-5 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 5.5 or Claude Haiku 4.5">

Before, on a model such as Claude Sonnet 5:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-5",
      "max_tokens": 4096,
      "thinking": {"type": "disabled"},
      "output_config": {"effort": "high"},
      "messages": [{"role": "user", "content": "..."}]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-sonnet-5 \
    --max-tokens 4096 \
    --thinking '{type: disabled}' \
    --output-config '{effort: high}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-sonnet-5",
      max_tokens=4096,
      thinking={"type": "disabled"},
      output_config={"effort": "high"},
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-sonnet-5",
    max_tokens: 4096,
    thinking: { type: "disabled" },
    output_config: { effort: "high" },
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5,
      MaxTokens = 4096,
      Thinking = new ThinkingConfigDisabled(),
      OutputConfig = new() { Effort = Effort.High },
      Messages = [new UserMessageParam { Content = "..." }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet5,
  	MaxTokens: 4096,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfDisabled: &anthropic.ThinkingConfigDisabledParam{},
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortHigh,
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_5)
      .maxTokens(4096L)
      .thinking(ThinkingConfigDisabled.builder().build())
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.HIGH)
          .build())
      .addUserMessage("...")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_SONNET_5,
      maxTokens: 4096,
      thinking: ThinkingConfigDisabled::with(),
      outputConfig: OutputConfig::with(effort: Effort::HIGH),
      messages: [['role' => 'user', 'content' => '...']],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5,
    max_tokens: 4096,
    thinking: Anthropic::ThinkingConfigDisabled.new,
    output_config: { effort: Anthropic::OutputConfig::Effort::HIGH },
    messages: [{ role: "user", content: "..." }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet5)
      .max_tokens(4096)
      .thinking(ThinkingConfigParam::disabled())
      .output_config(OutputConfig::new().effort(EffortLevel::High))
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

</Where>

After, on Claude Sonnet 5.6:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-5-6",
      "max_tokens": 20000,
      "thinking": {"type": "adaptive"},
      "output_config": {"effort": "low"},
      "messages": [{"role": "user", "content": "..."}]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-sonnet-5-6 \
    --max-tokens 20000 \
    --thinking '{type: adaptive}' \
    --output-config '{effort: low}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-sonnet-5-6",
      max_tokens=20000,
      thinking={"type": "adaptive"},
      output_config={"effort": "low"},
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-sonnet-5-6",
    max_tokens: 20000,
    thinking: { type: "adaptive" },
    output_config: { effort: "low" },
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5_6,
      MaxTokens = 20000,
      Thinking = new ThinkingConfigAdaptive(),
      OutputConfig = new() { Effort = Effort.Low },
      Messages = [new UserMessageParam { Content = "..." }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet5_6,
  	MaxTokens: 20000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{},
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortLow,
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_5_6)
      .maxTokens(20000L)
      .thinking(ThinkingConfigAdaptive.builder().build())
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.LOW)
          .build())
      .addUserMessage("...")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_SONNET_5_6,
      maxTokens: 20000,
      thinking: ThinkingConfigAdaptive::with(),
      outputConfig: OutputConfig::with(effort: Effort::LOW),
      messages: [['role' => 'user', 'content' => '...']],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5_6,
    max_tokens: 20000,
    thinking: Anthropic::ThinkingConfigAdaptive.new,
    output_config: { effort: Anthropic::OutputConfig::Effort::LOW },
    messages: [{ role: "user", content: "..." }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet5_6)
      .max_tokens(20_000)
      .thinking(ThinkingConfigParam::adaptive())
      .output_config(OutputConfig::new().effort(EffortLevel::Low))
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

Thinking takes time and uses output tokens. This table shows how much room to add at `low` effort for code that ran without thinking:

| Use case | Recommendation | Raise `max_tokens` by |
| ----- | ----- | ----- |
| Coding, agents, and documents | Move to Claude Sonnet 5.6. | About 16,000 |
| Classifiers | Move to Claude Sonnet 5.6. | About 1,024 |
| Chat and support | Test first, because replies can start later. | About 1,024 |

If the new limit is greater than 21,333, the SDK requires you to [stream the response](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#long-requests).

If you need fast responses, try these options in order:

1. Use `low` effort.
2. If responses are still too slow, [prompt the model to think less](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6#migrate-from-thinking-off). This can lower quality, especially on tasks that need reasoning.
3. Only if neither is fast enough, <Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">stay on Claude Sonnet 5.5 with thinking off.</Where> <Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-5-5 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 5.5 or Claude Haiku 4.5">use Claude Sonnet 5.5, which [turns thinking off](https://platform.claude.com/docs/en/build-with-claude/thinking/turn-off) with `"between_tools"` instead of `"disabled"`.</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

### Thinking budgets return an error

Claude Sonnet 5.6 rejects `thinking: {"type": "enabled", "budget_tokens": N}` with a 400 error:

```text wrap
"thinking.type.enabled" is not supported for this model. Use "thinking.type.adaptive" and "output_config.effort" to control thinking behavior.
```

Replace the budget with adaptive thinking and an effort level. There’s no fixed mapping from a budget to a level, so test two or three levels, starting at `medium`. To keep getting thinking text, also [ask for summaries](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#show-thinking-text).

Before, on a model such as Claude Sonnet 4.6:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-4-6",
      "max_tokens": 16000,
      "thinking": {
        "type": "enabled",
        "budget_tokens": 10000
      },
      "messages": [
        {
          "role": "user",
          "content": "..."
        }
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-sonnet-4-6 \
    --max-tokens 16000 \
    --thinking '{type: enabled, budget_tokens: 10000}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-sonnet-4-6",
      max_tokens=16000,
      thinking={"type": "enabled", "budget_tokens": 10000},
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-sonnet-4-6",
    max_tokens: 16000,
    thinking: { type: "enabled", budget_tokens: 10000 },
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeSonnet4_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigEnabled(budgetTokens: 10000),
      Messages = [new UserMessageParam { Content = "..." }]
  };

  var response = await client.Messages.Create(parameters);
  Console.WriteLine(response);
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet4_6,
  	MaxTokens: 16000,
  	Thinking:  anthropic.ThinkingConfigParamOfEnabled(10000),
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  fmt.Println(response)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_4_6)
      .maxTokens(16000L)
      .enabledThinking(10000L)
      .addUserMessage("...")
      .build();

  Message response = client.messages().create(params);
  IO.println(response);
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 16000,
      messages: [['role' => 'user', 'content' => '...']],
      model: Model::CLAUDE_SONNET_4_6,
      thinking: ['type' => 'enabled', 'budgetTokens' => 10000],
  );
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_4_6,
    max_tokens: 16000,
    thinking: {
      type: "enabled",
      budget_tokens: 10000
    },
    messages: [
      { role: "user", content: "..." }
    ]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet4_6)
      .max_tokens(16_000)
      .thinking(ThinkingConfigParam::enabled(10_000))
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

After, on Claude Sonnet 5.6:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-5-6",
      "max_tokens": 16000,
      "thinking": {
        "type": "adaptive"
      },
      "output_config": {
        "effort": "medium"
      },
      "messages": [
        {
          "role": "user",
          "content": "..."
        }
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-sonnet-5-6 \
    --max-tokens 16000 \
    --thinking '{type: adaptive}' \
    --output-config '{effort: medium}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-sonnet-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive"},
      output_config={"effort": "medium"},  # or "max", "xhigh", "high", "low"
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-sonnet-5-6",
    max_tokens: 16000,
    thinking: { type: "adaptive" },
    output_config: { effort: "medium" }, // or "max", "xhigh", "high", "low"
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive(),
      OutputConfig = new OutputConfig { Effort = Effort.Medium }, // or Max, Xhigh, High, Low
      Messages = [new UserMessageParam { Content = "..." }]
  };

  var response = await client.Messages.Create(parameters);
  Console.WriteLine(response);
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet5_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{},
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortMedium, // or Max, Xhigh, High, Low
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  fmt.Println(response)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_5_6)
      .maxTokens(16000L)
      .thinking(ThinkingConfigAdaptive.builder().build())
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.MEDIUM) // or MAX, XHIGH, HIGH, LOW
          .build())
      .addUserMessage("...")
      .build();

  Message response = client.messages().create(params);
  IO.println(response);
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 16000,
      messages: [['role' => 'user', 'content' => '...']],
      model: Model::CLAUDE_SONNET_5_6,
      thinking: ['type' => 'adaptive'],
      outputConfig: ['effort' => 'medium'], // or 'max', 'xhigh', 'high', 'low'
  );
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5_6,
    max_tokens: 16000,
    thinking: {
      type: "adaptive"
    },
    output_config: {
      effort: "medium" # or "max", "xhigh", "high", "low"
    },
    messages: [
      { role: "user", content: "..." }
    ]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet5_6)
      .max_tokens(16_000)
      .thinking(ThinkingConfigParam::adaptive())
      .output_config(OutputConfig::new().effort(EffortLevel::Medium)) // or Max, XHigh, High, Low
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

</Where>

### Responses can start with thinking blocks

Any response from Claude Sonnet 5.6 [can start with `thinking` blocks](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#responses-can-start-with-thinking-blocks). Check that your code handles them:

* **Read content blocks by `type`:** Code that reads `content[0].text` breaks when a `thinking` block comes first.
* **Send the blocks back:** In tool-use loops, [pass each `thinking` block back unchanged](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#send-thinking-blocks-back), including empty ones.
* **Check the stop reason:** Thinking is [billed as output](https://platform.claude.com/docs/en/build-with-claude/thinking/pricing) and counts toward `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`). A response can stop with [`stop_reason: "max_tokens"`](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting#stopped-at-max-tokens) before any text.

#### Show thinking text or progress updates

By default, a `thinking` block has a signature and no text. That hides the model’s reasoning and the [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates) that it writes between tool calls. <Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">An interface that showed those updates with `between_tools` stops showing them.</Where> <Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-5-5 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 5.5 or Claude Haiku 4.5">Your current model returns those updates in `text` blocks. On Claude Sonnet 5.6, an update longer than a sentence or two arrives in a `thinking` block, so your interface stops showing it.</Where>

To get the text, set `display` (ruby: `display_`; csharp, go: `Display`) in your [thinking configuration](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#display-values) to one of these values:

* **`"updates"`:** Returns only a summary of each progress update. It requires the `thinking-display-updates-2026-08-18` beta header.
* **`"summarized"`:** Returns summaries of the reasoning along with the progress updates. <Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">This is your current model’s default.</Where>

Then, render `text` blocks and non-empty `thinking` blocks in the order that they arrive. You can also [ask for progress updates](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6#user-facing-progress-updates) in your prompt.

### Editing earlier turns returns an error by default

When you send a thinking block back, the API [checks that nothing before it has changed](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#editing-earlier-turns): the system prompt, the tools, and every earlier message. By default, a request that fails this [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check) returns a [“bound to a different conversation” 400 error](https://platform.claude.com/docs/en/api/errors#thinking-block-conversation-mismatch).

Your current model <Where from-model="sonnet-5-5 haiku-5-5" label="Claude Sonnet 5.5 or Claude Haiku 5.5">[might accept the same request](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#possible-400-error)</Where> <Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">doesn’t run the check</Where>, so code that works there can still fail. Before you switch, make your conversations append-only:

1. [Check your code for edits](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#what-to-check). If a product such as the Claude Agent SDK manages your history, you [might have nothing to change](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#who-is-affected).
2. Replace each edit. For example, you can [change instructions or tools without an edit](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions).
3. If an MCP server’s tool list can change, [pin the list](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector#pin-mcp-tool-list).
4. Test on Claude Sonnet 5.6, outside a batch. A [failing batch item](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#batches) returns no error by default, and the API can drop its failing blocks.

Some steps in this guide change your system prompt or tools. <Where from-model="sonnet-5-5 haiku-5-5" label="Claude Sonnet 5.5 or Claude Haiku 5.5">Make those changes in new conversations, because the check also covers your current model’s thinking blocks. If a running conversation needs an edit or already has one, finish it on your current model or [drop the failing blocks](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#drop-failing-blocks).</Where> <Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">You can make those changes as you switch. If a conversation already holds blocks from a [model with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes), also [drop the failing blocks](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#drop-failing-blocks).</Where>

#### If you can’t avoid an edit

Send the `thinking-binding-controls-2026-08-01` beta header, and set `prefix_mismatch_behavior` (java, php: `prefixMismatchBehavior`; csharp, go: `PrefixMismatchBehavior`) to `"drop_block"` until the conversation ends:

```json
{
  "model": "claude-sonnet-5-6",
  "max_tokens": 16000,
  "thinking": {
    "type": "adaptive",
    "block_binding": { "prefix_mismatch_behavior": "drop_block" }
  },
  "messages": [{ "role": "user", "content": "..." }]
}
```

The API drops the failing thinking blocks and lists them in the response’s top-level `input_transformations` (java, php: `inputTransformations`; csharp, go: `InputTransformations`) array. Treat `"drop_block"` as a stopgap, because [dropping blocks can raise output tokens](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#drop-block-cost).

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-5-5 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 5.5 or Claude Haiku 4.5">

### Forced tool use is not supported

Claude Sonnet 5.6 rejects a `tool_choice` (java, php: `toolChoice`; csharp, go: `ToolChoice`) of type `any` or `tool` with a 400 error, including on the [token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting) endpoint:

```text wrap
tool_choice: type "tool" and "any" are not supported for this model.
```

To replace forced tool use, follow these steps:

1. Send `tool_choice: {"type": "auto"}`. The model can then answer without calling the tool, so handle that case in your code.
2. Say in the prompt when to use the tool.
3. Mark the tool `strict: true`, and set `additionalProperties: false` on every object in its schema. [Strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) supports a [subset of JSON Schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#json-schema-limitations).
4. For the strict tool, update your [schema keywords](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#schema-keywords) and [response handling](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#schema-checks).

Before, on a model such as Claude Sonnet 5:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-5",
      "max_tokens": 1024,
      "tools": [{
        "name": "get_weather",
        "description": "Get the current weather in a given location",
        "input_schema": {
          "type": "object",
          "properties": {
            "location": {
              "type": "string",
              "description": "The city and state, e.g. San Francisco, CA"
            }
          },
          "required": ["location"],
          "additionalProperties": false
        }
      }],
      "tool_choice": {"type": "tool", "name": "get_weather"},
      "messages": [{"role": "user", "content": "What is the weather in Paris?"}]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-sonnet-5
  max_tokens: 1024
  tools:
    - name: get_weather
      description: Get the current weather in a given location
      input_schema:
        type: object
        properties:
          location:
            type: string
            description: The city and state, e.g. San Francisco, CA
        required: [location]
        additionalProperties: false
  tool_choice:
    type: tool
    name: get_weather
  messages:
    - role: user
      content: What's the weather in Paris?
  YAML
  ```

  ```python Python
  client.messages.create(
      model="claude-sonnet-5",
      max_tokens=1024,
      tools=tools,
      tool_choice={"type": "tool", "name": "get_weather"},
      messages=[{"role": "user", "content": "What's the weather in Paris?"}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-sonnet-5",
    max_tokens: 1024,
    tools,
    tool_choice: { type: "tool", name: "get_weather" },
    messages: [{ role: "user", content: "What's the weather in Paris?" }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5,
      MaxTokens = 1024,
      Tools = [.. tools],
      ToolChoice = new ToolChoiceTool { Name = "get_weather" },
      Messages = [new UserMessageParam { Content = "What's the weather in Paris?" }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:      anthropic.ModelClaudeSonnet5,
  	MaxTokens:  1024,
  	Tools:      tools,
  	ToolChoice: anthropic.ToolChoiceParamOfTool("get_weather"),
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("What's the weather in Paris?")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_5)
      .maxTokens(1024L)
      .tools(tools)
      .toolChoice(ToolChoiceTool.of("get_weather"))
      .addUserMessage("What's the weather in Paris?")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_SONNET_5,
      maxTokens: 1024,
      tools: $tools,
      toolChoice: ToolChoiceTool::with(name: 'get_weather'),
      messages: [['role' => 'user', 'content' => "What's the weather in Paris?"]],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5,
    max_tokens: 1024,
    tools: tools,
    tool_choice: Anthropic::ToolChoiceTool.new(name: "get_weather"),
    messages: [{ role: "user", content: "What's the weather in Paris?" }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet5)
      .max_tokens(1024)
      .tools(tools)
      .tool_choice(ToolChoice::tool("get_weather"))
      .messages([MessageParam::user("What's the weather in Paris?")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

After, on Claude Sonnet 5.6:

<CodeGroup>
  ```bash cURL
  # turn on strict tool use
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-5-6",
      "max_tokens": 1024,
      "tools": [{
        "name": "get_weather",
        "description": "Get the current weather in a given location",
        "input_schema": {
          "type": "object",
          "properties": {
            "location": {
              "type": "string",
              "description": "The city and state, e.g. San Francisco, CA"
            }
          },
          "required": ["location"],
          "additionalProperties": false
        },
        "strict": true
      }],
      "tool_choice": {"type": "auto"},
      "messages": [{
        "role": "user",
        "content": "What is the weather in Paris? Use the get_weather tool."
      }]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-sonnet-5-6
  max_tokens: 1024
  tools:
    - name: get_weather
      description: Get the current weather in a given location
      input_schema:
        type: object
        properties:
          location:
            type: string
            description: The city and state, e.g. San Francisco, CA
        required: [location]
        additionalProperties: false
      # turn on strict tool use
      strict: true
  tool_choice:
    type: auto
  messages:
    - role: user
      content: What's the weather in Paris? Use the get_weather tool.
  YAML
  ```

  ```python Python
  client.messages.create(
      model="claude-sonnet-5-6",
      max_tokens=1024,
      # turn on strict tool use
      tools=[{**tool, "strict": True} for tool in tools],
      tool_choice={"type": "auto"},
      messages=[
          {
              "role": "user",
              "content": "What's the weather in Paris? Use the get_weather tool.",
          }
      ],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-sonnet-5-6",
    max_tokens: 1024,
    // turn on strict tool use
    tools: tools.map((tool) => ({ ...tool, strict: true })),
    tool_choice: { type: "auto" },
    messages: [
      {
        role: "user",
        content: "What's the weather in Paris? Use the get_weather tool."
      }
    ]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5_6,
      MaxTokens = 1024,
      // turn on strict tool use
      Tools = [.. tools.Select(tool => tool with { Strict = true })],
      ToolChoice = new ToolChoiceAuto(),
      Messages =
      [
          new UserMessageParam
          {
              Content = "What's the weather in Paris? Use the get_weather tool.",
          },
      ],
  });
  ```

  ```go Go
  // turn on strict tool use
  var strictTools []anthropic.ToolUnionParam
  for _, tool := range tools {
  	strictTool := *tool.OfTool
  	strictTool.Strict = anthropic.Bool(true)
  	strictTools = append(strictTools, anthropic.ToolUnionParam{OfTool: &strictTool})
  }
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:      anthropic.ModelClaudeSonnet5_6,
  	MaxTokens:  1024,
  	Tools:      strictTools,
  	ToolChoice: anthropic.ToolChoiceUnionParam{OfAuto: &anthropic.ToolChoiceAutoParam{}},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(
  			anthropic.NewTextBlock("What's the weather in Paris? Use the get_weather tool."),
  		),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_5_6)
      .maxTokens(1024L)
      // turn on strict tool use
      .tools(tools.stream()
          .map(tool -> tool.tool()
              .map(customTool -> customTool.toBuilder()
                  .strict(true)
                  .build())
              .map(ToolUnion::ofTool)
              .orElse(tool))
          .toList())
      .toolChoice(ToolChoiceAuto.builder().build())
      .addUserMessage("What's the weather in Paris? Use the get_weather tool.")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_SONNET_5_6,
      maxTokens: 1024,
      // turn on strict tool use
      tools: array_map(fn (Tool $tool) => $tool->withStrict(true), $tools),
      toolChoice: ToolChoiceAuto::with(),
      messages: [
          [
              'role' => 'user',
              'content' => "What's the weather in Paris? Use the get_weather tool.",
          ],
      ],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5_6,
    max_tokens: 1024,
    # turn on strict tool use
    tools: tools.map { |tool| tool.merge(strict: true) },
    tool_choice: Anthropic::ToolChoiceAuto.new,
    messages: [
      { role: "user", content: "What's the weather in Paris? Use the get_weather tool." }
    ]
  )
  ```

  ```rust Rust
  let question = MessageParam::user("What's the weather in Paris? Use the get_weather tool.");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet5_6)
      .max_tokens(1024)
      // turn on strict tool use
      .tools(tools.map(|tool| tool.strict(true)))
      .tool_choice(ToolChoice::auto())
      .messages([question])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

In your own request, set an effort level and [leave room for thinking](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#thinking-off-use-cases), or the response can stop before the tool call. Set `strict: true` only on tools that need it. The MCP, computer use, and browser use toolsets don’t accept it.

</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

### Sampling parameters return an error

Claude Sonnet 5.6 returns a 400 error if the request body has `temperature`, `top_p`, or `top_k`, even at their default values. Remove them, and guide the model with your prompt instead. API versions before `2026-10-21` return the error only for a non-default value, or for `temperature` and `top_p` together.

</Where>

<Where from-model="sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

### Prefill returns an error

Claude Sonnet 5.6 rejects a prefilled last assistant turn with a 400 error:

```text wrap
This model does not support assistant message prefill. The conversation must end with a user message.
```

Replace each prefill according to what it was for:

* **Output format:** Use [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs), and update your [schema keywords](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#schema-keywords) and [response handling](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#schema-checks). For classification, you can use tools with enum fields instead.
* **Preambles:** Ask in the system prompt for a direct answer.
* **Unwanted refusals:** Clear instructions in the user message are usually enough.
* **Continuations:** Move them to the user message, for example “Your previous response was interrupted and ended with `[previous_response]`. Continue from where you left off.”
* **Context reminders:** Put them in the user turn.

</Where>

### Structured outputs can stop without matching your schema

With [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) or [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use), Claude Sonnet 5.6 can [fail to match your schema](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#schema-checks). You then get a 200 response with the `schema_enforcement_failed` stop reason, and the output is missing or unfinished. Amazon Bedrock instead reports the failure as a 400 error, or as an `error` event if you stream the response.

Discard the [invalid output](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/output-that-never-matches), and retry a limited number of times. A retry rarely helps when your source text lacks a value that the schema requires.

To make failures less likely, update your requests:

* **Allow for missing values:** If the schema requires a value that your source text lacks, the model can make one up or fail to match the schema. Allow `null` for that value, such as with a `{"type": "null"}` branch in `anyOf`. Asking for `null` in your prompt isn’t enough.
* **Leave room in `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`):** A response can use more output tokens than it returns. Allow about twice the output that you expect, including thinking.

Then, move to the [latest version of your SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions), and update the code that reads responses:

* **Check the stop reason first:** Use a JSON output only at `end_turn`, and run tool calls only at `tool_use`.
* **Read JSON from the last `text` block:** An earlier block can hold unfinished JSON.
* **Read values by key:** Fields might not follow your schema’s order.
* **Catch parse errors:** In Python and TypeScript, `client.messages.parse()` can raise a JSON error.
* **Retry 429 and 529 errors:** The API can return them when it [compiles a JSON output schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#schema-compilation).

If you stream, make two more changes:

* **Raise short idle timeouts:** Output arrives in larger pieces, with up to 30 seconds between events.
* **Discard unfinished tool calls:** If a call has no `content_block_stop` event, don’t run it or send it back. That stream can end with an `error` event.

### Most nonstandard schema keywords return an error

With structured outputs or strict tools, most [keywords that aren’t part of JSON Schema](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#schema-keywords) return a 400 error. Remove them, and replace `nullable` with an `anyOf` that lists the original schema and `{"type": "null"}`. Changing a tool’s schema in a running conversation [counts as an edit](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged).

The other [JSON Schema limitations](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#json-schema-limitations) still apply, but the [complexity limits](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#explicit-limits) are higher than on Claude 5.5 and earlier models. A request can have 256 strict tools instead of 20, and the limits on optional and union-type parameters don’t apply.

<Where from-model="sonnet-4-5 haiku-4-5" label="Claude Sonnet 4.5 or Claude Haiku 4.5">

### The `output_format` parameter can return an error

The deprecated `output_format` parameter returns a 400 error without the `structured-outputs-2025-11-13` beta header. [Move its value](https://platform.claude.com/docs/en/build-with-claude/structured-outputs#migrating-from-the-beta) to `output_config.format` (ruby: `output_config.format_`; java, php: `outputConfig.format`; csharp, go: `OutputConfig.Format`).

</Where>

### Computer use requires the toolset

Claude Sonnet 5.6 supports [computer use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool) through the `computer_toolset_20260801` toolset and returns a 400 error for every earlier tool version. <Where from-model="sonnet-5-5 haiku-5-5" label="Claude Sonnet 5.5 or Claude Haiku 5.5">This [affects code on Amazon Bedrock](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#computer-use-toolset), where your current model accepts `computer_20251124`.</Where>

To move from an earlier version, follow these steps:

1. Replace the tool with the toolset, and remove the tool’s beta header.
2. [Update your request and agent loop](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool#migrate-from-computer-20251124). With the toolset, Claude can send several actions in one turn.
3. Remove any `fine-grained-tool-streaming-2025-05-14` beta header, which returns a 400 error with the toolset. Instead, set `eager_input_streaming: true` on each user-defined tool that needs it.

<Where from-model="sonnet-4" label="Claude Sonnet 4">

### Earlier tool versions need an update

Claude Sonnet 5.6 accepts only the `text_editor_20250728` version of the [text editor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/text-editor-tool). Name the tool `str_replace_based_edit_tool`, and remove any code for the `undo_edit` command. If you use code execution, also [upgrade to `code_execution_20260521`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool#upgrade-to-latest-tool-version).

</Where>

<Where from-model="sonnet-5-5 sonnet-5 sonnet-4-6 haiku-5-5 haiku-4-5" label="Claude Sonnet 5.5 or Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Haiku 5.5 or Claude Haiku 4.5">

### The advisor tool accepts fewer advisors

With the [advisor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool), which is in beta, Claude Sonnet 5.6 [accepts only these advisors](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#advisor-tool):

* Claude Mythos 5.2, Claude Mythos 5.1, Claude Mythos 5
* Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5
* Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5
* Claude Sonnet 5.6 itself

Replace any other advisor, such as Claude Sonnet 5.5 or Claude Opus 4.8, or the request returns a 400 error. The advice comes back encrypted in an `advisor_redacted_result` block, so your code can’t read it.

</Where>

### Some MCP server names return an error

With the [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector), Claude Sonnet 5.6 [rejects a server name](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#mcp-server-names) that’s empty, is too long, or contains an unsupported character, such as the colon in `localhost:8080`. The 400 error gives the limits. Short names made of ASCII letters, digits, hyphens, and underscores, such as `example-mcp`, need no change. To test other names, send Claude Sonnet 5.6 a request that lists those servers.

To fix a rejected name, rename the server in `mcp_servers` (java, php: `mcpServers`; csharp: `McpServers`; go: `MCPServers`) and `tools` (csharp, go: `Tools`). In a running conversation, also update the `server_name` (java, php: `serverName`; csharp, go: `ServerName`) of each `mcp_tool_use` block that you send back. Because that edits earlier turns, [use `"drop_block"`](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#drop-failing-blocks) until the conversation ends.

<Where from-model="sonnet-5-5 sonnet-5 sonnet-4-6 haiku-5-5" label="Claude Sonnet 5.5 or Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Haiku 5.5">

### Extended batch output isn’t available

The `output-300k-2026-03-24` beta header [doesn’t raise Claude Sonnet 5.6’s output limit](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#extended-batch-output). In [batch requests](https://platform.claude.com/docs/en/build-with-claude/batch-processing#extended-output-beta), keep `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) at 128,000 or less, and split longer output across requests. Otherwise, the API creates the batch, but each request over the limit gets an `errored` result.

</Where>

<Where from-model="sonnet-4" label="Claude Sonnet 4">

### Responses can stop at the context window limit

When a response fills the context window, Claude Sonnet 5.6 stops with `model_context_window_exceeded`. Add that value to the code that [handles stop reasons](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons).

</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

### Google Cloud regional endpoints don’t serve the model

On Claude Models on Google Cloud (Google managed), regional endpoints don’t serve Claude Sonnet 5.6. Use a [global or multi-region endpoint](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#global-multi-region-and-regional-endpoints).

</Where>

## Other changes

These changes can affect your application even when every request succeeds:

<Where from-model="sonnet-5-5 sonnet-5 sonnet-4-6" label="Claude Sonnet 5.5 or Claude Sonnet 5 or Claude Sonnet 4.6">

* **Default effort:** A request that sets no effort level runs at `medium`, down from `high`. Set `high` to stay at that level, or [test several levels](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#recommended-changes).

</Where>

* **Thinking summaries:** Each summary [arrives only after the reasoning ends](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream). If you stream summaries, [show progress another way](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#showing-progress) or replace them with [thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles), which are in beta. If you use LiteLLM or a client that waits for text, [avoid timeouts while Claude thinks](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#avoiding-timeouts).

* **Model switches:** When a router, rollback, or fallback [moves a conversation to another model](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#switching-models), keep sending the full history. The API drops the thinking blocks that the target model can’t read, and doesn’t bill for them.

  * **To Claude Sonnet 5.6:** Reasoning carries over only from Claude Sonnet 5.5 or earlier, Claude Opus 5.5 or earlier, and Claude Haiku 5.5 or earlier.
  * **From Claude Sonnet 5.6:** Reasoning carries over only to Claude Opus 5.6. If the conversation returns, Claude Sonnet 5.6 reads its own blocks again.

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* **Accounts:** Claude Sonnet 5.6’s thinking blocks [work only in the account that produced them](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#account-bound-thinking) or in a linked account. In any other account, the API drops them, so replay each stored conversation through its original account.

</Where>

* **Context editing:** Unlike Claude 5.5 and earlier models, Claude Sonnet 5.6 gets no warning before [`clear_tool_uses_20250919`](https://platform.claude.com/docs/en/build-with-claude/context-editing) clears old tool results. The model might then fetch them again. Both Claude Sonnet 5.5 and Claude Sonnet 5.6 can make up cleared values. [Check that your agent keeps the results it needs](https://platform.claude.com/docs/en/build-with-claude/context-editing#using-with-the-memory-tool).
* **Removed tools:** Dropping a tool from the request mid-conversation [counts as an edit](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged). Even when that returns no error, Claude Sonnet 5.6 might keep calling the tool. Instead, [remove the tool with a `tool_removal` block](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions#tool-changes), which is in beta.
* **Token counts:** The API can add a different number of tokens for your system prompt and tools, so compare token usage on a few whole requests. <Where from-model="sonnet-5-5 sonnet-5 haiku-5-5" label="Claude Sonnet 5.5 or Claude Sonnet 5 or Claude Haiku 5.5">The tokenizer is the same as your current model’s.</Where>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

* **Rate limits:** On the Claude API, Claude Sonnet 5.6 shares its [rate limits](https://platform.claude.com/docs/en/api/rate-limits) with Claude Sonnet 5.5, including any custom limits. It has its own [ramp limit](https://platform.claude.com/docs/en/api/rate-limits#ramp-limits), so move heavy traffic gradually.

</Where>

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

### Changes from earlier releases

Claude Sonnet 5.6 also includes these changes from models released after yours:

</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* **Tokenizer:** The same text produces about 30 percent more tokens, depending on the content. Revisit `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) and your cost estimates.

* **Images:** The [limits for each image](https://platform.claude.com/docs/en/build-with-claude/vision#evaluate-image-size) rise from 1,568 to 2,576 pixels on the long edge, and from 1,568 to 4,784 visual tokens.

  * **Cost:** A 2,000×1,500 image uses about 2.5 times as many tokens.
  * **Coordinates:** If you [rescale point or bounding-box coordinates](https://platform.claude.com/docs/en/build-with-claude/vision-coordinates#rescale-coordinates-when-you-cannot-pre-resize), use the higher limits. The lower ones can give wrong coordinates with no error.

* **Priority Tier:** Claude Sonnet 5.6 doesn’t support [Priority Tier](https://platform.claude.com/docs/en/api/service-tiers#supported-models). If you have a commitment, plan capacity without it.

</Where>

<Where from-model="sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* **Tool input:** Tool call arguments can be escaped differently, so read them with a standard JSON parser. <Where from-model="sonnet-4" label="Claude Sonnet 4">String values also keep their trailing newlines, so check code that needs an exact match.</Where>
* **Context and output:** The [context window and output limit](https://platform.claude.com/docs/en/models/sonnet-5-6/overview) are larger. Thinking from earlier turns [stays in context](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching#blocks-kept-by-model) and is billed as input, so long conversations can cost more.

</Where>

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* **Prompt caching:** The [minimum cacheable prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#cache-limitations) drops from <Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4">1,024</Where> <Where from-model="haiku-4-5" label="Claude Haiku 4.5">4,096</Where> to 512 tokens, so you can cache shorter prompts.
* **Mid-conversation changes:** Partway through a conversation, you can [add system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages) and, in beta, [change tools](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#mid-conversation-tool-changes).

</Where>

### Refusals and fallback

Claude Sonnet 5.6’s safety classifiers can refuse requests that your current model answers. Check for `stop_reason: "refusal"` before you read the content. The response’s `stop_details` (java, php: `stopDetails`; csharp, go: `StopDetails`) can name one of these [refusal categories](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories). If you opt in to default fallback, the category determines which model retries the request:

| Category | Meaning | Default fallback |
| ----- | ----- | ----- |
| `"cyber"` | The request could enable cyber harm, such as malware or exploit development. | Claude Sonnet 5 |
| `"cryptanalysis"` | The request could help with research aimed at breaking widely used cryptography. [Benign research in math and related fields](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#math-research-refusals) can also trigger this category. | Claude Sonnet 5.5 |
| `"bio"` | The request could enable biological harm, such as dangerous lab methods. | Claude Sonnet 5.5 |
| `"frontier_llm"` | The request might involve work that could speed up frontier AI development. | Claude Sonnet 5 |
| `"reasoning_extraction"` | The request asks the model to reproduce its internal reasoning in the response text. | None |
| `"general_harms"` | The request falls under another usage-policy area. Benign work can also trigger this category. | None |

For background on `"frontier_llm"` refusals, see Anthropic’s [post on AI research safeguards](https://www.anthropic.com/news/expanding-safeguards-ai-research).

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

Your current model has no `"cryptanalysis"` category and no default fallback for `"bio"`. If your code branches on the category, add `"cryptanalysis"`.

</Where>

You can retry a refused request on another model in two ways:

* **On the server:** To use the default fallback, send `fallbacks: "default"` and the `server-side-fallback-2026-07-01` beta header. [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) is in beta on [the platforms that support it](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback#feature-availability). The fallback model must also accept the request. For example, Claude Sonnet 5 doesn’t accept mid-conversation tool changes.
* **In your client:** Use the [SDK middleware](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) or [your own retry](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model).

If you name your own fallback models or redeem a [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) on your own retry, the permitted models are `claude-sonnet-5-5` and `claude-sonnet-5`. A `general_harms` or `reasoning_extraction` refusal stands even if you name fallback models. For `reasoning_extraction`, [change the prompt](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) instead. For costs, see [Refusals and fallback pricing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing).

Some kinds of work need extra care:

* **Life sciences:** The model has a [broader biology safeguard](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#biology-safeguards) than Claude Sonnet 5.5. If your organization’s work gets `"bio"` refusals on the Claude API, apply to the [Life Sciences Verification Program](https://www.anthropic.com/news/life-sciences-verification-program).
* **Security:** If legitimate security work gets `"cyber"` refusals, apply to the [Cyber Verification Program](https://support.claude.com/en/articles/14604842-real-time-cyber-safeguards-on-claude-opus-and-sonnet). The program doesn’t lift cryptography refusals.
* **Cryptography and math research:** Claude Sonnet 5.6 can refuse [research in cryptography, math, and theoretical computer science](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#math-research-refusals) that might indirectly help break deployed cryptography. This includes some benign research that seems unrelated to cryptography. These refusals have the `"cryptanalysis"` category, so default fallback retries them on Claude Sonnet 5.5.

## Recommended changes

These changes help you get the best results for your cost:

* **Test several effort levels:** Compare quality and cost on your own tasks, because a level might not produce the same amount of thinking as on other models.

  * Start with `output_config.effort` (java, php: `outputConfig.effort`; csharp, go: `OutputConfig.Effort`) at `medium` (the default), or at `low` if your code ran without thinking.
  * Of the [five effort levels](https://platform.claude.com/docs/en/build-with-claude/effort#recommended-effort-levels), try `max` last. It can use many more tokens without a better result, or reach `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) and return no text.
  * To change the level mid-conversation, use per-message effort, which is in beta on [supported platforms](https://platform.claude.com/docs/en/build-with-claude/effort-per-message#feature-availability).

* **Review your prompts:** Instructions that you wrote for another model can work differently on this one.

  * Check them against [Prompting Claude Sonnet 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6). <Where from-model="sonnet-4" label="Claude Sonnet 4">Also apply [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices).</Where>
  * Remove [instructions to write out reasoning](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction), such as in `<thinking>` tags. They can cause a `"reasoning_extraction"` refusal.
  * Ask for a timeline if you need one, and say who will do the work. When you give the model a task, its [time estimates](https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6#time-estimates) usually assume that it does the work itself.

<Where from-model="sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* **Remove beta headers:** Claude Sonnet 5.6 doesn’t need some headers that your code might send.

  * Remove `context-1m-2025-08-07`. <Where from-model="sonnet-4" label="Claude Sonnet 4">Also remove `output-128k-2025-02-19` and `token-efficient-tools-2025-02-19`.</Where>
  * Remove `interleaved-thinking-2025-05-14`. Adaptive thinking runs between tool calls automatically.
  * Replace `fine-grained-tool-streaming-2025-05-14` with [`eager_input_streaming: true`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/fine-grained-tool-streaming) on each user-defined tool that needs it. With a computer use or browser use toolset, the header returns a 400 error.

</Where>

## Migration checklist

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

Other starting models need more steps than Claude Sonnet 5.5, so select yours under **Migrating from**.

</Where>

<Where from-model="sonnet-5-5 haiku-5-5" label="Claude Sonnet 5.5 or Claude Haiku 5.5">

If a step changes your system prompt or tools, apply it [in new conversations](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged).

</Where>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

To migrate to Claude Sonnet 5.6, make these changes:

</Where>

<Where from-model="sonnet-5" label="Claude Sonnet 5">

To migrate to Claude Sonnet 5.6, make these changes:

</Where>

<Where from-model="sonnet-4-6" label="Claude Sonnet 4.6">

To migrate to Claude Sonnet 5.6, make these changes:

</Where>

<Where from-model="sonnet-4-5" label="Claude Sonnet 4.5">

To migrate to Claude Sonnet 5.6, make these changes:

</Where>

<Where from-model="sonnet-4" label="Claude Sonnet 4">

To migrate to Claude Sonnet 5.6, make these changes:

</Where>

<Where from-model="haiku-5-5" label="Claude Haiku 5.5">

To migrate to Claude Sonnet 5.6, make these changes:

</Where>

<Where from-model="haiku-4-5" label="Claude Haiku 4.5">

To migrate to Claude Sonnet 5.6, make these changes:

</Where>

* [Update the model ID](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#use-the-claude-sonnet-5-6-model-id), and check that your platform, deployment, region, SDK, and any gateway support it.
* [Move code that runs without thinking](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking) to adaptive thinking at `low` effort, and [raise its output limit](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#thinking-off-use-cases).

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Replace thinking budgets](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#sonnet-46-breaking-changes) with an effort level.

</Where>

* [Handle thinking blocks](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#thinking-in-responses) in responses.
* [Set the thinking display](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#show-thinking-text) if you show thinking text or the text between tool calls.
* [Keep earlier turns, the system prompt, and tools unchanged](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#keep-earlier-turns-unchanged) if you send thinking blocks back.

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-5-5 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 5.5 or Claude Haiku 4.5">

* [Replace forced tool use](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#forced-tool-use) with `auto` and strict tools.

</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Remove sampling parameters](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#sampling-parameters), such as `temperature`.

</Where>

<Where from-model="sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Replace assistant prefills](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#assistant-prefill).

</Where>

* [Handle output that fails your schema](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#schema-checks) if you use structured outputs or strict tools.
* [Remove nonstandard keywords](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#schema-keywords) from those schemas.

<Where from-model="sonnet-4-5 haiku-4-5" label="Claude Sonnet 4.5 or Claude Haiku 4.5">

* [Replace the `output_format` parameter](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#output-format).

</Where>

* [Move to the computer use toolset](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#computer-use-toolset) if you use an earlier version of the tool.

<Where from-model="sonnet-4" label="Claude Sonnet 4">

* [Update the text editor and code execution tools](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#tool-versions).

</Where>

<Where from-model="sonnet-5-5 sonnet-5 sonnet-4-6 haiku-5-5 haiku-4-5" label="Claude Sonnet 5.5 or Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Haiku 5.5 or Claude Haiku 4.5">

* [Replace any advisor](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#advisor-tool) that the model rejects, and expect encrypted advice.

</Where>

* [Rename any MCP server](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#mcp-server-names) that the API rejects.

<Where from-model="sonnet-5-5 sonnet-5 sonnet-4-6 haiku-5-5" label="Claude Sonnet 5.5 or Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Haiku 5.5">

* [Limit batch requests](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#extended-batch-output) to 128,000 output tokens.

</Where>

<Where from-model="sonnet-4" label="Claude Sonnet 4">

* [Handle the context window stop reason](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#stop-reasons).

</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Replace regional endpoints](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#regional-endpoints) if you call the model through Claude Models on Google Cloud (Google managed).

</Where>

* [Show progress and avoid timeouts](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#thinking-summaries) if you stream thinking summaries, use LiteLLM, or have a client that waits for text.
* [Send the full history](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#switching-models) when a conversation changes models.

<Where from-model="sonnet-5 sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 5 or Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Replay stored conversations](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#replay-thinking-blocks-through-the-producing-account) through the account that produced them.

</Where>

* [Test agents that clear tool results](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#context-editing-warning).
* [Use `tool_removal` blocks](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#other-changes) if you remove tools mid-conversation.
* [Compare token usage](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#other-changes) on a few whole requests.

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

* [Move heavy traffic gradually](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#other-changes) on the Claude API.

</Where>

<Where from-model="sonnet-4-6 sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.6 or Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Budget for more text and image tokens](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#other-differences), and update any code that rescales image coordinates.
* [Plan capacity without Priority Tier](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#other-differences) if you have a commitment.

</Where>

<Where from-model="sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Check how you parse tool input](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#tool-input-escaping).

</Where>

* [Handle refusals](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#safety-classifiers-and-fallback) in every category, and configure fallback.
* [Test several effort levels](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#recommended-changes), set one, and measure your cost.
* [Review your prompts](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#recommended-changes).

<Where from-model="sonnet-4-5 sonnet-4 haiku-4-5" label="Claude Sonnet 4.5 or Claude Sonnet 4 or Claude Haiku 4.5">

* [Remove beta headers](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#remove-beta-headers) that the model doesn’t need.

</Where>

* Test in a development environment before you switch production traffic.

## More on Claude Sonnet 5.6

<CardGroup cols={3}>
  <Card title="Claude Sonnet 5.6" icon="book" href="https://platform.claude.com/docs/en/models/sonnet-5-6/overview">
    Model IDs, limits, and prices.
  </Card>

  <Card title="What’s new in Claude Sonnet 5.6" icon="sparkle" href="https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6">
    Changes from Claude Sonnet 5.5.
  </Card>

  <Card title="Prompting Claude Sonnet 5.6" icon="lightbulb" href="https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6">
    What to change in your prompts.
  </Card>
</CardGroup>
