---
title: Extended thinking migration
url: https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration
description: Move requests that set budget_tokens to adaptive thinking and effort.
featureMetadata:
  supportedModels:
    - claude-mythos-preview
    - claude-haiku-4-5-20251001
    - claude-opus-4-6
    - claude-sonnet-4-6
    - claude-opus-4-5-20251101
  supportedPlatforms:
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

Let Claude help you with this page

Migrate an existing project:

```text
/claude-api migrate from extended thinking to adaptive thinking in this project, as https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration describes
```

Check what would break:

```text
/claude-api check what moving off extended thinking changes in this project, as https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration describes. Don't edit code.
```

## Who needs to migrate

Migrate if your requests set `thinking.type` to `"enabled"` and one of these is true:

* You call Claude Opus 4.6 or Claude Sonnet 4.6. Requests work, but extended thinking is deprecated on these models.
* You’re moving to a Claude 4.7 or later model, such as Claude Opus 5.6. These models return a 400 error for `"enabled"`.

Claude Opus 4.5 and Claude Haiku 4.5 have only extended thinking. Keep `budget_tokens` there until you move to a model that has [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive). Claude Opus 4.5 is deprecated, and [Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations) has its retirement date and replacement.

## Replace the budget with adaptive thinking

Remove `budget_tokens`, set the type to `"adaptive"`, and set the depth with `output_config.effort`. Before the change, the request has a budget:

<CodeGroup>
  ```bash cURL wrap
  # The token comes from ant auth login. A workload or key holder sends its own credential.
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-4-6",
      "max_tokens": 16000,
      "thinking": {"type": "enabled", "budget_tokens": 10000},
      "messages": [{
        "role": "user",
        "content": "A $120 jacket is 25% off, and I have a $15 coupon. Sales tax is 8%. Which should the store apply first for the lowest total, and what do I pay?"
      }]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-sonnet-4-6
  max_tokens: 16000
  thinking:
    type: enabled
    budget_tokens: 10000
  messages:
    - role: user
      content: >-
        A $120 jacket is 25% off, and I have a $15 coupon. Sales
        tax is 8%. Which should the store apply first for the
        lowest total, and what do I pay?
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  prompt = (
      "A $120 jacket is 25% off, and I have a $15 coupon. Sales "
      "tax is 8%. Which should the store apply first for the "
      "lowest total, and what do I pay?"
  )

  response = client.messages.create(
      model="claude-sonnet-4-6",
      max_tokens=16000,
      thinking={"type": "enabled", "budget_tokens": 10000},
      messages=[{"role": "user", "content": prompt}],
  )

  for block in response.content:
      if block.type == "text":
          print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const prompt =
    "A $120 jacket is 25% off, and I have a $15 coupon. Sales " +
    "tax is 8%. Which should the store apply first for the " +
    "lowest total, and what do I pay?";

  const response = await client.messages.create({
    model: "claude-sonnet-4-6",
    max_tokens: 16000,
    thinking: { type: "enabled", budget_tokens: 10000 },
    messages: [{ role: "user", content: prompt }]
  });

  for (const block of response.content) {
    if (block.type === "text") {
      console.log(block.text);
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var prompt =
      "A $120 jacket is 25% off, and I have a $15 coupon. Sales "
      + "tax is 8%. Which should the store apply first for the "
      + "lowest total, and what do I pay?";

  var response = await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeSonnet4_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigEnabled { BudgetTokens = 10000 },
      Messages = [new UserMessageParam { Content = prompt }],
  });

  foreach (var block in response.Content)
  {
      if (block.TryPickText(out var text))
      {
          Console.WriteLine(text.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()
  ctx := context.Background()

  prompt := "A $120 jacket is 25% off, and I have a $15 coupon. Sales " +
  	"tax is 8%. Which should the store apply first for the " +
  	"lowest total, and what do I pay?"

  response, err := client.Messages.New(ctx, anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet4_6,
  	MaxTokens: 16000,
  	Thinking:  anthropic.ThinkingConfigParamOfEnabled(10000),
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(prompt)),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }

  for _, block := range response.Content {
  	if text, ok := block.AsAny().(anthropic.TextBlock); ok {
  		fmt.Println(text.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  String prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales "
      + "tax is 8%. Which should the store apply first for the "
      + "lowest total, and what do I pay?";

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_4_6)
      .maxTokens(16000L)
      .enabledThinking(10000L)
      .addUserMessage(prompt)
      .build();

  Message response = client.messages().create(params);

  for (var block : response.content()) {
      block.text().ifPresent(text -> IO.println(text.text()));
  }
  ```

  ```php PHP
  $client = new Client();

  $prompt = 'A $120 jacket is 25% off, and I have a $15 coupon. Sales '
      . 'tax is 8%. Which should the store apply first for the '
      . 'lowest total, and what do I pay?';

  $response = $client->messages->create(
      model: Model::CLAUDE_SONNET_4_6,
      maxTokens: 16000,
      thinking: ['type' => 'enabled', 'budgetTokens' => 10000],
      messages: [['role' => 'user', 'content' => $prompt]],
  );

  foreach ($response->content as $block) {
      if ($block instanceof \Anthropic\Messages\TextBlock) {
          echo $block->text, PHP_EOL;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales " \
    "tax is 8%. Which should the store apply first for the " \
    "lowest total, and what do I pay?"

  response = client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_4_6,
    max_tokens: 16_000,
    thinking: {type: :enabled, budget_tokens: 10_000},
    messages: [{role: "user", content: prompt}]
  )

  response.content.each do |block|
    puts block.text if block.is_a?(Anthropic::Models::TextBlock)
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales \
      tax is 8%. Which should the store apply first for the \
      lowest total, and what do I pay?";

  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet4_6)
      .max_tokens(16_000)
      .messages([MessageParam::user(prompt)])
      .thinking(ThinkingConfigEnabled::new(10_000))
      .build();
  let response = client.messages().create(params).await?;

  // text() joins the text blocks and skips the other block types
  println!("{}", response.text());
  ```
</CodeGroup>

After the change, effort controls the depth:

<CodeGroup>
  ```bash cURL wrap
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-4-6",
      "max_tokens": 16000,
      "thinking": {"type": "adaptive"},
      "output_config": {"effort": "high"},
      "messages": [{
        "role": "user",
        "content": "A $120 jacket is 25% off, and I have a $15 coupon. Sales tax is 8%. Which should the store apply first for the lowest total, and what do I pay?"
      }]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-sonnet-4-6
  max_tokens: 16000
  thinking:
    type: adaptive
  output_config:
    effort: high
  messages:
    - role: user
      content: >-
        A $120 jacket is 25% off, and I have a $15 coupon. Sales
        tax is 8%. Which should the store apply first for the
        lowest total, and what do I pay?
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  prompt = (
      "A $120 jacket is 25% off, and I have a $15 coupon. Sales "
      "tax is 8%. Which should the store apply first for the "
      "lowest total, and what do I pay?"
  )

  response = client.messages.create(
      model="claude-sonnet-4-6",
      max_tokens=16000,
      thinking={"type": "adaptive"},
      output_config={"effort": "high"},
      messages=[{"role": "user", "content": prompt}],
  )

  for block in response.content:
      if block.type == "text":
          print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const prompt =
    "A $120 jacket is 25% off, and I have a $15 coupon. Sales " +
    "tax is 8%. Which should the store apply first for the " +
    "lowest total, and what do I pay?";

  const response = await client.messages.create({
    model: "claude-sonnet-4-6",
    max_tokens: 16000,
    thinking: { type: "adaptive" },
    output_config: { effort: "high" },
    messages: [{ role: "user", content: prompt }]
  });

  for (const block of response.content) {
    if (block.type === "text") {
      console.log(block.text);
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var prompt =
      "A $120 jacket is 25% off, and I have a $15 coupon. Sales "
      + "tax is 8%. Which should the store apply first for the "
      + "lowest total, and what do I pay?";

  var response = await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeSonnet4_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive(),
      OutputConfig = new OutputConfig { Effort = Effort.High },
      Messages = [new UserMessageParam { Content = prompt }],
  });

  foreach (var block in response.Content)
  {
      if (block.TryPickText(out var text))
      {
          Console.WriteLine(text.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()
  ctx := context.Background()

  prompt := "A $120 jacket is 25% off, and I have a $15 coupon. Sales " +
  	"tax is 8%. Which should the store apply first for the " +
  	"lowest total, and what do I pay?"

  response, err := client.Messages.New(ctx, anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet4_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{},
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortHigh,
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(prompt)),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }

  for _, block := range response.Content {
  	if text, ok := block.AsAny().(anthropic.TextBlock); ok {
  		fmt.Println(text.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  String prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales "
      + "tax is 8%. Which should the store apply first for the "
      + "lowest total, and what do I pay?";

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_SONNET_4_6)
      .maxTokens(16000L)
      .thinking(ThinkingConfigAdaptive.builder().build())
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.HIGH)
          .build())
      .addUserMessage(prompt)
      .build();

  Message response = client.messages().create(params);

  for (var block : response.content()) {
      block.text().ifPresent(text -> IO.println(text.text()));
  }
  ```

  ```php PHP
  $client = new Client();

  $prompt = 'A $120 jacket is 25% off, and I have a $15 coupon. Sales '
      . 'tax is 8%. Which should the store apply first for the '
      . 'lowest total, and what do I pay?';

  $response = $client->messages->create(
      model: Model::CLAUDE_SONNET_4_6,
      maxTokens: 16000,
      thinking: ['type' => 'adaptive'],
      outputConfig: ['effort' => 'high'],
      messages: [['role' => 'user', 'content' => $prompt]],
  );

  foreach ($response->content as $block) {
      if ($block instanceof \Anthropic\Messages\TextBlock) {
          echo $block->text, PHP_EOL;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales " \
    "tax is 8%. Which should the store apply first for the " \
    "lowest total, and what do I pay?"

  response = client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_4_6,
    max_tokens: 16_000,
    thinking: {type: :adaptive},
    output_config: {effort: :high},
    messages: [{role: "user", content: prompt}]
  )

  response.content.each do |block|
    puts block.text if block.is_a?(Anthropic::Models::TextBlock)
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales \
      tax is 8%. Which should the store apply first for the \
      lowest total, and what do I pay?";

  let params = MessageCreateParams::builder()
      .model(Model::ClaudeSonnet4_6)
      .max_tokens(16_000)
      .messages([MessageParam::user(prompt)])
      .thinking(ThinkingConfigAdaptive::new())
      .output_config(OutputConfig::new().effort(EffortLevel::High))
      .build();
  let response = client.messages().create(params).await?;

  // text() joins the text blocks and skips the other block types
  println!("{}", response.text());
  ```
</CodeGroup>

The first request after the change misses the prompt cache, because the thinking settings are part of the cached prompt.

## Choose an effort level

Start from your model’s level in [Recommended effort levels](https://platform.claude.com/docs/en/build-with-claude/effort#recommended-effort-levels), in Effort. Don’t translate the budget into a level. Compare levels on your own evaluations, as in [Comparing effort levels](https://platform.claude.com/docs/en/build-with-claude/thinking/examples/comparing-effort-levels).

## Remove the interleaved thinking beta

Delete `interleaved-thinking-2025-05-14` from your betas. Adaptive thinking includes [interleaved thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/interleaved) with no beta.

## Handle responses with no thinking

Update code that expects a thinking block in every response.

| Behavior | Extended thinking | Adaptive thinking |
| ----- | ----- | ----- |
| When Claude thinks | At the start of each assistant turn | When the request calls for it |
| Depth | `budget_tokens` | `output_config.effort` |
| Thinking between tool calls | With a beta, on the models in [Interleaving by model](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/reference#interleaving-by-model) | Always possible |
| Final assistant turn | Must start with a thinking block | Can start with any block |
| Forced tool use | Returns an error | Depends on the model |

If you also change models, check two defaults. Claude 4.7 and later models return empty thinking text until you set `display` to `"summarized"`. Claude 4.6 and later models keep earlier thinking blocks in the context and bill them as input, and Claude Haiku 4.5 strips them.

## Test before you move traffic

Run a sample of real requests. Compare answer quality, latency, and `usage.output_tokens_details.thinking_tokens` with your earlier results. If responses end with a `stop_reason` of `max_tokens`, raise `max_tokens` or lower the effort level.

## Checklist

* [ ] Remove `budget_tokens` and set `thinking.type` to `"adaptive"`.
* [ ] Set `output_config.effort` from your own evaluations.
* [ ] Remove the `interleaved-thinking-2025-05-14` beta.
* [ ] Read responses by block type, with or without thinking.
* [ ] Set `display` if you show thinking text.
* [ ] Check that `max_tokens` leaves room for thinking and the answer.

## Earlier versions

To roll back on Claude Opus 4.6 or Claude Sonnet 4.6, restore the budget between turns. The next request misses the cache. Claude 4.7 and later models have no rollback, because they reject `"enabled"`. For retirement dates, see [Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations).

## More on extended thinking

<CardGroup cols={2}>
  <Card title="Extended thinking" icon="clock" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking">
    A deprecated setting for earlier models. Set a fixed thinking budget with `budget_tokens` where adaptive thinking isn’t available.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking/troubleshooting">
    Fix errors about `budget_tokens` and `"enabled"`, and thinking that’s missing between tool calls.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Extended thinking reference" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking/reference">
    Budget rules, model support, interleaving, turn structure, and caching for extended thinking.
  </Card>
</CardGroup>
