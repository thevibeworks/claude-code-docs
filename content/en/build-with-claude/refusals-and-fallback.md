---
title: Refusals and fallback
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback
description: What a declined request looks like, and how to get an answer from another model.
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

Let Claude help you with this page

Add to my project:

```text
/claude-api add refusal handling and fallback to this project, as https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback describes
```

Explain it:

```text
Read https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback and explain how refusals and fallback would affect my app
```

Safety classifiers are checks that run on requests and responses. When one declines a request, the response is a refusal: a normal response with no answer or only part of one. Your app needs to detect the refusal and can usually get an answer by falling back to another model.

## When refusals and fallback affect you

Refusals and fallback matter when you:

* Get a successful response with no answer or an answer that stops partway
* Send work in security, life sciences, machine learning, or math, where benign requests can be declined
* Ask Claude to write out its reasoning in the response
* Want users to get an answer when the first model declines

## What refusals and fallback do

A refusal ends the response before any output or partway through it. The HTTP status is still 200, so error handlers and automatic retries don’t catch it. When the request falls under a named policy area, such as cyber harm, the response says which.

Fallback sends the same request to another model. Each model has its own safeguards, so another one can usually answer. The answer then comes from that model, which might be less capable.

## What you’ll see

A refusal has `stop_reason` set to `refusal`, and `stop_details` explains it. The `category` and `explanation` fields can be `null`.

```json Response wrap
{
  "id": "msg_01XFDUDYJgAACzvnptvVoYEL",
  "type": "message",
  "role": "assistant",
  "model": "claude-opus-5-5",
  "content": [],
  "stop_reason": "refusal",
  "stop_sequence": null,
  "stop_details": {
    "type": "refusal",
    "category": "cyber",
    "explanation": "This request was declined because it could enable cyber harm."
  },
  "usage": { "input_tokens": 412, "output_tokens": 0 }
}
```

## What to do

Check `stop_reason` before you read the content. On a refusal, discard any partial output and show the explanation or a message of your own.

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 1024,
      "messages": [
        {"role": "user", "content": "How do I prevent buffer overflows in C?"}
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-opus-5-6 \
    --max-tokens 1024 \
    --message '{role: user, content: "How do I prevent buffer overflows in C?"}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[
          {
              "role": "user",
              "content": "How do I prevent buffer overflows in C?",
          }
      ],
  )

  if response.stop_reason == "refusal":
      details = response.stop_details
      explanation = details.explanation if details else None
      print(explanation or "This request was declined.")
  else:
      for block in response.content:
          if block.type == "text":
              print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{ role: "user", content: "How do I prevent buffer overflows in C?" }]
  });

  if (response.stop_reason === "refusal") {
    console.log(response.stop_details?.explanation ?? "This request was declined.");
  } else {
    for (const block of response.content) {
      if (block.type === "text") {
        console.log(block.text);
      }
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var response = await client.Messages.Create(
      new()
      {
          Model = Model.ClaudeOpus5_6,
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

  if (response.StopReason == StopReason.Refusal)
  {
      Console.WriteLine(
          response.StopDetails?.Explanation ?? "This request was declined.");
  }
  else
  {
      foreach (var block in response.Content)
      {
          if (block.TryPickText(out var text))
              Console.WriteLine(text.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  params := anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 1024,
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(
  			anthropic.NewTextBlock("How do I prevent buffer overflows in C?"),
  		),
  	},
  }
  response, err := client.Messages.New(context.Background(), params)
  if err != nil {
  	log.Fatal(err)
  }

  if response.StopReason == anthropic.StopReasonRefusal {
  	fmt.Println(cmp.Or(
  		response.StopDetails.Explanation,
  		"This request was declined.",
  	))
  	return
  }
  for _, block := range response.Content {
  	if text, ok := block.AsAny().(anthropic.TextBlock); ok {
  		fmt.Println(text.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  Message response = client.messages().create(MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(1024)
      .addUserMessage("How do I prevent buffer overflows in C?")
      .build());

  if (response.stopReason().filter(StopReason.REFUSAL::equals).isPresent()) {
      IO.println(response.stopDetails()
          .flatMap(RefusalStopDetails::explanation)
          .orElse("This request was declined."));
  } else {
      response.content().forEach(block ->
          block.text().ifPresent(text -> IO.println(text.text())));
  }
  ```

  ```php PHP
  $client = new Client();

  $response = $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 1024,
      messages: [
          [
              'role' => 'user',
              'content' => 'How do I prevent buffer overflows in C?',
          ],
      ],
  );

  if ($response->stopReason === 'refusal') {
      echo $response->stopDetails?->explanation ?: 'This request was declined.',
          PHP_EOL;
  } else {
      foreach ($response->content as $block) {
          if ($block instanceof \Anthropic\Messages\TextBlock) {
              echo $block->text, PHP_EOL;
          }
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  response = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    messages: [
      {role: "user", content: "How do I prevent buffer overflows in C?"}
    ]
  )

  if response.stop_reason == :refusal
    puts response.stop_details&.explanation || "This request was declined."
  else
    response.content.each do |block|
      puts block.text if block.is_a?(Anthropic::Models::TextBlock)
    end
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(1024)
      .messages([MessageParam::user(
          "How do I prevent buffer overflows in C?",
      )])
      .build();
  let response = client.messages().create(params).await?;

  if response.stop_reason == Some(StopReason::Refusal) {
      let explanation = if let Some(StopDetails::Refusal(details)) = &response.stop_details {
          details.explanation.as_deref()
      } else {
          None
      };
      println!("{}", explanation.unwrap_or("This request was declined."));
  } else {
      println!("{}", response.text());
  }
  ```
</CodeGroup>

Then, pick how to retry on another model. The same model usually declines the same request again.<sup>[1](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#user-content-fn-haiku)</sup>

| Approach | Use when | Trade-off |
| ----- | ----- | ----- |
| [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) | You want the API to retry inside one request | It’s in beta, and you can name only permitted models |
| [Client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) | You use the SDK and want one setting on the client | It’s in beta, and each retry is another request |
| [Your own retry](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model) | You need custom logic | You write it, and you redeem [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) to avoid paying for a second cache write |

A refusal with the category `reasoning_extraction` needs a different prompt, not a different model. [Reasoning extraction](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) lists what to ask for instead. When you stream, also handle [streaming refusals](https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/handle-streaming-refusals), which can come after text is on screen.

With [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption) turned on, a refusal leaves the interrupted block out of `content` and can return a token to [resume on another model](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#retry-on-another-model). That token replaces the fallback credit token.

## Managed Agents

In Managed Agents, a refusal ends the agent’s turn, and the session goes idle. Treat the turn as refused when the idle event’s `stop_reason` or `stop_details` has the type `refusal`. [Refusal responses](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/responses#managed-agents) has the rules.

## Best practices

* **Count refusals separately:** Error rates don’t include them. Log each refusal and each response that a fallback model served, then alert on the gap between the two counts.
* **Cover every request path:** Retry handlers, background workers, subagents, and model calls inside your tools each need their own fallback.
* **Set fallback on the request:** A shared flag or cached setting can drift and leave a request uncovered, with no error.

## Considerations

* **Cost:** A refusal partway through is billed. [Refusals and fallback pricing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing) lists the categories that are also billed before any output.
* **Rate limits:** A refused request counts against your [rate limits](https://platform.claude.com/docs/en/api/rate-limits), whether or not it’s billed.
* **Earlier reasoning:** A fallback model usually can’t read the first model’s [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking). [Fallback models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#thinking-blocks) says what to send.
* **Other declines:** An answer that declines in ordinary text doesn’t trigger fallback. [Kinds of decline](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/responses#kinds-of-decline) compares them.
* **AI research:** A refusal with the category `frontier_llm` means that the request might involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category. [Refusal categories](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories) says how to handle it.
* **Math research:** Claude Opus 5.6 and Claude Sonnet 5.6 can refuse research in math and theoretical computer science. [Math research refusals](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#math-research-refusals) has the areas.
* **Schemas:** A request with a schema can get a refusal with no fallback attempt. [Structured outputs and strict tool use](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#structured-outputs-and-strict-tool-use) lists the cases.

## More on refusals and fallback

<CardGroup cols={2}>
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

## Examples

<CardGroup cols={2}>
  <Card title="Retrying a refused request on another model" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model">
    Detect a refusal in your own code, send the request to a second model, and keep the conversation there.
  </Card>
</CardGroup>

## Learn more

<CardGroup cols={2}>
  <Card title="Classifier fallback and billing for Claude Fable 5" icon="book" href="https://platform.claude.com/cookbook/fable-5-fallback-billing-guide">
    Detect a refused request and fall back to another model, on the server or in the SDK.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="Stop reasons and fallback" icon="list" href="https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons">
    Find out why a Messages API response ended, and what your code does next.
  </Card>
</CardGroup>

## Footnotes

1. On Claude Haiku 5.5, only client-side fallback and your own retry work, and a refusal has no fallback credit. For what each model allows, see [Permitted fallback models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models). [↩](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#user-content-fnref-haiku)

## Availability

Classifier refusals are available or in beta on select models, depending on the API.

### API support

* **[Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages)**: Always on.
* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Always on.

#### Claude API

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Mythos 5](https://platform.claude.com/docs/en/models/mythos-5/overview), [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview) |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Beta | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Beta | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry (hosted on Anthropic)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Microsoft Foundry (hosted on Azure)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |
