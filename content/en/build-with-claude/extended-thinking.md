---
title: Extended thinking
url: https://platform.claude.com/docs/en/build-with-claude/extended-thinking
description: A deprecated setting for earlier models. Set a fixed thinking budget with budget_tokens where adaptive thinking isn't available.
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

<Warning>
  Extended thinking is a legacy feature.

  Extended thinking (`thinking.type: "enabled"` with `budget_tokens`) is deprecated. Claude 4.7 and later models do not support it and reject requests that use it, returning a 400 error.

  * Recommended alternative: [Adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive)
  * Migration guide: [Migration guide](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration)
</Warning>

Extended thinking is a special case of thinking for earlier models, where you set a token budget on each request. Claude thinks against that budget before it starts its answer. You need it only to get thinking from a model that lacks adaptive thinking.

## When to use extended thinking

Use extended thinking when you:

* Need thinking from a model that rejects adaptive thinking
* Maintain code that sets a thinking budget, until you can migrate it

Use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive) for everything else, including any model that accepts both. Adjust [effort](https://platform.claude.com/docs/en/build-with-claude/effort) when you want control over depth and cost on those models.

Setting a thinking budget is available only on the Messages API. With Managed Agents, set [effort](https://platform.claude.com/docs/en/build-with-claude/effort) on the agent’s model.

## What extended thinking does

With extended thinking, Claude thinks at the start of each assistant turn, whether or not the request is hard. The budget is a target and not a cap: Claude can stop well short of it, and only `max_tokens` is a hard limit. Thinking blocks, summaries, signatures, and billing work as they do for all [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking).

## Set a thinking budget

Set `thinking` to `{"type": "enabled"}` with `budget_tokens`. The budget must be at least 1,024 tokens and less than `max_tokens`, so that the answer has room.

<CodeGroup>
  ```bash cURL wrap
  # The token comes from ant auth login. A workload or key holder sends its own credential.
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-haiku-4-5",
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
  model: claude-haiku-4-5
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
      model="claude-haiku-4-5",
      max_tokens=16000,
      thinking={"type": "enabled", "budget_tokens": 10000},
      messages=[{"role": "user", "content": prompt}],
  )

  for block in response.content:
      match block.type:
          case "thinking":
              print(f"Thinking: {block.thinking}\n")
          case "text":
              print(f"Answer: {block.text}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const prompt =
    "A $120 jacket is 25% off, and I have a $15 coupon. Sales " +
    "tax is 8%. Which should the store apply first for the " +
    "lowest total, and what do I pay?";

  const response = await client.messages.create({
    model: "claude-haiku-4-5",
    max_tokens: 16000,
    thinking: { type: "enabled", budget_tokens: 10000 },
    messages: [{ role: "user", content: prompt }]
  });

  for (const block of response.content) {
    switch (block.type) {
      case "thinking":
        console.log(`Thinking: ${block.thinking}\n`);
        break;
      case "text":
        console.log(`Answer: ${block.text}`);
        break;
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
      Model = Model.ClaudeHaiku4_5,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigEnabled { BudgetTokens = 10000 },
      Messages = [new UserMessageParam { Content = prompt }],
  });

  foreach (var block in response.Content)
  {
      if (block.TryPickThinking(out var thinking))
      {
          Console.WriteLine($"Thinking: {thinking.Thinking}\n");
      }
      else if (block.TryPickText(out var text))
      {
          Console.WriteLine($"Answer: {text.Text}");
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  prompt := "A $120 jacket is 25% off, and I have a $15 coupon. Sales " +
  	"tax is 8%. Which should the store apply first for the " +
  	"lowest total, and what do I pay?"

  params := anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeHaiku4_5,
  	MaxTokens: 16000,
  	Thinking:  anthropic.ThinkingConfigParamOfEnabled(10000),
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(prompt)),
  	},
  }
  response, err := client.Messages.New(context.Background(), params)
  if err != nil {
  	log.Fatal(err)
  }

  for _, block := range response.Content {
  	switch block := block.AsAny().(type) {
  	case anthropic.ThinkingBlock:
  		fmt.Printf("Thinking: %s\n\n", block.Thinking)
  	case anthropic.TextBlock:
  		fmt.Printf("Answer: %s\n", block.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  String prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales "
      + "tax is 8%. Which should the store apply first for the "
      + "lowest total, and what do I pay?";

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_HAIKU_4_5)
      .maxTokens(16000L)
      .enabledThinking(10000L)
      .addUserMessage(prompt)
      .build();

  Message response = client.messages().create(params);

  for (var block : response.content()) {
      block.thinking().ifPresent(thinking ->
          IO.println("Thinking: " + thinking.thinking() + "\n"));
      block.text().ifPresent(text -> IO.println("Answer: " + text.text()));
  }
  ```

  ```php PHP
  $client = new Client();

  $prompt = 'A $120 jacket is 25% off, and I have a $15 coupon. Sales '
      . 'tax is 8%. Which should the store apply first for the '
      . 'lowest total, and what do I pay?';

  $response = $client->messages->create(
      model: Model::CLAUDE_HAIKU_4_5,
      maxTokens: 16000,
      thinking: ['type' => 'enabled', 'budgetTokens' => 10000],
      messages: [['role' => 'user', 'content' => $prompt]],
  );

  foreach ($response->content as $block) {
      switch (true) {
          case $block instanceof \Anthropic\Messages\ThinkingBlock:
              echo "Thinking: {$block->thinking}\n\n";
              break;
          case $block instanceof \Anthropic\Messages\TextBlock:
              echo "Answer: {$block->text}\n";
              break;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales " \
    "tax is 8%. Which should the store apply first for the " \
    "lowest total, and what do I pay?"

  response = client.messages.create(
    model: Anthropic::Model::CLAUDE_HAIKU_4_5,
    max_tokens: 16_000,
    thinking: {type: :enabled, budget_tokens: 10_000},
    messages: [{role: "user", content: prompt}]
  )

  response.content.each do |block|
    case block
    when Anthropic::Models::ThinkingBlock
      puts "Thinking: #{block.thinking}\n\n"
    when Anthropic::Models::TextBlock
      puts "Answer: #{block.text}"
    end
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let prompt = "A $120 jacket is 25% off, and I have a $15 coupon. Sales \
      tax is 8%. Which should the store apply first for the \
      lowest total, and what do I pay?";

  let params = MessageCreateParams::builder()
      .model(Model::ClaudeHaiku4_5)
      .max_tokens(16_000)
      .messages([MessageParam::user(prompt)])
      .thinking(ThinkingConfigEnabled::new(10_000))
      .build();
  let response = client.messages().create(params).await?;

  for block in &response.content {
      match block {
          ContentBlock::Thinking(block) => {
              println!("Thinking: {}\n", block.thinking)
          }
          ContentBlock::Text(block) => println!("Answer: {}", block.text),
          _ => {}
      }
  }
  ```
</CodeGroup>

## Tune the budget

Start near 1,024 tokens for short tasks and at 16,000 or more for complex ones, and adjust from your results. A larger budget allows more reasoning, with diminishing returns and more latency. Read `usage.output_tokens_details.thinking_tokens` to see how much Claude used.

## Move to adaptive thinking

Remove the budget, set the type to `"adaptive"`, and pick an effort level. [Extended thinking migration](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration) has the steps and the behavior that changes.

## Considerations

* **Caching:** Changing the budget between requests makes cached messages miss. Keep one budget for a conversation.
* **Tool use:** With extended thinking, forced tool calls return an error, and thinking between tool calls needs a beta. [Extended thinking reference](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/reference) has both rules.
* **Long requests:** For budgets over 32,000 tokens, use [batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) to avoid timeouts.
* **Cache pre-warming:** A request with `max_tokens` set to 0 can’t have a budget, so [cache pre-warming](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#pre-warming-the-cache) doesn’t work with extended thinking.

## More on extended thinking

<CardGroup cols={2}>
  <Card title="Migration" icon="arrow-right" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration">
    Move requests that set `budget_tokens` to adaptive thinking and effort.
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

## Availability

Extended thinking is available or deprecated on select models.

### API support

* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Not available. On Claude 4.5 models, Managed Agents turns on manual thinking itself with a fixed budget you can’t change. On newer models it uses adaptive thinking. Use [Effort](https://platform.claude.com/docs/en/build-with-claude/effort) instead.

#### Claude API

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Mythos Preview, [Claude Opus 4.5](https://platform.claude.com/docs/en/models/opus-4-5/overview), [Claude Haiku 4.5](https://platform.claude.com/docs/en/models/haiku-4-5/overview) |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Deprecated | [Claude Opus 4.6](https://platform.claude.com/docs/en/models/opus-4-6/overview), [Claude Sonnet 4.6](https://platform.claude.com/docs/en/models/sonnet-4-6/overview) |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock), [Microsoft Foundry (hosted on Azure)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Haiku 4.5 |

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry (hosted on Anthropic)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Deprecated | Claude Opus 4.6, Claude Sonnet 4.6 |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Opus 4.5, Claude Haiku 4.5 |
