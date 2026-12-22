---
title: Thinking
url: https://platform.claude.com/docs/en/build-with-claude/thinking
description: Let Claude reason through a problem before it answers, and choose how much of that reasoning you see.
featureMetadata:
  status: stable
  zdr:
    eligibility: eligible
    note: Restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements).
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
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

**API support**: Usage differs by product.

* **Messages API**: On by default. `thinking: {"type": "disabled"}` turns it off on models that accept that value. Where it is off by default, set `thinking` to turn it on.
* **Managed Agents**: Always on. Managed Agents sets the thinking configuration; the agent definition has no `thinking` field.

Let Claude help you with this page

Add to my project:

```text
/claude-api handle thinking blocks correctly in this project, as https://platform.claude.com/docs/en/build-with-claude/thinking describes
```

Explain it:

```text
Read https://platform.claude.com/docs/en/build-with-claude/thinking and explain what thinking is and how it would help my app
```

Thinking lets Claude work through a problem before it answers, the way a person uses scratch paper. Claude determines how much thinking each request needs and keeps that work apart from the answer. Tasks with several steps, such as debugging, analysis, and agent work, gain the most from it.

## When to adjust thinking

Adjust thinking when you:

* Want to see how Claude reached an answer
* Get shallow answers to hard questions
* Pay for more reasoning than routine requests need
* Run long agent tasks, and users can’t tell what’s happening

By default, Claude thinks when a request calls for it, and the response leaves out the text of that thinking. Keep the default when you show only answers, and their quality and cost meet your needs. Use [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) when you want the same response written sooner.

## What thinking does

Claude writes a response one token at a time, and a token is a word or part of one. Without thinking, the first words are already the answer. Claude has no room to test an idea or catch a mistake first.

Thinking gives Claude that room. Before it answers, Claude restates the problem, tests approaches, checks results, and drops paths that don’t hold up. Then, it writes the answer from that work. Thinking doesn’t add facts: Claude still works from your prompt, tool results, and its training.

![Conversation: Claude compares both orders in a thinking block, then gives the answer in its own block](https://platform.claude.com/docs/images/thinking-conversation.svg)

A conversation in three parts. The user asks whether a 25% discount or a $15 coupon should come first on a $120 jacket with 8% tax. In a thinking block, Claude works out both orders: the discount first gives $75.00, and the coupon first gives $78.75. Then, in its own block, Claude answers: apply the discount first, and pay $81.00.

The amount of thinking adapts to the request. With [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive), Claude thinks little or not at all about a one-fact question, and at length about a tricky bug. When it uses tools, Claude can also think after each result, which is [interleaved thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/interleaved).

The thinking comes back in thinking blocks, ahead of the answer. A block holds a summary or no text, never the raw thinking. It also holds a signature, an encrypted copy of the full thinking that Claude can pick up in a later turn.

## Get a response with thinking

Set `thinking` to `{"type": "adaptive"}` and read the response by block type, because the first block isn’t always the answer. Thinking counts toward `max_tokens`, so leave room for both.

<CodeGroup>
  ```bash cURL wrap
  # The token comes from ant auth login. A workload or key holder sends its own credential.
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 16000,
      "thinking": {"type": "adaptive"},
      "messages": [{
        "role": "user",
        "content": "A $120 jacket is 25% off, and I have a $15 coupon. Sales tax is 8%. Which should the store apply first for the lowest total, and what do I pay?"
      }]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 16000
  thinking:
    type: adaptive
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
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive"},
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
    model: "claude-opus-5-6",
    max_tokens: 16000,
    thinking: { type: "adaptive" },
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
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive(),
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

  prompt := "A $120 jacket is 25% off, and I have a $15 coupon. Sales " +
  	"tax is 8%. Which should the store apply first for the " +
  	"lowest total, and what do I pay?"

  params := anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(prompt)),
  	},
  }
  response, err := client.Messages.New(context.Background(), params)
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
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(16000L)
      .thinking(ThinkingConfigAdaptive.builder().build())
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
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 16000,
      thinking: ['type' => 'adaptive'],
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
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 16_000,
    thinking: {type: :adaptive},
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
      .model(Model::ClaudeOpus5_6)
      .max_tokens(16_000)
      .messages([MessageParam::user(prompt)])
      .thinking(ThinkingConfigAdaptive::new())
      .build();
  let response = client.messages().create(params).await?;

  // text() joins the text blocks and skips the other block types
  println!("{}", response.text());
  ```
</CodeGroup>

```json Response wrap
{
  "content": [
    {
      "type": "thinking",
      "thinking": "",
      "signature": "EosnCkYICxIMMb3LzNrMu..."
    },
    {
      "type": "text",
      "text": "**Apply the 25% discount first, then the $15 coupon.** You'll pay **$81.00**. ..."
    }
  ]
}
```

The thinking block has a signature and no text, because the text is hidden by default.

## Show a summary of the thinking

Set `display` to `"summarized"` to fill each thinking block with a readable summary. Use the summary to show users Claude’s reasoning or to debug a prompt. The cost is the same with or without it.

<CodeGroup>
  ```bash cURL wrap
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 16000,
      "thinking": {"type": "adaptive", "display": "summarized"},
      "messages": [{
        "role": "user",
        "content": "A $120 jacket is 25% off, and I have a $15 coupon. Sales tax is 8%. Which should the store apply first for the lowest total, and what do I pay?"
      }]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 16000
  thinking:
    type: adaptive
    display: summarized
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
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "summarized"},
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
    model: "claude-opus-5-6",
    max_tokens: 16000,
    thinking: { type: "adaptive", display: "summarized" },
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
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive { Display = Display.Summarized },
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
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{
  			Display: anthropic.ThinkingConfigAdaptiveDisplaySummarized,
  		},
  	},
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
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(16000L)
      .thinking(ThinkingConfigAdaptive.builder()
          .display(ThinkingConfigAdaptive.Display.SUMMARIZED)
          .build())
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
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 16000,
      thinking: ['type' => 'adaptive', 'display' => 'summarized'],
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
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 16_000,
    thinking: {type: :adaptive, display: :summarized},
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
      .model(Model::ClaudeOpus5_6)
      .max_tokens(16_000)
      .messages([MessageParam::user(prompt)])
      .thinking(ThinkingConfigAdaptive::new().display(ThinkingDisplayMode::Summarized))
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

To show the summary in a stream, follow [Streaming thinking summaries](https://platform.claude.com/docs/en/build-with-claude/thinking/examples/streaming-thinking-summaries). On Claude Opus 5.6 and Claude Sonnet 5.6, it [arrives after the reasoning ends](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream). To show a short status line while Claude thinks, use [thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles).

## Tune how much Claude thinks

Adjust [effort](https://platform.claude.com/docs/en/build-with-claude/effort) to change how readily and how deeply Claude thinks. Raise it when answers are shallow and lower it when routine requests cost too much or take too long. For one hard or routine turn, [steer thinking from the prompt](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive#steer-thinking-from-the-prompt).

## Continue the conversation

Add the whole response to `messages`, thinking blocks included, so that Claude keeps its earlier reasoning. Send the blocks unchanged, even the empty ones. The blocks are required when you return tool results, under the rules in [Thinking with tool use](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/tool-use).

<CodeGroup exclude="shell">
  ```python Python
  client = anthropic.Anthropic()

  messages: list[MessageParam] = [
      {
          "role": "user",
          "content": "A $120 jacket is 25% off, and I have a $15 coupon. "
          "Sales tax is 8%. Which should the store apply first for "
          "the lowest total, and what do I pay?",
      }
  ]

  first = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive"},
      messages=messages,
  )

  messages.append({"role": "assistant", "content": first.content})
  messages.append({"role": "user", "content": "What if the coupon is $30?"})

  second = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive"},
      messages=messages,
  )

  for block in second.content:
      if block.type == "text":
          print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const messages: Anthropic.MessageParam[] = [
    {
      role: "user",
      content:
        "A $120 jacket is 25% off, and I have a $15 coupon. " +
        "Sales tax is 8%. Which should the store apply first for " +
        "the lowest total, and what do I pay?"
    }
  ];

  const first = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 16000,
    thinking: { type: "adaptive" },
    messages
  });

  messages.push({ role: "assistant", content: first.content });
  messages.push({ role: "user", content: "What if the coupon is $30?" });

  const second = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 16000,
    thinking: { type: "adaptive" },
    messages
  });

  for (const block of second.content) {
    if (block.type === "text") {
      console.log(block.text);
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  List<MessageParam> messages =
  [
      new UserMessageParam
      {
          Content = "A $120 jacket is 25% off, and I have a $15 coupon. "
              + "Sales tax is 8%. Which should the store apply first for "
              + "the lowest total, and what do I pay?",
      },
  ];

  Task<Message> Send() => client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive(),
      Messages = messages,
  });

  var first = await Send();

  messages.Add(new AssistantMessageParam
  {
      Content = first.Content
          .Select(block => new ContentBlockParam(block.Json))
          .ToList(),
  });
  messages.Add(new UserMessageParam { Content = "What if the coupon is $30?" });

  var second = await Send();

  foreach (var block in second.Content)
  {
      if (block.TryPickText(out var text))
      {
          Console.WriteLine(text.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  prompt := "A $120 jacket is 25% off, and I have a $15 coupon. " +
  	"Sales tax is 8%. Which should the store apply first for " +
  	"the lowest total, and what do I pay?"

  params := anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(prompt)),
  	},
  }

  first, err := client.Messages.New(context.Background(), params)
  if err != nil {
  	log.Fatal(err)
  }

  params.Messages = append(params.Messages,
  	first.ToParam(),
  	anthropic.NewUserMessage(
  		anthropic.NewTextBlock("What if the coupon is $30?"),
  	),
  )

  second, err := client.Messages.New(context.Background(), params)
  if err != nil {
  	log.Fatal(err)
  }

  for _, block := range second.Content {
  	if text, ok := block.AsAny().(anthropic.TextBlock); ok {
  		fmt.Println(text.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams.Builder params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(16000L)
      .thinking(ThinkingConfigAdaptive.builder().build())
      .addUserMessage("A $120 jacket is 25% off, and I have a $15 coupon. "
          + "Sales tax is 8%. Which should the store apply first for "
          + "the lowest total, and what do I pay?");

  Message first = client.messages().create(params.build());

  params.addMessage(first);
  params.addUserMessage("What if the coupon is $30?");

  Message second = client.messages().create(params.build());

  for (var block : second.content()) {
      block.text().ifPresent(text -> IO.println(text.text()));
  }
  ```

  ```php PHP
  $client = new Client();

  $messages = [
      [
          'role' => 'user',
          'content' => 'A $120 jacket is 25% off, and I have a $15 coupon. '
              . 'Sales tax is 8%. Which should the store apply first for '
              . 'the lowest total, and what do I pay?',
      ],
  ];

  $first = $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 16000,
      thinking: ['type' => 'adaptive'],
      messages: $messages,
  );

  $messages[] = AssistantMessageParam::fromArray(['content' => $first->content]);
  $messages[] = ['role' => 'user', 'content' => 'What if the coupon is $30?'];

  $second = $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 16000,
      thinking: ['type' => 'adaptive'],
      messages: $messages,
  );

  foreach ($second->content as $block) {
      if ($block instanceof \Anthropic\Messages\TextBlock) {
          echo $block->text, PHP_EOL;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  messages = [
    {
      role: "user",
      content: "A $120 jacket is 25% off, and I have a $15 coupon. " \
        "Sales tax is 8%. Which should the store apply first for " \
        "the lowest total, and what do I pay?"
    }
  ]

  first = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 16_000,
    thinking: {type: :adaptive},
    messages: messages
  )

  messages << {role: "assistant", content: first.content}
  messages << {role: "user", content: "What if the coupon is $30?"}

  second = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 16_000,
    thinking: {type: :adaptive},
    messages: messages
  )

  second.content.each do |block|
    puts block.text if block.is_a?(Anthropic::Models::TextBlock)
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let prompt = "A $120 jacket is 25% off, and I have a $15 coupon. \
      Sales tax is 8%. Which should the store apply first for \
      the lowest total, and what do I pay?";

  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(16_000)
      .messages([MessageParam::user(prompt)])
      .thinking(ThinkingConfigAdaptive::new())
      .build();
  let first = client.messages().create(&params).await?;

  let params = params
      .add_message(first)
      .add_message(MessageParam::user("What if the coupon is $30?"));
  let second = client.messages().create(params).await?;

  println!("{}", second.text());
  ```
</CodeGroup>

## Show progress during tool use

Show [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates) as a status line while the reasoning stays hidden. They’re short notes that Claude writes between tool calls, on what it found and what comes next.

## Managed Agents

In Managed Agents, thinking is always on, and an agent has no `thinking` field. Set [effort](https://platform.claude.com/docs/en/build-with-claude/effort) on the agent’s model to tune it. A session reports thinking with an `agent.thinking` event, one of the [session events](https://platform.claude.com/docs/en/managed-agents/events-and-streaming). The event has no text.

## Considerations

* **Cost:** You pay for all thinking as output tokens, whether or not you see it. [Thinking pricing](https://platform.claude.com/docs/en/build-with-claude/thinking/pricing) shows how to measure and limit it.
* **Cut-off answers:** Long thinking can use all of `max_tokens` before the answer starts. Raise the limit or lower effort. [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption) lets Claude continue the same reasoning in another request.
* **Context:** Earlier thinking blocks stay in the conversation and count as input. [Thinking block clearing](https://platform.claude.com/docs/en/build-with-claude/context-editing#thinking-block-clearing) frees that space.
* **Caching:** Changing the thinking type between requests makes cached messages miss. [Thinking context and caching](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching) lists what each change invalidates.
* **Edited history:** Changing the system prompt, tools, or earlier messages can make later thinking blocks invalid. [Preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking) says which edits are safe.
* **Conflicts:** A forced tool call or a prefill skips thinking or returns an error. [Other request fields](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#other-request-fields), in Thinking configuration, lists how each field behaves.
* **Special cases:** [Extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking), a fixed token budget, is deprecated and belongs to earlier models. A few models let you [turn off thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/turn-off), but lower effort is the better first step.

## More on thinking

<CardGroup cols={2}>
  <Card title="Pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/thinking/pricing">
    How thinking tokens are billed, where the response reports them, and how to limit what thinking costs.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting">
    Fix empty or missing thinking blocks, cut-off answers, lost cache hits, and errors about thinking blocks.
  </Card>

  <Card title="FAQ" icon="help" href="https://platform.claude.com/docs/en/build-with-claude/thinking/faq">
    Short answers about what thinking shows, what it costs, and what to store and send back.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Thinking configuration" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration">
    The `thinking` field, what each model does with each value, display defaults, and the limits that apply with thinking.
  </Card>

  <Card title="Thinking blocks" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks">
    The thinking and redacted thinking blocks in a response, their summaries and signatures, how they stream, and how to send them back.
  </Card>

  <Card title="Thinking with tool use" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/tool-use">
    How thinking works in a tool loop, with the blocks to send back, changes during a turn, tool choice, and where thinking appears.
  </Card>

  <Card title="Thinking context and caching" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching">
    Which earlier thinking blocks each model keeps, how thinking counts against the context window, and what invalidates the prompt cache.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Streaming thinking summaries" icon="lightbulb" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/streaming-thinking-summaries">
    Show a summary of Claude’s thinking as it arrives, and then the answer.
  </Card>

  <Card title="Build an agent that thinks across tool calls" icon="graduation-cap" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/think-with-tools-across-turns">
    Build a small inventory agent that reasons between tool calls and keeps its reasoning from one turn to the next.
  </Card>
</CardGroup>

## Learn more

<CardGroup cols={2}>
  <Card title="Work with thinking blocks" icon="book" href="https://platform.claude.com/cookbook/extended-thinking-extended-thinking">
    Use adaptive thinking, read and stream Claude’s reasoning, and count the tokens that it takes.
  </Card>

  <Card title="Use thinking with tools" icon="book" href="https://platform.claude.com/cookbook/extended-thinking-extended-thinking-with-tool-use">
    Combine adaptive thinking with one or several tool calls, and pass thinking blocks back correctly.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="Effort" icon="sliders" href="https://platform.claude.com/docs/en/build-with-claude/effort">
    Control how many tokens Claude spends on a response, and trade depth for speed and cost with one model.
  </Card>

  <Card title="Preserved thinking" icon="stack" href="https://platform.claude.com/docs/en/build-with-claude/preserved-thinking">
    The checks that determine whether Claude can use the thinking blocks that you send back from earlier turns.
  </Card>
</CardGroup>

## Availability

Thinking is available on every model and eligible for zero data retention and HIPAA readiness.

### API support

* **[Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages)**: On by default. `thinking: {"type": "disabled"}` turns it off on models that accept that value. Where it is off by default, set `thinking` to turn it on.
* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Always on. Managed Agents sets the thinking configuration; the agent definition has no `thinking` field.

#### Claude API, [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | [All models](https://platform.claude.com/docs/en/models/overview) |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Available | All models |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock), [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | All models |

### Data handling

[Data handling overview](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility)

| Item | Zero data retention | HIPAA |
| ----- | ----- | ----- |
| Status | Eligible (restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements)) | Eligible |
| Details | — | Thinking titles aren’t HIPAA eligible. A request from a HIPAA-enabled organization that sends the `thinking-display-titles-2026-12-01` beta header returns a 400 error. |

Applicable endpoints:

* `/v1/messages` with `thinking`

For each model’s default and accepted values, see [Thinking configuration](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration).
