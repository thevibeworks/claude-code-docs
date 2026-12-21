---
title: Fallback with fast mode
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fast-mode
description: Which speed a fallback attempt runs at, and what to set for each way of falling back.
featureMetadata:
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-haiku-5-5
  supportedPlatforms:
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

## Server-side fallback

An attempt runs and is billed at fast speed if the request sets `speed: "fast"` and you have [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode#feature-availability) on that model. Otherwise, or when its fast mode rate limit is reached, it runs at standard speed. A `speed` on the entry overrides this.

| `speed` on the entry | The attempt runs at |
| ----- | ----- |
| Not set | Fast where it’s available and has room. Otherwise, standard |
| `null` | Standard, with the `server-side-fallback-2026-07-01` beta. With `server-side-fallback-2026-06-01`, it counts as not set |
| `"standard"` | Standard |
| `"fast"` | Fast only. On a model with no fast mode, the whole request returns a 400 error. If your fast mode limit on that model is 0 or reached, you get the previous refusal |

* With `fallbacks: "default"`, no entry can set `speed`. Name your models to control it.
* An attempt that’s refused at fast speed and runs at standard speed counts as two requests against that model’s requests-per-minute limit.

To send `null`, use the SDK’s form:

| SDK | Entry with a `null` speed |
| ----- | ----- |
| Python | `{"model": model, "speed": None}` |
| TypeScript | `{ model, speed: null }` |
| C# | `new BetaFallbackParam(model) { Speed = null }` |
| Go | `ExtraFields: map[string]any{"speed": nil}` |
| Java | `.speed(Optional.empty())` |
| PHP | `BetaFallbackParam::with(model: $model)->withSpeed(null)` |
| Ruby | `{model: model, speed: nil}` |
| Rust | `Nullable::Null` |

## Client-side fallback

Set `speed` to `null`, not `"standard"`, on each entry. An entry that leaves it out retries at `"fast"`, which returns a 400 error on a model with no fast mode. If that retry gets a 429 or 529 error instead, the middleware sends it once more without `speed`. An entry with `"fast"` stays fast only.

With this client, a refused fast mode request on Claude Opus 5.5 goes to Claude Opus 4.8 at standard speed.

<CodeGroup exclude="shell">
  ```python Python
  from anthropic import Anthropic, BetaRefusalFallbackMiddleware

  client = Anthropic(
      middleware=[
          # None removes speed from the retry
          BetaRefusalFallbackMiddleware([{"model": "claude-opus-4-8", "speed": None}]),
      ],
  )

  response = client.beta.messages.create(
      model="claude-opus-5-5",
      max_tokens=1024,
      speed="fast",
      messages=[{"role": "user", "content": "How do I prevent buffer overflows in C?"}],
  )
  print("Served by", response.model)
  ```

  ```typescript TypeScript
  import { betaRefusalFallbackMiddleware } from "@anthropic-ai/sdk";

  const client = new Anthropic({
    // null removes speed from the retry
    middleware: [betaRefusalFallbackMiddleware([{ model: "claude-opus-4-8", speed: null }])]
  });

  const response = await client.beta.messages.create({
    model: "claude-opus-5-5",
    max_tokens: 1024,
    speed: "fast",
    messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }]
  });
  console.log("Served by", response.model);
  ```

  ```csharp C#
  using Anthropic.Helpers;
  // ...

  AnthropicClient client = new()
  {
      Handlers =
      [
          new BetaRefusalFallbackHandler
          {
              // A null Speed removes speed from the retry
              Fallbacks = [new(Model.ClaudeOpus4_8) { Speed = null }],
          },
      ],
  };

  MessageCreateParams parameters = new()
  {
      Model = Model.ClaudeOpus5_5,
      MaxTokens = 1024,
      Speed = Speed.Fast,
      Messages =
      [
          new BetaUserMessageParam
          {
              Content = "How do I prevent buffer overflows in C?",
          },
      ],
  };

  var response = await client.Beta.Messages.Create(parameters);
  Console.WriteLine($"Served by {response.Model.Raw()}");
  ```

  ```go Go
  import (
  	// ...
  	"github.com/anthropics/anthropic-sdk-go/v2/lib/betafallback"
  	// ...
  )
  // ...
  	client := anthropic.NewClient(
  		option.WithMiddleware(betafallback.BetaRefusalFallbackMiddleware(
  			[]anthropic.BetaFallbackParam{{
  				Model: anthropic.ModelClaudeOpus4_8,
  				// The Speed field can't hold nil, so set it here to remove
  				// speed from the retry
  				ExtraFields: map[string]any{"speed": nil},
  			}},
  		)),
  	)

  	params := anthropic.BetaMessageNewParams{
  		Model:     anthropic.ModelClaudeOpus5_5,
  		MaxTokens: 1024,
  		Speed:     anthropic.BetaMessageNewParamsSpeedFast,
  		Messages: []anthropic.BetaMessageParam{
  			anthropic.NewBetaUserMessage(
  				anthropic.NewBetaTextBlock(
  					"How do I prevent buffer overflows in C?",
  				),
  			),
  		},
  	}

  	response, err := client.Beta.Messages.New(context.Background(), params)
  	if err != nil {
  		log.Fatal(err)
  	}
  	fmt.Println("Served by", response.Model)
  ```

  ```java Java
  import com.anthropic.helpers.BetaRefusalFallbackInterceptor;
  import com.anthropic.models.beta.messages.BetaFallbackParam;
  // ...

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .fromEnv()
          .addInterceptor(BetaRefusalFallbackInterceptor.builder()
              .addFallback(BetaFallbackParam.builder()
                  .model(Model.CLAUDE_OPUS_4_8)
                  // An empty speed removes it from the retry
                  .speed(Optional.empty())
                  .build())
              .build())
          .build();

      MessageCreateParams params = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_5)
          .maxTokens(1024)
          .speed(MessageCreateParams.Speed.FAST)
          .addUserMessage("How do I prevent buffer overflows in C?")
          .build();

      BetaMessage response = client.beta().messages().create(params);
      IO.println("Served by " + response.model().asString());
  }
  ```

  ```php PHP
  use Anthropic\Lib\Middleware\RefusalFallbackMiddleware;
  // ...

  // Use an array: BetaFallbackParam::with(speed: null) drops the null
  $fallback = ['model' => Model::CLAUDE_OPUS_4_8, 'speed' => null];
  $client = new Client(
      requestOptions: [
          'middleware' => [new RefusalFallbackMiddleware([$fallback])],
      ],
  );

  $response = $client->beta->messages->create(
      model: Model::CLAUDE_OPUS_5_5,
      maxTokens: 1024,
      speed: 'fast',
      messages: [
          [
              'role' => 'user',
              'content' => 'How do I prevent buffer overflows in C?',
          ],
      ],
  );
  echo "Served by {$response->model}\n";
  ```

  ```ruby Ruby
  # nil removes speed from the retry
  fallback = {model: Anthropic::Model::CLAUDE_OPUS_4_8, speed: nil}
  client = Anthropic::Client.new(
    middleware: [Anthropic::BetaRefusalFallbackMiddleware.new([fallback])]
  )

  response = client.beta.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_5,
    max_tokens: 1024,
    speed: :fast,
    messages: [
      {role: "user", content: "How do I prevent buffer overflows in C?"}
    ]
  )
  puts "Served by #{response.model}"
  ```
</CodeGroup>

## Your own retry

Delete `speed` to retry at standard speed. Keep it only where you have fast mode on the fallback model, with any beta that it needs. Deleting `speed` keeps a credit token valid, and adding it doesn’t, as [Fields that must match](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#fields-that-must-match) says.

## Cloud platforms

These apply to client-side fallback and to your own retry.

| Platform | What to do |
| ----- | ----- |
| Claude Models on Google Cloud (Google managed) | Don’t send the `fast-mode-2026-02-01` beta. A standard-speed request with it returns a 400 error, and the middleware’s retry would send it again. Fast mode doesn’t need it there |
| Microsoft Foundry | Fast mode has [its own model IDs](https://platform.claude.com/docs/en/build-with-claude/fast-mode#fast-mode-on-microsoft-foundry). For each fallback, name a deployment of a different model, without `-fast` |

## Which speed ran

Read `usage.speed`. In a stream, it keeps the value from the first event, and no field shows the speed of a fallback model that takes over later.

## More on refusals and fallback

<CardGroup cols={2}>
  <Card title="Refusals and fallback" icon="shield" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback">
    What a declined request looks like, and how to get an answer from another model.
  </Card>

  <Card title="Refusals and fallback pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing">
    Which refusals are billed, and what a retry on another model adds.
  </Card>

  <Card title="Refusals and fallback troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/troubleshooting">
    Fixes for empty responses, repeated refusals, and refusals that no fallback retried.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={2}>
  <Card title="Refusal responses" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/responses">
    The fields of a refusal, when it arrives, and how it shows in batches, threads, compaction, and Managed Agents.
  </Card>

  <Card title="Refusal categories" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories">
    What each value of the refusal category covers, which models return it, and how to handle it.
  </Card>

  <Card title="Fallback models" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models">
    Which models can take over a refused request, and what to change in the request when they do.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Retrying a refused request on another model" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model">
    Detect a refusal in your own code, send the request to a second model, and keep the conversation there.
  </Card>
</CardGroup>
