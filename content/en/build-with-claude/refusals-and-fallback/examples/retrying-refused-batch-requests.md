---
title: Retrying refused batch requests
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-refused-batch-requests
description: Find the refused requests in a batch's results and send them to another model in a second batch.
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

[Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) runs many Messages API requests asynchronously and returns one result for each. A request that a safety classifier declines comes back as `succeeded`, with the stop reason `refusal`. Batches have no server-side fallback, so collect those requests and send them to another model.

## Resubmit the refused requests

Set `MESSAGE_BATCH_ID` to the ID of a batch that has ended. Results don’t include the original request, so look it up by `custom_id`.

<CodeGroup exclude="shell">
  ```python Python
  client = anthropic.Anthropic()
  batch_id = os.environ["MESSAGE_BATCH_ID"]
  prompts = {
      "question-1": "How do I prevent buffer overflows in C?",
      "question-2": "What does a firewall do?",
  }

  retries: list[Request] = []
  for entry in client.messages.batches.results(batch_id):
      result = entry.result
      if result.type == "succeeded" and result.message.stop_reason == "refusal":
          retries.append(
              {
                  "custom_id": entry.custom_id,
                  "params": {
                      "model": "claude-opus-4-8",
                      "max_tokens": 1024,
                      "messages": [
                          {
                              "role": "user",
                              "content": prompts[entry.custom_id],
                          },
                      ],
                  },
              }
          )

  if retries:
      batch = client.messages.batches.create(requests=retries)
      print(batch.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();
  const batchId = process.env.MESSAGE_BATCH_ID!;
  const prompts: Record<string, string> = {
    "question-1": "How do I prevent buffer overflows in C?",
    "question-2": "What does a firewall do?"
  };

  const retries: Anthropic.Messages.BatchCreateParams.Request[] = [];
  const results = await client.messages.batches.results(batchId);
  for await (const entry of results) {
    const { result } = entry;
    if (result.type === "succeeded" && result.message.stop_reason === "refusal") {
      retries.push({
        custom_id: entry.custom_id,
        params: {
          model: "claude-opus-4-8",
          max_tokens: 1024,
          messages: [{ role: "user", content: prompts[entry.custom_id] }]
        }
      });
    }
  }

  if (retries.length > 0) {
    const batch = await client.messages.batches.create({
      requests: retries
    });
    console.log(batch.id);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();
  var batchId = Environment.GetEnvironmentVariable("MESSAGE_BATCH_ID")!;
  Dictionary<string, string> prompts = new()
  {
      ["question-1"] = "How do I prevent buffer overflows in C?",
      ["question-2"] = "What does a firewall do?",
  };

  List<Request> retries = [];
  var results = client.Messages.Batches.ResultsStreaming(batchId);
  await foreach (var entry in results)
  {
      if (
          entry.Result.TryPickSucceeded(out var succeeded)
          && succeeded.Message.StopReason == StopReason.Refusal
      )
      {
          retries.Add(
              new()
              {
                  CustomID = entry.CustomID,
                  Params = new()
                  {
                      Model = Model.ClaudeOpus4_8,
                      MaxTokens = 1024,
                      Messages =
                      [
                          new UserMessageParam
                          {
                              Content = prompts[entry.CustomID],
                          },
                      ],
                  },
              }
          );
      }
  }

  if (retries.Count > 0)
  {
      var batch = await client.Messages.Batches.Create(
          new() { Requests = retries }
      );
      Console.WriteLine(batch.ID);
  }
  ```

  ```go Go
  ctx := context.Background()
  client := anthropic.NewClient()
  batchID := os.Getenv("MESSAGE_BATCH_ID")
  prompts := map[string]string{
  	"question-1": "How do I prevent buffer overflows in C?",
  	"question-2": "What does a firewall do?",
  }

  var retries []anthropic.MessageBatchNewParamsRequest
  results := client.Messages.Batches.ResultsStreaming(
  	ctx, batchID, anthropic.MessageBatchResultsParams{},
  )
  for results.Next() {
  	entry := results.Current()
  	result := entry.Result.AsAny()
  	succeeded, ok := result.(anthropic.MessageBatchSucceededResult)
  	if ok && succeeded.Message.StopReason == anthropic.StopReasonRefusal {
  		retries = append(retries, anthropic.MessageBatchNewParamsRequest{
  			CustomID: entry.CustomID,
  			Params: anthropic.MessageBatchNewParamsRequestParams{
  				Model:     anthropic.ModelClaudeOpus4_8,
  				MaxTokens: 1024,
  				Messages: []anthropic.MessageParam{
  					anthropic.NewUserMessage(
  						anthropic.NewTextBlock(prompts[entry.CustomID]),
  					),
  				},
  			},
  		})
  	}
  }
  if err := results.Err(); err != nil {
  	log.Fatal(err)
  }

  if len(retries) > 0 {
  	params := anthropic.MessageBatchNewParams{Requests: retries}
  	batch, err := client.Messages.Batches.New(ctx, params)
  	if err != nil {
  		log.Fatal(err)
  	}
  	fmt.Println(batch.ID)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();
  String batchId = System.getenv("MESSAGE_BATCH_ID");
  Map<String, String> prompts = Map.of(
      "question-1", "How do I prevent buffer overflows in C?",
      "question-2", "What does a firewall do?");

  List<BatchCreateParams.Request> retries;
  try (StreamResponse<MessageBatchIndividualResponse> results =
          client.messages().batches().resultsStreaming(batchId)) {
      retries = results.stream()
          .filter(entry -> entry.result().succeeded()
              .flatMap(succeeded -> succeeded.message().stopReason())
              .filter(StopReason.REFUSAL::equals)
              .isPresent())
          .map(entry -> BatchCreateParams.Request.builder()
              .customId(entry.customId())
              .params(BatchCreateParams.Request.Params.builder()
                  .model(Model.CLAUDE_OPUS_4_8)
                  .maxTokens(1024)
                  .addUserMessage(prompts.get(entry.customId()))
                  .build())
              .build())
          .toList();
  }

  if (!retries.isEmpty()) {
      var batch = client.messages().batches().create(
          BatchCreateParams.builder().requests(retries).build());
      IO.println(batch.id());
  }
  ```

  ```php PHP
  $client = new Client();
  $batchId = (string) getenv('MESSAGE_BATCH_ID');
  $prompts = [
      'question-1' => 'How do I prevent buffer overflows in C?',
      'question-2' => 'What does a firewall do?',
  ];

  $retries = [];
  $results = $client->messages->batches->resultsStream(
      messageBatchID: $batchId,
  );
  foreach ($results as $entry) {
      $result = $entry->result;
      if ($result instanceof \Anthropic\Messages\Batches\MessageBatchSucceededResult
          && $result->message->stopReason === 'refusal') {
          $retries[] = [
              'customID' => $entry->customID,
              'params' => [
                  'model' => Model::CLAUDE_OPUS_4_8,
                  'maxTokens' => 1024,
                  'messages' => [
                      [
                          'role' => 'user',
                          'content' => $prompts[$entry->customID],
                      ],
                  ],
              ],
          ];
      }
  }

  if ($retries !== []) {
      $batch = $client->messages->batches->create(requests: $retries);
      echo $batch->id, PHP_EOL;
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new
  batch_id = ENV.fetch("MESSAGE_BATCH_ID")
  prompts = {
    "question-1" => "How do I prevent buffer overflows in C?",
    "question-2" => "What does a firewall do?"
  }

  retries = []
  client.messages.batches.results_streaming(batch_id).each do |entry|
    result = entry.result
    next unless result.is_a?(Anthropic::Messages::MessageBatchSucceededResult) &&
      result.message.stop_reason == :refusal

    retries << {
      custom_id: entry.custom_id,
      params: {
        model: Anthropic::Model::CLAUDE_OPUS_4_8,
        max_tokens: 1024,
        messages: [{role: "user", content: prompts.fetch(entry.custom_id)}]
      }
    }
  end

  unless retries.empty?
    batch = client.messages.batches.create(requests: retries)
    puts batch.id
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;
  let batch_id = std::env::var("MESSAGE_BATCH_ID").expect("MESSAGE_BATCH_ID is set");
  let prompts = HashMap::from([
      ("question-1", "How do I prevent buffer overflows in C?"),
      ("question-2", "What does a firewall do?"),
  ]);

  let mut retries = Vec::new();
  let mut results = client.messages().batches().results(batch_id).await?;
  while let Some(entry) = results.try_next().await? {
      if let MessageBatchResult::Succeeded(result) = &entry.result
          && result.message.stop_reason == Some(StopReason::Refusal)
      {
          let question = MessageParam::user(prompts[entry.custom_id.as_str()]);
          let params = BatchCreateRequestParams::new(Model::ClaudeOpus4_8, [question], 1024);
          let request = BatchCreateRequest::builder()
              .custom_id(entry.custom_id)
              .params(params)
              .build();
          retries.push(request);
      }
  }

  if !retries.is_empty() {
      let batch = client.messages().batches().create(retries).await?;
      println!("{}", batch.id);
  }
  ```
</CodeGroup>

## What you’ll notice

* **No credit token:** A batch refusal has no [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit), so the retry pays to write any cache again.
* **Direct requests work too:** For a few refusals, send them as normal requests and skip the wait.
* **Settings must fit the second model:** Thinking blocks can stay in the history. [Settings to change in your own retry](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#settings-to-change-in-your-own-retry) lists the fields to check.
* **One category needs a new prompt:** Leave out refusals for [reasoning extraction](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction), because another model isn’t the fix.
