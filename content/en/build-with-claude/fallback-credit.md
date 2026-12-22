---
title: Fallback credit
url: https://platform.claude.com/docs/en/build-with-claude/fallback-credit
description: Retry a refused request on another model without paying to cache the conversation twice.
featureMetadata:
  status: beta
  betaHeader: fallback-credit-2026-07-01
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
    Amazon Bedrock:
      availability: beta
      note: On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).
    Amazon Bedrock (bedrock-runtime):
      availability: beta
      note: On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed):
      availability: beta
      note: On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).
    Microsoft Foundry: beta
---

> **Fallback credit is in beta:** Send the `fallback-credit-2026-07-01` beta on the first request and on the retry.

Let Claude Code add this to your project

```text
/claude-api redeem fallback credit in this project's refusal retries, as https://platform.claude.com/docs/en/build-with-claude/fallback-credit describes
```

Fallback credit lowers the cost of retrying a refused request on another model. The refusal returns a token, and a retry that sends it is billed as if the conversation had been on that model from the start. The token can also let the second model finish a partial answer.

## When to use fallback credit

Use fallback credit when you:

* Write your own retry after a refusal
* Cache long conversations or system prompts
* Want the second model to continue an answer instead of starting over

Use [server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) or [client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) when you don’t need custom logic. Both apply the credit for you. [Resume on another model](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#retry-on-another-model) when your requests use Resumable Messages. Its token gives the same credit.

Fallback credit is available only on the Messages API. With Managed Agents, handle the refused turn as [Refusals and fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#managed-agents) describes.

## What fallback credit does

Each model has its own prompt cache. A retry on another model writes the conversation to that model’s cache, and writes cost more than reads. With the token, the part that the first model read from its cache is billed at the read price.

Suppose 100,000 tokens were cached, and the fallback model’s input price is $5 USD per million tokens. Caching them again costs $0.625 USD without the token and $0.05 USD with it. The refusal and the retry’s other tokens are billed as usual.

See [Availability](https://platform.claude.com/docs/en/build-with-claude/fallback-credit#feature-availability) for the supported models.

## Basic usage

Send the beta on both requests. On a refusal, send the same request to a [permitted fallback model](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models) within 5 minutes, with the token from `stop_details`. The token is `null` when there’s nothing to credit, and the retry then goes without it.

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    This example needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This example needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  client = anthropic.Anthropic()
  messages: list[BetaMessageParam] = [
      {"role": "user", "content": "How do I prevent buffer overflows in C?"}
  ]


  def send(
      model: str, messages: list[BetaMessageParam], token: str | None = None
  ) -> BetaMessage:
      return client.beta.messages.create(
          model=model,
          max_tokens=1024,
          cache_control={"type": "ephemeral"},
          messages=messages,
          fallback_credit_token=token or anthropic.omit,
          betas=["fallback-credit-2026-07-01"],
      )


  response = send("claude-opus-5-5", messages)
  details = response.stop_details
  if details and details.type == "refusal":
      token = details.fallback_credit_token
      response = send("claude-opus-4-8", messages, token)
  print(response.model)
  ```

  ```typescript TypeScript
  const client = new Anthropic();
  const request: Anthropic.Beta.MessageCreateParamsNonStreaming = {
    model: "claude-opus-5-5",
    max_tokens: 1024,
    cache_control: { type: "ephemeral" },
    messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }],
    betas: ["fallback-credit-2026-07-01"]
  };

  let response = await client.beta.messages.create(request);
  const details = response.stop_details;
  if (details?.type === "refusal") {
    response = await client.beta.messages.create({
      ...request,
      model: "claude-opus-4-8",
      fallback_credit_token: details.fallback_credit_token ?? undefined
    });
  }
  console.log(response.model);
  ```

  ```csharp C#
  AnthropicClient client = new();
  MessageCreateParams request = new()
  {
      Model = Model.ClaudeOpus5_5,
      MaxTokens = 1024,
      CacheControl = new BetaCacheControlEphemeral(),
      Messages =
      [
          new BetaUserMessageParam
          {
              Content = "How do I prevent buffer overflows in C?",
          },
      ],
      Betas = [AnthropicBeta.FallbackCredit2026_07_01],
  };

  var response = await client.Beta.Messages.Create(request);
  if (response.StopDetails is { } stop && stop.TryPickRefusal(out var details))
  {
      var retry = request with { Model = Model.ClaudeOpus4_8 };
      if (details.FallbackCreditToken is string token)
          retry = retry with { FallbackCreditToken = token };
      response = await client.Beta.Messages.Create(retry);
  }
  Console.WriteLine(response.Model.Raw());
  ```

  ```go Go
  ctx := context.Background()
  client := anthropic.NewClient()
  request := anthropic.BetaMessageNewParams{
  	Model:        anthropic.ModelClaudeOpus5_5,
  	MaxTokens:    1024,
  	CacheControl: anthropic.NewBetaCacheControlEphemeralParam(),
  	Messages: []anthropic.BetaMessageParam{
  		anthropic.NewBetaUserMessage(
  			anthropic.NewBetaTextBlock(
  				"How do I prevent buffer overflows in C?",
  			),
  		),
  	},
  	Betas: []anthropic.AnthropicBeta{
  		anthropic.AnthropicBetaFallbackCredit2026_07_01,
  	},
  }

  response, err := client.Beta.Messages.New(ctx, request)
  if err != nil {
  	log.Fatal(err)
  }
  if response.StopReason == anthropic.BetaStopReasonRefusal {
  	details := response.StopDetails
  	retry := request
  	retry.Model = anthropic.ModelClaudeOpus4_8
  	if token := details.FallbackCreditToken; token != "" {
  		retry.FallbackCreditToken.OfString = anthropic.String(token)
  	}
  	if response, err = client.Beta.Messages.New(ctx, retry); err != nil {
  		log.Fatal(err)
  	}
  }
  fmt.Println(response.Model)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();
  MessageCreateParams request = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_5)
      .maxTokens(1024)
      .cacheControl(BetaCacheControlEphemeral.builder().build())
      .addUserMessage("How do I prevent buffer overflows in C?")
      .addBeta(AnthropicBeta.FALLBACK_CREDIT_2026_07_01)
      .build();

  BetaMessage response = client.beta().messages().create(request);
  if (response.stopDetails().flatMap(BetaStopDetails::refusal).orElse(null)
          instanceof BetaRefusalStopDetails details) {
      MessageCreateParams.Builder retry = request.toBuilder()
          .model(Model.CLAUDE_OPUS_4_8);
      details.fallbackCreditToken().ifPresent(retry::fallbackCreditToken);
      response = client.beta().messages().create(retry.build());
  }
  IO.println(response.model().asString());
  ```

  ```php PHP
  $client = new Client();
  $request = [
      'model' => Model::CLAUDE_OPUS_5_5,
      'maxTokens' => 1024,
      'cacheControl' => ['type' => 'ephemeral'],
      'messages' => [
          [
              'role' => 'user',
              'content' => 'How do I prevent buffer overflows in C?',
          ],
      ],
      'betas' => [AnthropicBeta::FALLBACK_CREDIT_2026_07_01],
  ];

  $response = $client->beta->messages->create(...$request);
  $details = $response->stopDetails;
  if ($details instanceof \Anthropic\Beta\Messages\BetaRefusalStopDetails) {
      $retry = [
          ...$request,
          'model' => Model::CLAUDE_OPUS_4_8,
          'fallbackCreditToken' => $details->fallbackCreditToken,
      ];
      $response = $client->beta->messages->create(...$retry);
  }
  echo $response->model, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new
  request = {
    model: Anthropic::Model::CLAUDE_OPUS_5_5,
    max_tokens: 1024,
    cache_control: {type: :ephemeral},
    messages: [
      {role: "user", content: "How do I prevent buffer overflows in C?"}
    ],
    betas: [Anthropic::AnthropicBeta::FALLBACK_CREDIT_2026_07_01]
  }

  response = client.beta.messages.create(**request)
  details = response.stop_details
  if details.is_a?(Anthropic::Beta::BetaRefusalStopDetails)
    retry_request = request.merge(
      model: Anthropic::Model::CLAUDE_OPUS_4_8,
      fallback_credit_token: details.fallback_credit_token
    ).compact
    response = client.beta.messages.create(**retry_request)
  end
  puts response.model
  ```

  ```rust Rust
  let client = Client::from_env()?;
  let messages = client.beta().messages();
  let question = BetaMessageParam::user("How do I prevent buffer overflows in C?");
  let request = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_5)
      .max_tokens(1024)
      .messages([question])
      .cache_control(BetaCacheControlEphemeral::new())
      .add_beta(AnthropicBeta::FallbackCredit2026_07_01)
      .build();

  let mut response = messages.create(&request).await?;
  if let Some(BetaStopDetails::Refusal(details)) = &response.stop_details {
      let mut retry = request.model(Model::ClaudeOpus4_8);
      if let Some(token) = &details.fallback_credit_token {
          retry = retry.fallback_credit_token(token);
      }
      response = messages.create(retry).await?;
  }
  println!("{}", response.model);
  ```
</CodeGroup>

## Continue a partial response

When `fallback_has_prefill_claim` is `true`, add the refused `content` as one assistant message at the end. The fallback model continues from there, and server tools that already ran don’t run again. Leave out tool calls that have no result, then trim the trailing whitespace.

<CodeGroup exclude="shell">
  ```python Python
  client = anthropic.Anthropic()
  messages: list[BetaMessageParam] = [
      {"role": "user", "content": "How do I prevent buffer overflows in C?"}
  ]


  def send(
      model: str, messages: list[BetaMessageParam], token: str | None = None
  ) -> BetaMessage:
      return client.beta.messages.create(
          model=model,
          max_tokens=1024,
          cache_control={"type": "ephemeral"},
          messages=messages,
          fallback_credit_token=token or anthropic.omit,
          betas=["fallback-credit-2026-07-01"],
      )


  def continuation(content: list[BetaContentBlock]) -> BetaMessageParam:
      blocks = [block for block in content if block.type != "tool_use"]
      if blocks and blocks[-1].type == "text":
          blocks[-1] = blocks[-1].model_copy(update={"text": blocks[-1].text.rstrip()})
      return {"role": "assistant", "content": blocks}


  response = send("claude-opus-5-5", messages)
  details = response.stop_details
  if details and details.type == "refusal":
      token = details.fallback_credit_token
      if details.fallback_has_prefill_claim:
          messages = [*messages, continuation(response.content)]
      response = send("claude-opus-4-8", messages, token)
  print(response.model)
  ```

  ```typescript TypeScript
  const client = new Anthropic();
  const request: Anthropic.Beta.MessageCreateParamsNonStreaming = {
    model: "claude-opus-5-5",
    max_tokens: 1024,
    cache_control: { type: "ephemeral" },
    messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }],
    betas: ["fallback-credit-2026-07-01"]
  };

  function continuation(
    content: Anthropic.Beta.BetaContentBlock[]
  ): Anthropic.Beta.BetaMessageParam {
    const blocks = content.filter((block) => block.type !== "tool_use");
    const last = blocks.at(-1);
    if (last?.type === "text") {
      blocks[blocks.length - 1] = { ...last, text: last.text.trimEnd() };
    }
    return { role: "assistant", content: blocks };
  }

  let response = await client.beta.messages.create(request);
  const details = response.stop_details;
  if (details?.type === "refusal") {
    response = await client.beta.messages.create({
      ...request,
      model: "claude-opus-4-8",
      fallback_credit_token: details.fallback_credit_token ?? undefined,
      messages: details.fallback_has_prefill_claim
        ? [...request.messages, continuation(response.content)]
        : request.messages
    });
  }
  console.log(response.model);
  ```

  ```csharp C#
  AnthropicClient client = new();
  MessageCreateParams request = new()
  {
      Model = Model.ClaudeOpus5_5,
      MaxTokens = 1024,
      CacheControl = new BetaCacheControlEphemeral(),
      Messages =
      [
          new BetaUserMessageParam
          {
              Content = "How do I prevent buffer overflows in C?",
          },
      ],
      Betas = [AnthropicBeta.FallbackCredit2026_07_01],
  };

  static BetaMessageParam Continuation(BetaMessage refused)
  {
      var blocks = JsonArray.Create(refused.RawData["content"])!;
      blocks.RemoveAll(block => (string?)block?["type"] == "tool_use");
      if (blocks is [.., JsonObject last] && (string?)last["type"] == "text")
          last["text"] = ((string)last["text"]!).TrimEnd();
      return new BetaAssistantMessageParam
      {
          Content = new BetaMessageContentParam(
              JsonSerializer.SerializeToElement(blocks)),
      };
  }

  var response = await client.Beta.Messages.Create(request);
  if (response.StopDetails is { } stop && stop.TryPickRefusal(out var details))
  {
      var retry = request with { Model = Model.ClaudeOpus4_8 };
      if (details.FallbackCreditToken is string token)
          retry = retry with { FallbackCreditToken = token };
      if (details.FallbackHasPrefillClaim is true)
          retry = retry with
          {
              Messages = [.. request.Messages, Continuation(response)],
          };
      response = await client.Beta.Messages.Create(retry);
  }
  Console.WriteLine(response.Model.Raw());
  ```

  ```go Go
  func continuation(refused *anthropic.BetaMessage) anthropic.BetaMessageParam {
  	turn := refused.ToParam()
  	blocks := slices.DeleteFunc(turn.OfAssistant.Content,
  		func(block anthropic.BetaContentBlockParamUnion) bool {
  			return block.OfToolUse != nil
  		})
  	if len(blocks) > 0 {
  		if text := blocks[len(blocks)-1].OfText; text != nil {
  			text.Text = strings.TrimRightFunc(text.Text, unicode.IsSpace)
  		}
  	}
  	turn.OfAssistant.Content = blocks
  	return turn
  }

  func main() {
  	ctx := context.Background()
  	client := anthropic.NewClient()
  	request := anthropic.BetaMessageNewParams{
  		Model:        anthropic.ModelClaudeOpus5_5,
  		MaxTokens:    1024,
  		CacheControl: anthropic.NewBetaCacheControlEphemeralParam(),
  		Messages: []anthropic.BetaMessageParam{
  			anthropic.NewBetaUserMessage(
  				anthropic.NewBetaTextBlock(
  					"How do I prevent buffer overflows in C?",
  				),
  			),
  		},
  		Betas: []anthropic.AnthropicBeta{
  			anthropic.AnthropicBetaFallbackCredit2026_07_01,
  		},
  	}

  	response, err := client.Beta.Messages.New(ctx, request)
  	if err != nil {
  		log.Fatal(err)
  	}
  	if response.StopReason == anthropic.BetaStopReasonRefusal {
  		details := response.StopDetails
  		retry := request
  		retry.Model = anthropic.ModelClaudeOpus4_8
  		if token := details.FallbackCreditToken; token != "" {
  			retry.FallbackCreditToken.OfString = anthropic.String(token)
  		}
  		if details.FallbackHasPrefillClaim {
  			retry.Messages = append(
  				slices.Clone(request.Messages),
  				continuation(response),
  			)
  		}
  		if response, err = client.Beta.Messages.New(ctx, retry); err != nil {
  			log.Fatal(err)
  		}
  	}
  	fmt.Println(response.Model)
  }
  ```

  ```java Java
  List<BetaContentBlockParam> continuation(BetaMessage refused) {
      List<BetaContentBlockParam> blocks = new ArrayList<>(
          refused.content().stream()
              .filter(block -> !block.isToolUse())
              .map(BetaContentBlock::toParam)
              .toList());
      if (!blocks.isEmpty() && blocks.getLast().isText()) {
          var last = blocks.removeLast().asText();
          blocks.add(BetaContentBlockParam.ofText(
              last.toBuilder().text(last.text().stripTrailing()).build()));
      }
      return blocks;
  }

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();
      MessageCreateParams request = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_5)
          .maxTokens(1024)
          .cacheControl(BetaCacheControlEphemeral.builder().build())
          .addUserMessage("How do I prevent buffer overflows in C?")
          .addBeta(AnthropicBeta.FALLBACK_CREDIT_2026_07_01)
          .build();

      BetaMessage response = client.beta().messages().create(request);
      if (response.stopDetails().flatMap(BetaStopDetails::refusal).orElse(null)
              instanceof BetaRefusalStopDetails details) {
          MessageCreateParams.Builder retry = request.toBuilder()
              .model(Model.CLAUDE_OPUS_4_8);
          details.fallbackCreditToken().ifPresent(retry::fallbackCreditToken);
          if (details.fallbackHasPrefillClaim().orElse(false)) {
              retry.addAssistantMessageOfContentBlockParams(
                  continuation(response));
          }
          response = client.beta().messages().create(retry.build());
      }
      IO.println(response.model().asString());
  }
  ```

  ```php PHP
  $client = new Client();
  $request = [
      'model' => Model::CLAUDE_OPUS_5_5,
      'maxTokens' => 1024,
      'cacheControl' => ['type' => 'ephemeral'],
      'messages' => [
          [
              'role' => 'user',
              'content' => 'How do I prevent buffer overflows in C?',
          ],
      ],
      'betas' => [AnthropicBeta::FALLBACK_CREDIT_2026_07_01],
  ];
  $continuation = function (BetaMessage $refused): BetaAssistantMessageParam {
      $blocks = array_values(array_filter(
          $refused->content,
          fn ($block) => !$block instanceof \Anthropic\Beta\Messages\BetaToolUseBlock,
      ));
      $last = end($blocks);
      if ($last instanceof \Anthropic\Beta\Messages\BetaTextBlock) {
          $blocks[count($blocks) - 1] = $last->withText(rtrim($last->text));
      }

      return BetaAssistantMessageParam::fromArray(['content' => $blocks]);
  };

  $response = $client->beta->messages->create(...$request);
  $details = $response->stopDetails;
  if ($details instanceof \Anthropic\Beta\Messages\BetaRefusalStopDetails) {
      $retry = [
          ...$request,
          'model' => Model::CLAUDE_OPUS_4_8,
          'fallbackCreditToken' => $details->fallbackCreditToken,
      ];
      if ($details->fallbackHasPrefillClaim) {
          $retry['messages'][] = $continuation($response);
      }
      $response = $client->beta->messages->create(...$retry);
  }
  echo $response->model, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new
  request = {
    model: Anthropic::Model::CLAUDE_OPUS_5_5,
    max_tokens: 1024,
    cache_control: {type: :ephemeral},
    messages: [
      {role: "user", content: "How do I prevent buffer overflows in C?"}
    ],
    betas: [Anthropic::AnthropicBeta::FALLBACK_CREDIT_2026_07_01]
  }

  def continuation(content)
    blocks = content.map(&:to_h).reject { |block| block[:type] == :tool_use }
    last = blocks.last
    if last && last[:type] == :text
      blocks[-1] = last.merge(text: last[:text].rstrip)
    end
    {role: "assistant", content: blocks}
  end

  response = client.beta.messages.create(**request)
  details = response.stop_details
  if details.is_a?(Anthropic::Beta::BetaRefusalStopDetails)
    retry_request = request.merge(
      model: Anthropic::Model::CLAUDE_OPUS_4_8,
      fallback_credit_token: details.fallback_credit_token
    ).compact
    if details.fallback_has_prefill_claim
      retry_request[:messages] += [continuation(response.content)]
    end
    response = client.beta.messages.create(**retry_request)
  end
  puts response.model
  ```

  ```rust Rust
  fn continuation(refused: &BetaMessage) -> BetaMessage {
      let mut turn = refused.clone();
      turn.content
          .retain(|block| !matches!(block, BetaContentBlock::ToolUse(_)));
      if let Some(BetaContentBlock::Text(block)) = turn.content.last_mut() {
          block.text.truncate(block.text.trim_end().len());
      }
      turn
  }

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;
      let messages = client.beta().messages();
      let question = BetaMessageParam::user("How do I prevent buffer overflows in C?");
      let request = MessageCreateParams::builder()
          .model(Model::ClaudeOpus5_5)
          .max_tokens(1024)
          .messages([question])
          .cache_control(BetaCacheControlEphemeral::new())
          .add_beta(AnthropicBeta::FallbackCredit2026_07_01)
          .build();

      let mut response = messages.create(&request).await?;
      if let Some(BetaStopDetails::Refusal(details)) = &response.stop_details {
          let mut retry = request.model(Model::ClaudeOpus4_8);
          if let Some(token) = &details.fallback_credit_token {
              retry = retry.fallback_credit_token(token);
          }
          if details.fallback_has_prefill_claim == Some(true) {
              retry = retry.add_message(continuation(&response));
          }
          response = messages.create(retry).await?;
      }
      println!("{}", response.model);
      Ok(())
  }
  ```
</CodeGroup>

## Check that the credit applied

Read `usage.fallback_credit` on the retry. When it’s `redeemed`, the credited tokens have moved from `cache_creation_input_tokens` to `cache_read_input_tokens`.

```json Response
{
  "usage": {
    "input_tokens": 32,
    "cache_creation_input_tokens": 0,
    "cache_read_input_tokens": 100000,
    "output_tokens": 264,
    "fallback_credit": { "status": { "type": "redeemed" } }
  }
}
```

## Serve the retry when the token fails

A token that fails returns a 400 error by default. To get the answer at the normal price instead, send `{"token": token, "mode": "best_effort"}` in place of the string. [Redemption modes](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#redemption-modes) compares the two. To handle the error in your own code, follow [Recovering from a rejected fallback credit retry](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/recovering-from-a-rejected-fallback-credit-retry).

## Considerations

* **Matching request:** The retry must repeat the prompt, tools, and thinking blocks exactly. [Fields that must match](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#fields-that-must-match) lists what can change.
* **Server tools:** After server tools have run, the token works only when you continue the response. A retry without it runs and bills those tools again.
* **Cost:** The credit covers only what was read from the cache. [Fallback credit pricing](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/pricing) has the details.
* **Conflicts:** The retry can’t set `fallbacks`, and [batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) neither returns nor redeems tokens.
* **Resumable Messages:** A request that turns on `resumption` can’t send `fallback_credit_token`, and its refusals return `null` in `fallback_credit_token` and `fallback_has_prefill_claim`.

## More on fallback credit

<CardGroup cols={2}>
  <Card title="Fallback credit pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/pricing">
    What the credit takes off a retry’s bill, and where the response shows it.
  </Card>

  <Card title="Fallback credit troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/troubleshooting">
    Fixes for a missing token, a credit that didn’t apply, and each error that a retry can return.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Fallback credit redemption" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption">
    When a refusal has a credit token, what a retry must match, and how each mode and platform handles it.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Recovering from a rejected fallback credit retry" icon="scales" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/recovering-from-a-rejected-fallback-credit-retry">
    Step down through simpler retries when the API rejects a credit token, without running server tools twice.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="Prompt caching" icon="bolt" href="https://platform.claude.com/docs/en/build-with-claude/prompt-caching">
    Reuse the start of a prompt across requests, so that repeated content costs less and responses start sooner.
  </Card>
</CardGroup>

## Availability

Fallback credit is in beta on select models.

### API support

* **[Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages)**: Needed only when you write the retry yourself: send the `fallback-credit-2026-07-01` beta header and put the refusal’s `fallback_credit_token` on the retry.
* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Not available.

#### Claude API, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), [Microsoft Foundry (hosted on Anthropic)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview) |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5 |

1. On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.2, Claude Opus 5.6, Claude Sonnet 5.6 |

1. On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).

#### [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5 |

#### [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta<sup>1</sup> | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5 |

1. On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).

#### [Microsoft Foundry (hosted on Azure)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5 |

### Required beta headers

[Beta headers overview](https://platform.claude.com/docs/en/api/beta-headers)

Beta headers allow you to access experimental features and new model capabilities before they become part of the standard API.

| Header | Cloud platforms |
| ----- | ----- |
| `fallback-credit-2026-07-01` or `server-side-fallback-2026-07-01` or `fallback-credit-2026-06-01` or `server-side-fallback-2026-06-01` | Claude API, Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry) |
| `fallback-credit-2026-07-01` or `fallback-credit-2026-06-01` | Amazon Bedrock, Amazon Bedrock (bedrock-runtime), Claude Models on Google Cloud (Google managed) |
