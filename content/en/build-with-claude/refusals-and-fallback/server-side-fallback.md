---
title: Server-side fallback
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback
description: Have the API retry a refused request on another model and return one response.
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

> **Server-side fallback is in beta:** Send the `server-side-fallback-2026-07-01` beta with each request.

Let Claude Code add this to your project

```text
/claude-api add server-side fallback to this project, as https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback describes
```

Server-side fallback retries a refused request on another model, inside the same API call. Your user gets an answer in one round trip, and your code has no retry to write. The response names the model that answered.

## When to use server-side fallback

Use server-side fallback when you:

* Want an answer from one request, even when the first model declines
* Don’t want to keep a list of fallback models up to date
* Have tested a specific model and want it to take over
* Call the API over HTTP or from a language with no SDK

Use [client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) when you want the SDK to retry or when [Availability](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback#feature-availability) doesn’t list your model or platform. When the choice of model depends on your app’s logic, follow [Retrying a refused request on another model](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model).

Server-side fallback is available only on the Messages API. With Managed Agents, handle the refused turn as [Refusals and fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#managed-agents) describes.

## What server-side fallback does

When a safety classifier declines the request, the API runs it again on a fallback model. A rate limit, an overload, or a server error on the first model comes back as usual, with no fallback.

![Sequence diagram: the requested model declines, and the API sends the same request to a fallback model](https://platform.claude.com/docs/images/server-side-fallback-sequence.svg)

Three participants side by side: your app, the requested model, and the fallback model, with time running down. Your app sends a request with the fallbacks field to the requested model. The requested model declines. The API sends the same request to the fallback model. The fallback model returns the answer to your app, with a fallback\_message entry. Or, if the fallback model also declines, your app gets the last refusal.

For about 1 hour, later requests in that conversation can go straight to the fallback model. This [sticky routing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#sticky-routing) skips an attempt that’s likely to be declined.

See [Availability](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback#feature-availability) for the supported models.

## Basic usage

Set `fallbacks` to `"default"` to retry on the model that Anthropic recommends for the refusal’s category. A category with no recommended model stays refused.

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: server-side-fallback-2026-07-01" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 1024,
      "fallbacks": "default",
      "messages": [
        {"role": "user", "content": "How do I prevent buffer overflows in C?"}
      ]
    }'
  ```

  ```bash CLI
  ant beta:messages create \
    --beta server-side-fallback-2026-07-01 \
    --model claude-opus-5-6 \
    --max-tokens 1024 \
    --fallbacks default \
    --message '{role: user, content: "How do I prevent buffer overflows in C?"}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.beta.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      fallbacks="default",
      messages=[
          {
              "role": "user",
              "content": "How do I prevent buffer overflows in C?",
          }
      ],
      betas=["server-side-fallback-2026-07-01"],
  )
  print(response.model)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.beta.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    fallbacks: "default",
    messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }],
    betas: ["server-side-fallback-2026-07-01"]
  });
  console.log(response.model);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var response = await client.Beta.Messages.Create(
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
  Console.WriteLine(response.Model.Raw());
  ```

  ```go Go
  client := anthropic.NewClient()
  ctx := context.Background()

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
  response, err := client.Beta.Messages.New(ctx, params)
  if err != nil {
  	log.Fatal(err)
  }
  fmt.Println(response.Model)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  BetaMessage response = client.beta().messages().create(
      MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_6)
          .maxTokens(1024)
          .fallbacksDefault()
          .addUserMessage("How do I prevent buffer overflows in C?")
          .addBeta(AnthropicBeta.SERVER_SIDE_FALLBACK_2026_07_01)
          .build());
  IO.println(response.model().asString());
  ```

  ```php PHP
  $client = new Client();

  $response = $client->beta->messages->create(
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
  echo $response->model, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  response = client.beta.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    fallbacks: :default,
    messages: [
      {role: "user", content: "How do I prevent buffer overflows in C?"}
    ],
    betas: [Anthropic::AnthropicBeta::SERVER_SIDE_FALLBACK_2026_07_01]
  )
  puts response.model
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
  let response = client.beta().messages().create(params).await?;
  println!("{}", response.model);
  ```
</CodeGroup>

## Name your own fallback models

List up to three models, and the API runs them in order until one answers. Each must be one of the requested model’s [permitted fallback models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models). An entry can also change the [settings for each attempt](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests#settings-for-each-attempt), such as `max_tokens`.

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: server-side-fallback-2026-07-01" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-5",
      "max_tokens": 1024,
      "fallbacks": [
        {"model": "claude-opus-5"},
        {"model": "claude-opus-4-8"}
      ],
      "messages": [
        {"role": "user", "content": "How do I prevent buffer overflows in C?"}
      ]
    }'
  ```

  ```bash CLI
  ant beta:messages create \
    --beta server-side-fallback-2026-07-01 \
    --model claude-opus-5-5 \
    --max-tokens 1024 \
    --fallbacks '[{"model": "claude-opus-5"}, {"model": "claude-opus-4-8"}]' \
    --message '{role: user, content: "How do I prevent buffer overflows in C?"}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.beta.messages.create(
      model="claude-opus-5-5",
      max_tokens=1024,
      fallbacks=[
          {"model": "claude-opus-5"},
          {"model": "claude-opus-4-8"},
      ],
      messages=[
          {
              "role": "user",
              "content": "How do I prevent buffer overflows in C?",
          }
      ],
      betas=["server-side-fallback-2026-07-01"],
  )
  print(response.model)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.beta.messages.create({
    model: "claude-opus-5-5",
    max_tokens: 1024,
    fallbacks: [{ model: "claude-opus-5" }, { model: "claude-opus-4-8" }],
    messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }],
    betas: ["server-side-fallback-2026-07-01"]
  });
  console.log(response.model);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var response = await client.Beta.Messages.Create(
      new()
      {
          Model = Model.ClaudeOpus5_5,
          MaxTokens = 1024,
          Fallbacks = new([new(Model.ClaudeOpus5), new(Model.ClaudeOpus4_8)]),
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
  Console.WriteLine(response.Model.Raw());
  ```

  ```go Go
  client := anthropic.NewClient()
  ctx := context.Background()

  params := anthropic.BetaMessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_5,
  	MaxTokens: 1024,
  	Fallbacks: anthropic.BetaFallbacksParamUnion{
  		OfBetaFallbackArray: []anthropic.BetaFallbackParam{
  			{Model: anthropic.ModelClaudeOpus5},
  			{Model: anthropic.ModelClaudeOpus4_8},
  		},
  	},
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
  response, err := client.Beta.Messages.New(ctx, params)
  if err != nil {
  	log.Fatal(err)
  }
  fmt.Println(response.Model)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  BetaMessage response = client.beta().messages().create(
      MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_5)
          .maxTokens(1024)
          .fallbacksOfFallbackParams(List.of(
              BetaFallbackParam.builder().model(Model.CLAUDE_OPUS_5).build(),
              BetaFallbackParam.builder()
                  .model(Model.CLAUDE_OPUS_4_8)
                  .build()))
          .addUserMessage("How do I prevent buffer overflows in C?")
          .addBeta(AnthropicBeta.SERVER_SIDE_FALLBACK_2026_07_01)
          .build());
  IO.println(response.model().asString());
  ```

  ```php PHP
  $client = new Client();

  $response = $client->beta->messages->create(
      model: Model::CLAUDE_OPUS_5_5,
      maxTokens: 1024,
      fallbacks: [
          ['model' => Model::CLAUDE_OPUS_5],
          ['model' => Model::CLAUDE_OPUS_4_8],
      ],
      messages: [
          [
              'role' => 'user',
              'content' => 'How do I prevent buffer overflows in C?',
          ],
      ],
      betas: [AnthropicBeta::SERVER_SIDE_FALLBACK_2026_07_01],
  );
  echo $response->model, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  response = client.beta.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_5,
    max_tokens: 1024,
    fallbacks: [
      {model: Anthropic::Model::CLAUDE_OPUS_5},
      {model: Anthropic::Model::CLAUDE_OPUS_4_8}
    ],
    messages: [
      {role: "user", content: "How do I prevent buffer overflows in C?"}
    ],
    betas: [Anthropic::AnthropicBeta::SERVER_SIDE_FALLBACK_2026_07_01]
  )
  puts response.model
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let question = BetaMessageParam::user("How do I prevent buffer overflows in C?");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_5)
      .max_tokens(1024)
      .messages([question])
      .fallbacks([
          BetaFallbackParam::new(Model::ClaudeOpus5),
          BetaFallbackParam::new(Model::ClaudeOpus4_8),
      ])
      .add_beta(AnthropicBeta::ServerSideFallback2026_07_01)
      .build();
  let response = client.beta().messages().create(params).await?;
  println!("{}", response.model);
  ```
</CodeGroup>

On Claude Opus 5.6 and Claude Sonnet 5.6, server-side fallback never retries a `general_harms` or `reasoning_extraction` refusal, even when you name fallback models. For `reasoning_extraction`, [change the prompt](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) instead.

## Check which model answered

Look for a `fallback_message` entry in `usage.iterations`, which means that a fallback model ran. It answered when `stop_reason` isn’t `refusal`. A `fallback` block marks where one model handed over to the next. In this response, `FALLBACK_MODEL_ID` stands for that model’s ID.

```json Response wrap
{
  "id": "msg_01XFDUDYJgAACzvnptvVoYEL",
  "type": "message",
  "role": "assistant",
  "model": "FALLBACK_MODEL_ID",
  "content": [
    {
      "type": "fallback",
      "from": { "model": "claude-opus-5-5" },
      "to": { "model": "FALLBACK_MODEL_ID" },
      "trigger": { "type": "refusal", "category": "cyber" }
    },
    {
      "type": "text",
      "text": "Start with bounds checks on every copy into a buffer."
    }
  ],
  "stop_reason": "end_turn",
  "stop_sequence": null,
  "stop_details": null,
  "usage": {
    "input_tokens": 412,
    "output_tokens": 264,
    "iterations": [
      {
        "type": "message",
        "model": "claude-opus-5-5",
        "input_tokens": 535,
        "output_tokens": 0,
        "cache_read_input_tokens": 0,
        "cache_creation_input_tokens": 0
      },
      {
        "type": "fallback_message",
        "model": "FALLBACK_MODEL_ID",
        "input_tokens": 412,
        "output_tokens": 264,
        "cache_read_input_tokens": 0,
        "cache_creation_input_tokens": 0
      }
    ]
  }
}
```

For a stream, follow [Streaming a response with server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/streaming-a-response-with-server-side-fallback).

## Continue the conversation

Send the assistant turn back with its `fallback` block in place. Keep the beta and `fallbacks` on later requests. When the first model wrote part of a streamed response, leave out the blocks that [Send the turn back](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#send-the-turn-back) lists.

## Considerations

* **Cost:** Each attempt is billed at its own model’s prices. [Server-side fallback pricing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/pricing) shows how to read them.
* **Rate limits:** Each attempt counts against its own model’s limits. If the fallback model has no room, you get the refusal, so size its limits for the refusals that you expect.
* **Schemas:** With structured outputs or strict tool use, you can receive a refusal with no further fallback attempt. [Structured outputs and strict tool use](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#structured-outputs-and-strict-tool-use) in Server-side fallback responses has the cases.
* **Message threads:** On a thread, the API [might skip a fallback model](https://platform.claude.com/docs/en/build-with-claude/message-threads#fallbacks). The SDK’s beta tool runner [uses a thread by default](https://platform.claude.com/docs/en/build-with-claude/message-threads#sdk-helper-handles).
* **Latency:** After a refusal before any output, the time to first byte includes the declined attempt.
* **Changed settings:** A fallback model that lacks your effort level, thinking type, or fast mode uses its own default, with no error.
* **Conflicts:** A request can’t combine `fallbacks` with [batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing), a [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) token, or the client-side fallback middleware.
* **Resumable Messages:** With [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption) turned on, the fallback model starts the interrupted text again. No fallback runs on a request that resumes after `max_tokens` or the server timeout.

## More on server-side fallback

<CardGroup cols={2}>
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

## Examples

<CardGroup cols={2}>
  <Card title="Streaming a response with server-side fallback" icon="lightning" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/streaming-a-response-with-server-side-fallback">
    Show text as it streams, mark the point where another model takes over, and find the model that answered.
  </Card>
</CardGroup>

## Learn more

<CardGroup cols={2}>
  <Card title="Classifier fallback and billing for Claude Fable 5" icon="book" href="https://platform.claude.com/cookbook/fable-5-fallback-billing-guide">
    Detect a refused request and fall back to another model, on the server or in the SDK.
  </Card>
</CardGroup>

## Availability

Server-side fallback is in beta on select models.

### API support

* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Not available.

#### Claude API, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview) |

### Required beta headers

[Beta headers overview](https://platform.claude.com/docs/en/api/beta-headers)

Beta headers allow you to access experimental features and new model capabilities before they become part of the standard API.

* `server-side-fallback-2026-07-01` or `server-side-fallback-2026-06-01`
