---
title: Streaming thinking summaries
url: https://platform.claude.com/docs/en/build-with-claude/thinking/examples/streaming-thinking-summaries
description: Show a summary of Claude's thinking as it arrives, and then the answer.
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

[Thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) lets Claude work through a problem before it answers, which can leave a chat window empty for a while. Stream a summary of the thinking to show people how Claude reached the answer.

## Print thinking and text as they arrive

The request sets `display` to `"summarized"`, and the loop prints `thinking_delta` events apart from `text_delta` events.

<CodeGroup>
  ```bash cURL wrap
  # The token comes from ant auth login. A workload or key holder sends its own credential.
  curl -N https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 16000,
      "stream": true,
      "thinking": {"type": "adaptive", "display": "summarized"},
      "messages": [{
        "role": "user",
        "content": "A $120 jacket is 25% off, and I have a $15 coupon. Sales tax is 8%. Which should the store apply first for the lowest total, and what do I pay?"
      }]
    }'
  ```

  ```bash CLI
  ant messages create --stream <<'YAML'
  model: claude-opus-5-6
  max_tokens: 16000
  thinking:
    type: adaptive
    display: summarized
  messages:
    - role: user
      content: >-
        A $120 jacket is 25% off, and I have a $15 coupon.
        Sales tax is 8%. Which should the store apply first for
        the lowest total, and what do I pay?
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  prompt = (
      "A $120 jacket is 25% off, and I have a $15 coupon. "
      "Sales tax is 8%. Which should the store apply first for "
      "the lowest total, and what do I pay?"
  )

  with client.messages.stream(
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "summarized"},
      messages=[{"role": "user", "content": prompt}],
  ) as stream:
      for event in stream:
          match event.type:
              case "content_block_start":
                  print(f"\n[{event.content_block.type}]")
              case "content_block_delta":
                  delta = event.delta
                  match delta.type:
                      case "thinking_delta":
                          print(delta.thinking, end="", flush=True)
                      case "text_delta":
                          print(delta.text, end="", flush=True)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const prompt =
    "A $120 jacket is 25% off, and I have a $15 coupon. " +
    "Sales tax is 8%. Which should the store apply first for " +
    "the lowest total, and what do I pay?";

  const stream = client.messages.stream({
    model: "claude-opus-5-6",
    max_tokens: 16000,
    thinking: { type: "adaptive", display: "summarized" },
    messages: [{ role: "user", content: prompt }]
  });

  for await (const event of stream) {
    switch (event.type) {
      case "content_block_start":
        console.log(`\n[${event.content_block.type}]`);
        break;
      case "content_block_delta":
        switch (event.delta.type) {
          case "thinking_delta":
            process.stdout.write(event.delta.thinking);
            break;
          case "text_delta":
            process.stdout.write(event.delta.text);
            break;
        }
        break;
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var prompt =
      "A $120 jacket is 25% off, and I have a $15 coupon. "
      + "Sales tax is 8%. Which should the store apply first for "
      + "the lowest total, and what do I pay?";

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive
      {
          Display = Display.Summarized,
      },
      Messages = [new UserMessageParam { Content = prompt }],
  };

  var stream = client.Messages.CreateStreaming(parameters);
  await foreach (var streamEvent in stream)
  {
      if (streamEvent.TryPickContentBlockStart(out var start))
      {
          Console.WriteLine($"\n[{start.ContentBlock.Type.Raw()}]");
      }
      else if (streamEvent.TryPickContentBlockDelta(out var delta))
      {
          if (delta.Delta.TryPickThinking(out var thinking))
          {
              Console.Write(thinking.Thinking);
          }
          else if (delta.Delta.TryPickText(out var text))
          {
              Console.Write(text.Text);
          }
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  prompt := "A $120 jacket is 25% off, and I have a $15 coupon. " +
  	"Sales tax is 8%. Which should the store apply first for " +
  	"the lowest total, and what do I pay?"

  thinking := anthropic.ThinkingConfigAdaptiveParam{
  	Display: anthropic.ThinkingConfigAdaptiveDisplaySummarized,
  }
  params := anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &thinking,
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(prompt)),
  	},
  }
  stream := client.Messages.NewStreaming(context.Background(), params)

  for stream.Next() {
  	switch event := stream.Current().AsAny().(type) {
  	case anthropic.ContentBlockStartEvent:
  		fmt.Printf("\n[%s]\n", event.ContentBlock.Type)
  	case anthropic.ContentBlockDeltaEvent:
  		switch delta := event.Delta.AsAny().(type) {
  		case anthropic.ThinkingDelta:
  			fmt.Print(delta.Thinking)
  		case anthropic.TextDelta:
  			fmt.Print(delta.Text)
  		}
  	}
  }
  if err := stream.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  String prompt = "A $120 jacket is 25% off, and I have a $15 coupon. "
      + "Sales tax is 8%. Which should the store apply first for "
      + "the lowest total, and what do I pay?";

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(16000L)
      .thinking(ThinkingConfigAdaptive.builder()
          .display(ThinkingConfigAdaptive.Display.SUMMARIZED)
          .build())
      .addUserMessage(prompt)
      .build();

  try (var stream = client.messages().createStreaming(params)) {
      stream.stream().forEach(event -> {
          event.contentBlockStart().ifPresent(start ->
              IO.println("\n[" + start.contentBlock().type() + "]"));
          event.contentBlockDelta().ifPresent(delta -> {
              delta.delta().thinking().ifPresent(
                  thinking -> IO.print(thinking.thinking()));
              delta.delta().text().ifPresent(text -> IO.print(text.text()));
          });
      });
  }
  ```

  ```php PHP
  $client = new Client();

  $prompt = 'A $120 jacket is 25% off, and I have a $15 coupon. '
      . 'Sales tax is 8%. Which should the store apply first for '
      . 'the lowest total, and what do I pay?';

  $stream = $client->messages->createStream(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 16000,
      thinking: ['type' => 'adaptive', 'display' => 'summarized'],
      messages: [['role' => 'user', 'content' => $prompt]],
  );

  foreach ($stream as $event) {
      switch (true) {
          case $event instanceof \Anthropic\Messages\RawContentBlockStartEvent:
              echo "\n[{$event->contentBlock->type}]\n";
              break;
          case $event instanceof \Anthropic\Messages\RawContentBlockDeltaEvent:
              switch (true) {
                  case $event->delta instanceof \Anthropic\Messages\ThinkingDelta:
                      echo $event->delta->thinking;
                      break;
                  case $event->delta instanceof \Anthropic\Messages\TextDelta:
                      echo $event->delta->text;
                      break;
              }
              break;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  prompt = "A $120 jacket is 25% off, and I have a $15 coupon. " \
    "Sales tax is 8%. Which should the store apply first for " \
    "the lowest total, and what do I pay?"

  stream = client.messages.stream(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 16_000,
    thinking: {type: :adaptive, display: :summarized},
    messages: [{role: "user", content: prompt}]
  )

  stream.each do |event|
    case event
    when Anthropic::Models::RawContentBlockStartEvent
      puts "\n[#{event.content_block.type}]"
    when Anthropic::Streaming::ThinkingEvent
      print event.thinking
    when Anthropic::Streaming::TextEvent
      print event.text
    end
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let prompt = "A $120 jacket is 25% off, and I have a $15 coupon. \
      Sales tax is 8%. Which should the store apply first for \
      the lowest total, and what do I pay?";

  let thinking = ThinkingConfigAdaptive::new().display(ThinkingDisplayMode::Summarized);
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(16_000)
      .thinking(thinking)
      .messages([MessageParam::user(prompt)])
      .build();

  let mut stream = client.messages().create_stream(params).await?;
  while let Some(event) = stream.try_next().await? {
      match event {
          MessageStreamEvent::ContentBlockStart(event) => {
              println!("\n[{}]", event.content_block.kind());
          }
          MessageStreamEvent::ContentBlockDelta(event) => match event.delta {
              ContentBlockDelta::Thinking(delta) => {
                  print!("{}", delta.thinking)
              }
              ContentBlockDelta::Text(delta) => {
                  print!("{}", delta.text)
              }
              _ => {}
          },
          _ => {}
      }
      stdout().flush()?;
  }
  ```
</CodeGroup>

## Result

The SDK programs print a label when each block starts. The summary here is an illustration.

```text Output wrap
[thinking]
Compare both orders. Discount first gives $75.00, and coupon first gives $78.75. Add 8% tax to the lower one.
[text]
**Apply the 25% discount first, then the $15 coupon.** You'll pay **$81.00**. ...
```

## What you’ll notice

* **The block is optional:** Claude can skip thinking, and the stream then starts with text.
* **Text comes in bursts:** Thinking can arrive in large chunks, with pauses between them.
* **Some summaries arrive late:** On Claude Opus 5.6 and Claude Sonnet 5.6, the [summary arrives after the reasoning ends](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream), so the code prints it after a pause. To show status during the pause, use [thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles).
* **The signature comes last:** To continue the conversation, build the final message with the SDK’s helper so that the signature is kept. [Thinking block streaming](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#streaming), in Thinking blocks, has the event order.

## More on thinking

<CardGroup cols={2}>
  <Card title="Thinking" icon="brain" href="https://platform.claude.com/docs/en/build-with-claude/thinking">
    Let Claude reason through a problem before it answers, and choose how much of that reasoning you see.
  </Card>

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

## More examples

<CardGroup cols={2}>
  <Card title="Build an agent that thinks across tool calls" icon="graduation-cap" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/think-with-tools-across-turns">
    Build a small inventory agent that reasons between tool calls and keeps its reasoning from one turn to the next.
  </Card>
</CardGroup>
