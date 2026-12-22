---
title: Retrying a refused request on another model
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model
description: Detect a refusal in your own code, send the request to a second model, and keep the conversation there.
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

With [refusals and fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback), a declined request returns `stop_reason: "refusal"`, and another model can usually answer it. Write the retry yourself when you need custom logic or when the model has no server-side fallback, as with Claude Haiku 5.5.

## Try each model in order

Send the same request to each model until one doesn’t refuse. Stop early on `reasoning_extraction`, which needs a different prompt.

<CodeGroup exclude="shell">
  ```python Python
  client = anthropic.Anthropic()

  for model in ["claude-haiku-5-5", "claude-sonnet-5-5"]:
      response = client.messages.create(
          model=model,
          max_tokens=1024,
          messages=[
              {
                  "role": "user",
                  "content": "How do I prevent buffer overflows in C?",
              }
          ],
      )
      if response.stop_reason != "refusal":
          break
      details = response.stop_details
      if details and details.category == "reasoning_extraction":
          break

  # Store the model with the conversation, and use it for later turns
  print(response.model, response.stop_reason)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  let response: Anthropic.Message | undefined;
  for (const model of ["claude-haiku-5-5", "claude-sonnet-5-5"]) {
    response = await client.messages.create({
      model,
      max_tokens: 1024,
      messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }]
    });
    if (response.stop_reason !== "refusal") {
      break;
    }
    if (response.stop_details?.category === "reasoning_extraction") {
      break;
    }
  }

  // Store the model with the conversation, and use it for later turns
  console.log(response?.model, response?.stop_reason);
  ```

  ```csharp C#
  AnthropicClient client = new();

  Message? response = null;
  var models = new[] { Model.ClaudeHaiku5_5, Model.ClaudeSonnet5_5 };
  foreach (var model in models)
  {
      response = await client.Messages.Create(
          new()
          {
              Model = model,
              MaxTokens = 1024,
              Messages =
              [
                  new UserMessageParam
                  {
                      Content = "How do I prevent buffer overflows in C?",
                  },
              ],
          }
      );
      if (response.StopReason != StopReason.Refusal)
          break;
      if (response.StopDetails?.Category?.Raw() == "reasoning_extraction")
          break;
  }

  // Store the model with the conversation, and use it for later turns
  Console.WriteLine(
      $"{response?.Model.Raw()} {response?.StopReason?.Raw()}"
  );
  ```

  ```go Go
  client := anthropic.NewClient()

  var response *anthropic.Message
  models := []anthropic.Model{
  	anthropic.ModelClaudeHaiku5_5,
  	anthropic.ModelClaudeSonnet5_5,
  }
  for _, model := range models {
  	var err error
  	params := anthropic.MessageNewParams{
  		Model:     model,
  		MaxTokens: 1024,
  		Messages: []anthropic.MessageParam{
  			anthropic.NewUserMessage(
  				anthropic.NewTextBlock(
  					"How do I prevent buffer overflows in C?",
  				),
  			),
  		},
  	}
  	response, err = client.Messages.New(context.Background(), params)
  	if err != nil {
  		log.Fatal(err)
  	}
  	if response.StopReason != anthropic.StopReasonRefusal {
  		break
  	}
  	if response.StopDetails.Category == "reasoning_extraction" {
  		break
  	}
  }

  // Store the model with the conversation, and use it for later turns
  fmt.Println(response.Model, response.StopReason)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  Message response = null;
  var models = List.of(Model.CLAUDE_HAIKU_5_5, Model.CLAUDE_SONNET_5_5);
  for (Model model : models) {
      response = client.messages().create(MessageCreateParams.builder()
          .model(model)
          .maxTokens(1024)
          .addUserMessage("How do I prevent buffer overflows in C?")
          .build());
      if (response.stopReason()
              .filter(StopReason.REFUSAL::equals)
              .isEmpty()) {
          break;
      }
      if (response.stopDetails()
              .flatMap(RefusalStopDetails::category)
              .filter(
                  RefusalStopDetails.Category.REASONING_EXTRACTION::equals)
              .isPresent()) {
          break;
      }
  }

  // Store the model with the conversation, and use it for later turns
  IO.println(response.model() + " " + response.stopReason().orElseThrow());
  ```

  ```php PHP
  $client = new Client();

  foreach ([Model::CLAUDE_HAIKU_5_5, Model::CLAUDE_SONNET_5_5] as $model) {
      $response = $client->messages->create(
          model: $model,
          maxTokens: 1024,
          messages: [
              [
                  'role' => 'user',
                  'content' => 'How do I prevent buffer overflows in C?',
              ],
          ],
      );
      if ($response->stopReason !== 'refusal') {
          break;
      }
      if ($response->stopDetails?->category === 'reasoning_extraction') {
          break;
      }
  }

  // Store the model with the conversation, and use it for later turns
  echo $response->model, ' ', $response->stopReason, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  response = nil
  [
    Anthropic::Model::CLAUDE_HAIKU_5_5,
    Anthropic::Model::CLAUDE_SONNET_5_5
  ].each do |model|
    response = client.messages.create(
      model: model,
      max_tokens: 1024,
      messages: [
        {role: "user", content: "How do I prevent buffer overflows in C?"}
      ]
    )
    break if response.stop_reason != :refusal
    break if response.stop_details&.category == :reasoning_extraction
  end

  # Store the model with the conversation, and use it for later turns
  puts "#{response.model} #{response.stop_reason}"
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let mut last = None;
  for model in [Model::ClaudeHaiku5_5, Model::ClaudeSonnet5_5] {
      let params = MessageCreateParams::builder()
          .model(model)
          .max_tokens(1024)
          .messages([MessageParam::user(
              "How do I prevent buffer overflows in C?",
          )])
          .build();
      let response = last.insert(client.messages().create(params).await?);
      if response.stop_reason != Some(StopReason::Refusal) {
          break;
      }
      if let Some(StopDetails::Refusal(details)) = &response.stop_details
          && details.category == Some(RefusalCategory::ReasoningExtraction)
      {
          break;
      }
  }

  // Store the model with the conversation, and use it for later turns
  if let Some(response) = last
      && let Some(stop_reason) = response.stop_reason
  {
      println!("{} {stop_reason}", response.model);
  }
  ```
</CodeGroup>

## Result

When the first model declines and the second answers, the program prints the second model.

```text Output wrap
claude-sonnet-5-5 end_turn
```

## What you’ll notice

* **The last refusal stands:** When every model declines, the loop ends with `refusal`, and your app shows its own message.
* **Resumable Messages:** If the refused request turns them on, follow [Refusals and fallback with Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals) instead.
* **Settings must fit the second model:** It validates the request as usual. [Settings to change in your own retry](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#settings-to-change-in-your-own-retry) lists what to check.
* **The cache starts cold:** The retry writes the prompt to the second model’s cache. On models that return a token, redeem [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) to avoid that cost.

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

## Reference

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

  <Card title="Fallback with fast mode" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fast-mode">
    Which speed a fallback attempt runs at, and what to set for each way of falling back.
  </Card>
</CardGroup>
