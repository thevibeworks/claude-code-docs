---
title: Resumable Messages
url: https://platform.claude.com/docs/en/build-with-claude/resumption
description: Continue a long response from where it stopped, with a resumption token.
featureMetadata:
  status: beta
  betaHeader: resumption-2026-10-08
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
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-opus-4-8
  supportedPlatforms:
    Claude API: beta
    Amazon Bedrock:
      availability: beta
      note: Not available in AWS GovCloud.
    Amazon Bedrock (bedrock-runtime):
      availability: beta
      note: Through InvokeModel only (not Converse). Not available in AWS GovCloud.
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed): beta
    Microsoft Foundry: beta
---

Suppose you ask Claude for a 30,000-word guide, and the response reaches its length limit in the middle of a sentence. You want the rest of that guide, not a new one.

Resumable Messages let one assistant turn span several requests. A long response can pause and finish in a later request, so Claude continues its work instead of starting again.

Resumable Messages are in beta. This is a beta feature, provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the Beta Services section of the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms).

## When to use Resumable Messages

Use Resumable Messages when you:

* Need more output in a turn than one request allows
* Need more time for a turn than one request allows
* Have long responses that stop in the middle of a sentence or a tool call

Resumable Messages are intended for long responses, and a short response might not get a resumption token. In that case, follow [The response has no token](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#the-response-has-no-token) in Resumable Messages troubleshooting.

## How Resumable Messages work

When a response stops at `max_tokens`, at the [server timeout](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#server-timeout), or with `pause_turn`, the API can pause the turn and return a resumption token. The client can send the complete blocks back with the token, and Claude continues from where it stopped.

![A turn pauses with a resumption token, and a second request continues it from where it stopped.](https://platform.claude.com/docs/images/resumable-messages-flow.svg)

A sequence between your application and the Claude API, in this order. 1. Your application sends a request that enables Resumable Messages: the anthropic-beta header resumption-2026-10-08, a user message, and resumption of type enabled. 2. The API pauses the turn and returns a resumption token. In this example, content holds a complete thinking block, and incomplete\_content holds an incomplete\_text item that you don't send back. The stop\_reason is max\_tokens. The field stop\_details.resumption has the type available and the token, which stands for the incomplete block. 3. Your application sends the same request with the complete blocks in an assistant message and the token in resumption. 4. Claude continues from where it stopped, and the text block arrives whole, with the output from before the pause and the new output. The stop\_reason end\_turn means that the turn is finished. If the turn pauses again, your application adds the new blocks and sends the new token, repeating steps 3 and 4. The result is one assistant turn from two requests: the thinking block from response 1 and the text block from response 2.

The API replays incomplete blocks when you resume, so you don’t send them back. A resuming request can pause too: a turn can take several resuming requests when the output is large compared to `max_tokens` or the server timeout.

## Resume automatically

The SDK can resume for you. Pass `BetaAutoResumeMiddleware` (typescript: `betaAutoResumeMiddleware()`; csharp: `BetaAutoResumeHandler`; go: `betaresumption.WithResumes()`; java: `BetaAutoResumeInterceptor`; rust: `beta_max_resumes()`) when you create the client, with a limit on the resuming requests of each turn. For requests through `client.beta.messages` (csharp, go: `client.Beta.Messages`; java, rust: `client.beta().messages()`; php: `$client->beta->messages`), the SDK enables Resumable Messages, sends the beta header, and returns the output of all the requests as one response. Its stream doesn’t repeat the output from before a pause. The API bills each of those requests. The points to check in [Resume a turn](https://platform.claude.com/docs/en/build-with-claude/resumption#resume-a-turn) apply too, and [SDK helpers](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases#sdk-helpers) lists the rules.

<CodeGroup exclude="shell:cURL, shell:CLI">
  ```python Python
  from anthropic import Anthropic, BetaAutoResumeMiddleware

  client = Anthropic(middleware=[BetaAutoResumeMiddleware(max_resumes=3)])

  with client.beta.messages.stream(
      model="claude-opus-5-6",
      max_tokens=32768,
      messages=[{"role": "user", "content": "Write a 30,000-word guide to SQL indexes."}],
  ) as stream:
      response = stream.get_final_message()

  print(response.stop_details)
  ```

  ```typescript TypeScript
  import { betaAutoResumeMiddleware } from "@anthropic-ai/sdk";

  const client = new Anthropic({
    middleware: [betaAutoResumeMiddleware({ maxResumes: 3 })]
  });

  const stream = client.beta.messages.stream({
    model: "claude-opus-5-6",
    max_tokens: 32768,
    messages: [{ role: "user", content: "Write a 30,000-word guide to SQL indexes." }]
  });

  const response = await stream.finalMessage();
  console.log(response.stop_details);
  ```

  ```csharp C#
  using Anthropic.Helpers;
  using Anthropic.Models.Beta.Messages;
  using Model = Anthropic.Models.Messages.Model;

  AnthropicClient client = new() { Handlers = [new BetaAutoResumeHandler(maxResumes: 3)] };

  var stream = client.Beta.Messages.CreateStreaming(
      new MessageCreateParams
      {
          Model = Model.ClaudeOpus5_6,
          MaxTokens = 32768,
          Messages =
          [
              new BetaUserMessageParam { Content = "Write a 30,000-word guide to SQL indexes." },
          ],
      }
  );

  var response = await stream.Aggregate();
  Console.WriteLine(response.StopDetails);
  ```

  ```go Go
  import (
  	// ...
  	"github.com/anthropics/anthropic-sdk-go/v2/lib/betaresumption"
  )

  func main() {
  	client := anthropic.NewClient(betaresumption.WithResumes(3))
  	ctx := context.Background()

  	stream := client.Beta.Messages.NewStreaming(ctx, anthropic.BetaMessageNewParams{
  		Model:     anthropic.ModelClaudeOpus5_6,
  		MaxTokens: 32768,
  		Messages: []anthropic.BetaMessageParam{
  			anthropic.NewBetaUserMessage(anthropic.NewBetaTextBlock("Write a 30,000-word guide to SQL indexes.")),
  		},
  	})

  	response := anthropic.BetaMessage{}
  	for stream.Next() {
  		if err := response.Accumulate(stream.Current()); err != nil {
  			log.Fatal(err)
  		}
  	}
  	if err := stream.Err(); err != nil {
  		log.Fatal(err)
  	}

  	fmt.Println(response.StopDetails.RawJSON())
  }
  ```

  ```java Java
  import com.anthropic.helpers.BetaAutoResumeInterceptor;
  import com.anthropic.helpers.BetaMessageAccumulator;
  import com.anthropic.models.beta.messages.MessageCreateParams;

  void main() {
      var client = AnthropicOkHttpClient.builder()
          .fromEnv()
          .addInterceptor(BetaAutoResumeInterceptor.builder().maxResumes(3).build())
          .build();

      var request = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_6)
          .maxTokens(32768)
          .addUserMessage("Write a 30,000-word guide to SQL indexes.")
          .build();

      var accumulator = BetaMessageAccumulator.create();
      try (var stream = client.beta().messages().createStreaming(request)) {
          stream.stream().forEach(accumulator::accumulate);
      }

      accumulator.message().stopDetails().ifPresent(IO::println);
  }
  ```

  ```php PHP
  use Anthropic\Lib\Middleware\BetaAutoResumeMiddleware;
  use Anthropic\Lib\Streaming\MessageAccumulator;

  $client = new Client(
      requestOptions: ['middleware' => [new BetaAutoResumeMiddleware(maxResumes: 3)]],
  );

  $stream = $client->beta->messages->createStream(
      maxTokens: 32768,
      messages: [['role' => 'user', 'content' => 'Write a 30,000-word guide to SQL indexes.']],
      model: Model::CLAUDE_OPUS_5_6,
  );

  $accumulator = MessageAccumulator::forBetaMessages();
  foreach ($stream as $event) {
      $accumulator->accumulate($event);
  }

  echo json_encode($accumulator->message()->stopDetails), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new(
    middleware: [Anthropic::BetaAutoResumeMiddleware.new(max_resumes: 3)]
  )

  response = client.beta.messages.stream(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 32768,
    messages: [{ role: "user", content: "Write a 30,000-word guide to SQL indexes." }]
  ).accumulated_message

  puts response.stop_details
  ```

  ```rust Rust
  use anthropic::types::beta::messages::{BetaMessageParam, MessageCreateParams};
  use anthropic::types::messages::Model;

  let client = anthropic::ClientBuilder::from_env()
      .beta_max_resumes(3)
      .build()?;

  let question = BetaMessageParam::user("Write a 30,000-word guide to SQL indexes.");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(32_768)
      .add_message(question)
      .build();

  let call = client.beta().messages().create_stream(params);
  let response = call.accumulate().await?.final_message().await?;
  println!("{:?}", response.stop_details);
  ```
</CodeGroup>

The response can be unfinished if the turn reaches your limit or gets no token. Check it as [Handle the last response](https://platform.claude.com/docs/en/build-with-claude/resumption#handle-the-last-response) describes.

## Resume a turn

Without automatic resuming, send a request that enables Resumable Messages, then send back the token of each paused response until the turn ends. Check these points first, even if the SDK resumes for you:

* **Credentials:** On the Claude API, sign in with the CLI, as [Interactive sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication#interactive-login) describes. The requests on this page [take their access token from that sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/scripting#authenticate-curl-requests-with-cli-credentials). [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication) lists other credentials.
* **Cloud platforms:** On a cloud platform, use that platform’s credentials, and read [Cloud platforms](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#cloud-platforms) first. Some of its rules prevent a lost token or a higher cost.
* **SDK:** The SDK can [resume automatically](https://platform.claude.com/docs/en/build-with-claude/resumption#resume-automatically). If you use the SDK, read [SDK helpers](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases#sdk-helpers) first. Some helpers don’t work with Resumable Messages.
* **Client timeout:** If your client limits the time of a whole request, set that timeout to the [server timeout](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#server-timeout) or higher, so that it waits for the response.

### Send the first request

Send the `resumption-2026-10-08` [beta header](https://platform.claude.com/docs/en/api/beta-headers) and `"resumption": {"type": "enabled"}`, with no token. Stream each request, as you do other [long requests](https://platform.claude.com/docs/en/api/errors#long-requests). Build each response from its [stream events](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#stream-events), and leave a block out of `content` if it closes with `incomplete: true`. With the SDK, read the [final message](https://platform.claude.com/docs/en/build-with-claude/streaming#get-the-final-message-without-handling-events) instead. It has the same fields as a response without streaming.

<CodeGroup>
  ```bash cURL
  # The API returns the stream events. The token is in the message_delta event.
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: resumption-2026-10-08" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 32768,
      "stream": true,
      "messages": [
        {"role": "user", "content": "Write a 30,000-word guide to SQL indexes."}
      ],
      "resumption": {"type": "enabled"}
    }'
  ```

  ```bash CLI
  # The CLI prints the stream events. The token is in the message_delta event.
  ant beta:messages create \
    --beta resumption-2026-10-08 \
    --stream \
    --model claude-opus-5-6 \
    --max-tokens 32768 \
    --message '{role: user, content: "Write a 30,000-word guide to SQL indexes."}' \
    --resumption '{type: enabled}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  with client.beta.messages.stream(
      model="claude-opus-5-6",
      max_tokens=32768,
      messages=[{"role": "user", "content": "Write a 30,000-word guide to SQL indexes."}],
      resumption={"type": "enabled"},
      betas=["resumption-2026-10-08"],
  ) as stream:
      response = stream.get_final_message()

  print(response.stop_details)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const stream = client.beta.messages.stream({
    model: "claude-opus-5-6",
    max_tokens: 32768,
    messages: [{ role: "user", content: "Write a 30,000-word guide to SQL indexes." }],
    resumption: { type: "enabled" },
    betas: ["resumption-2026-10-08"]
  });

  const response = await stream.finalMessage();
  console.log(response.stop_details);
  ```

  ```csharp C#
  using Anthropic.Models.Beta;
  using Anthropic.Models.Beta.Messages;
  using Model = Anthropic.Models.Messages.Model;

  AnthropicClient client = new();

  var stream = client.Beta.Messages.CreateStreaming(
      new MessageCreateParams
      {
          Model = Model.ClaudeOpus5_6,
          MaxTokens = 32768,
          Messages =
          [
              new BetaUserMessageParam { Content = "Write a 30,000-word guide to SQL indexes." },
          ],
          Resumption = new BetaResumptionEnabled(),
          Betas = [AnthropicBeta.Resumption2026_10_08],
      }
  );

  var response = await stream.Aggregate();
  Console.WriteLine(response.StopDetails);
  ```

  ```go Go
  client := anthropic.NewClient()
  ctx := context.Background()

  stream := client.Beta.Messages.NewStreaming(ctx, anthropic.BetaMessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 32768,
  	Messages: []anthropic.BetaMessageParam{
  		anthropic.NewBetaUserMessage(anthropic.NewBetaTextBlock("Write a 30,000-word guide to SQL indexes.")),
  	},
  	Resumption: anthropic.BetaResumptionParamUnion{
  		OfEnabled: &anthropic.BetaResumptionEnabledParam{},
  	},
  	Betas: []anthropic.AnthropicBeta{anthropic.AnthropicBetaResumption2026_10_08},
  })

  response := anthropic.BetaMessage{}
  for stream.Next() {
  	if err := response.Accumulate(stream.Current()); err != nil {
  		log.Fatal(err)
  	}
  }
  if err := stream.Err(); err != nil {
  	log.Fatal(err)
  }

  fmt.Println(response.StopDetails.RawJSON())
  ```

  ```java Java
  import com.anthropic.helpers.BetaMessageAccumulator;
  import com.anthropic.models.beta.AnthropicBeta;
  import com.anthropic.models.beta.messages.BetaResumptionEnabled;
  import com.anthropic.models.beta.messages.MessageCreateParams;

  void main() {
      var client = AnthropicOkHttpClient.fromEnv();

      var request = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_6)
          .maxTokens(32768)
          .addUserMessage("Write a 30,000-word guide to SQL indexes.")
          .resumption(BetaResumptionEnabled.builder().build())
          .addBeta(AnthropicBeta.RESUMPTION_2026_10_08)
          .build();

      var accumulator = BetaMessageAccumulator.create();
      try (var stream = client.beta().messages().createStreaming(request)) {
          stream.stream().forEach(accumulator::accumulate);
      }

      accumulator.message().stopDetails().ifPresent(IO::println);
  }
  ```

  ```php PHP
  use Anthropic\Beta\AnthropicBeta;
  use Anthropic\Beta\Messages\BetaResumptionEnabled;
  use Anthropic\Lib\Streaming\MessageAccumulator;

  $client = new Client();

  $stream = $client->beta->messages->createStream(
      maxTokens: 32768,
      messages: [['role' => 'user', 'content' => 'Write a 30,000-word guide to SQL indexes.']],
      model: Model::CLAUDE_OPUS_5_6,
      resumption: BetaResumptionEnabled::with(),
      betas: [AnthropicBeta::RESUMPTION_2026_10_08],
  );

  $accumulator = MessageAccumulator::forBetaMessages();
  foreach ($stream as $event) {
      $accumulator->accumulate($event);
  }

  echo json_encode($accumulator->message()->stopDetails), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  response = client.beta.messages.stream(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 32768,
    messages: [{ role: "user", content: "Write a 30,000-word guide to SQL indexes." }],
    resumption: { type: :enabled },
    betas: [Anthropic::AnthropicBeta::RESUMPTION_2026_10_08]
  ).accumulated_message

  puts response.stop_details
  ```

  ```rust Rust
  use anthropic::types::beta::AnthropicBeta;
  use anthropic::types::beta::messages::{
      BetaMessageParam, BetaResumptionParam, MessageCreateParams,
  };
  use anthropic::types::messages::Model;

  let client = anthropic::Client::from_env()?;

  let question = BetaMessageParam::user("Write a 30,000-word guide to SQL indexes.");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(32_768)
      .add_message(question)
      .resumption(BetaResumptionParam::enabled())
      .add_beta(AnthropicBeta::Resumption2026_10_08)
      .build();

  let call = client.beta().messages().create_stream(params);
  let response = call.accumulate().await?.final_message().await?;
  println!("{:?}", response.stop_details);
  ```
</CodeGroup>

In this example, the response completes a [`thinking` block](https://platform.claude.com/docs/en/build-with-claude/thinking), then reaches `max_tokens` inside a `text` block. Without streaming, the response looks like this:

```json Paused response
{
  "id": "msg_01XFDUDYJgAACzvnptvVoYEL",
  "type": "message",
  "role": "assistant",
  "content": [{ "type": "thinking", "thinking": "", "signature": "EqQBCgIYAhIM..." }],
  "incomplete_content": [{ "type": "incomplete_text", "text": "An ind", "citations": null }],
  "stop_reason": "max_tokens",
  "stop_details": {
    "type": "max_tokens",
    "resumption": { "type": "available", "token": "Er0BCkYIBxgC..." }
  }
}
```

`content` holds the complete blocks, and `stop_details.resumption` holds the token. `incomplete_content` is for information only, so don’t send its items back in `messages`. [Response fields](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#response-fields) describes each field.

### Send the token back

The API bills each request that it serves, retries included, so [set a budget for the turn](https://platform.claude.com/docs/en/build-with-claude/resumption-pricing#controlling-spend). While `stop_details.resumption` has the type `available`, repeat these steps:

1. Add the response’s `content` to one `assistant` message at the end of `messages`. Use the same message for every response of the turn. If no block of the paused turn is complete, leave `messages` as it is. Send a complete `tool_use` block back without a `tool_result`, as [Client tools](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases#client-tools) describes.
2. Set `resumption.token` to the token of that response. If a response returned a `container`, [send the container ID](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases#server-tools) too.
3. Send the request again. Change only the [fields that can change](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#fields-that-can-change).

If the request fails, see [Resumable Messages troubleshooting](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting). A retry can run server tools again.

This example resumes the turn once. To resume again, add the new blocks to the same `assistant` message and use the new token. Where the example shows blocks and a token, use those of your paused response:

<CodeGroup>
  ```bash cURL
  # The API returns the stream events. The token is in the message_delta event.
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: resumption-2026-10-08" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 32768,
      "stream": true,
      "messages": [
        {"role": "user", "content": "Write a 30,000-word guide to SQL indexes."},
        {
          "role": "assistant",
          "content": [
            {"type": "thinking", "thinking": "", "signature": "EqQBCgIYAhIM..."}
          ]
        }
      ],
      "resumption": {"type": "enabled", "token": "Er0BCkYIBxgC..."}
    }'
  ```

  ```bash CLI
  # The CLI prints the stream events. The token is in the message_delta event.
  ant beta:messages create --beta resumption-2026-10-08 --stream <<'YAML'
  model: claude-opus-5-6
  max_tokens: 32768
  messages:
    - role: user
      content: Write a 30,000-word guide to SQL indexes.
    - role: assistant
      content:
        - type: thinking
          thinking: ""
          signature: EqQBCgIYAhIM...
  resumption:
    type: enabled
    token: Er0BCkYIBxgC...
  YAML
  ```

  ```python Python
  from anthropic.types.beta import BetaMessageParam

  client = anthropic.Anthropic()

  messages: list[BetaMessageParam] = [
      {"role": "user", "content": "Write a 30,000-word guide to SQL indexes."}
  ]

  with client.beta.messages.stream(
      model="claude-opus-5-6",
      max_tokens=32768,
      messages=messages,
      resumption={"type": "enabled"},
      betas=["resumption-2026-10-08"],
  ) as stream:
      paused = stream.get_final_message()

  resumption = None
  if details := paused.stop_details:
      match details.type:
          case "max_tokens" | "server_timeout" | "pause_turn":
              resumption = details.resumption

  if resumption and resumption.type == "available":
      # Add the complete blocks, if any
      if paused.content:
          messages.append({"role": "assistant", "content": paused.content})

      # Send the same request with the token
      with client.beta.messages.stream(
          model="claude-opus-5-6",
          max_tokens=32768,
          messages=messages,
          resumption={"type": "enabled", "token": resumption.token},
          betas=["resumption-2026-10-08"],
      ) as stream:
          resumed = stream.get_final_message()
      print(resumed.stop_details)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const request: Anthropic.Beta.MessageCreateParams = {
    model: "claude-opus-5-6",
    max_tokens: 32768,
    messages: [{ role: "user", content: "Write a 30,000-word guide to SQL indexes." }],
    resumption: { type: "enabled" },
    betas: ["resumption-2026-10-08"]
  };

  const paused = await client.beta.messages.stream(request).finalMessage();

  let token: string | undefined;
  switch (paused.stop_details?.type) {
    case "max_tokens":
    case "server_timeout":
    case "pause_turn":
      if (paused.stop_details.resumption?.type === "available") {
        token = paused.stop_details.resumption.token;
      }
  }

  if (token) {
    // Add the complete blocks, if any
    if (paused.content.length > 0) {
      request.messages.push({ role: "assistant", content: paused.content });
    }

    // Send the same request with the token
    const resumed = await client.beta.messages
      .stream({ ...request, resumption: { type: "enabled", token } })
      .finalMessage();
    console.log(resumed.stop_details);
  }
  ```

  ```csharp C#
  using Anthropic.Models.Beta;
  using Anthropic.Models.Beta.Messages;
  using Model = Anthropic.Models.Messages.Model;

  AnthropicClient client = new();

  var request = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 32768,
      Messages =
      [
          new BetaUserMessageParam { Content = "Write a 30,000-word guide to SQL indexes." },
      ],
      Resumption = new BetaResumptionEnabled(),
      Betas = [AnthropicBeta.Resumption2026_10_08],
  };

  var paused = await client.Beta.Messages.CreateStreaming(request).Aggregate();

  var resumption = paused.StopDetails?.Value switch
  {
      BetaMaxTokensStopDetails details => details.Resumption,
      BetaServerTimeoutStopDetails details => details.Resumption,
      BetaPauseStopDetails details => details.Resumption,
      _ => null,
  };

  if (resumption?.Value is BetaResumptionAvailable available)
  {
      // Add the complete blocks, if any
      List<BetaMessageParam> messages = [.. request.Messages];
      if (paused.Content.Count > 0)
      {
          messages.Add(
              new BetaAssistantMessageParam
              {
                  Content = paused.Content
                      .Select(block => new BetaContentBlockParam(block.Json))
                      .ToList(),
              }
          );
      }

      // Send the same request with the token
      var stream = client.Beta.Messages.CreateStreaming(
          request with
          {
              Messages = messages,
              Resumption = new BetaResumptionEnabled { Token = available.Token },
          }
      );
      var resumed = await stream.Aggregate();
      Console.WriteLine(resumed.StopDetails);
  }
  ```

  ```go Go
  func streamMessage(ctx context.Context, client anthropic.Client, request anthropic.BetaMessageNewParams) anthropic.BetaMessage {
  	stream := client.Beta.Messages.NewStreaming(ctx, request)
  	message := anthropic.BetaMessage{}
  	for stream.Next() {
  		if err := message.Accumulate(stream.Current()); err != nil {
  			log.Fatal(err)
  		}
  	}
  	if err := stream.Err(); err != nil {
  		log.Fatal(err)
  	}
  	return message
  }

  func main() {
  	client := anthropic.NewClient()
  	ctx := context.Background()

  	request := anthropic.BetaMessageNewParams{
  		Model:     anthropic.ModelClaudeOpus5_6,
  		MaxTokens: 32768,
  		Messages: []anthropic.BetaMessageParam{
  			anthropic.NewBetaUserMessage(anthropic.NewBetaTextBlock("Write a 30,000-word guide to SQL indexes.")),
  		},
  		Resumption: anthropic.BetaResumptionParamUnion{
  			OfEnabled: &anthropic.BetaResumptionEnabledParam{},
  		},
  		Betas: []anthropic.AnthropicBeta{anthropic.AnthropicBetaResumption2026_10_08},
  	}

  	paused := streamMessage(ctx, client, request)

  	var resumption anthropic.BetaStopDetailsResumptionUnion
  	switch details := paused.StopDetails.AsAny().(type) {
  	case anthropic.BetaMaxTokensStopDetails:
  		resumption = details.Resumption
  	case anthropic.BetaServerTimeoutStopDetails:
  		resumption = details.Resumption
  	case anthropic.BetaPauseStopDetails:
  		resumption = details.Resumption
  	}

  	if available, ok := resumption.AsAny().(anthropic.BetaResumptionAvailable); ok {
  		// Add the complete blocks, if any
  		if len(paused.Content) > 0 {
  			request.Messages = append(request.Messages, paused.ToParam())
  		}

  		// Send the same request with the token
  		request.Resumption.OfEnabled.Token = anthropic.String(available.Token)
  		resumed := streamMessage(ctx, client, request)
  		fmt.Println(resumed.StopDetails.RawJSON())
  	}
  }
  ```

  ```java Java
  import com.anthropic.client.AnthropicClient;
  import com.anthropic.helpers.BetaMessageAccumulator;
  import com.anthropic.models.beta.AnthropicBeta;
  import com.anthropic.models.beta.messages.BetaMessage;
  import com.anthropic.models.beta.messages.BetaResumptionEnabled;
  import com.anthropic.models.beta.messages.BetaStopDetailsResumption;
  import com.anthropic.models.beta.messages.MessageCreateParams;

  BetaMessage streamMessage(AnthropicClient client, MessageCreateParams request) {
      var accumulator = BetaMessageAccumulator.create();
      try (var stream = client.beta().messages().createStreaming(request)) {
          stream.stream().forEach(accumulator::accumulate);
      }
      return accumulator.message();
  }

  void main() {
      var client = AnthropicOkHttpClient.fromEnv();

      var request = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_6)
          .maxTokens(32768)
          .addUserMessage("Write a 30,000-word guide to SQL indexes.")
          .resumption(BetaResumptionEnabled.builder().build())
          .addBeta(AnthropicBeta.RESUMPTION_2026_10_08)
          .build();

      var paused = streamMessage(client, request);

      paused.stopDetails()
          .map(details -> switch (details.type().value()) {
              case MAX_TOKENS -> details.asMaxTokens().resumption();
              case SERVER_TIMEOUT -> details.asServerTimeout().resumption();
              case PAUSE_TURN -> details.asPauseTurn().resumption();
              default -> null;
          })
          .flatMap(BetaStopDetailsResumption::available)
          .ifPresent(available -> {
              // Add the complete blocks, if any
              var resumingRequest = request.toBuilder();
              if (!paused.content().isEmpty()) {
                  resumingRequest.addMessage(paused);
              }

              // Send the same request with the token
              resumingRequest.resumption(BetaResumptionEnabled.builder()
                  .token(available.token())
                  .build());
              var resumed = streamMessage(client, resumingRequest.build());
              resumed.stopDetails().ifPresent(IO::println);
          });
  }
  ```

  ```php PHP
  use Anthropic\Beta\AnthropicBeta;
  use Anthropic\Beta\Messages\BetaMaxTokensStopDetails;
  use Anthropic\Beta\Messages\BetaMessage;
  use Anthropic\Beta\Messages\BetaPauseStopDetails;
  use Anthropic\Beta\Messages\BetaResumptionAvailable;
  use Anthropic\Beta\Messages\BetaResumptionEnabled;
  use Anthropic\Beta\Messages\BetaServerTimeoutStopDetails;
  use Anthropic\Lib\Streaming\MessageAccumulator;

  function finalMessage(iterable $stream): BetaMessage
  {
      $accumulator = MessageAccumulator::forBetaMessages();
      foreach ($stream as $event) {
          $accumulator->accumulate($event);
      }

      return $accumulator->message();
  }

  $client = new Client();

  $messages = [['role' => 'user', 'content' => 'Write a 30,000-word guide to SQL indexes.']];

  $paused = finalMessage($client->beta->messages->createStream(
      maxTokens: 32768,
      messages: $messages,
      model: Model::CLAUDE_OPUS_5_6,
      resumption: BetaResumptionEnabled::with(),
      betas: [AnthropicBeta::RESUMPTION_2026_10_08],
  ));

  $details = $paused->stopDetails;
  $resumption = match (true) {
      $details instanceof BetaMaxTokensStopDetails,
      $details instanceof BetaServerTimeoutStopDetails,
      $details instanceof BetaPauseStopDetails => $details->resumption ?? null,
      default => null,
  };

  if ($resumption instanceof BetaResumptionAvailable) {
      // Add the complete blocks, if any
      if ($paused->content !== []) {
          $messages[] = ['role' => 'assistant', 'content' => $paused->content];
      }

      // Send the same request with the token
      $resumed = finalMessage($client->beta->messages->createStream(
          maxTokens: 32768,
          messages: $messages,
          model: Model::CLAUDE_OPUS_5_6,
          resumption: BetaResumptionEnabled::with(token: $resumption->token),
          betas: [AnthropicBeta::RESUMPTION_2026_10_08],
      ));
      echo json_encode($resumed->stopDetails), PHP_EOL;
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  request = {
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 32768,
    messages: [{ role: "user", content: "Write a 30,000-word guide to SQL indexes." }],
    resumption: { type: :enabled },
    betas: [Anthropic::AnthropicBeta::RESUMPTION_2026_10_08]
  }

  paused = client.beta.messages.stream(**request).accumulated_message

  resumption =
    case (details = paused.stop_details)
    when Anthropic::Beta::BetaMaxTokensStopDetails,
         Anthropic::Beta::BetaServerTimeoutStopDetails,
         Anthropic::Beta::BetaPauseStopDetails
      details.resumption
    end

  if resumption.is_a?(Anthropic::Beta::BetaResumptionAvailable)
    # Add the complete blocks, if any
    unless paused.content.empty?
      request[:messages] << { role: "assistant", content: paused.content }
    end

    # Send the same request with the token
    resumed = client.beta.messages.stream(
      **request,
      resumption: { type: :enabled, token: resumption.token }
    ).accumulated_message
    puts resumed.stop_details
  end
  ```

  ```rust Rust
  use anthropic::types::beta::AnthropicBeta;
  use anthropic::types::beta::messages::{
      BetaMessageParam, BetaResumptionEnabled, BetaResumptionParam, BetaStopDetails,
      BetaStopDetailsResumption, MessageCreateParams,
  };
  use anthropic::types::messages::Model;

  let client = anthropic::Client::from_env()?;

  let question = BetaMessageParam::user("Write a 30,000-word guide to SQL indexes.");
  let mut params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(32_768)
      .add_message(question)
      .resumption(BetaResumptionParam::enabled())
      .add_beta(AnthropicBeta::Resumption2026_10_08)
      .build();

  let call = client.beta().messages().create_stream(&params);
  let paused = call.accumulate().await?.final_message().await?;

  let resumption = match &paused.stop_details {
      Some(BetaStopDetails::MaxTokens(details)) => Some(&details.resumption),
      Some(BetaStopDetails::ServerTimeout(details)) => Some(&details.resumption),
      Some(BetaStopDetails::PauseTurn(details)) => Some(&details.resumption),
      _ => None,
  };

  if let Some(BetaStopDetailsResumption::Available(available)) = resumption {
      // Add the complete blocks, if any
      if !paused.content.is_empty() {
          params = params.add_message(paused.clone());
      }

      // Send the same request with the token
      let params = params.resumption(BetaResumptionEnabled::new().token(&available.token));
      let call = client.beta().messages().create_stream(params);
      let resumed = call.accumulate().await?.final_message().await?;
      println!("{:?}", resumed.stop_details);
  }
  ```
</CodeGroup>

When a block completes, it arrives in `content` with all of its output from every request. You never join two parts of a block.

## Handle the last response

Stop when `stop_details` has no `available` token. At a stop such as `end_turn` or `tool_use`, it has no `resumption` field at all.

Then, check `stop_reason`. At `tool_use`, `refusal`, `model_context_window_exceeded`, `max_tokens`, `server_timeout`, or `pause_turn`, follow [Stop reasons](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#stop-reasons). Don’t run the tool calls of a refused response.

With a value such as `end_turn`, the turn ends. Add this response’s `content` to the same `assistant` message, and send the next `user` message with no token. In the rare case of [`schema_enforcement_failed`](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#schema-enforcement-failed), discard the response instead, and don’t run its tool calls.

If the response stops inside a block, `content` leaves that block out and can be empty. Unless the stop is a `refusal`, you can show that output. Read it from [`incomplete_content`](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#response-fields), or from the [stream events](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#stream-events) of the block.

## Show a resumed stream

In your display only, skip output that you already showed. The stream of a resuming request sends the incomplete block again from its start and marks that output with `replayed: true`. Build the block itself from every delta, as [Stream events](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#stream-events) shows.

## Best practices

* **Set a limit for the turn:** A turn can pause many times, so stop at [your own limit](https://platform.claude.com/docs/en/build-with-claude/resumption-pricing#controlling-spend).
* **Keep what a later request needs:** To resume later, keep the request, the complete blocks, the latest `container` ID if there is one, and the last token, which [expires after 24 hours](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#token-lifetime-scope-and-size). Keep any incomplete text too, in case you have to [continue without a token](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#the-response-has-no-token).
* **Pause sooner when you need to:** Shorten the [server timeout](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#server-timeout) if a request can’t run for 60 minutes.

## Considerations

* **Cost:** Each resuming request counts the earlier output as input, as [Resumable Messages pricing](https://platform.claude.com/docs/en/build-with-claude/resumption-pricing) describes.
* **Stops with no token:** Some requests, such as those with a strict tool or an output format, [pause at fewer points](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#stops-with-no-token).
* **Other features:** [Resumable Messages with other features](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases) has the rules for tools, message threads, and the Message Batches API. [Refusals and fallback with Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals) has the rules for a refusal and for server-side fallback.

## More on Resumable Messages

<CardGroup cols={2}>
  <Card title="Resumable Messages pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/resumption-pricing">
    See how the requests of a turn are billed.
  </Card>

  <Card title="Resumable Messages troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting">
    Continue a turn that has no token, or fix a request that fails.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Resumable Messages requests and limits" icon="settings" href="https://platform.claude.com/docs/en/build-with-claude/resumption-requests">
    Fields that can change, token lifetime and size, and stops with no token.
  </Card>

  <Card title="Resumable Messages responses and streams" icon="code" href="https://platform.claude.com/docs/en/build-with-claude/resumption-responses">
    Response fields, stop reasons, and stream events.
  </Card>

  <Card title="Resumable Messages with other features" icon="link" href="https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases">
    Rules for the SDK, tools, message threads, and the Message Batches API.
  </Card>

  <Card title="Refusals and fallback with Resumable Messages" icon="shield" href="https://platform.claude.com/docs/en/build-with-claude/resumption-refusals">
    How another model takes over a refused turn.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="Streaming messages" icon="lightning" href="https://platform.claude.com/docs/en/build-with-claude/streaming">
    Read every event type of a stream.
  </Card>

  <Card title="Handling stop reasons" icon="list" href="https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons">
    Handle each reason that a response stops.
  </Card>
</CardGroup>

## Availability

Resumable Messages are in beta on select models.

### API support

On the Claude API, Claude Opus 4.8 and Claude 5 and later models support Resumable Messages. Earlier models accept the request, but they [can pause only directly after a server tool call or result](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#stops-with-no-token). A cloud platform might support fewer models.

#### Claude API, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry (hosted on Anthropic)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Mythos 5](https://platform.claude.com/docs/en/models/mythos-5/overview), [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Opus 4.8](https://platform.claude.com/docs/en/models/opus-4-8/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), [Claude Sonnet 5](https://platform.claude.com/docs/en/models/sonnet-5/overview), [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview) |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Sonnet 5.5, Claude Sonnet 5, Claude Haiku 5.5 |

1. Not available in AWS GovCloud.

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Sonnet 5.5, Claude Sonnet 5, Claude Haiku 5.5 |

1. Through InvokeModel only (not Converse). Not available in AWS GovCloud.

#### [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Haiku 5.5 |

#### [Microsoft Foundry (hosted on Azure)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Haiku 5.5 |

### Required beta headers

[Beta headers overview](https://platform.claude.com/docs/en/api/beta-headers)

Beta headers allow you to access experimental features and new model capabilities before they become part of the standard API.

* `resumption-2026-10-08`

### Data handling

Resumable Messages are eligible for [zero data retention (ZDR)](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention). A model’s own [data retention requirements](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) still apply. Under ZDR, a pause adds no retention, because you hold the token. The token is opaque, and its holder can’t read the output in it. Message threads and Message Batches aren’t eligible for ZDR, with or without Resumable Messages.
