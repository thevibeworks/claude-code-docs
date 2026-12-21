---
title: Adaptive thinking
url: https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive
description: Claude determines for each request whether to think and how much. Steer it with effort and with your prompt.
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
    - claude-opus-4-8
    - claude-opus-4-7
    - claude-opus-4-6
    - claude-sonnet-4-6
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
/claude-api use adaptive thinking in this project, as https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive describes
```

Explain it:

```text
Read https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive and explain how to steer adaptive thinking for my app
```

Adaptive thinking is how Claude thinks: for each request, it determines whether to think and for how long. You set no token budget, so hard requests get the reasoning that they need and routine ones stay fast. It suits traffic that mixes both, and agent work where the need changes from step to step.

## When to adjust adaptive thinking

Adjust adaptive thinking when you:

* See long reasoning on requests that don’t need it
* Get a fast, shallow answer to a request that needed care
* Have a conversation where only some turns are hard
* Call a model that answers without thinking unless you ask

By default, Claude thinks as much as the request and the model’s default effort call for. Keep that until your own tests show too much or too little thinking. Use [per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message) when the right depth changes partway through a cached conversation.

## What adaptive thinking does

With adaptive thinking, Claude weighs how complex the input is and whether reasoning would improve the answer. A factual question can get no thinking block at all, and a multistep problem gets a long one. In one test at the default effort, a question about a capital city took 0–6 thinking tokens. A pricing problem with two options took 90–163.

Adaptive thinking starts over for every request. In a tool loop, Claude can think before the first call, after any result, or not at all. Your code has to handle responses with and without thinking blocks.

## Use adaptive thinking

Set `thinking` to `{"type": "adaptive"}`. The same request then works on models that think by default and on models that think only when asked.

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
        "content": "Our nightly job fails on the last day of some months, but not all. It adds one month to the current date. What is the likely bug?"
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
        Our nightly job fails on the last day of some months, but
        not all. It adds one month to the current date. What is the
        likely bug?
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  prompt = (
      "Our nightly job fails on the last day of some months, but "
      "not all. It adds one month to the current date. What is the "
      "likely bug?"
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
    "Our nightly job fails on the last day of some months, but " +
    "not all. It adds one month to the current date. What is the " +
    "likely bug?";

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
      "Our nightly job fails on the last day of some months, but "
      + "not all. It adds one month to the current date. What is the "
      + "likely bug?";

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

  prompt := "Our nightly job fails on the last day of some months, but " +
  	"not all. It adds one month to the current date. What is the " +
  	"likely bug?"

  ctx := context.Background()
  response, err := client.Messages.New(ctx, anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(prompt)),
  	},
  })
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

  String prompt = "Our nightly job fails on the last day of some months, "
      + "but not all. It adds one month to the current date. What is the "
      + "likely bug?";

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

  $prompt = 'Our nightly job fails on the last day of some months, but '
      . 'not all. It adds one month to the current date. What is the '
      . 'likely bug?';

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

  prompt = "Our nightly job fails on the last day of some months, but " \
    "not all. It adds one month to the current date. What is the " \
    "likely bug?"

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

  let prompt = "Our nightly job fails on the last day of some months, but \
      not all. It adds one month to the current date. What is the \
      likely bug?";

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

## Set how readily Claude thinks

Set [effort](https://platform.claude.com/docs/en/build-with-claude/effort) first, because it’s the main control. Each level changes how often Claude thinks and how deeply. No level guarantees a thinking block.

| Effort | How Claude thinks |
| ----- | ----- |
| `low` | As little as possible. It skips thinking where speed matters most. |
| `medium` | A moderate amount. It can skip thinking on routine questions. |
| `high` | On most requests that gain from it, and deeply on complex ones. |
| `xhigh` | More readily and more deeply than at `high`, for long exploration. |
| `max` | The most readily and the most deeply, with no limit on length apart from `max_tokens`. |

## Steer thinking from the prompt

Add guidance when Claude still thinks too little or too much at the level that you chose. A line in the system prompt applies to every turn. This one asks for more thinking.

```text System wrap
This task involves multistep reasoning. Think carefully before responding.
```

This one asks for less.<sup>[1](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive#user-content-fn-less)</sup>

```text System wrap
Thinking adds latency and should only be used when it will meaningfully improve answer quality, typically for problems that require multistep reasoning. When in doubt, respond directly.
```

To steer one turn, end the user message with `Please think hard before responding.` or `Answer directly without deliberating.` The cached prompt stays as it is.

When you ask for only a number at `low` or `medium` effort, Claude Opus 5.6 occasionally skips steps and miscalculates. To prevent that, [have the model work out calculations](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#quick-calculations).

On Claude Sonnet 5.6, asking for a direct answer can cause mistakes in multistep calculations. To reduce that model’s thinking, start the conversation with the [system prompt text from its prompting guide](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6#migrate-from-thinking-off).

## Check how much Claude thought

Read `thinking_tokens` in the response’s usage. Track it across a sample of real traffic to see what a change did.

```json Response
{
  "usage": {
    "output_tokens": 505,
    "output_tokens_details": {
      "thinking_tokens": 163
    }
  }
}
```

## Best practices

* **Measure before you ship:** Run the same requests with and without a change. Compare how often Claude thinks, output tokens, latency, and answer quality.
* **Prefer effort to wording:** Effort levels are calibrated, and prompts are sensitive to exact words. If one phrasing has no effect, use a more direct one. Asking for less thinking can lower quality on tasks that need it.
* **Leave room in the output limit:** At `high` effort and higher, Claude is more likely to use all of `max_tokens`.
* **Expect less thinking in long conversations:** Thinking for each request tends to drop as a conversation grows, so steer a late, hard turn from the prompt.

## Considerations

* **Fixed budgets:** Adaptive thinking takes no `budget_tokens`. To move code that sets one, follow [Extended thinking migration](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration).
* **Forced tool calls:** When `tool_choice` forces a call, the response starts with the call and has no thinking. Some models reject [forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use).

## Learn more

<CardGroup cols={2}>
  <Card title="Work with thinking blocks" icon="book" href="https://platform.claude.com/cookbook/extended-thinking-extended-thinking">
    Use adaptive thinking, read and stream Claude’s reasoning, and count the tokens that it takes.
  </Card>

  <Card title="Use thinking with tools" icon="book" href="https://platform.claude.com/cookbook/extended-thinking-extended-thinking-with-tool-use">
    Combine adaptive thinking with one or several tool calls, and pass thinking blocks back correctly.
  </Card>
</CardGroup>

## Availability

Adaptive thinking is available on select models and eligible for zero data retention and HIPAA readiness.

### API support

* **[Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages)**: On by default. `thinking: {"type": "disabled"}` turns it off on models that accept that value. Where it is off by default, set `thinking` to `adaptive`.
* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Always on.

#### Claude API

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Mythos 5](https://platform.claude.com/docs/en/models/mythos-5/overview), Claude Mythos Preview, [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Opus 4.8](https://platform.claude.com/docs/en/models/opus-4-8/overview), [Claude Opus 4.7](https://platform.claude.com/docs/en/models/opus-4-7/overview), [Claude Opus 4.6](https://platform.claude.com/docs/en/models/opus-4-6/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), [Claude Sonnet 5](https://platform.claude.com/docs/en/models/sonnet-5/overview), [Claude Sonnet 4.6](https://platform.claude.com/docs/en/models/sonnet-4-6/overview), [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview) |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Mythos Preview, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Haiku 5.5 |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Sonnet 5.5, Claude Sonnet 5, Claude Haiku 5.5 |

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Haiku 5.5 |

#### [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Haiku 5.5 |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Available | Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Haiku 5.5 |

#### [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Haiku 5.5 |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Haiku 5.5 |

#### [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry (hosted on Anthropic)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Opus 5.6, Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Haiku 5.5 |

#### [Microsoft Foundry (hosted on Azure)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Sonnet 5, Claude Haiku 5.5 |

### Data handling

[Data handling overview](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility)

| Item | Zero data retention | HIPAA |
| ----- | ----- | ----- |
| Status | Eligible (restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements)) | Eligible |

Applicable endpoints:

* `/v1/messages`

For each model’s default, see [Thinking configuration](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration).

## Footnotes

1. On Claude Fable 5.2, Claude Sonnet 5.5, and Claude Haiku 5.5, a prompt doesn’t reliably reduce thinking. Lower [effort](https://platform.claude.com/docs/en/build-with-claude/effort) instead. [↩](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive#user-content-fnref-less)
