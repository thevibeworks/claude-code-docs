---
title: Streaming a response with server-side fallback
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/streaming-a-response-with-server-side-fallback
description: Show text as it streams, mark the point where another model takes over, and find the model that answered.
featureMetadata:
  status: beta
  betaHeader: server-side-fallback-2026-07-01
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
  supportedPlatforms:
    Claude API: beta
    Claude Models on Google Cloud (Anthropic managed): beta
---

[Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) retries a refused request on another model inside the same API call. In a stream, the second model can take over after text has already arrived. Watch for the handover when your app labels or logs which model wrote a response.

## Track the model through the stream

Start with the model in `message_start` and update it at each `fallback` block.

<CodeGroup exclude="shell">
  ```python Python
  client = anthropic.Anthropic()

  stream = client.beta.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      fallbacks="default",
      messages=[
          {
              "role": "user",
              "content": "How do I prevent buffer overflows in C?",
          },
      ],
      betas=["server-side-fallback-2026-07-01"],
      stream=True,
  )

  model = None
  for event in stream:
      match event.type:
          case "message_start":
              model = event.message.model
          case "content_block_start":
              block = event.content_block
              if block.type == "fallback":
                  model = block.to.model
          case "content_block_delta":
              delta = event.delta
              if delta.type == "text_delta":
                  print(delta.text, end="", flush=True)
          case "message_delta":
              print(f"\n{model} {event.delta.stop_reason}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const stream = await client.beta.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    fallbacks: "default",
    messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }],
    betas: ["server-side-fallback-2026-07-01"],
    stream: true
  });

  let model: string | undefined;
  for await (const event of stream) {
    switch (event.type) {
      case "message_start":
        model = event.message.model;
        break;
      case "content_block_start":
        if (event.content_block.type === "fallback") {
          model = event.content_block.to.model;
        }
        break;
      case "content_block_delta":
        if (event.delta.type === "text_delta") {
          process.stdout.write(event.delta.text);
        }
        break;
      case "message_delta":
        console.log("\n" + model, event.delta.stop_reason);
        break;
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var stream = client.Beta.Messages.CreateStreaming(
      new()
      {
          Model = Model.ClaudeOpus5_6,
          MaxTokens = 1024,
          Fallbacks = new Default(),
          Messages =
          [
              new BetaUserMessageParam
              {
                  Content = "How do I prevent buffer overflows in C?",
              },
          ],
          Betas = [AnthropicBeta.ServerSideFallback2026_07_01],
      }
  );

  string? model = null;
  await foreach (var streamEvent in stream)
  {
      if (streamEvent.TryPickStart(out var start))
          model = start.Message.Model.Raw();
      else if (
          streamEvent.TryPickContentBlockStart(out var blockStart)
          && blockStart.ContentBlock.TryPickBetaFallback(out var fallback)
      )
          model = fallback.To.Model.Raw();
      else if (
          streamEvent.TryPickContentBlockDelta(out var blockDelta)
          && blockDelta.Delta.TryPickText(out var text)
      )
          Console.Write(text.Text);
      else if (streamEvent.TryPickDelta(out var delta))
          Console.WriteLine($"\n{model} {delta.Delta.StopReason?.Raw()}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  params := anthropic.BetaMessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 1024,
  	Fallbacks: anthropic.BetaFallbacksParamOfDefault(),
  	Messages: []anthropic.BetaMessageParam{
  		anthropic.NewBetaUserMessage(
  			anthropic.NewBetaTextBlock(
  				"How do I prevent buffer overflows in C?",
  			),
  		),
  	},
  	Betas: []anthropic.AnthropicBeta{
  		anthropic.AnthropicBetaServerSideFallback2026_07_01,
  	},
  }
  stream := client.Beta.Messages.NewStreaming(context.Background(), params)

  var model anthropic.Model
  for stream.Next() {
  	switch event := stream.Current().AsAny().(type) {
  	case anthropic.BetaRawMessageStartEvent:
  		model = event.Message.Model
  	case anthropic.BetaRawContentBlockStartEvent:
  		if block, ok := event.ContentBlock.AsAny().(anthropic.BetaFallbackBlock); ok {
  			model = block.To.Model
  		}
  	case anthropic.BetaRawContentBlockDeltaEvent:
  		if delta, ok := event.Delta.AsAny().(anthropic.BetaTextDelta); ok {
  			fmt.Print(delta.Text)
  		}
  	case anthropic.BetaRawMessageDeltaEvent:
  		fmt.Printf("\n%s %s\n", model, event.Delta.StopReason)
  	}
  }
  if err := stream.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(1024)
      .fallbacksDefault()
      .addUserMessage("How do I prevent buffer overflows in C?")
      .addBeta(AnthropicBeta.SERVER_SIDE_FALLBACK_2026_07_01)
      .build();

  AtomicReference<Model> model = new AtomicReference<>();
  try (StreamResponse<BetaRawMessageStreamEvent> stream =
          client.beta().messages().createStreaming(params)) {
      stream.stream().forEach(event -> {
          event.messageStart().ifPresent(
              start -> model.set(start.message().model()));
          event.contentBlockStart()
              .flatMap(start -> start.contentBlock().fallback())
              .ifPresent(fallback -> model.set(fallback.to().model()));
          event.contentBlockDelta()
              .flatMap(delta -> delta.delta().text())
              .ifPresent(text -> IO.print(text.text()));
          event.messageDelta()
              .flatMap(delta -> delta.delta().stopReason())
              .ifPresent(
                  reason -> IO.println("\n" + model.get() + " " + reason));
      });
  }
  ```

  ```php PHP
  $client = new Client();

  $stream = $client->beta->messages->createStream(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 1024,
      fallbacks: 'default',
      messages: [
          [
              'role' => 'user',
              'content' => 'How do I prevent buffer overflows in C?',
          ],
      ],
      betas: [AnthropicBeta::SERVER_SIDE_FALLBACK_2026_07_01],
  );

  $model = null;
  foreach ($stream as $event) {
      switch (true) {
          case $event instanceof \Anthropic\Beta\Messages\BetaRawMessageStartEvent:
              $model = $event->message->model;
              break;
          case $event instanceof \Anthropic\Beta\Messages\BetaRawContentBlockStartEvent:
              if ($event->contentBlock instanceof \Anthropic\Beta\Messages\BetaFallbackBlock) {
                  $model = $event->contentBlock->to->model;
              }
              break;
          case $event instanceof \Anthropic\Beta\Messages\BetaRawContentBlockDeltaEvent:
              if ($event->delta instanceof \Anthropic\Beta\Messages\BetaTextDelta) {
                  echo $event->delta->text;
              }
              break;
          case $event instanceof \Anthropic\Beta\Messages\BetaRawMessageDeltaEvent:
              echo "\n{$model} {$event->delta->stopReason}\n";
              break;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  stream = client.beta.messages.stream_raw(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    fallbacks: :default,
    messages: [
      {role: "user", content: "How do I prevent buffer overflows in C?"}
    ],
    betas: [Anthropic::AnthropicBeta::SERVER_SIDE_FALLBACK_2026_07_01]
  )

  model = nil
  stream.each do |event|
    case event
    when Anthropic::Beta::BetaRawMessageStartEvent
      model = event.message.model
    when Anthropic::Beta::BetaRawContentBlockStartEvent
      block = event.content_block
      if block.is_a?(Anthropic::Beta::BetaFallbackBlock)
        model = block.to.model
      end
    when Anthropic::Beta::BetaRawContentBlockDeltaEvent
      delta = event.delta
      print delta.text if delta.is_a?(Anthropic::Beta::BetaTextDelta)
    when Anthropic::Beta::BetaRawMessageDeltaEvent
      puts "\n#{model} #{event.delta.stop_reason}"
    end
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let question = BetaMessageParam::user("How do I prevent buffer overflows in C?");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(1024)
      .messages([question])
      .fallbacks(BetaFallbacksParam::Default)
      .add_beta(AnthropicBeta::ServerSideFallback2026_07_01)
      .build();
  let mut stream = client.beta().messages().create_stream(params).await?;

  let mut model = String::new();
  while let Some(event) = stream.try_next().await? {
      if let Some(text) = event.text_delta() {
          print!("{text}");
      }
      match &event {
          BetaMessageStreamEvent::MessageStart(start) => {
              model = start.message.model.to_string();
          }
          BetaMessageStreamEvent::ContentBlockStart(start)
              if let Block::Fallback(fallback) = &start.content_block =>
          {
              model = fallback.to.model.to_string();
          }
          BetaMessageStreamEvent::MessageDelta(delta)
              if let Some(stop_reason) = &delta.delta.stop_reason =>
          {
              println!("\n{model} {stop_reason}");
          }
          _ => {}
      }
  }
  ```
</CodeGroup>

## Result

At a handover partway through, the open block closes and the `fallback` block arrives with no deltas. `FALLBACK_MODEL_ID` stands for the model that takes over.

```text Stream wrap
event: content_block_stop
data: {"type":"content_block_stop","index":0}

event: content_block_start
data: {"type":"content_block_start","index":1,"content_block":{"type":"fallback","from":{"model":"claude-opus-5-5"},"to":{"model":"FALLBACK_MODEL_ID"},"trigger":{"type":"refusal","category":"cyber"}}}

event: content_block_stop
data: {"type":"content_block_stop","index":1}

event: content_block_start
data: {"type":"content_block_start","index":2,"content_block":{"type":"text","text":""}}
```

## What you’ll notice

* **Text stays on screen:** The fallback model continues from the text that already streamed, so nothing needs to be removed.
* **The first event can name either model:** After a refusal before any output or with [sticky routing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#sticky-routing), `message_start` already names the fallback model.
* **A refusal is still possible:** When the stop reason is `refusal`, no model answered, so discard the text.

## More on server-side fallback

<CardGroup cols={2}>
  <Card title="Server-side fallback" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback">
    Have the API retry a refused request on another model and return one response.
  </Card>

  <Card title="Server-side fallback pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/pricing">
    How each attempt of a request is billed, and where the response reports it.
  </Card>

  <Card title="Server-side fallback troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/troubleshooting">
    Fixes for requests that didn’t fall back, responses from an unexpected model, and errors on the fallbacks field.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Server-side fallback requests" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests">
    The rules for the fallbacks field, how each attempt’s settings resolve, and how it works with other features.
  </Card>

  <Card title="Server-side fallback responses" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses">
    What a response holds after a fallback, with and without streaming, and what to send back on the next turn.
  </Card>
</CardGroup>
