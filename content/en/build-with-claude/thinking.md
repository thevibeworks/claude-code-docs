---
title: Thinking
url: https://platform.claude.com/docs/en/build-with-claude/thinking
description: "Understand how Claude's thinking works: turn it on, read thinking output, steer thinking depth with effort, and use thinking with tools, caching, and streaming."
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
    - claude-opus-5-5
    - claude-opus-5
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

**API support**: Usage differs by product.

* **Messages API**: On by default. `thinking: {"type": "disabled"}` turns it off on models that accept that value. Where it is off by default, set `thinking` to turn it on.
* **Managed Agents**: Always on. Managed Agents sets the thinking configuration; the agent definition has no `thinking` field.

A model that answers in a single pass has to get everything right on the first try: no scratch work, no checking, no changing approach halfway through. For a proof, a tricky bug, or a long agentic task, the first approach is often not the best one.

Thinking removes that constraint. When thinking is active, Claude works through the problem in its own words before answering: it restates what is being asked, tries approaches, checks intermediate results, and abandons paths that do not hold up. That up-front thinking arrives in `thinking` content blocks ahead of the response, and Claude draws on it to produce the final answer. This is why thinking improves performance on complex tasks such as math, coding, analysis, and long-running agentic work, where the quality of the answer depends on intermediate work that would otherwise be compressed into the response itself or skipped.

Thinking has a cost: the tokens Claude spends reasoning are billed as output tokens, even when the thinking text isn’t returned to you, and they count toward `max_tokens` alongside the response text. This page covers how thinking behaves across the API surface: turning it on, reading its output, and managing its interactions with tools, streaming, caching, and the context window.

## How thinking works

<Frame>
  ![Diagram: Claude determines whether to think up front, might think between tool calls, and returns thinking blocks before text](https://platform.claude.com/docs/images/how-thinking-works.svg)

  * Steps
    * API request
    * Claude evaluates the prompt
      * Then one of these two
        * thinks up front
          * Claude thinks up front, then distills a summary into the "thinking" block
        * skips up-front thinking
          * no "thinking" block is produced
    * Tool use?
      * Possible answers
        * yes
          * tool loop · one assistant turn
            * Claude calls a tool
            * Tool result comes back
            * Claude evaluates the result — may think again, adding a "thinking" summary
              * Then one of these two
                * more tool calls
                  * Back to “Claude calls a tool”
                * done
                  * On to “One response is returned”
        * no
          * On to “One response is returned”
    * One response is returned: "thinking" block(s), then final "text" blocks
</Frame>

Whether Claude thinks on a given request, and how deeply, depends on your thinking configuration and the complexity of the request.

Here is what up-front thinking looks like in a response: one or more `thinking` content blocks arrive before the `text` blocks. The thinking block is still generated content, like the `text` block that follows it, but it is separated from the canonical response. Each thinking block also carries a `signature` field, an encrypted copy of the full reasoning that you pass back unchanged in multi-turn and tool-use conversations (see [Thinking encryption](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-encryption)):

```json
{
  "content": [
    {
      "type": "thinking",
      "thinking": "Let me break this down. The question has two parts, so I'll start with the simpler one and use its result to constrain the second...",
      "signature": "WaUjzkypQ2mUEVM36O2Txu...."
    },
    {
      "type": "text",
      "text": "Based on my analysis..."
    }
  ]
}
```

You don’t always see this text, and what you see is never the raw chain of thought: the text in a thinking block is a [summary of Claude’s reasoning](https://platform.claude.com/docs/en/build-with-claude/thinking#summarized-thinking). The `display` field on the thinking configuration controls whether that summary is returned at all: `"summarized"` returns it, whereas `"omitted"`, the default on many models, returns thinking blocks with an empty `thinking` field. Either way the block is billed the same and passed back the same in multi-turn conversations. See [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking#controlling-thinking-display) for per-model defaults and details.

If Claude uses tools, thinking can also appear between tool calls. See [Thinking with tool use](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-with-tool-use). For the full response format, see the [Messages API reference](https://platform.claude.com/docs/en/api/messages/create).

## Configuring thinking

Thinking has two modes: adaptive thinking and [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking). Adaptive thinking lets Claude determine when and how deeply to think. Extended thinking, also called manual mode, uses a token budget that you set.

On most models, thinking is on by default or needs only one parameter. The following table shows which kind of thinking each model uses for each `thinking` value that a request can send. A 400 error means the API rejects the request, and [Troubleshooting thinking](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting) has each error and its fix.

| Model | No `thinking` field | `"adaptive"` | `"enabled"` with `budget_tokens` | `"between_tools"` | `"disabled"` |
| ----- | ----- | ----- | ----- | ----- | ----- |
| Opus 5.5 | Adaptive | Adaptive | 400 error | 400 error | 400 error |
| Sonnet 5.5 | Adaptive | Adaptive | 400 error | Up-front thinking off at `high` effort or below | 400 error |
| Haiku 5.5 | Adaptive | Adaptive | 400 error | 400 error | Off at `high` effort or below |
| Fable 5.2 | Adaptive | Adaptive | 400 error | 400 error | 400 error |
| Mythos 5.2 | Adaptive | Adaptive | 400 error | 400 error | 400 error |
| Fable 5.1 | Adaptive | Adaptive | 400 error | 400 error | 400 error |
| Mythos 5.1 | Adaptive | Adaptive | 400 error | 400 error | 400 error |
| Fable 5 | Adaptive | Adaptive | 400 error | 400 error | 400 error |
| Mythos 5 | Adaptive | Adaptive | 400 error | 400 error | 400 error |
| Opus 5 | Adaptive | Adaptive | 400 error | 400 error | Off at `high` effort or below |
| Sonnet 5 | Adaptive | Adaptive | 400 error | 400 error | Off |
| Opus 4.8 | Off | Adaptive | 400 error | 400 error | Off |
| Opus 4.7 | Off | Adaptive | 400 error | 400 error | Off |
| Mythos Preview | Adaptive | Adaptive | Extended | 400 error | 400 error |
| Opus 4.6 | Off | Adaptive | Extended (deprecated) | 400 error | Off |
| Sonnet 4.6 | Off | Adaptive | Extended (deprecated) | 400 error | Off |
| Opus 4.5 | Off | 400 error | Extended | 400 error | Off |
| Sonnet 4.5 | Off | 400 error | Extended | 400 error | Off |
| Haiku 4.5 | Off | 400 error | Extended | 400 error | Off |

In the table, “at `high` effort or below” means the request works at `low`, `medium`, and `high` effort and returns a 400 error at `xhigh` or `max`.

On Claude 5 and later models and Claude Mythos Preview, thinking is already on, but its text is [hidden by default](https://platform.claude.com/docs/en/build-with-claude/thinking#controlling-thinking-display). To see a summary, send `thinking: {type: "adaptive", display: "summarized"}`:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-5",
      "max_tokens": 16000,
      "thinking": {
        "type": "adaptive",
        "display": "summarized"
      },
      "messages": [
        {
          "role": "user",
          "content": "Plan a no-downtime move of a 2 TB orders table."
        }
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-opus-5-5 \
    --max-tokens 16000 \
    --thinking '{type: adaptive, display: summarized}' \
    --message '{role: user, content: "Plan a no-downtime move of a 2 TB orders table."}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-opus-5-5",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "summarized"},
      messages=[
          {
              "role": "user",
              "content": "Plan a no-downtime move of a 2 TB orders table.",
          }
      ],
  )

  for block in response.content:
      match block.type:
          case "thinking":
              print(f"\nThinking: {block.thinking}")
          case "text":
              print(f"\nResponse: {block.text}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.messages.create({
    model: "claude-opus-5-5",
    max_tokens: 16000,
    thinking: {
      type: "adaptive",
      display: "summarized"
    },
    messages: [
      {
        role: "user",
        content: "Plan a no-downtime move of a 2 TB orders table."
      }
    ]
  });

  for (const block of response.content) {
    switch (block.type) {
      case "thinking":
        console.log(`\nThinking: ${block.thinking}`);
        break;
      case "text":
        console.log(`\nResponse: ${block.text}`);
        break;
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_5,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive { Display = Display.Summarized },
      Messages = [
          new UserMessageParam { Content = "Plan a no-downtime move of a 2 TB orders table." }
      ]
  };

  var message = await client.Messages.Create(parameters);

  foreach (var block in message.Content)
  {
      if (block.TryPickThinking(out ThinkingBlock? thinking))
      {
          Console.WriteLine($"\nThinking: {thinking.Thinking}");
      }
      else if (block.TryPickText(out TextBlock? text))
      {
          Console.WriteLine($"\nResponse: {text.Text}");
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_5,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{
  			Display: anthropic.ThinkingConfigAdaptiveDisplaySummarized,
  		},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Plan a no-downtime move of a 2 TB orders table.")),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }

  for _, block := range response.Content {
  	switch v := block.AsAny().(type) {
  	case anthropic.ThinkingBlock:
  		fmt.Printf("\nThinking: %s", v.Thinking)
  	case anthropic.TextBlock:
  		fmt.Printf("\nResponse: %s", v.Text)
  	}
  }
  ```

  ```java Java
  import com.anthropic.models.messages.ThinkingConfigAdaptive;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      MessageCreateParams params = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_5)
          .maxTokens(16000L)
          .thinking(ThinkingConfigAdaptive.builder()
              .display(ThinkingConfigAdaptive.Display.SUMMARIZED)
              .build())
          .addUserMessage("Plan a no-downtime move of a 2 TB orders table.")
          .build();

      Message response = client.messages().create(params);

      response.content().forEach(block -> {
          block.thinking().ifPresent(thinkingBlock ->
              IO.println("\nThinking: " + thinkingBlock.thinking())
          );
          block.text().ifPresent(textBlock ->
              IO.println("\nResponse: " + textBlock.text())
          );
      });
  }
  ```

  ```php PHP
  use Anthropic\Messages\Model;
  use Anthropic\Messages\TextBlock;
  use Anthropic\Messages\ThinkingBlock;

  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 16000,
      messages: [
          [
              'role' => 'user',
              'content' => 'Plan a no-downtime move of a 2 TB orders table.'
          ]
      ],
      model: Model::CLAUDE_OPUS_5_5,
      thinking: ['type' => 'adaptive', 'display' => 'summarized'],
  );

  foreach ($message->content as $block) {
      switch (true) {
          case $block instanceof ThinkingBlock:
              echo "\nThinking: " . $block->thinking;
              break;
          case $block instanceof TextBlock:
              echo "\nResponse: " . $block->text;
              break;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_5,
    max_tokens: 16000,
    thinking: {
      type: "adaptive",
      # A plain hash like this one takes display:. The typed ThinkingConfigAdaptive class
      # spells it display_ (trailing underscore) to avoid shadowing Ruby's Kernel#display.
      # The request still sends display.
      display: "summarized"
    },
    messages: [
      {
        role: "user",
        content: "Plan a no-downtime move of a 2 TB orders table."
      }
    ]
  )

  message.content.each do |block|
    case block
    when Anthropic::Models::ThinkingBlock
      puts "\nThinking: #{block.thinking}"
    when Anthropic::Models::TextBlock
      puts "\nResponse: #{block.text}"
    end
  end
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let question = MessageParam::user("Plan a no-downtime move of a 2 TB orders table.");
  let params = MessageCreateParams::new(Model::ClaudeOpus5_5, [question], 16_000)
      .thinking(ThinkingConfigAdaptive::new().display(ThinkingDisplayMode::Summarized));
  let response = client.messages().create(params).await?;

  for block in &response.content {
      match block {
          ContentBlock::Thinking(block) => println!("\nThinking: {}", block.thinking),
          ContentBlock::Text(block) => println!("\nResponse: {}", block.text),
          _ => {}
      }
  }
  ```
</CodeGroup>

Claude might skip thinking on a simple request. When it does think, the response carries the summary, then the answer:

```text Output wrap
Thinking: I need to plan a zero-downtime move of the 2TB orders table, but the database and target aren't specified. I'll state my assumptions and lay out a plan with branches for the likely cases.

Response: # No-downtime move of a 2 TB orders table

I'm assuming Postgres or MySQL, moving the table to a new cluster, with live OLTP writes...
```

Thinking tokens count toward `max_tokens`, so set it high enough to leave room for both the thinking and the response text. See [Cost control](https://platform.claude.com/docs/en/build-with-claude/thinking-steering-and-cost#cost-control) on the steering page and [Thinking and the context window](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-and-the-context-window).

On the following models, thinking is off until you turn it on:

* **Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, and Claude Sonnet 4.6:** Send the same request with your [model string](https://platform.claude.com/docs/en/models/overview). Its `type: "adaptive"` turns thinking on.
* **Claude Opus 4.5, Claude Sonnet 4.5, Claude Haiku 4.5, and Claude Opus 4.1:** Send `type: "enabled"` and a `budget_tokens` (java, php: `budgetTokens`; csharp, go: `BudgetTokens`) value instead. These models support only extended thinking. To get adaptive thinking, [migrate to a more recent model](https://platform.claude.com/docs/en/about-claude/models/migration-guide).

### Turning thinking off

You can’t turn thinking off on many models, and some allow it only at certain [effort](https://platform.claude.com/docs/en/build-with-claude/effort) levels. Find yours in the [per-model table](https://platform.claude.com/docs/en/build-with-claude/thinking#configuring-thinking), then use the setting that applies:

* **If thinking is off by default:** Omit the `thinking` (csharp, go: `Thinking`) field.
* **If the model accepts `"disabled"`:** Send `thinking: {type: "disabled"}`.
* **If it accepts `"between_tools"` (Claude Sonnet 5.5):** Send `thinking: {type: "between_tools"}`, the model’s lowest thinking setting. It turns off only up-front thinking, works at `high` effort or below, and takes no other field.
* **If it rejects both:** Thinking is always on. To get less of it, lower the effort level.

The following example turns thinking off on Claude Sonnet 5:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-sonnet-5",
      "max_tokens": 4096,
      "thinking": {"type": "disabled"},
      "messages": [
        {
          "role": "user",
          "content": "Summarize this article in one sentence."
        }
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-sonnet-5 \
    --max-tokens 4096 \
    --thinking '{type: disabled}' \
    --message '{role: user, content: "Summarize this article in one sentence."}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-sonnet-5",
      max_tokens=4096,
      thinking={"type": "disabled"},
      messages=[{"role": "user", "content": "Summarize this article in one sentence."}],
  )
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.messages.create({
    model: "claude-sonnet-5",
    max_tokens: 4096,
    thinking: { type: "disabled" },
    messages: [{ role: "user", content: "Summarize this article in one sentence." }]
  });
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeSonnet5,
      MaxTokens = 4096,
      Thinking = new ThinkingConfigDisabled(),
      Messages = [new UserMessageParam { Content = "Summarize this article in one sentence." }]
  };

  var message = await client.Messages.Create(parameters);
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeSonnet5,
  	MaxTokens: 4096,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfDisabled: &anthropic.ThinkingConfigDisabledParam{},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Summarize this article in one sentence.")),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.messages.ThinkingConfigDisabled;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      MessageCreateParams params = MessageCreateParams.builder()
          .model(Model.CLAUDE_SONNET_5)
          .maxTokens(4096L)
          .thinking(ThinkingConfigDisabled.builder().build())
          .addUserMessage("Summarize this article in one sentence.")
          .build();

      Message response = client.messages().create(params);
  }
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 4096,
      messages: [
          [
              'role' => 'user',
              'content' => 'Summarize this article in one sentence.'
          ]
      ],
      model: Model::CLAUDE_SONNET_5,
      thinking: ['type' => 'disabled'],
  );
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_SONNET_5,
    max_tokens: 4096,
    thinking: { type: "disabled" },
    messages: [
      {
        role: "user",
        content: "Summarize this article in one sentence."
      }
    ]
  )
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let question = MessageParam::user("Summarize this article in one sentence.");
  let params = MessageCreateParams::new(Model::ClaudeSonnet5, [question], 4096)
      .thinking(ThinkingConfigParam::disabled());
  let response = client.messages().create(params).await?;
  ```
</CodeGroup>

Turning thinking off changes what some models return:

* **Claude Opus 5 with `"disabled"`:** The model can occasionally write tool calls as plain text or include internal XML tags in its output. To reduce both, see [Running with thinking disabled](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5#running-with-thinking-disabled).
* **Claude Sonnet 5.5 with `"between_tools"`:** The model still returns summaries of its [progress updates between tool calls](https://platform.claude.com/docs/en/build-with-claude/thinking#progress-updates). For prompting guidance, see [Running without up-front thinking](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-5#running-without-up-front-thinking).
* **Claude Haiku 5.5 with `"disabled"`:** The model can skip a tool call that it needs when you also [request JSON output](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-haiku-5-5#json-output-with-your-own-tools). Try a [lower effort level](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-haiku-5-5#use-effort-to-control-thinking) before you turn thinking off.

In all three cases, a [per-message effort change](https://platform.claude.com/docs/en/build-with-claude/effort-per-message#errors) can return a 400 error.

To check in code which setting a model accepts, read `capabilities.thinking.types.disabled.supported` and `capabilities.thinking.types.between_tools.supported` from the [Models API](https://platform.claude.com/docs/en/models/overview#using-the-models-api).

## Reading thinking output

### Controlling thinking display

The `display` (ruby: `display_`; csharp, go: `Display`) field controls the text that you receive in thinking blocks. Set it alongside `type: "adaptive"` or `type: "enabled"`, the only types that accept it.

| Value | Text you receive | Use it to |
| ----- | ----- | ----- |
| `"summarized"` | A [summary of Claude’s reasoning](https://platform.claude.com/docs/en/build-with-claude/thinking#summarized-thinking) | Read or show the reasoning |
| `"omitted"` | None | Show only the answer |
| `"updates"` (beta) | Only the [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking#progress-updates) that some models write | Show status between tool calls |

The default is `"omitted"` on Claude 4.7 and later models and [Claude Mythos Preview](https://anthropic.com/glasswing). On Claude 4.6 and earlier models, it’s `"summarized"`. A value in beta needs the beta header given in its linked section.

With `"omitted"`, the API sends no thinking text, so a streamed answer starts sooner. Each block’s `thinking` (csharp, go: `Thinking`) field is empty, and its `signature` (csharp, go: `Signature`) still carries the [encrypted full thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-encryption):

```json Output
{
  "content": [
    {
      "type": "thinking",
      "thinking": "",
      "signature": "EosnCkYICxIMMb3LzNrMu..."
    },
    {
      "type": "text",
      "text": "The answer is 12,231."
    }
  ]
}
```

The following rules apply whichever value you set:

* **Billing:** You’re charged for the full thinking tokens, so the billed output token count doesn’t match the text that you see. Omitting the text reduces latency, not cost.
* **Later turns:** [Pass thinking blocks back](https://platform.claude.com/docs/en/build-with-claude/thinking#preserving-thinking-blocks) unchanged, even empty ones. The API rebuilds the original thinking from the signature.
* **Changing the value:** You can switch values between turns. The signature is the same for all of them.

### Summarized thinking

To see a summary of Claude’s reasoning, set `display: "summarized"` and read the `thinking` blocks. No display setting returns the raw chain of thought. Summarized thinking provides the full intelligence benefits of thinking while preventing misuse.

Keep the following in mind when working with summarized thinking:

* **Cost:** The summary’s tokens aren’t billed. The full thinking tokens are.
* **Source:** A different model writes the summary, which preserves the key ideas. The thinking model doesn’t receive it.
* **Timing:** Summarization adds minimal latency, so summaries can stream as they arrive.
* **Detail:** On Claude 4.6 and earlier models, the first few lines are more detailed, which helps with prompt engineering. Claude Mythos Preview summarizes from the first token, so it has no detailed opening.

Don’t ask Claude to put its internal reasoning in the response text. If you do, any [model with safety classifiers](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#feature-availability) might [refuse the request](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#refusal-response) with `stop_details.category: "reasoning_extraction"`. For what to ask for instead, see [Keep reasoning in thinking blocks](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#keep-reasoning-in-thinking-blocks).

<Note>
  In rare cases where you need access to full thinking output, [contact Anthropic sales](mailto:sales@anthropic.com).
</Note>

### Streaming thinking

Thinking works with [streaming](https://platform.claude.com/docs/en/build-with-claude/streaming). Thinking blocks stream as `thinking_delta` events inside `content_block_delta` events, followed by a single `signature_delta` event just before the block’s `content_block_stop`. Text blocks stream afterward as usual.

<Frame>
  ![Thinking stream: the block opens, deltas carry text only if display returns text, one signature delta closes it, then text](https://platform.claude.com/docs/images/how-thinking-streams.svg)

  * Stream events
    * Stream opens: message\_start
    * Thinking block opens: content\_block\_start
      * Then, by the display setting
        * display: "summarized"
          * thinking\_delta events carry the thinking summary
        * display: "omitted"
          * thinking\_delta events carry no text
    * a single signature\_delta arrives, then content\_block\_stop closes it
    * Text block opens: content\_block\_start
    * text\_delta events stream the response
    * Stream closes: message\_delta with stop reason, then message\_stop
</Frame>

The following examples stream a response with adaptive thinking, printing thinking and text deltas as they arrive:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-5",
      "max_tokens": 16000,
      "stream": true,
      "thinking": {
        "type": "adaptive",
        "display": "summarized"
      },
      "messages": [
        {
          "role": "user",
          "content": "Plan a no-downtime move of a 2 TB orders table."
        }
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-opus-5-5 \
    --max-tokens 16000 \
    --thinking '{type: adaptive, display: summarized}' \
    --message '{role: user, content: "Plan a no-downtime move of a 2 TB orders table."}' \
    --stream \
    --format jsonl
  ```

  ```python Python
  client = anthropic.Anthropic()

  with client.messages.stream(
      model="claude-opus-5-5",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "summarized"},
      messages=[
          {
              "role": "user",
              "content": "Plan a no-downtime move of a 2 TB orders table.",
          }
      ],
  ) as stream:
      for event in stream:
          match event.type:
              case "content_block_start":
                  print(f"\nStarting {event.content_block.type} block...")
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

  const stream = client.messages.stream({
    model: "claude-opus-5-5",
    max_tokens: 16000,
    thinking: { type: "adaptive", display: "summarized" },
    messages: [{ role: "user", content: "Plan a no-downtime move of a 2 TB orders table." }]
  });

  for await (const event of stream) {
    switch (event.type) {
      case "content_block_start":
        console.log(`\nStarting ${event.content_block.type} block...`);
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

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_5,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive { Display = Display.Summarized },
      Messages = [new UserMessageParam { Content = "Plan a no-downtime move of a 2 TB orders table." }]
  };

  await foreach (var rawEvent in client.Messages.CreateStreaming(parameters))
  {
      if (rawEvent.TryPickContentBlockStart(out var start))
      {
          Console.WriteLine($"\nStarting {start.ContentBlock.Type.Raw()} block...");
      }
      else if (rawEvent.TryPickContentBlockDelta(out var delta))
      {
          if (delta.Delta.TryPickThinking(out var thinkingDelta))
          {
              Console.Write(thinkingDelta.Thinking);
          }
          else if (delta.Delta.TryPickText(out var textDelta))
          {
              Console.Write(textDelta.Text);
          }
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  stream := client.Messages.NewStreaming(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_5,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{
  			Display: anthropic.ThinkingConfigAdaptiveDisplaySummarized,
  		},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Plan a no-downtime move of a 2 TB orders table.")),
  	},
  })

  for stream.Next() {
  	event := stream.Current()
  	switch eventVariant := event.AsAny().(type) {
  	case anthropic.ContentBlockStartEvent:
  		fmt.Printf("\nStarting %s block...\n", eventVariant.ContentBlock.Type)
  	case anthropic.ContentBlockDeltaEvent:
  		switch deltaVariant := eventVariant.Delta.AsAny().(type) {
  		case anthropic.ThinkingDelta:
  			fmt.Print(deltaVariant.Thinking)
  		case anthropic.TextDelta:
  			fmt.Print(deltaVariant.Text)
  		}
  	}
  }
  if err := stream.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.messages.ThinkingConfigAdaptive;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      MessageCreateParams params = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_5)
          .maxTokens(16000L)
          .thinking(ThinkingConfigAdaptive.builder()
              .display(ThinkingConfigAdaptive.Display.SUMMARIZED)
              .build())
          .addUserMessage("Plan a no-downtime move of a 2 TB orders table.")
          .build();

      try (var streamResponse = client.messages().createStreaming(params)) {
          streamResponse.stream().forEach(event -> {
              switch (event.type().value()) {
                  case CONTENT_BLOCK_START -> {
                      var startEvent = event.asContentBlockStart();
                      var block = startEvent.contentBlock();
                      switch (block.type().value()) {
                          case THINKING -> IO.println("\nStarting thinking block...");
                          case TEXT -> IO.println("\nStarting text block...");
                      }
                  }
                  case CONTENT_BLOCK_DELTA -> {
                      var deltaEvent = event.asContentBlockDelta();
                      deltaEvent.delta().thinking().ifPresent(thinkingDelta ->
                          IO.print(thinkingDelta.thinking())
                      );
                      deltaEvent.delta().text().ifPresent(textDelta ->
                          IO.print(textDelta.text())
                      );
                  }
              }
          });
      }
  }
  ```

  ```php PHP
  use Anthropic\Messages\Model;
  use Anthropic\Messages\RawContentBlockDeltaEvent;
  use Anthropic\Messages\RawContentBlockStartEvent;
  use Anthropic\Messages\TextDelta;
  use Anthropic\Messages\ThinkingDelta;

  $client = new Client();

  $stream = $client->messages->createStream(
      maxTokens: 16000,
      messages: [
          ['role' => 'user', 'content' => 'Plan a no-downtime move of a 2 TB orders table.']
      ],
      model: Model::CLAUDE_OPUS_5_5,
      thinking: ['type' => 'adaptive', 'display' => 'summarized'],
  );

  foreach ($stream as $event) {
      switch (true) {
          case $event instanceof RawContentBlockStartEvent:
              echo "\nStarting {$event->contentBlock->type} block...\n";
              break;
          case $event instanceof RawContentBlockDeltaEvent:
              switch (true) {
                  case $event->delta instanceof ThinkingDelta:
                      echo $event->delta->thinking;
                      break;
                  case $event->delta instanceof TextDelta:
                      echo $event->delta->text;
                      break;
              }
              break;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  stream = client.messages.stream(
    model: Anthropic::Model::CLAUDE_OPUS_5_5,
    max_tokens: 16000,
    # A plain hash like this one takes display:. The typed ThinkingConfigAdaptive class
    # spells it display_ (trailing underscore) to avoid shadowing Ruby's Kernel#display.
    # The request still sends display.
    thinking: { type: "adaptive", display: "summarized" },
    messages: [
      { role: "user", content: "Plan a no-downtime move of a 2 TB orders table." }
    ]
  )

  stream.each do |event|
    case event
    when Anthropic::Streaming::ThinkingEvent
      print event.thinking
    when Anthropic::Streaming::TextEvent
      print event.text
    end
  end
  ```

  ```rust Rust
  let client = anthropic::Client::from_env()?;

  let question = MessageParam::user("Plan a no-downtime move of a 2 TB orders table.");
  let params = MessageCreateParams::new(Model::ClaudeOpus5_5, [question], 16_000)
      .thinking(ThinkingConfigAdaptive::new().display(ThinkingDisplayMode::Summarized));

  let mut stream = client.messages().create_stream(params).await?;
  while let Some(event) = stream.try_next().await? {
      match event {
          MessageStreamEvent::ContentBlockStart(event) => {
              println!("\nStarting {} block...", event.content_block.kind());
          }
          MessageStreamEvent::ContentBlockDelta(event) => match event.delta {
              ContentBlockDelta::Thinking(delta) => print!("{}", delta.thinking),
              ContentBlockDelta::Text(delta) => print!("{}", delta.text),
              _ => {}
          },
          _ => {}
      }
      stdout().flush()?;
  }
  ```
</CodeGroup>

To reassemble complete thinking blocks with their signatures after streaming, use your SDK’s message-accumulation helper, `stream.get_final_message()` (typescript: `stream.finalMessage()`; ruby: `stream.accumulated_message`; csharp: `.Aggregate()`; go: `message.Accumulate(event)`; java, php: `MessageAccumulator`; rust: `.accumulate()`), instead of concatenating deltas yourself.

<Accordion title="Full streaming event trace">
  ```sse Output
  event: message_start
  data: {"type": "message_start", "message": {"id": "msg_01...", "type": "message", "role": "assistant", "content": [], "model": "claude-opus-5-5", "stop_reason": null, "stop_sequence": null}}

  event: content_block_start
  data: {"type": "content_block_start", "index": 0, "content_block": {"type": "thinking", "thinking": "", "signature": ""}}

  event: content_block_delta
  data: {"type": "content_block_delta", "index": 0, "delta": {"type": "thinking_delta", "thinking": "I need to plan a zero-downtime move of the 2TB orders table, but the database and target aren't specified. I'll state my assumptions and lay out a plan with branches for the likely cases."}}

  // Any additional thinking deltas...

  event: content_block_delta
  data: {"type": "content_block_delta", "index": 0, "delta": {"type": "signature_delta", "signature": "EqQBCgIYAhIM1gbcDa9GJwZA2b..."}}

  event: content_block_stop
  data: {"type": "content_block_stop", "index": 0}

  event: content_block_start
  data: {"type": "content_block_start", "index": 1, "content_block": {"type": "text", "text": ""}}

  event: content_block_delta
  data: {"type": "content_block_delta", "index": 1, "delta": {"type": "text_delta", "text": "# No-downtime move of a 2 TB orders table"}}

  // Additional text deltas...

  event: content_block_stop
  data: {"type": "content_block_stop", "index": 1}

  event: message_delta
  data: {"type": "message_delta", "delta": {"stop_reason": "end_turn", "stop_sequence": null}}

  event: message_stop
  data: {"type": "message_stop"}
  ```
</Accordion>

With `display: "summarized"`, as in the preceding examples, the `thinking_delta` events carry the summary.

With `display: "omitted"`, the block has one or more empty `thinking_delta` events, then its `signature_delta`. Text starts streaming as soon as the block closes:

```sse Output wrap
event: content_block_start
data: {"type":"content_block_start","index":0,"content_block":{"type":"thinking","thinking":"","signature":""}}

event: content_block_delta
data: {"type":"content_block_delta","index":0,"delta":{"type":"thinking_delta","thinking":""}}

event: content_block_delta
data: {"type":"content_block_delta","index":0,"delta":{"type":"signature_delta","signature":"EosnCkYICxIMMb3LzNrMu..."}}

event: content_block_stop
data: {"type":"content_block_stop","index":0}

event: content_block_start
data: {"type":"content_block_start","index":1,"content_block":{"type":"text","text":""}}
```

With `display: "updates"` (in beta), reasoning blocks stream as they do under `"omitted"`. Each [progress-update block](https://platform.claude.com/docs/en/build-with-claude/thinking#progress-updates) streams its text as `thinking_delta` events before the `tool_use` block it introduces. A pause of several seconds before the progress-update block opens is normal:

```sse Output wrap
event: content_block_start
data: {"type":"content_block_start","index":1,"content_block":{"type":"thinking","thinking":"","signature":""}}

event: content_block_delta
data: {"type":"content_block_delta","index":1,"delta":{"type":"thinking_delta","thinking":"Confirmed the retry path never refreshes the expired token. Editing auth.py to add the refresh call."}}

event: content_block_delta
data: {"type":"content_block_delta","index":1,"delta":{"type":"signature_delta","signature":"Es8CCkYICxIM..."}}

event: content_block_stop
data: {"type":"content_block_stop","index":1}

event: content_block_start
data: {"type":"content_block_start","index":2,"content_block":{"type":"tool_use","id":"toolu_01D7FLrfh4GYq7yT1ULFeyMV","name":"edit_file","input":{}}}
```

Under `"updates"`, treat a block as a progress update as soon as one of its `thinking_delta` events carries non-empty text.

The API streams content in batches, so text can arrive after a delay and in uneven chunks, especially in thinking blocks. For general streaming mechanics, see [Streaming messages](https://platform.claude.com/docs/en/build-with-claude/streaming).

## Thinking and effort

The `thinking` parameter controls whether Claude thinks in [thinking blocks](https://platform.claude.com/docs/en/build-with-claude/thinking) before answering; the `effort` parameter controls how much work Claude puts into the whole response, which in adaptive mode includes how often and how deeply it thinks. Don’t pass `adaptive` as an `effort` value: `adaptive` is a thinking mode, not an effort level.

Pick the control that matches your goal:

* **Lower cost or latency:** Lower the effort level first. It scales the whole response down, thinking included.
* **Get more frequent or deeper thinking:** Raise the effort level, or see [Steering how often Claude thinks](https://platform.claude.com/docs/en/build-with-claude/thinking-steering-and-cost#tuning-thinking-behavior).
* **Skip thinking:** [Turn thinking off](https://platform.claude.com/docs/en/build-with-claude/thinking#turning-thinking-off). If your model doesn’t allow that, lower the effort level.
* **Cap each request’s output:** Set `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`), which is a strict limit. Effort is soft guidance.

To choose a level, compare [how each level affects thinking](https://platform.claude.com/docs/en/build-with-claude/thinking-steering-and-cost#effort-levels). The [Effort](https://platform.claude.com/docs/en/build-with-claude/effort) page lists the levels that each model supports. Among models that have only extended thinking, Claude Opus 4.5 alone supports effort, which [works together with the thinking budget](https://platform.claude.com/docs/en/build-with-claude/extended-thinking#budget-rules-and-tuning).

## Thinking with tool use

Thinking works alongside [tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview), letting Claude reason through tool selection and process tool results. Two constraints apply:

1. **Tool choice:** Use `tool_choice: {"type": "auto"}` (the default) or `tool_choice: {"type": "none"}`. Forcing tool use either returns an error or skips thinking, depending on the model and the thinking mode. See [Response prefill and forced tool use](https://platform.claude.com/docs/en/build-with-claude/thinking#response-prefill-and-forced-tool-use).
2. **Preserving thinking blocks:** When you return tool results, you must pass the thinking blocks from the assistant message back to the API, complete and unmodified. See [Preserving thinking blocks](https://platform.claude.com/docs/en/build-with-claude/thinking#preserving-thinking-blocks).

**A tool-use loop is one assistant turn.** From the model’s perspective, an assistant turn ends only when Claude completes its full response, which might include multiple tool calls and results. This whole sequence is a single assistant turn:

```text wrap
User: "What's the weather in Paris?"
Assistant: [thinking] + [tool_use: get_weather]
User: [tool_result: "20°C, sunny"]
Assistant: [text: "The weather in Paris is 20°C and sunny"]
```

**Toggle thinking between turns, not within them.** Thinking stays on or off, and in one mode, for the entire turn. Complete the assistant turn, then change the thinking configuration for the next one:

```text wrap
User: "What's the weather?"
Assistant: [tool_use] (thinking disabled)
User: [tool_result]
Assistant: [text: "It's sunny"]
User: "What about tomorrow?"
Assistant: [thinking] + [text: "..."] (thinking enabled - new turn)
```

Toggling thinking or changing its mode invalidates prompt caching. See [Thinking and prompt caching](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-and-prompt-caching).

**Mid-turn conflicts degrade gracefully.** If you toggle thinking mid-turn, such as between a tool call and its result, the API turns thinking off for that request and returns no error. To confirm that thinking was on, check the response for `thinking` blocks.

The API might also strip thinking blocks or turn thinking off if the conversation history doesn’t fit the thinking mode. With extended thinking, the final assistant turn must start with a thinking block. With adaptive thinking, no turn needs to.

### Preserving thinking blocks

When Claude calls a tool, it pauses construction of its response to await external information. When you return the tool result, Claude continues building that same response, so its earlier reasoning must still be present. Pass every `thinking` block back to the API complete and unmodified, alongside the `tool_use` block it accompanied. This matters for two reasons:

1. **Reasoning continuity:** the thinking blocks capture the step-by-step reasoning that led to the tool requests. Including them lets Claude continue reasoning from where it left off.
2. **Context maintenance:** tool results appear as user messages in the API structure, but they’re part of one continuous reasoning flow. Preserving thinking blocks maintains that flow across API calls.

In short:

* **Required:** within a tool-use turn, pass thinking blocks back.
* **Recommended:** across turns, pass everything back.
* **Allowed:** outside tool use, omit prior turns’ thinking, but not a block between two that you keep.

You don’t need to prune old thinking yourself. Pass all thinking blocks back in multi-turn conversations, and the API automatically filters them, keeps the blocks needed to preserve the model’s reasoning, and bills input tokens only for the blocks actually shown to Claude. Which prior-turn blocks are kept is per-model. See [Thinking block preservation by model](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-block-preservation-by-model). To override the default, use the [`clear_thinking_20251015` context-editing strategy](https://platform.claude.com/docs/en/build-with-claude/context-editing#thinking-block-clearing).

Within the latest assistant message, the sequence of consecutive `thinking` blocks must match what the model generated in the original request: you can’t rearrange, edit, or partially drop them. This includes [`redacted_thinking` blocks](https://platform.claude.com/docs/en/build-with-claude/thinking#redacted-thinking-blocks).

<Note>
  Modified thinking blocks are rejected with a 400 error. See [A 400 error says thinking blocks cannot be modified](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting#error-thinking-blocks-modified) for the exact message and the fix. The one exception: text placed in the empty `thinking` field of an [omitted](https://platform.claude.com/docs/en/build-with-claude/thinking#controlling-thinking-display) block is ignored rather than rejected.
</Note>

For a worked example with code in every SDK, see [Walk through a two-turn tool-use round trip](https://platform.claude.com/docs/en/build-with-claude/thinking-tool-workflows#two-turn-tool-use-round-trip). It defines a tool, receives a thinking-plus-tool-use response, and echoes the assistant turn back with the tool result.

### Interleaved thinking

Interleaved thinking lets Claude think between tool calls, so it can reason about each result before it determines what to do next. Claude can chain tool calls without it: interleaving changes where thinking blocks appear, not whether calls can chain.

With [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#configuring-thinking), interleaving is automatic. On the following models, reasoning between tool calls always appears in thinking blocks:

* Claude Fable 5.2, Claude Fable 5.1, and Claude Fable 5
* Claude Mythos 5.2, Claude Mythos 5.1, Claude Mythos 5, and Claude Mythos Preview
* Claude Opus 5.5, Claude Opus 5, Claude Opus 4.8, and Claude Opus 4.7
* Claude Sonnet 5.5

On models using manual extended thinking, interleaving requires a beta header and changes how the thinking budget is counted. [Interleaved thinking in manual mode](https://platform.claude.com/docs/en/build-with-claude/extended-thinking#interleaved-thinking) covers the per-model rules and platform-specific header behavior.

With interleaved thinking, the thinking allocation can span the entire assistant turn rather than a single response. Interleaved thinking is only supported for [tools used through the Messages API](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview).

For a worked comparison showing what interleaved thinking changes in a two-tool workflow, see [How interleaved thinking changes the flow](https://platform.claude.com/docs/en/build-with-claude/thinking-tool-workflows#how-interleaved-thinking-changes-the-flow).

### Progress updates between tool calls

A progress update is a note for the person watching an agent, separate from the model’s reasoning. It says what the model just found and what it’s about to do next. The following models can write one between tool calls:

* Claude Fable 5.2, Claude Fable 5.1, and Claude Fable 5
* Claude Mythos 5.2 and Claude Mythos 5.1
* Claude Opus 5.5
* Claude Sonnet 5.5

An update comes back as its own signed `thinking` block, immediately before the `tool_use` or `server_tool_use` block that it introduces. A short one can come back as a `text` block instead. What a progress-update block contains depends on the [display setting](https://platform.claude.com/docs/en/build-with-claude/thinking#controlling-thinking-display):

| `display` | Reasoning blocks | Progress-update blocks |
| ----- | ----- | ----- |
| `"omitted"` (the default on these models) | Empty `thinking` field | Empty `thinking` field |
| `"updates"` (beta) | Empty `thinking` field | Summary text |
| `"summarized"` | Summary text | Summary text, not distinguishable from a reasoning block |

To show progress updates and keep the reasoning hidden, set `display: "updates"` and send the beta header `thinking-display-updates-2026-08-18`:

```json
{
  "model": "claude-opus-5-5",
  "max_tokens": 16000,
  "thinking": { "type": "adaptive", "display": "updates" },
  "tools": [
    {
      "name": "edit_file",
      "description": "Replace the contents of a file in the repository.",
      "input_schema": {
        "type": "object",
        "properties": {
          "path": { "type": "string" },
          "content": { "type": "string" }
        },
        "required": ["path", "content"]
      }
    }
  ],
  "messages": [
    {
      "role": "user",
      "content": "The login test fails after an hour of uptime. Find out why and fix it."
    }
  ]
}
```

Any `thinking` block with text is then a progress update, so render those blocks along with the `text` blocks. In the following response to a `tool_result`, the first block is reasoning and the second is a progress update:

```json Output
{
  "content": [
    {
      "type": "thinking",
      "thinking": "",
      "signature": "EqMBCkYICxIM..."
    },
    {
      "type": "thinking",
      "thinking": "Confirmed the retry path never refreshes the expired token. Editing auth.py to add the refresh call.",
      "signature": "Es8CCkYICxIM..."
    },
    {
      "type": "tool_use",
      "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
      "name": "edit_file",
      "input": { "path": "auth.py", "content": "..." }
    }
  ]
}
```

Handle progress updates as follows:

* **Don’t expect one at every step:** A tool call has at most one update, with or without [interleaved thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#interleaved-thinking). A model might write fewer at higher [effort](https://platform.claude.com/docs/en/build-with-claude/effort) and in long tool chains. To prompt for more, find your model’s guide in [Model-specific guidance](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#model-specific-guidance).
* **Don’t display empty blocks:** A progress-update block can be empty with any display setting.
* **Allow for any length:** The summary of a note is normally a sentence or two, but that isn’t guaranteed.
* **Expect a pause when you stream:** Several seconds can pass before a progress-update block opens. For the events, see [Streaming thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#streaming-thinking).
* **Pass every block back unchanged:** Include the empty ones. The model gets the full note that it wrote, not the summary. The full note is also what counts toward your output tokens.

Without its beta header, `"updates"` returns the same 400 `invalid_request_error` as an unknown value. To send the header on a cloud platform, see [Beta features on other platforms](https://platform.claude.com/docs/en/api/beta-headers#beta-features-on-other-platforms).

With [`"between_tools"` on Claude Sonnet 5.5](https://platform.claude.com/docs/en/build-with-claude/thinking#turning-thinking-off), omit `display` (ruby: `display_`; csharp, go: `Display`). Updates come back with their summary text, as they do under `"updates"`.

#### Continuing an interrupted response

A response might stop on `max_tokens`, `model_context_window_exceeded`, or `stop_sequence` soon after a tool call or tool result. Its last block can then be a progress update that stands in for the unfinished work, and you can show it like any other.

Under `"updates"` and `"summarized"`, its text is exactly `This part of the response was interrupted before it finished.` Under `"omitted"`, it’s empty.

To continue, pass the assistant turn back unchanged and append a new `user` message. Include a `tool_result` for each `tool_use` block in that turn.

### Thinking block preservation by model

Whether thinking blocks from previous assistant turns stay in context by default depends on the model:

* **Keep all prior turns:** Claude Opus 4.5 and later Opus models, Claude Sonnet 4.6 and later Sonnet models, Claude Haiku 5.5, Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, and Claude Mythos Preview.
* **Keep only the turn in progress (last-turn-only models):** earlier Opus and Sonnet models, and all Haiku models through Claude Haiku 4.5. When you pass older thinking blocks back, the API strips them automatically. You don’t need to remove them yourself.

Preservation brings two benefits:

* **Cache optimization:** preserved thinking blocks allow cache hits during tool use, as they are passed back with tool results and cached incrementally across the assistant turn, resulting in token savings in multistep workflows.
* **No intelligence impact:** preserving thinking blocks has no negative effect on model performance.

The tradeoff is context usage: long conversations consume more context space on keep-all models, because retained thinking blocks count as input like any other conversation history (see [Thinking and the context window](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-and-the-context-window)). The behavior is automatic in both regimes. Keep passing complete, unmodified thinking blocks back, as described in [Preserving thinking blocks](https://platform.claude.com/docs/en/build-with-claude/thinking#preserving-thinking-blocks). To override the default in either direction, use [thinking block clearing](https://platform.claude.com/docs/en/build-with-claude/context-editing#thinking-block-clearing).

## Switching models mid-conversation

When you [switch models](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#switching-models), such as after a [classifier refusal fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback), keep passing thinking blocks back unchanged. If you strip them, you lose any reasoning that the new model can read. You also lose [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit), which requires an unchanged request body.

Each model reads only its own blocks and those of certain other models. The API ignores or drops the rest and doesn’t bill them. To find out whether a switch keeps the reasoning, check the [table of model switches](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#which-model-switches-keep-reasoning).

## Preserved thinking

On [models with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes), a thinking block is tied to what came before it: the system prompt, the tools, and the earlier messages. If your code changes any of those and sends the block back, the block fails a [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check). The request can then get a 400 error.

For what counts as a change and what to send instead, see [Prefix checks on thinking blocks](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks). If a request failed with “The block is bound to a different conversation”, go to [Fix a thinking block bound to a different conversation](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation).

Besides the prefix check, two rules drop blocks with no error. A model reads only some other models’ thinking blocks (see [Switch models and back](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#switching-models)). And blocks from some models work only in the account that produced them or in one linked to it (see [Accounts and cloud platforms](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#account-bound-thinking)).

## Thinking and prompt caching

[Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching) interacts with thinking in a few specific ways. The following rules apply in both thinking modes.

**Configuration changes can invalidate caching.** The thinking configuration and the resolved [`effort`](https://platform.claude.com/docs/en/build-with-claude/effort) level are rendered into the prompt itself, so changing any of them changes the prompt.

Switching between `adaptive`, `enabled`, and `disabled`, or changing `budget_tokens`, invalidates cache breakpoints. Message-level breakpoints always miss, and tool and system-prompt breakpoints can miss too, depending on where the model renders the configuration. Changing the effort value can invalidate message-level breakpoints on any model. On Claude Opus 5, Claude Sonnet 5, Claude Fable 5, Claude Mythos 5, and earlier models that support effort, changing the effort value can invalidate tool and system-prompt breakpoints too. Treat any thinking or top-level effort change as invalidating the whole cache.

On models that support [per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message), an effort change carried in a `role: "system"` message inside `messages` leaves the cached prefix intact. Consecutive requests that keep the same configuration preserve the cache, and setting a parameter explicitly to its default value is equivalent to omitting it.

A thinking block the API drops under any [preserved-thinking condition](https://platform.claude.com/docs/en/build-with-claude/thinking#preserved-thinking) changes the cached prefix from that block’s position onward. Blocks passed back unchanged keep the cache intact.

**Thinking blocks are cached with tool results.** During a tool-use loop, caching occurs when you make a follow-up request that includes tool results. At that point the previous conversation history, including its thinking blocks, can be cached, and those cached thinking blocks count as input tokens in your usage metrics when read from the cache. This occurs automatically, even without explicit `cache_control` markers, and behaves the same for regular and interleaved thinking. The tradeoff: thinking blocks you never see again in responses still contribute to input token usage when read from cache.

**Whether prior blocks are in context at all is per-model.** The [preservation default](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-block-preservation-by-model) governs this. On keep-all models, previous turns’ thinking blocks stay cached and in context. On last-turn-only models, once you send a user message that isn’t a tool result, all previous thinking blocks are stripped from context. On those models, a conversation like this:

```text wrap
User: ["What's the weather in Paris?"],
Assistant: [thinking_block_1] + [tool_use block 1],
User: [tool_result_1, cache=True],
Assistant: [thinking_block_2] + [text block 2],
User: [Text response, cache=True]
```

is processed as if the thinking blocks were never there:

```text wrap
User: ["What's the weather in Paris?"],
Assistant: [tool_use block 1],
User: [tool_result_1, cache=True],
Assistant: [text block 2],
User: [Text response, cache=True]
```

On keep-all models, the same request keeps `thinking_block_1` and `thinking_block_2` in context and in the cache.

**Degradation strips thinking from the cacheable history.** If thinking becomes disabled mid-turn and you pass thinking content in the current tool-use turn, the thinking content is stripped and thinking remains disabled for that request (see [graceful degradation](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-with-tool-use)). [Interleaved thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#interleaved-thinking) amplifies cache invalidation effects, because thinking blocks can occur between multiple tool calls.

<Tip>
  Thinking-heavy tasks often take longer than the default 5-minute cache lifetime to complete. Consider the [1-hour cache duration](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#1-hour-cache-duration) to maintain cache hits across longer thinking sessions and multistep workflows.
</Tip>

## Thinking and the context window

`max_tokens`, which includes all thinking Claude generates in the current turn, is enforced as a strict limit. On Claude 4.5 models and newer, if input tokens plus `max_tokens` exceeds the context window size, the API accepts the request. If generation then reaches the context window limit, it stops with `stop_reason: "model_context_window_exceeded"` instead of returning an error. On earlier models, the API returns a validation error instead. See [Stop reasons and fallback](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons).

How thinking counts against the window depends on when it was generated:

* **Current-turn thinking** always counts toward `max_tokens`, is billed as output tokens, and occupies context window space for the turn that generated it.
* **Prior-turn thinking** depends on the [preservation default](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-block-preservation-by-model). On [models that keep all prior turns](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-block-preservation-by-model), previous thinking blocks remain in context, count toward the window, and are billed as input tokens like the rest of the conversation history. On models that keep only the last turn, the API strips older thinking blocks automatically when you pass them back, so they don’t consume window space or input tokens.

In practice:

* On keep-all models, budget your context window as if thinking were ordinary conversation history, because it is. Long agentic sessions accumulate thinking in context. Use [thinking block clearing](https://platform.claude.com/docs/en/build-with-claude/context-editing#thinking-block-clearing) if you need to reclaim space.
* On last-turn-only models, thinking is a per-turn cost only: each turn’s thinking counts against that turn’s `max_tokens` and then drops out of the window.

The following diagrams illustrate the last-turn-only (stripping) regime. The first shows a multi-turn conversation: each turn’s thinking block is generated in the output but not carried into later turns’ input.

<Frame>
  ![Thinking on a model that strips previous thinking: each turn's thinking is generated but not carried into later turns' input](https://platform.claude.com/docs/images/context-window-thinking.svg)

  * 0 tokens
  * The context window starts empty; each turn's blocks fill it from here down
  * Turns
    * Turn 1
      * Turn 1 input
        * System
        * User message
      * Turn 1 output
        * Thinking
        * Text response
      * The input and the text response of turn 1 become part of the input of turn 2; the thinking block does not
    * Turn 2
      * Turn 2 input
        * System
        * User message
        * Text response
        * User message
      * Turn 2 output
        * Thinking
        * Text response
      * The input and the text response of turn 2 become part of the input of turn 3; the thinking block does not
    * Turn 3
      * Turn 3 input
        * System
        * User message
        * Text response
        * User message
        * Text response
        * User message
      * Turn 3 output
        * Thinking
        * Text response
  * Context window
  * 1M (or 200k) tokens
  * The context window limit cuts off the output of turn 3
</Frame>

The second shows the same regime with tool use: thinking stays in context alongside its tool result for the duration of the assistant turn, then drops out on the next user turn.

<Frame>
  ![Thinking with tools on a model that strips previous thinking: thinking stays with its tool result until the next user turn](https://platform.claude.com/docs/images/context-window-thinking-tools.svg)

  * 0 tokens
  * The context window starts empty; each turn's blocks fill it from here down
  * Turns
    * Turn 1
      * Turn 1 input
        * Tools
        * User message
      * Turn 1 output
        * Thinking
        * Text response
        * Tool use
      * The input and output of turn 1, including the thinking block, become part of the input of turn 2
    * Turn 2
      * Turn 2 input
        * Tools
        * User message
        * Thinking
        * Text response
        * Tool use
        * Tool result
      * Turn 2 output
        * Text response
      * The input and output of turn 2, without the thinking block, become part of the input of turn 3
    * Turn 3
      * Turn 3 input
        * Tools
        * User message
        * Text response
        * Tool use
        * Tool result
        * Text response
        * User message
      * Turn 3 output
        * Thinking
        * No text response due to truncation
  * Context window 1M (or 200k) tokens
  * The context window limit cuts off the output of turn 3 during its thinking block
</Frame>

Use the [token counting API](https://platform.claude.com/docs/en/build-with-claude/token-counting) to get accurate counts for your specific use case, especially for multi-turn conversations that include thinking.

## Thinking encryption

Full thinking content is encrypted and returned in the `signature` field on each thinking block. The API uses the signature to verify that thinking blocks were generated by Claude when you pass them back.

Keep the following in mind when working with signatures:

* It is only strictly necessary to send back thinking blocks when [using tools with thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-with-tool-use). Otherwise you can omit thinking blocks from previous turns, but not a block between two that you keep. If you do pass them back, whether the API keeps or strips them depends on the model (see [Thinking block preservation by model](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-block-preservation-by-model)). Use [context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) to configure this.
* When sending back thinking blocks, pass everything back exactly as you received it, for consistency and to avoid potential issues.
* When [streaming responses](https://platform.claude.com/docs/en/build-with-claude/thinking#streaming-thinking), the signature arrives as a `signature_delta` inside a `content_block_delta` event just before the `content_block_stop` event.
* `signature` values are significantly longer in Claude 4 and later models than in previous models.
* The `signature` field is opaque: don’t interpret or parse it.
* `signature` values are compatible across platforms: a value generated on one platform works on another.
* Thinking blocks from some models are an exception. They work only in the account that produced them or in an account linked to it. For those models, see [Accounts and cloud platforms](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#account-bound-thinking).

## Redacted thinking blocks

In addition to regular `thinking` blocks, the API might return `redacted_thinking` blocks when portions of Claude’s reasoning are safety-redacted. A `redacted_thinking` block contains encrypted thinking content in a `data` field, with no readable text:

```json
{
  "type": "redacted_thinking",
  "data": "..."
}
```

The `data` field is opaque and encrypted. As with the `signature` field on regular thinking blocks, pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation with [tools](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-with-tool-use).

If your code filters content blocks by type (for example, `block.type == "thinking"`) when round-tripping responses with tool use, also include `redacted_thinking` blocks. Filtering on `block.type == "thinking"` alone silently drops `redacted_thinking` blocks and breaks the multi-turn protocol described in [Preserving thinking blocks](https://platform.claude.com/docs/en/build-with-claude/thinking#preserving-thinking-blocks).

`redacted_thinking` blocks are a distinct content block type returned when thinking is safety-redacted. This is separate from the [`display: "omitted"`](https://platform.claude.com/docs/en/build-with-claude/thinking#controlling-thinking-display) option, which returns regular `thinking` blocks with an empty `thinking` field.

## Limits and feature compatibility

### Sampling parameters

Omit `temperature`, `top_p`, and `top_k`. In [API version `2026-10-21`](https://platform.claude.com/docs/en/api/migration-2026-10-21#sampling-parameters) and later, a request that includes any of them returns a 400 error on every model. In earlier API versions, the limits depend on the model:

* **Claude 4.7 and later models and Claude Mythos Preview:** A non-default value returns a 400 error, whether or not thinking is on. The `temperature` default is `1`. The `top_p` default is `0.99`, so a `top_p` of `1` fails. Sending both `temperature` and `top_p` fails even at their defaults.
* **Claude 4.6 and earlier models:** While thinking is on, you can change only `top_p`, and it must be between `0.95` and `1`.

### Response prefill and forced tool use

Claude 4.6 and later models and Claude Mythos Preview reject a prefilled final assistant turn with a 400 error, with or without thinking. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors#prefill-not-supported). On earlier models, the API accepts a text prefill but runs that request with thinking off.

To let Claude think before it calls a tool, use `tool_choice: {"type": "auto"}` and say in the prompt when to use the tool. Forcing tool use (`{"type": "any"}` or `{"type": "tool", ...}`) either fails or skips thinking:

* **[Models that reject forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use):** The request always returns a 400 error. To get output that matches a schema, use [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) or [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) instead.
* **Other models, with extended thinking:** The request returns an error.
* **Other models, with adaptive thinking:** The response starts with the tool call and has no `thinking` block.

### Output limits

Each model accepts `max_tokens` up to the ceiling listed here. On the [Message Batches API](https://platform.claude.com/docs/en/build-with-claude/batch-processing#extended-output-beta), the `output-300k-2026-03-24` [beta header](https://platform.claude.com/docs/en/api/beta-headers) raises that ceiling for the models with a batches ceiling listed.

| Model | Max output tokens | Batches beta ceiling |
| :---- | :---- | :---- |
| Claude Fable 5.2 | 128K | — |
| Claude Mythos 5.2 | 128K | — |
| Claude Fable 5.1 | 128K | — |
| Claude Mythos 5.1 | 128K | — |
| Claude Fable 5 | 128K | — |
| Claude Mythos 5 | 128K | — |
| Claude Mythos Preview | 128K | Not available |
| Claude Opus 5.5 | 128K | 300K |
| Claude Opus 5 | 128K | 300K |
| Claude Opus 4.8 | 128K | 300K |
| Claude Opus 4.7 | 128K | 300K |
| Claude Opus 4.6 | 128K | 300K |
| Claude Opus 4.5 | 64K | Not available |
| Claude Sonnet 5.5 | 128K | 300K |
| Claude Sonnet 5 | 128K | 300K |
| Claude Sonnet 4.6 | 128K | 300K |
| Claude Haiku 5.5 | 128K | 300K |
| Claude Haiku 4.5 | 64K | Not available |

To read a model’s limits programmatically, see [Using the Models API](https://platform.claude.com/docs/en/models/overview#using-the-models-api).

### Long requests

The SDK requires streaming when `max_tokens` is greater than 21,333, to avoid HTTP timeouts on long-running requests. This is a client-side validation, not an API restriction. If you don’t need to process events incrementally, use `.stream()` (java: `.createStreaming()`; csharp: `.CreateStreaming()`; go: `.NewStreaming()`; php: `->createStream()`; rust: `.create_stream()`) with `.get_final_message()` (typescript: `.finalMessage()`; ruby: `.accumulated_message`; csharp: `.Aggregate()`; go: `message.Accumulate(event)`; java, php: `MessageAccumulator`; rust: `.accumulate()`) to get the complete `Message` object without assembling it from individual events yourself. See [Get the final message without handling events](https://platform.claude.com/docs/en/build-with-claude/streaming#get-the-final-message-without-handling-events). Expect longer response times when thinking is active, because generating thinking blocks adds processing time. For workloads that push thinking above roughly 32k tokens per request, use [batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) to avoid networking issues: such requests can run long enough to hit system timeouts and open connection limits.

## Next steps

<CardGroup cols={2}>
  <Card title="Steering thinking" icon="compass" href="https://platform.claude.com/docs/en/build-with-claude/thinking-steering-and-cost">
    Steer how often and how deeply Claude thinks with effort levels, system prompt guidance, and per-message steering, and understand thinking’s cost and pricing.
  </Card>

  <Card title="Thinking in tool and multi-turn workflows" icon="wrench" href="https://platform.claude.com/docs/en/build-with-claude/thinking-tool-workflows">
    Walk through a complete two-turn tool-use round trip that preserves thinking blocks correctly, and see how interleaved thinking changes the flow.
  </Card>

  <Card title="Preserved thinking" icon="stack" href="https://platform.claude.com/docs/en/build-with-claude/preserved-thinking">
    Find out whether your Messages API integration edits conversation history, and replace each edit with the API feature that keeps earlier thinking blocks valid.
  </Card>

  <Card title="Troubleshooting thinking" icon="hammer" href="https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting">
    Diagnose and fix the most common thinking failures: configuration 400 errors, empty or missing thinking blocks, `max_tokens` stops, and cache misses.
  </Card>

  <Card title="Effort" icon="sliders" href="https://platform.claude.com/docs/en/build-with-claude/effort">
    Control how many tokens Claude uses when responding with the effort parameter, trading off between response thoroughness and token efficiency.
  </Card>
</CardGroup>

## Availability

Thinking is available on every model and eligible for zero data retention and HIPAA readiness.

### API support

* **[Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages)**: On by default. `thinking: {"type": "disabled"}` turns it off on models that accept that value. Where it is off by default, set `thinking` to turn it on.
* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Always on. Managed Agents sets the thinking configuration; the agent definition has no `thinking` field.

#### Claude API, [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | [All models](https://platform.claude.com/docs/en/models/overview) |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Available | All models |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock), [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | All models |

### Data handling

[Data handling overview](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility)

| Item | Zero data retention | HIPAA |
| ----- | ----- | ----- |
| Status | Eligible (restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements)) | Eligible |

Applicable endpoints:

* `/v1/messages` with `thinking`
