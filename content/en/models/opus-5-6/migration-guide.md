---
title: Claude Opus 5.6 migration guide
url: https://platform.claude.com/docs/en/models/opus-5-6/migration-guide
description: Switch to Claude Opus 5.6 from Claude Opus 5.5, earlier Opus models, or Claude Sonnet 5 or later with this migration guide. The guidance to enable Claude Opus 5.6 includes the new model ID, thinking block rules, request settings that return errors, and a checklist for each starting model.
---

Let Claude help you migrate your code

Migrate an existing project:

```text
/claude-api migrate this project to claude-opus-5-6
```

Check what would break:

```text
/claude-api list what breaks moving to claude-opus-5-6. Don’t edit code.
```

Explain it:

```text
Read https://platform.claude.com/docs/en/models/opus-5-6/migration-guide and explain what changes moving to Claude Opus 5.6
```

<Note>
  This guide covers migrating [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) code. If you use [Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview), follow the [steps for moving an agent to a new model](https://platform.claude.com/docs/en/managed-agents/migration#prepare-for-the-new-model).
</Note>

If you change only the model ID, requests that work on your current model can return a 400 error on Claude Opus 5.6. For background, read [What’s new in Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6).

<Where from-model="opus-5-5" label="Claude Opus 5.5">

Claude Opus 5.6 has the [same prices](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) as Claude Opus 5.5, and your settings for thinking and tool choice carry over. Check two things first: the [data retention requirement](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#data-retention), and whether your code [edits earlier turns](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#keep-earlier-turns-unchanged).

</Where>

<Where from-model="opus-5" label="Claude Opus 5">

Claude Opus 5.6 [costs less per token](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Opus 5. Among other changes, you can’t disable thinking or force a tool call, and the default effort is lower.

</Where>

<Where from-model="opus-4-8" label="Claude Opus 4.8">

Claude Opus 5.6 [costs less per token](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Opus 4.8. Among other changes, thinking is always on, you can’t force a tool call, and the default effort is lower.

</Where>

<Where from-model="opus-4-7" label="Claude Opus 4.7">

Claude Opus 5.6 [costs less per token](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Opus 4.7. Among other changes, thinking is always on, you can’t force a tool call, and the default effort is lower.

</Where>

<Where from-model="opus-4-6" label="Claude Opus 4.6">

Claude Opus 5.6 [costs less per token](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Opus 4.6, but the same text can take more tokens. Among other changes, thinking is always on, and the model rejects thinking budgets and sampling parameters.

</Where>

<Where from-model="opus-4-5" label="Claude Opus 4.5">

Claude Opus 5.6 [costs less per token](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Opus 4.5, but the same text can take more tokens. Among other changes, thinking is always on, and the model rejects thinking budgets, sampling parameters, and prefill.

</Where>

<Where from-model="opus-4-1" label="Claude Opus 4.1">

Claude Opus 5.6 [costs less per token](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Opus 4.1, but the same text can take more tokens. Among other changes, thinking is always on, and the model rejects thinking budgets, sampling parameters, and prefill.

</Where>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

Claude Opus 5.6 has [higher input and output prices](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Sonnet 5.5. Among other changes, it has a [data retention requirement](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#data-retention) and a lower default effort, and it rejects the `between_tools` thinking type.

</Where>

<Where from-model="sonnet-5" label="Claude Sonnet 5">

Claude Opus 5.6 has [higher input and output prices](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Sonnet 5. Among other changes, you can’t disable thinking or force a tool call, and the default effort is lower.

</Where>

<Where from-model="sonnet-5-6" label="Claude Sonnet 5.6">

Claude Opus 5.6 has [higher input and output prices](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) than Claude Sonnet 5.6. Your settings for thinking and tool choice carry over, and both models default to `medium` effort. Check the [data retention requirement](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#data-retention), and [replace any Sonnet model](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#request-requirements) that you name as an advisor or a fallback.

</Where>

Select your model under **Migrating from** to see its changes and its [migration checklist](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#migration-checklist). For an Opus model before Claude Opus 4.1, select Claude Opus 4.1. For a Sonnet model before Claude Sonnet 5, first follow the Claude Sonnet guide in [Migration guides](https://platform.claude.com/docs/en/about-claude/models/migration-guide).

## Update the model ID

Replace your model ID, such as <Where from-model="opus-5-5" label="Claude Opus 5.5">`claude-opus-5-5`</Where> <Where from-model="opus-5" label="Claude Opus 5">`claude-opus-5`</Where> <Where from-model="opus-4-8" label="Claude Opus 4.8">`claude-opus-4-8`</Where> <Where from-model="opus-4-7" label="Claude Opus 4.7">`claude-opus-4-7`</Where> <Where from-model="opus-4-6" label="Claude Opus 4.6">`claude-opus-4-6`</Where> <Where from-model="opus-4-5" label="Claude Opus 4.5">`claude-opus-4-5`</Where> <Where from-model="opus-4-1" label="Claude Opus 4.1">`claude-opus-4-1`</Where> <Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">`claude-sonnet-5-5`</Where> <Where from-model="sonnet-5" label="Claude Sonnet 5">`claude-sonnet-5`</Where><Where from-model="sonnet-5-6" label="Claude Sonnet 5.6">`claude-sonnet-5-6`</Where>, with the Claude Opus 5.6 ID for your platform:

| Platform | Claude Opus 5.6 |
| ----- | ----- |
| Claude API | `claude-opus-5-6` |
| Amazon Bedrock (`bedrock-runtime`) | `global.anthropic.claude-opus-5-6` |
| Claude Platform on AWS | `claude-opus-5-6` |
| Claude Models on Google Cloud (Anthropic managed) | `claude-opus-5-6` |
| Claude Models on Google Cloud (Google managed) | `claude-opus-5-6` |
| Microsoft Foundry | `claude-opus-5-6` |

`claude-opus-5-6` is a fixed model ID with no date suffix and no separate alias. Some setups need another step:

* **SDK constants:** Update to the [latest version of your SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions) to get the model’s constant. If that’s a new major version, also [migrate to API version `2026-10-21`](https://platform.claude.com/docs/en/api/migration-2026-10-21).
* **Frameworks and gateways:** If yours adapts requests by model ID, check that your release recognizes this one. Otherwise, it might reject the ID or send settings that Claude Opus 5.6 rejects.
* **Amazon Bedrock endpoints:** The ID in the table is for `bedrock-runtime` (the `InvokeModel` and `Converse` APIs). If you call `bedrock-mantle`, check its [supported models](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#supported-models). If Claude Opus 5.6 isn’t listed, call `bedrock-runtime` instead. Before you change endpoints, check [support for the features you use](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#feature-support), such as token counting.
* **Amazon Bedrock regions:** The `global` prefix lets AWS route your requests worldwide. To keep them in one geography, you need that geography’s prefix. Before you switch, [check which prefixes Claude Opus 5.6 takes](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#api-model-ids), because it might not take yours.
* **Microsoft Foundry:** Create a Claude Opus 5.6 deployment, and send its name as the model ID. The model is [hosted only on Anthropic](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options). <Where from-model="opus-5-5 opus-5 opus-4-8 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Sonnet 5.5 or Claude Sonnet 5">If your current deployment is hosted on Azure, the switch changes where your prompts are processed.</Where><Where from-model="sonnet-5-6" label="Claude Sonnet 5.6">If your current deployment is hosted on Azure, the switch changes where your prompts are processed.</Where>

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* **Claude Models on Google Cloud (Google managed):** Regional endpoints don’t serve Claude Opus 5.6, so use a [global or multi-region endpoint](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#global-multi-region-and-regional-endpoints).

</Where>

## Request requirements

Whichever model you start from, a request that breaks one of these rules can return a 400 error:

* **Data retention:** Meet the model’s [data retention requirement](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#data-retention).
* **Thinking:** Omit `thinking` (csharp, go: `Thinking`) or set its type to `"adaptive"`. Either way, [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) is on. <Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">For less thinking, [lower the effort level](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#thinking-cant-be-disabled).</Where>
* **History:** When you send thinking blocks back, [keep earlier turns unchanged](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#keep-earlier-turns-unchanged).
* **Tool choice:** Use the `tool_choice` (java, php: `toolChoice`; csharp, go: `ToolChoice`) type `auto` (the default) or `none`. <Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">To get a tool call, [ask for it in the prompt](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#forced-tool-use).</Where>
* **Sampling parameters:** Omit [`temperature`, `top_p`, and `top_k`](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#sampling-parameters).
* **Prefill:** Don’t end `messages` (csharp, go: `Messages`) with a prefilled assistant turn.
* **Computer use:** Declare the `computer_toolset_20260801` toolset, not an earlier tool version. <Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">The toolset also [changes your agent loop](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#computer-use-toolset).</Where>
* **Advisor tool (beta):** Use a [supported advisor](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool#model-compatibility). The API rejects Sonnet models, Haiku models, and Opus models before Claude Opus 5. <Where from-model="opus-4-8 opus-4-7 opus-4-6 sonnet-5" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Sonnet 5">Every supported advisor [returns its advice encrypted](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool#result-variants), so update any code that reads the advice text.</Where>
* **Fallback models (beta):** In a `fallbacks` (csharp, go: `Fallbacks`) list, name only [permitted fallback models](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#fallback-models).

The following request meets these rules. Its [effort level](https://platform.claude.com/docs/en/build-with-claude/effort#recommended-effort-levels) controls how much the model thinks: `low`, `medium` (the default), `high`, `xhigh`, or `max`.

<CodeGroup>
  <CodeGroupItem>
    This request sends the access token from your [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli). A workload, such as a CI job, uses a token from [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead. If you have a Developer API key, [send the key in place of the token](https://platform.claude.com/docs/en/manage-claude/api-keys#run-the-docs-samples-with-a-key).

    ```bash cURL
    curl https://api.anthropic.com/v1/messages \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -H "content-type: application/json" \
      -d '{
        "model": "claude-opus-5-6",
        "max_tokens": 4096,
        "messages": [{
          "role": "user",
          "content": "Analyze the trade-offs between microservices and monolithic architectures"
        }],
        "output_config": {
          "effort": "medium"
        }
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant messages create \
    --model claude-opus-5-6 \
    --max-tokens 4096 \
    --output-config '{effort: medium}' \
    --message '{role: user, content: "Analyze the trade-offs between microservices and monolithic architectures"}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=4096,
      messages=[
          {
              "role": "user",
              "content": "Analyze the trade-offs between microservices and monolithic architectures",
          }
      ],
      output_config={"effort": "medium"},
  )

  for block in response.content:
      if block.type == "text":
          print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 4096,
    messages: [
      {
        role: "user",
        content: "Analyze the trade-offs between microservices and monolithic architectures"
      }
    ],
    output_config: {
      effort: "medium"
    }
  });

  const textBlock = response.content.find((block) => block.type === "text");
  console.log(textBlock?.text);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 4096,
      Messages = [
          new UserMessageParam
          {
              Content = "Analyze the trade-offs between microservices and monolithic architectures"
          }
      ],
      OutputConfig = new OutputConfig
      {
          Effort = Effort.Medium
      }
  };

  var message = await client.Messages.Create(parameters);
  foreach (var block in message.Content)
  {
      if (block.TryPickText(out var textBlock))
      {
          Console.WriteLine(textBlock.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 4096,
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Analyze the trade-offs between microservices and monolithic architectures")),
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortMedium,
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  for _, block := range response.Content {
  	if textBlock, ok := block.AsAny().(anthropic.TextBlock); ok {
  		fmt.Println(textBlock.Text)
  	}
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(4096L)
      .addUserMessage("Analyze the trade-offs between microservices and monolithic architectures")
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.MEDIUM)
          .build())
      .build();

  Message response = client.messages().create(params);
  response.content().stream()
      .flatMap(block -> block.text().stream())
      .forEach(textBlock -> IO.println(textBlock.text()));
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 4096,
      messages: [
          ['role' => 'user', 'content' => 'Analyze the trade-offs between microservices and monolithic architectures']
      ],
      model: Model::CLAUDE_OPUS_5_6,
      outputConfig: ['effort' => 'medium'],
  );

  foreach ($message->content as $block) {
      if ($block instanceof \Anthropic\Messages\TextBlock) {
          echo $block->text, PHP_EOL;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 4096,
    messages: [
      { role: "user", content: "Analyze the trade-offs between microservices and monolithic architectures" }
    ],
    output_config: {
      effort: "medium"
    }
  )

  message.content.each do |block|
    puts block.text if block.is_a?(Anthropic::Models::TextBlock)
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let question = MessageParam::user(
      "Analyze the trade-offs between microservices and monolithic architectures",
  );
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(4096)
      .messages([question])
      .output_config(OutputConfig::new().effort(EffortLevel::Medium))
      .build();
  let response = client.messages().create(params).await?;

  println!("{}", response.text());
  ```
</CodeGroup>

Read the response by block type, because `thinking` blocks can come first. This page’s examples set low output limits, so [revisit the limit](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5) when you copy one.

## Breaking changes

These changes can make a request fail or break the code that handles its response.

### 30-day data retention is required, except for eligible organizations

Claude Opus 5.6 [requires 30-day data retention](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#data-retention) unless your organization is eligible to use it with zero data retention (ZDR). It’s a [Covered Model](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), and your current model isn’t.

On the Claude API, a request that doesn’t meet the requirement returns a 400 error. What you do depends on your organization’s arrangement:

* **Standard data retention:** Nothing changes.
* **[Enterprise Frontier Safeguards ZDR](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview):** You can use Claude Opus 5.6 under this arrangement.
* **[Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope):** This is any other ZDR arrangement. Before you move traffic, [check whether you can use the model under Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#legacy-zdr-eligibility). Not every organization can, and some need approval or must accept terms first.

If your Legacy ZDR arrangement doesn’t cover Claude Opus 5.6, [enable 30-day retention for a workspace](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#enable-30-day-retention-for-a-workspace) and call the model from there. The setting applies to the whole workspace, so keep any workload that needs Legacy ZDR in another workspace, on a model that doesn’t require retention.

The requirement also applies on cloud platforms, where you [might need to turn on data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). On Amazon Bedrock, retention that your account already turned on for another model can also apply to this one. Before you switch, read about [data retention on Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#data-retention), including who can use the model in AWS GovCloud (US).

On Claude Models on Google Cloud (Google managed), requests return a 403 error until you [turn on data sharing](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#data-sharing). Projects approved to use the model with ZDR are exempt.

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

### Thinking can’t be disabled

A request with `thinking: {"type": "disabled"}` returns a 400 error:

```text wrap
"thinking.type.disabled" is not supported for this model. Use "thinking.type.adaptive" and to minimize thinking, set "output_config.effort" to "low".
```

Change the type to `"adaptive"` or omit `thinking` (csharp, go: `Thinking`). Where you disabled thinking to save tokens, use a lower [effort](https://platform.claude.com/docs/en/build-with-claude/effort) level.

Before, on a model such as Claude Opus 5:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5",
      "max_tokens": 16000,
      "thinking": {"type": "disabled"},
      "messages": [{"role": "user", "content": "..."}]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-opus-5 \
    --max-tokens 16000 \
    --thinking '{type: disabled}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-opus-5",
      max_tokens=16000,
      thinking={"type": "disabled"},
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-opus-5",
    max_tokens: 16000,
    thinking: { type: "disabled" },
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigDisabled(),
      Messages = [new UserMessageParam { Content = "..." }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfDisabled: &anthropic.ThinkingConfigDisabledParam{},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5)
      .maxTokens(16000L)
      .thinking(ThinkingConfigDisabled.builder().build())
      .addUserMessage("...")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_OPUS_5,
      maxTokens: 16000,
      thinking: ThinkingConfigDisabled::with(),
      messages: [['role' => 'user', 'content' => '...']],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5,
    max_tokens: 16000,
    thinking: Anthropic::ThinkingConfigDisabled.new,
    messages: [{ role: "user", content: "..." }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5)
      .max_tokens(16_000)
      .thinking(ThinkingConfigParam::disabled())
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

After, on Claude Opus 5.6:

<CodeGroup>
  ```bash cURL
  # thinking is always on; effort is the control
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 16000,
      "output_config": {"effort": "low"},
      "messages": [{"role": "user", "content": "..."}]
    }'
  ```

  ```bash CLI
  # thinking is always on; effort is the control
  ant messages create \
    --model claude-opus-5-6 \
    --max-tokens 16000 \
    --output-config '{effort: low}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-opus-5-6",
      max_tokens=16000,
      output_config={"effort": "low"},  # thinking is always on; effort is the control
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 16000,
    output_config: { effort: "low" }, // thinking is always on; effort is the control
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 16000,
      OutputConfig = new() { Effort = Effort.Low }, // thinking is always on; effort is the control
      Messages = [new UserMessageParam { Content = "..." }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 16000,
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortLow, // thinking is always on; effort is the control
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(16000L)
      // thinking is always on; effort is the control
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.LOW)
          .build())
      .addUserMessage("...")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 16000,
      // thinking is always on; effort is the control
      outputConfig: OutputConfig::with(effort: Effort::LOW),
      messages: [['role' => 'user', 'content' => '...']],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 16000,
    # thinking is always on; effort is the control
    output_config: { effort: Anthropic::OutputConfig::Effort::LOW },
    messages: [{ role: "user", content: "..." }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(16_000)
      // thinking is always on; effort is the control
      .output_config(OutputConfig::new().effort(EffortLevel::Low))
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

</Where>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

### The `between_tools` thinking type returns an error

A request with `thinking: {"type": "between_tools"}`, which turns off up-front thinking on Claude Sonnet 5.5, returns a 400 error. Change the type to `"adaptive"` or omit `thinking` (csharp, go: `Thinking`). Use a lower [effort](https://platform.claude.com/docs/en/build-with-claude/effort) level where you want less thinking, and raise `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) to leave room for it.

Before, on Claude Sonnet 5.5:

```json
{
  "model": "claude-sonnet-5-5",
  "max_tokens": 4096,
  "thinking": { "type": "between_tools" },
  "messages": [{ "role": "user", "content": "..." }]
}
```

After, on Claude Opus 5.6:

```json
{
  "model": "claude-opus-5-6",
  "max_tokens": 16000,
  "output_config": { "effort": "low" },
  "messages": [{ "role": "user", "content": "..." }]
}
```

</Where>

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

### Thinking budgets return an error

A request with `thinking: {"type": "enabled", "budget_tokens": N}` returns a 400 error:

```text wrap
"thinking.type.enabled" is not supported for this model. Use "thinking.type.adaptive" and "output_config.effort" to control thinking behavior.
```

Change the type to `"adaptive"`, and replace the budget with one of the [effort levels](https://platform.claude.com/docs/en/build-with-claude/effort#effort-levels). Start at `medium`, and test several levels on your own tasks rather than translating a `budget_tokens` (java, php: `budgetTokens`; csharp, go: `BudgetTokens`) value.

Before, on a model such as Claude Opus 4.6:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-4-6",
      "max_tokens": 16000,
      "thinking": {
        "type": "enabled",
        "budget_tokens": 10000
      },
      "messages": [
        {
          "role": "user",
          "content": "..."
        }
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-opus-4-6 \
    --max-tokens 16000 \
    --thinking '{type: enabled, budget_tokens: 10000}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-opus-4-6",
      max_tokens=16000,
      thinking={"type": "enabled", "budget_tokens": 10000},
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-opus-4-6",
    max_tokens: 16000,
    thinking: { type: "enabled", budget_tokens: 10000 },
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus4_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigEnabled(budgetTokens: 10000),
      Messages = [new UserMessageParam { Content = "..." }]
  };

  var response = await client.Messages.Create(parameters);
  Console.WriteLine(response);
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus4_6,
  	MaxTokens: 16000,
  	Thinking:  anthropic.ThinkingConfigParamOfEnabled(10000),
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  fmt.Println(response)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_4_6)
      .maxTokens(16000L)
      .enabledThinking(10000L)
      .addUserMessage("...")
      .build();

  Message response = client.messages().create(params);
  IO.println(response);
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 16000,
      messages: [['role' => 'user', 'content' => '...']],
      model: Model::CLAUDE_OPUS_4_6,
      thinking: ['type' => 'enabled', 'budgetTokens' => 10000],
  );
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_4_6,
    max_tokens: 16000,
    thinking: {
      type: "enabled",
      budget_tokens: 10000
    },
    messages: [
      { role: "user", content: "..." }
    ]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus4_6)
      .max_tokens(16_000)
      .thinking(ThinkingConfigParam::enabled(10_000))
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

After, on Claude Opus 5.6:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 16000,
      "thinking": {
        "type": "adaptive"
      },
      "output_config": {
        "effort": "medium"
      },
      "messages": [
        {
          "role": "user",
          "content": "..."
        }
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-opus-5-6 \
    --max-tokens 16000 \
    --thinking '{type: adaptive}' \
    --output-config '{effort: medium}' \
    --message '{role: user, content: "..."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive"},
      output_config={"effort": "medium"},  # or "max", "xhigh", "high", "low"
      messages=[{"role": "user", "content": "..."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 16000,
    thinking: { type: "adaptive" },
    output_config: { effort: "medium" }, // or "max", "xhigh", "high", "low"
    messages: [{ role: "user", content: "..." }]
  });
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 16000,
      Thinking = new ThinkingConfigAdaptive(),
      OutputConfig = new OutputConfig { Effort = Effort.Medium }, // or Max, Xhigh, High, Low
      Messages = [new UserMessageParam { Content = "..." }]
  };

  var response = await client.Messages.Create(parameters);
  Console.WriteLine(response);
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 16000,
  	Thinking: anthropic.ThinkingConfigParamUnion{
  		OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{},
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Effort: anthropic.OutputConfigEffortMedium, // or Max, Xhigh, High, Low
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("...")),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  fmt.Println(response)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(16000L)
      .thinking(ThinkingConfigAdaptive.builder().build())
      .outputConfig(OutputConfig.builder()
          .effort(OutputConfig.Effort.MEDIUM) // or MAX, XHIGH, HIGH, LOW
          .build())
      .addUserMessage("...")
      .build();

  Message response = client.messages().create(params);
  IO.println(response);
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 16000,
      messages: [['role' => 'user', 'content' => '...']],
      model: Model::CLAUDE_OPUS_5_6,
      thinking: ['type' => 'adaptive'],
      outputConfig: ['effort' => 'medium'], // or 'max', 'xhigh', 'high', 'low'
  );
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 16000,
    thinking: {
      type: "adaptive"
    },
    output_config: {
      effort: "medium" # or "max", "xhigh", "high", "low"
    },
    messages: [
      { role: "user", content: "..." }
    ]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(16_000)
      .thinking(ThinkingConfigParam::adaptive())
      .output_config(OutputConfig::new().effort(EffortLevel::Medium)) // or Max, XHigh, High, Low
      .messages([MessageParam::user("...")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

</Where>

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

### Responses can start with thinking blocks

Thinking is on for every Claude Opus 5.6 request, so any response can start with `thinking` blocks. <Where from-model="opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">On your current model, thinking is off unless you ask for it.</Where> Make these changes if you haven’t already:

* **Read blocks by type:** Select content blocks by their `type`, not their position. Code such as `content[0].text` breaks, and so does a stream handler that treats the first block as text.
* **Send thinking blocks back unchanged:** When you return tool results, [echo the assistant message as you received it](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#send-thinking-blocks-back), including empty blocks. Edited, reordered, or partly dropped thinking blocks return a 400 error.
* **Budget for thinking tokens:** They count toward `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) and are [billed as output tokens](https://platform.claude.com/docs/en/build-with-claude/thinking/pricing), even when their text isn’t returned. To spend fewer, lower the effort level.
* **Update prompts that stand in for thinking:** A prompt that asks for written-out reasoning, such as a `<thinking>` section, [can be refused](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction). Review any [prompts written for thinking disabled](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5#prompts-written-for-thinking-disabled).

#### Show thinking text or progress updates

By default, `thinking` blocks are empty. That hides the model’s reasoning and its [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates): any text between tool calls that’s longer than a sentence or two. Shorter text stays in `text` blocks.

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">Your current model returns all text between tool calls in `text` blocks.</Where> <Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">With `between_tools`, Claude Sonnet 5.5 returns a summary in each progress update.</Where> <Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">With thinking on, it also summarizes its reasoning by default.</Where> After you switch, your interface might stop showing this content, with no error. To [get summaries](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#display-values), set the `display` (ruby: `display_`; csharp, go: `Display`) field of `thinking` (csharp, go: `Thinking`) to one of these values:

* **`"updates"` (beta):** Returns a summary of each progress update and keeps reasoning hidden. It needs the `thinking-display-updates-2026-08-18` beta header.
* **`"summarized"`:** Returns summaries of the progress updates and the reasoning, mixed together.

The following example asks for both kinds of summary:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    In the request body, set `thinking` to `{"type": "adaptive", "display": "summarized"}`.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    In the request body, set `thinking` to `{"type": "adaptive", "display": "summarized"}`.
  </CodeGroupItem>

  ```python Python
  thinking = {
      "type": "adaptive",
      "display": "summarized",
  }
  ```

  ```typescript TypeScript
  const thinking = {
    type: "adaptive",
    display: "summarized"
  };
  ```

  ```csharp C#
  var thinking = new ThinkingConfigAdaptive { Display = Display.Summarized };
  ```

  ```go Go
  thinking := anthropic.ThinkingConfigParamUnion{
  	OfAdaptive: &anthropic.ThinkingConfigAdaptiveParam{
  		Display: anthropic.ThinkingConfigAdaptiveDisplaySummarized,
  	},
  }
  ```

  ```java Java
  ThinkingConfigAdaptive thinking = ThinkingConfigAdaptive.builder()
      .display(ThinkingConfigAdaptive.Display.SUMMARIZED)
      .build();
  ```

  ```php PHP
  $thinking = ['type' => 'adaptive', 'display' => 'summarized'];
  ```

  ```ruby Ruby
  thinking = {
    type: "adaptive",
    display: "summarized"
  }
  ```

  ```rust Rust
  let thinking = ThinkingConfigAdaptive::new().display(ThinkingDisplayMode::Summarized);
  ```
</CodeGroup>

Render each `text` block and each non-empty `thinking` block in order. Use the summaries only for display, because they aren’t the model’s original wording. You can also [prompt for progress updates](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#user-facing-progress-updates).

</Where>

### Editing earlier turns returns an error by default

On Claude Opus 5.6, [conversations need to be append-only](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#editing-earlier-turns). When you send a thinking block back, the API checks that the `system` (ruby: `system_`; csharp, go: `System`) prompt, `tools` (csharp, go: `Tools`), and messages before it haven’t changed. By default, a request that fails this [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check) returns a [“bound to a different conversation” 400 error](https://platform.claude.com/docs/en/api/errors#thinking-block-conversation-mismatch). <Where from-model="opus-5-5 sonnet-5-5" label="Claude Opus 5.5 or Claude Sonnet 5.5">On your current model, the same request [might return no error](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#possible-400-error).</Where> <Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">The check doesn’t run on your current model.</Where><Where from-model="sonnet-5-6" label="Claude Sonnet 5.6">Your current model has the same rule. Keep earlier turns unchanged when a conversation switches models, too.</Where>

If a product such as the Claude Agent SDK manages your history, find out [whether the check affects you](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#who-is-affected).

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

To prepare your code:

1. **Find the edits.** Compare your code with the [table of common edits](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#what-to-check).

2. **Replace each edit.** Use its [append-only pattern](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions). These two common patterns also keep your [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching) hits:

   * **Instructions:** On a [supported platform](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#feature-availability), append a [`role: "system"` message](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages). <Where from-model="opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">Your current model doesn’t support these messages, so make this change when you switch.</Where>
   * **Tools (beta):** Add or remove tools in a system message, and send the [beta header for your platform](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#mid-conversation-tool-changes).

3. **Send every thinking block back in its original position.** Include empty blocks and [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates), the `thinking` blocks that hold text between tool calls.

4. **Pin MCP tool lists (beta).** If you use the MCP connector without a [pinned list](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector#pin-mcp-tool-list), a change to a server’s tools can fail the check.

5. **Test for edits you missed.** Run the [prefix check test](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#how-to-tell-whether-your-integration-is-impacted) on Claude Opus 5.6. <Where from-model="opus-5-5" label="Claude Opus 5.5">You can start on Claude Opus 5.5, but that run doesn’t cover progress updates or MCP tool lists.</Where>

</Where>

A [Message Batches item](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#batches) that fails the check gets no error by default, and the API can drop the failing blocks instead.

#### If you can’t avoid an edit

A running conversation might already have an edit or need one that this guide asks for, such as a changed tool definition. <Where from-model="opus-5-5 sonnet-5-5" label="Claude Opus 5.5 or Claude Sonnet 5.5">The check also covers thinking blocks from before the switch.</Where> <Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">An edit can fail the check only if the conversation already has blocks from a [model with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes), such as Claude Opus 5.6.</Where><Where from-model="sonnet-5-6" label="Claude Sonnet 5.6">The check also covers thinking blocks from before the switch.</Where> If the check would fail, either finish the conversation on your current model without this guide’s changes, or have the API drop the failing blocks.

To drop them, change each of the conversation’s remaining requests. Send the header `anthropic-beta: thinking-binding-controls-2026-08-01`, and add `block_binding` to the `thinking` field, next to any `display` setting:

```json
{
  "thinking": {
    "type": "adaptive",
    "block_binding": { "prefix_mismatch_behavior": "drop_block" }
  }
}
```

The request then succeeds without the reasoning in those blocks. Treat `"drop_block"` as a stopgap, because [dropping blocks can raise output tokens](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#drop-block-cost).

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

### Forced tool use is not supported

The `tool_choice` (java, php: `toolChoice`; csharp, go: `ToolChoice`) types `any` and `tool` return a 400 error, including on the token counting endpoint:

```text wrap
tool_choice: type "tool" and "any" are not supported for this model.
```

Use `auto` with [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) or [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs), and say in the prompt when the tool applies. The model might not call the tool, so handle a response that has no `tool_use` block.

Before, on a model such as Claude Opus 5:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5",
      "max_tokens": 1024,
      "tools": [{
        "name": "get_weather",
        "description": "Get the current weather in a given location",
        "input_schema": {
          "type": "object",
          "properties": {
            "location": {
              "type": "string",
              "description": "The city and state, e.g. San Francisco, CA"
            }
          },
          "required": ["location"],
          "additionalProperties": false
        }
      }],
      "tool_choice": {"type": "tool", "name": "get_weather"},
      "messages": [{"role": "user", "content": "What is the weather in Paris?"}]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5
  max_tokens: 1024
  tools:
    - name: get_weather
      description: Get the current weather in a given location
      input_schema:
        type: object
        properties:
          location:
            type: string
            description: The city and state, e.g. San Francisco, CA
        required: [location]
        additionalProperties: false
  tool_choice:
    type: tool
    name: get_weather
  messages:
    - role: user
      content: What is the weather in Paris?
  YAML
  ```

  ```python Python
  client.messages.create(
      model="claude-opus-5",
      max_tokens=1024,
      tools=tools,
      tool_choice={"type": "tool", "name": "get_weather"},
      messages=[{"role": "user", "content": "What is the weather in Paris?"}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-opus-5",
    max_tokens: 1024,
    tools,
    tool_choice: { type: "tool", name: "get_weather" },
    messages: [{ role: "user", content: "What is the weather in Paris?" }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5,
      MaxTokens = 1024,
      Tools = [.. tools],
      ToolChoice = new ToolChoiceTool { Name = "get_weather" },
      Messages = [new UserMessageParam { Content = "What is the weather in Paris?" }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:      anthropic.ModelClaudeOpus5,
  	MaxTokens:  1024,
  	Tools:      tools,
  	ToolChoice: anthropic.ToolChoiceParamOfTool("get_weather"),
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("What is the weather in Paris?")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5)
      .maxTokens(1024L)
      .tools(tools)
      .toolChoice(ToolChoiceTool.of("get_weather"))
      .addUserMessage("What is the weather in Paris?")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_OPUS_5,
      maxTokens: 1024,
      tools: $tools,
      toolChoice: ToolChoiceTool::with(name: 'get_weather'),
      messages: [['role' => 'user', 'content' => 'What is the weather in Paris?']],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5,
    max_tokens: 1024,
    tools: tools,
    tool_choice: Anthropic::ToolChoiceTool.new(name: "get_weather"),
    messages: [{ role: "user", content: "What is the weather in Paris?" }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5)
      .max_tokens(1024)
      .tools(tools)
      .tool_choice(ToolChoice::tool("get_weather"))
      .messages([MessageParam::user("What is the weather in Paris?")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

After, on Claude Opus 5.6:

<CodeGroup>
  ```bash cURL
  # turn on strict tool use
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 1024,
      "tools": [{
        "name": "get_weather",
        "description": "Get the current weather in a given location",
        "input_schema": {
          "type": "object",
          "properties": {
            "location": {
              "type": "string",
              "description": "The city and state, e.g. San Francisco, CA"
            }
          },
          "required": ["location"],
          "additionalProperties": false
        },
        "strict": true
      }],
      "tool_choice": {"type": "auto"},
      "messages": [{
        "role": "user",
        "content": "What is the weather in Paris? Use the get_weather tool."
      }]
    }'
  ```

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 1024
  tools:
    - name: get_weather
      description: Get the current weather in a given location
      input_schema:
        type: object
        properties:
          location:
            type: string
            description: The city and state, e.g. San Francisco, CA
        required: [location]
        additionalProperties: false
      # turn on strict tool use
      strict: true
  tool_choice:
    type: auto
  messages:
    - role: user
      content: What is the weather in Paris? Use the get_weather tool.
  YAML
  ```

  ```python Python
  client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      # turn on strict tool use
      tools=[{**tool, "strict": True} for tool in tools],
      tool_choice={"type": "auto"},
      messages=[
          {
              "role": "user",
              "content": "What is the weather in Paris? Use the get_weather tool.",
          }
      ],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    // turn on strict tool use
    tools: tools.map((tool) => ({ ...tool, strict: true })),
    tool_choice: { type: "auto" },
    messages: [
      {
        role: "user",
        content: "What is the weather in Paris? Use the get_weather tool."
      }
    ]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 1024,
      // turn on strict tool use
      Tools = [.. tools.Select(tool => tool with { Strict = true })],
      ToolChoice = new ToolChoiceAuto(),
      Messages =
      [
          new UserMessageParam { Content = "What is the weather in Paris? Use the get_weather tool." },
      ],
  });
  ```

  ```go Go
  // turn on strict tool use
  var strictTools []anthropic.ToolUnionParam
  for _, tool := range tools {
  	strictTool := *tool.OfTool
  	strictTool.Strict = anthropic.Bool(true)
  	strictTools = append(strictTools, anthropic.ToolUnionParam{OfTool: &strictTool})
  }
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:      anthropic.ModelClaudeOpus5_6,
  	MaxTokens:  1024,
  	Tools:      strictTools,
  	ToolChoice: anthropic.ToolChoiceUnionParam{OfAuto: &anthropic.ToolChoiceAutoParam{}},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(
  			anthropic.NewTextBlock("What is the weather in Paris? Use the get_weather tool."),
  		),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(1024L)
      // turn on strict tool use
      .tools(tools.stream()
          .map(tool -> tool.tool()
              .map(customTool -> customTool.toBuilder()
                  .strict(true)
                  .build())
              .map(ToolUnion::ofTool)
              .orElse(tool))
          .toList())
      .toolChoice(ToolChoiceAuto.builder().build())
      .addUserMessage("What is the weather in Paris? Use the get_weather tool.")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 1024,
      // turn on strict tool use
      tools: array_map(fn (Tool $tool) => $tool->withStrict(true), $tools),
      toolChoice: ToolChoiceAuto::with(),
      messages: [
          [
              'role' => 'user',
              'content' => 'What is the weather in Paris? Use the get_weather tool.',
          ],
      ],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    # turn on strict tool use
    tools: tools.map { |tool| tool.merge(strict: true) },
    tool_choice: Anthropic::ToolChoiceAuto.new,
    messages: [
      { role: "user", content: "What is the weather in Paris? Use the get_weather tool." }
    ]
  )
  ```

  ```rust Rust
  let question = MessageParam::user("What is the weather in Paris? Use the get_weather tool.");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(1024)
      // turn on strict tool use
      .tools(tools.map(|tool| tool.strict(true)))
      .tool_choice(ToolChoice::auto())
      .messages([question])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

This example makes every tool strict. In your code, add `strict: true` only to custom tools whose `input_schema` (java, php: `inputSchema`; csharp, go: `InputSchema`) fits the [JSON Schema limitations](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#json-schema-limitations). For example, every object must set `additionalProperties: false`. With strict tools, also [handle output that fails your schema](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#schema-checks) and [remove nonstandard schema keywords](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#schema-keywords).

</Where>

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

### Sampling parameters return an error

Sending `temperature`, `top_p`, or `top_k` [can return a 400 error](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#sampling-parameters), even at the default value. Omit them, and use prompting to guide the model’s behavior.

</Where>

<Where from-model="opus-4-5 opus-4-1" label="Claude Opus 4.5 or Claude Opus 4.1">

### Prefill returns an error

A request that ends with a prefilled assistant turn returns a 400 error. Use [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) or system prompt instructions instead.

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

### Structured outputs can stop without matching your schema

With [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) or [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use), Claude Opus 5.6 can [fail to match your schema](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#schema-checks). The response then ends with its output missing or unfinished.

Move to the [latest version of your SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions), and update the code that reads responses:

* **Check the stop reason first:** Use a JSON output only at `end_turn`, and run tool calls only at `tool_use`.
* **Handle `schema_enforcement_failed`:** This stop reason comes with a 200 status. Discard the [invalid output](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/output-that-never-matches), and retry a limited number of times. Amazon Bedrock instead reports the failure as a 400 error or, on a stream, an `error` event.
* **Read a JSON output from the last `text` block:** An earlier block can hold unfinished JSON.
* **Read values by key:** Optional fields, and all fields of a strict tool’s input, can come in any order.
* **Catch parse errors:** In Python and TypeScript, `client.messages.parse()` can raise a JSON error.

Then, update your requests:

* **Allow for missing values:** If the schema requires a value that your source text lacks, the model can make one up or fail to match the schema. A retry rarely helps, so make the field optional or allow `null`. If your prompt asks for `null`, the schema must allow it.
* **Leave room in `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`):** A response can use more output tokens than it returns. Allow about twice the output that you expect, including thinking.
* **Retry 429 and 529 errors:** The API can return them when it [compiles a JSON output schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#schema-compilation).

If you stream, make two more changes:

* **Raise short idle timeouts:** Output arrives in larger pieces, with up to 30 seconds between events.
* **Discard unfinished tool calls:** If a call has no `content_block_stop` event, don’t run it or send it back. That stream can end with an `error` event.

### Most nonstandard schema keywords return an error

With structured outputs or strict tool use, most [keywords that aren’t part of JSON Schema](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#schema-keywords) return a 400 error. Remove them, and replace `nullable` with an `anyOf` that lists the original schema and `{"type": "null"}`. Changing a tool’s schema [counts as an edit](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#keep-earlier-turns-unchanged), so do it in new conversations if you can.

The other [JSON Schema limitations](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#json-schema-limitations) still apply, but the [complexity limits](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#explicit-limits) are higher than on Claude 5.5 and earlier models. A request can have 256 strict tools instead of 20, and the limits on optional and union-type parameters don’t apply.

</Where>

<Where from-model="opus-4-5 opus-4-1" label="Claude Opus 4.5 or Claude Opus 4.1">

### The `output_format` parameter can return an error

The `output_format` parameter for structured outputs is deprecated. Move its value to `output_config.format` (ruby: `output_config.format_`; java, php: `outputConfig.format`; csharp, go: `OutputConfig.Format`). Whether the deprecated parameter fails depends on how you send it:

* **In the request body:** The API returns a 400 error unless you add the `structured-outputs-2025-11-13` beta header.
* **As a schema dictionary in the Python SDK (v1.0 and later):** The SDK raises a `TypeError`.
* **As a Pydantic model passed to `parse()` or `stream()`:** It works with no change and no beta header, because the SDK sends it as `output_config`.

</Where>

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

### Computer use requires the toolset

Claude Opus 5.6 supports [computer use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool) through the `computer_toolset_20260801` toolset. Any earlier version, such as `computer_20251124` or `computer_20250124`, returns a 400 error. On the Claude API, the message starts with `'claude-opus-5-6' does not support tool types:` and names the rejected type.

To move to the toolset:

1. Drop the earlier version’s beta header, and send the `computer_toolset_20260801` entry with no `name` (csharp, go: `Name`) or display dimensions. The following examples show this step on the Claude API.
2. In your agent loop, handle every `tool_use` block in a turn, because Claude can send several actions at once.
3. Read the action from each block’s `name` (csharp, go: `Name`), not from `input.action`.
4. Echo each block’s `toolset_name` (java, php: `toolsetName`; csharp, go: `ToolsetName`) on the matching result.
5. Make the remaining changes in [Migrate from `computer_20251124`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool#migrate-from-computer-20251124).

Before, on a model such as Claude Opus 5:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: computer-use-2025-11-24" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5",
      "max_tokens": 4096,
      "tools": [{
        "type": "computer_20251124",
        "name": "computer",
        "display_width_px": 1024,
        "display_height_px": 768
      }],
      "messages": [{"role": "user", "content": "Open the display settings."}]
    }'
  ```

  ```bash CLI
  ant beta:messages create --beta computer-use-2025-11-24 <<'YAML'
  model: claude-opus-5
  max_tokens: 4096
  tools:
    - type: computer_20251124
      name: computer
      display_width_px: 1024
      display_height_px: 768
  messages:
    - role: user
      content: Open the display settings.
  YAML
  ```

  ```python Python
  client.beta.messages.create(
      model="claude-opus-5",
      max_tokens=4096,
      betas=["computer-use-2025-11-24"],
      tools=[
          {
              "type": "computer_20251124",
              "name": "computer",
              "display_width_px": 1024,
              "display_height_px": 768,
          }
      ],
      messages=[{"role": "user", "content": "Open the display settings."}],
  )
  ```

  ```typescript TypeScript
  await client.beta.messages.create({
    model: "claude-opus-5",
    max_tokens: 4096,
    betas: ["computer-use-2025-11-24"],
    tools: [
      {
        type: "computer_20251124",
        name: "computer",
        display_width_px: 1024,
        display_height_px: 768
      }
    ],
    messages: [{ role: "user", content: "Open the display settings." }]
  });
  ```

  ```csharp C#
  await client.Beta.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5,
      MaxTokens = 4096,
      Betas = [AnthropicBeta.ComputerUse2025_11_24],
      Tools =
      [
          new BetaToolComputerUse20251124
          {
              DisplayWidthPx = 1024,
              DisplayHeightPx = 768,
          },
      ],
      Messages = [new BetaUserMessageParam { Content = "Open the display settings." }],
  });
  ```

  ```go Go
  client.Beta.Messages.New(context.TODO(), anthropic.BetaMessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5,
  	MaxTokens: 4096,
  	Betas:     []anthropic.AnthropicBeta{anthropic.AnthropicBetaComputerUse2025_11_24},
  	Tools: []anthropic.BetaToolUnionParam{
  		{OfComputerUseTool20251124: &anthropic.BetaToolComputerUse20251124Param{
  			DisplayWidthPx:  1024,
  			DisplayHeightPx: 768,
  		}},
  	},
  	Messages: []anthropic.BetaMessageParam{
  		anthropic.NewBetaUserMessage(anthropic.NewBetaTextBlock("Open the display settings.")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5)
      .maxTokens(4096L)
      .addBeta(AnthropicBeta.COMPUTER_USE_2025_11_24)
      .addTool(BetaToolComputerUse20251124.builder()
          .displayWidthPx(1024L)
          .displayHeightPx(768L)
          .build())
      .addUserMessage("Open the display settings.")
      .build();

  client.beta().messages().create(params);
  ```

  ```php PHP
  $client->beta->messages->create(
      model: Model::CLAUDE_OPUS_5,
      maxTokens: 4096,
      betas: [AnthropicBeta::COMPUTER_USE_2025_11_24],
      tools: [
          BetaToolComputerUse20251124::with(
              displayWidthPx: 1024,
              displayHeightPx: 768,
          ),
      ],
      messages: [['role' => 'user', 'content' => 'Open the display settings.']],
  );
  ```

  ```ruby Ruby
  client.beta.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5,
    max_tokens: 4096,
    betas: [Anthropic::AnthropicBeta::COMPUTER_USE_2025_11_24],
    tools: [
      Anthropic::Beta::BetaToolComputerUse20251124.new(
        name: :computer,
        display_width_px: 1024,
        display_height_px: 768
      )
    ],
    messages: [{ role: "user", content: "Open the display settings." }]
  )
  ```

  ```rust Rust
  let computer = BetaToolComputerUse20251124::builder()
      .display_width_px(1024)
      .display_height_px(768)
      .build();
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5)
      .max_tokens(4096)
      .add_beta(AnthropicBeta::ComputerUse2025_11_24)
      .add_tool(computer)
      .messages([BetaMessageParam::user("Open the display settings.")])
      .build();
  client.beta().messages().create(params).await?;
  ```
</CodeGroup>

After, on Claude Opus 5.6:

<CodeGroup>
  ```bash cURL
  # no beta header; the toolset entry takes no name or display size
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 4096,
      "tools": [{"type": "computer_toolset_20260801"}],
      "messages": [{"role": "user", "content": "Open the display settings."}]
    }'
  ```

  ```bash CLI
  # no beta header; the toolset entry takes no name or display size
  ant messages create \
    --model claude-opus-5-6 \
    --max-tokens 4096 \
    --tool '{type: computer_toolset_20260801}' \
    --message '{role: user, content: "Open the display settings."}'
  ```

  ```python Python
  client.messages.create(
      model="claude-opus-5-6",
      max_tokens=4096,
      # no beta header; the toolset entry takes no name or display size
      tools=[{"type": "computer_toolset_20260801"}],
      messages=[{"role": "user", "content": "Open the display settings."}],
  )
  ```

  ```typescript TypeScript
  await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 4096,
    // no beta header; the toolset entry takes no name or display size
    tools: [{ type: "computer_toolset_20260801" }],
    messages: [{ role: "user", content: "Open the display settings." }]
  });
  ```

  ```csharp C#
  await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 4096,
      // no beta header; the toolset entry takes no name or display size
      Tools = [new ComputerToolset20260801()],
      Messages = [new UserMessageParam { Content = "Open the display settings." }],
  });
  ```

  ```go Go
  client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 4096,
  	// no beta header; the toolset entry takes no name or display size
  	Tools: []anthropic.ToolUnionParam{
  		{OfComputerToolset20260801: &anthropic.ComputerToolset20260801Param{}},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Open the display settings.")),
  	},
  })
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(4096L)
      // no beta header; the toolset entry takes no name or display size
      .addTool(ComputerToolset20260801.builder().build())
      .addUserMessage("Open the display settings.")
      .build();

  client.messages().create(params);
  ```

  ```php PHP
  $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 4096,
      // no beta header; the toolset entry takes no name or display size
      tools: [ComputerToolset20260801::with()],
      messages: [['role' => 'user', 'content' => 'Open the display settings.']],
  );
  ```

  ```ruby Ruby
  client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 4096,
    # no beta header; the toolset entry takes no name or display size
    tools: [Anthropic::ComputerToolset20260801.new],
    messages: [{ role: "user", content: "Open the display settings." }]
  )
  ```

  ```rust Rust
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(4096)
      // no beta header; the toolset entry takes no name or display size
      .add_tool(ComputerToolset20260801::new())
      .messages([MessageParam::user("Open the display settings.")])
      .build();
  client.messages().create(params).await?;
  ```
</CodeGroup>

</Where>

<Where from-model="opus-5-5 sonnet-5-5" label="Claude Opus 5.5 or Claude Sonnet 5.5">

### Computer use on Amazon Bedrock requires the toolset

On Amazon Bedrock, Claude Opus 5.6 [rejects the `computer_20251124` tool](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#computer-use-toolset) with a 400 error, although your current model accepts it. To [move to the toolset](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool#migrate-from-computer-20251124), declare `computer_toolset_20260801`, drop the earlier version’s beta header, and update your agent loop.

</Where>

<Where from-model="opus-4-1" label="Claude Opus 4.1">

### Earlier tool versions need an update

Claude Opus 5.6 accepts only the `text_editor_20250728` version of the [text editor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/text-editor-tool). Declare it with the name `str_replace_based_edit_tool`, and remove any code that uses the `undo_edit` command:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    In the request body, replace the text editor’s `tools` entry with `{"type": "text_editor_20250728", "name": "str_replace_based_edit_tool"}`.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    In the request body, replace the text editor’s `tools` entry with `{"type": "text_editor_20250728", "name": "str_replace_based_edit_tool"}`.
  </CodeGroupItem>

  ```python Python
  # Before
  tools = [{"type": "text_editor_20250124", "name": "str_replace_editor"}]

  # After
  tools = [{"type": "text_editor_20250728", "name": "str_replace_based_edit_tool"}]
  ```

  ```typescript TypeScript
  // Before
  const legacyTools = [{ type: "text_editor_20250124", name: "str_replace_editor" }];

  // After
  const tools = [{ type: "text_editor_20250728", name: "str_replace_based_edit_tool" }];
  ```

  ```csharp C#
  var parameters = new MessageCreateParams
  {
      // Before: {"type": "text_editor_20250124", "name": "str_replace_editor"}
      // After:
      Tools = [new ToolTextEditor20250728()],
      // ...
  };
  ```

  ```go Go
  params := anthropic.MessageNewParams{
  	// Before: {"type": "text_editor_20250124", "name": "str_replace_editor"}
  	// After:
  	Tools: []anthropic.ToolUnionParam{
  		{OfTextEditor20250728: &anthropic.ToolTextEditor20250728Param{}},
  	},
  	// ...
  }
  ```

  ```java Java
  MessageCreateParams params = MessageCreateParams.builder()
      // Before: {"type": "text_editor_20250124", "name": "str_replace_editor"}
      // After:
      .addTool(ToolTextEditor20250728.builder().build())
      // ...
      .build();
  ```

  ```php PHP
  $message = $client->messages->create(
      // Before: ['type' => 'text_editor_20250124', 'name' => 'str_replace_editor']
      // After:
      tools: [new ToolTextEditor20250728()],
      // ...
  );
  ```

  ```ruby Ruby
  # Before
  legacy_tools = [{ type: "text_editor_20250124", name: "str_replace_editor" }]

  # After
  tools = [{ type: "text_editor_20250728", name: "str_replace_based_edit_tool" }]
  ```

  ```rust Rust
  // Before
  let tools = [ToolTextEditor20250124::new()];

  // After
  let tools = [ToolTextEditor20250728::new()];
  ```
</CodeGroup>

If you use `code_execution_20250522`, consider [upgrading to `code_execution_20260521`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool#upgrade-to-latest-tool-version) too.

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

### Some MCP server names return an error

With the [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector), Claude Opus 5.6 [rejects some server names](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#mcp-server-names), such as `localhost:8080`, which contains a colon. Short names made of ASCII letters, digits, hyphens, and underscores, such as `example-mcp`, need no change.

To check any other name, send a test request. If it fails, the 400 error gives the naming rules. To fix a rejected name:

* **In new conversations:** Rename the server in `mcp_servers` (java, php: `mcpServers`; csharp: `McpServers`; go: `MCPServers`) and `tools` (csharp, go: `Tools`).
* **In a running conversation:** Also rename it in the `server_name` (java, php: `serverName`; csharp, go: `ServerName`) of each `mcp_tool_use` block that you send back. That edits earlier turns, so you might need to [drop the failing blocks](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#drop-failing-blocks).

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-6" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.6">

### Fast mode requests can return an error

If [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) isn’t available for your Claude Opus 5.6 request, [`speed: "fast"` returns an error](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#fast-mode). Before you switch, [check where fast mode is available](https://platform.claude.com/docs/en/build-with-claude/fast-mode#feature-availability). Claude Opus 5.6 has it on Claude Models on Google Cloud (Anthropic managed) and Claude Models on Google Cloud (Google managed).

<Where from-model="opus-5-5 opus-5" label="Claude Opus 5.5 or Claude Opus 5">

Where it isn’t available, use Claude Opus 5.5 or move the request to standard speed:

</Where>

<Where from-model="opus-4-6" label="Claude Opus 4.6">

Your code might still send `speed: "fast"`, because Claude Opus 4.6 can accept it and run at standard speed. [Where Claude Opus 5.6 has fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode#feature-availability), those requests are billed at premium prices. To stay at standard speed:

</Where>

* **Messages API:** Remove `speed` (csharp, go: `Speed`), and the `fast-mode-2026-02-01` beta header if you send it.
* **Claude Managed Agents:** Remove `speed` (csharp, go: `Speed`) from the agent’s `model` (csharp, go: `Model`) object.

<Where from-model="opus-5-5" label="Claude Opus 5.5">

Before, on Claude Opus 5.5:

```json
{
  "model": "claude-opus-5-5",
  "max_tokens": 4096,
  "speed": "fast",
  "messages": [{ "role": "user", "content": "..." }]
}
```

After, on Claude Opus 5.6 at standard speed:

```json
{
  "model": "claude-opus-5-6",
  "max_tokens": 4096,
  "messages": [{ "role": "user", "content": "..." }]
}
```

On Microsoft Foundry, the deployment sets the speed instead. For standard speed, use a `claude-opus-5-6` deployment. For fast mode, keep your `claude-opus-5-5-fast` deployment.

</Where>

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Sonnet 5.5 or Claude Sonnet 5">

### Extended batch output isn’t available

On Claude Opus 5.6, a batch request with `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) [above 128,000 returns an error](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#extended-batch-output), even with the `output-300k-2026-03-24` beta header. On your current model, that header [raises the cap to 300,000](https://platform.claude.com/docs/en/build-with-claude/batch-processing#extended-output-beta). Request 128,000 tokens or fewer. If a workload needs longer output in a single turn, keep it on your current model.

</Where>

<Where from-model="opus-4-1" label="Claude Opus 4.1">

### Responses can stop at the context window limit

A response that fills the context window stops with `model_context_window_exceeded`. Without the `model-context-window-exceeded-2025-08-26` beta header, Claude Opus 4.1 returns a 400 error when your input plus `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) exceeds the window. Claude Opus 5.6 accepts the request if the input fits, so handle this stop reason:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    This workflow needs more logic than a single shell command. Use the Anthropic SDK to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This workflow needs more logic than a single shell command. Use the Anthropic SDK to run it.
  </CodeGroupItem>

  ```python Python
  response = client.messages.create(...)

  if response.stop_reason == "model_context_window_exceeded":
      # Handle context window limit appropriately
      pass
  ```

  ```typescript TypeScript
  const response = await client.messages.create(/* ... */);

  if (response.stop_reason === "model_context_window_exceeded") {
    // Handle context window limit appropriately
  }
  ```

  ```csharp C#
  var response = await client.Messages.Create(...);

  if (response.StopReason?.Raw() == "model_context_window_exceeded")
  {
      // Handle context window limit appropriately
  }
  ```

  ```go Go
  response, _ := client.Messages.New(ctx, params) // your existing request

  if response.StopReason == "model_context_window_exceeded" {
  	// Handle context window limit appropriately
  }
  ```

  ```java Java
  Message response = client.messages().create(...);

  StopReason reason = response.stopReason().orElse(StopReason.END_TURN);
  if (reason.equals(StopReason.of("model_context_window_exceeded"))) {
      // Handle context window limit appropriately
  }
  ```

  ```php PHP
  $response = $client->messages->create(...);

  if ($response->stopReason === 'model_context_window_exceeded') {
      // Handle context window limit appropriately
  }
  ```

  ```ruby Ruby
  response = client.messages.create(...)

  if response.stop_reason == :model_context_window_exceeded
    # Handle context window limit appropriately
  end
  ```

  ```rust Rust
  let response = client.messages().create(params).await?; // your existing request

  if response.stop_reason == Some(StopReason::ModelContextWindowExceeded) {
      // Handle context window limit appropriately
  }
  ```
</CodeGroup>

</Where>

## Other changes

These changes can affect your application even when every request succeeds:

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 sonnet-5-5 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Sonnet 5.5 or Claude Sonnet 5">

* **Default effort:** The default drops from `high` to `medium`, so a request that omits [effort](https://platform.claude.com/docs/en/build-with-claude/effort) runs one level lower. Set `output_config.effort` (java, php: `outputConfig.effort`; csharp, go: `OutputConfig.Effort`) to `high` to keep your current level. You can also [test several levels](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5).

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* **Thinking summaries:** Each summary [arrives only after the reasoning ends](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream). If your interface streams summaries, [show progress another way](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#showing-progress) or replace the summaries with [thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles), which are in beta. If you use LiteLLM or a client that waits for text, [raise your timeout](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#avoiding-timeouts).

</Where>

* **Model switches:** When a conversation [changes models](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#switching-models), keep sending its full history. The API drops any thinking block that the model can’t read, and doesn’t bill for it.

  * **To Claude Opus 5.6:** Reasoning carries over from Claude Opus 5.5, Claude Sonnet 5.6, Claude Haiku 5.5, and earlier models in those classes. Among Claude Fable and Claude Mythos models, it carries over only from Claude Fable 5.2 and Claude Mythos 5.2.
  * **From Claude Opus 5.6:** Its reasoning doesn’t carry over to any other model, even in a rollback or a refusal fallback. If you switch back, the model reads its own blocks again.

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

* **Accounts:** Claude Opus 5.6’s thinking blocks [work only in the account that produced them](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#account-bound-thinking) or a linked one, and the API drops them elsewhere. If you use several accounts (organizations, on the Claude API), replay each stored conversation through its original account. To move conversations between your own organizations, ask your account team about linking them.

</Where>

* **Compaction (beta):** Claude Opus 5.6 writes long [compaction](https://platform.claude.com/docs/en/build-with-claude/compaction) summaries, so a low `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) can leave one cut off or missing. On requests that can compact, set the limit to at least 16,000. At `xhigh` or `max` effort, set it to at least 64,000.

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* **Context editing (beta):** Claude 5.5 and earlier models get a warning before [context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) clears tool results, and Claude Opus 5.6 doesn’t. Check that your agent saves the results it needs in time, for example with the [memory tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/memory-tool). If it doesn’t, list the tools that return them in the [`exclude_tools` option](https://platform.claude.com/docs/en/build-with-claude/context-editing#configuration-options-for-tool-result-clearing).

</Where>

* **System messages:** In a system message right after tool results, the model might ignore text such as a decision or a handoff note. [Open with a line that introduces the text](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#placement-after-tool-results).
* **Responses with no text:** If the model answers through a tool, such as one that messages the user, the model’s response to the tool result might have no `text` block. Check that the block exists before you read it.
* **Rate limits:** On the Claude API, Claude Opus 5.6 shares its [rate limits](https://platform.claude.com/docs/en/api/rate-limits#rate-limits) with Claude Opus 5.5, including any custom limits. It has its own [ramp limit](https://platform.claude.com/docs/en/api/rate-limits#ramp-limits), so move heavy traffic gradually.

<Where from-model="opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

### Changes from earlier releases

<Where from-model="sonnet-5" label="Claude Sonnet 5">

The [minimum cacheable prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#cache-limitations) drops from 1,024 tokens to 512, so shorter prompts can be cached with no code change.

</Where>

<Where from-model="opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

Claude Opus 5.6 also includes these changes from models released after yours:

</Where>

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* **Tokenizer:** The same text can take up to about 35 percent more tokens. Add headroom to `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`), compaction triggers, and cost estimates. Check any client-side estimates against [token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting).

* **Images:** [High-resolution image support](https://platform.claude.com/docs/en/build-with-claude/vision#high-resolution-image-support-on-claude-opus-4-7) is automatic. The limits rise from 1,568 to 2,576 pixels on the long edge, and from 1,568 to 4,784 visual tokens.

  * **Cost:** A full-resolution image can use about three times as many tokens. Downsample it if you don’t need the extra detail.
  * **Coordinates:** If your code [rescales point or bounding-box coordinates](https://platform.claude.com/docs/en/build-with-claude/vision-coordinates#rescale-coordinates-when-you-cannot-pre-resize), use the higher limits. The lower ones can give wrong coordinates.

* **Progress updates:** Claude Opus 5.6 writes its own updates during long agentic tasks. If you force status messages on a schedule, such as after every three tool calls, [prompt for progress updates](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#user-facing-progress-updates) instead.

</Where>

<Where from-model="opus-4-5 opus-4-1" label="Claude Opus 4.5 or Claude Opus 4.1">

* **Tool input:** The model might escape Unicode characters or forward slashes differently, so read a tool call’s `input` (csharp, go: `Input`) with a standard JSON parser. <Where from-model="opus-4-1" label="Claude Opus 4.1">String parameters also keep their leading and trailing newlines, so check any tool that matches strings exactly.</Where>
* **Context window:** The [context window](https://platform.claude.com/docs/en/build-with-claude/context-windows) grows from 200k to 1M tokens, with no beta header.

</Where>

<Where from-model="opus-4-1" label="Claude Opus 4.1">

* **Earlier thinking:** Thinking blocks from earlier turns [stay in context](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching#blocks-kept-by-model) and count as input tokens. Claude Opus 4.1 strips them.

</Where>

<Where from-model="opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* **Priority Tier:** Claude Opus 5.6 doesn’t support [Priority Tier](https://platform.claude.com/docs/en/api/service-tiers#supported-models). If your organization has a commitment, plan capacity separately.
* **Prompt caching:** The [minimum cacheable prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#cache-limitations) drops to 512 tokens, so shorter prompts can be cached with no code change.

</Where>

<Where from-model="opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* **Browser use:** Claude Opus 5.6 supports the [browser use tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-tool) for tasks inside webpages.

</Where>

</Where>

### Refusals and fallback

Claude Opus 5.6’s safety classifiers can decline a request. The response then has `stop_reason: "refusal"`, and `stop_details.category` (java, php: `stopDetails.category`; csharp, go: `StopDetails.Category`) gives the [refusal category](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories). <Where from-model="opus-5-5" label="Claude Opus 5.5">Code that already reads a refusal needs no change.</Where> <Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">The categories differ from Claude Sonnet 5.5’s, so if your code branches on them, add `cryptanalysis` and review the rest.</Where> <Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">The following example [checks for a refusal](https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/handle-streaming-refusals):</Where>

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    This workflow needs more logic than a single shell command. Use the Anthropic SDK to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This workflow needs more logic than a single shell command. Use the Anthropic SDK to run it.
  </CodeGroupItem>

  ```python Python
  response = client.messages.create(...)

  if response.stop_reason == "refusal":
      # Handle refusal appropriately
      pass
  ```

  ```typescript TypeScript
  const response = await client.messages.create(/* ... */);

  if (response.stop_reason === "refusal") {
    // Handle refusal appropriately
  }
  ```

  ```csharp C#
  var response = await client.Messages.Create(...);

  if (response.StopReason?.Value() == StopReason.Refusal)
  {
      // Handle refusal appropriately
  }
  ```

  ```go Go
  response, _ := client.Messages.New(ctx, params) // your existing request

  if response.StopReason == anthropic.StopReasonRefusal {
  	// Handle refusal appropriately
  }
  ```

  ```java Java
  Message response = client.messages().create(...);

  StopReason reason = response.stopReason().orElse(StopReason.END_TURN);
  if (reason.equals(StopReason.REFUSAL)) {
      // Handle refusal appropriately
  }
  ```

  ```php PHP
  $response = $client->messages->create(...);

  if ($response->stopReason === 'refusal') {
      // Handle refusal appropriately
  }
  ```

  ```ruby Ruby
  response = client.messages.create(...)

  if response.stop_reason == :refusal
    # Handle refusal appropriately
  end
  ```

  ```rust Rust
  let response = client.messages().create(params).await?; // your existing request

  if response.stop_reason == Some(StopReason::Refusal) {
      // Handle refusal appropriately
  }
  ```
</CodeGroup>

</Where>

You can retry a refused request on another model. Claude Opus 5.6’s permitted fallback models are `claude-opus-5-5`, `claude-opus-5`, and `claude-opus-4-8`. Choose one of these [fallback approaches](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#picking-a-fallback-approach):

* **[Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) (beta):** On a [supported platform](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback#feature-availability), send the `server-side-fallback-2026-07-01` beta header. Set `fallbacks` (csharp, go: `Fallbacks`) to [a list of permitted models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback#name-your-own-fallback-models) or to `"default"`.

  * With `"default"`, [the refusal’s category decides the model](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests#default-routing). If that category has no default model, the refusal stands.
  * A `general_harms` or `reasoning_extraction` refusal stands even if you name fallback models. For `reasoning_extraction`, [change the prompt](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) instead.

* **Client-side fallback:** Use the [SDK middleware](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) or [your own retry](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model). [Fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) (beta) applies to the permitted models.

<Where from-model="opus-5-5" label="Claude Opus 5.5">In LLM development and in [cryptography and math research](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#math-research-refusals), Claude Opus 5.6 can decline more requests than Claude Opus 5.5. It might also decline some biology requests that Claude Opus 5.5 answers.</Where> <Where from-model="opus-5" label="Claude Opus 5">Claude Opus 5.6’s classifiers cover more categories than Claude Opus 5’s.</Where> <Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">Claude Opus 5.6 can decline more biology requests than Claude Sonnet 5.5.</Where> Plan for [safeguard refusals](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#safeguard-refusals) if you work in these areas:

* **Biology research:** Refusals have the `bio` category. If they affect your organization’s life sciences work on the Claude API, apply to the [Life Sciences Verification Program](https://www.anthropic.com/news/life-sciences-verification-program).
* **LLM development:** Refusals have the `frontier_llm` category. For background, see Anthropic’s [post on AI research safeguards](https://www.anthropic.com/news/expanding-safeguards-ai-research).
* **Cryptography research and related math:** Refusals have the `cryptanalysis` category.
* **Cybersecurity:** If legitimate security work gets `cyber` refusals, apply to the [Cyber Verification Program](https://support.claude.com/en/articles/14604842-real-time-cyber-safeguards-on-claude-opus-and-sonnet). The program doesn’t lift cryptography refusals.

## Recommended changes

To tune your application for Claude Opus 5.6, make these changes:

* **Test several effort levels:** A level doesn’t mean the same amount of thinking on every model. Start at `medium`, and [compare quality, cost, and latency](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#calibrate-effort) on your own tasks.
* **Revisit `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`):** Thinking counts toward it, so a low limit can cut off a long turn. Start at 128,000 for agentic coding or 64,000 for other work at `xhigh` or `max` effort. At those limits, [stream the response](https://platform.claude.com/docs/en/api/errors#long-requests).
* **Check your tool loop:** Claude Opus 5.6 [calls server and client tools together](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools#mixing-server-tools-and-client-tools-in-one-turn) more often than Claude Opus 5.5. Reply to those responses with only `tool_result` blocks, or the request returns a 400 error.
* **Review your prompts:** Compared with Claude Opus 5.5, the model writes more concisely and can read more on research tasks. It can also start calling tools before it states a plan. Its [time estimates](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#time-estimates) usually assume that it does the work. If people will do the work, say so in the prompt. To steer these behaviors, follow [Prompting Claude Opus 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6). <Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">Also check any instructions tuned for your current model against [Prompting Claude Opus 5.5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5).</Where>

<Where from-model="opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* **Try task budgets:** A [task budget](https://platform.claude.com/docs/en/build-with-claude/task-budgets) (beta) tells the model how many tokens it has for a full agentic loop. It needs the `task-budgets-2026-03-13` beta header.

</Where>

<Where from-model="opus-4-7 opus-4-6" label="Claude Opus 4.7 or Claude Opus 4.6">

* **Remove beta headers:** Claude Opus 5.6 serves its full 1M token [context window](https://platform.claude.com/docs/en/build-with-claude/context-windows) without a beta header, so remove any that you send for it.

</Where>

<Where from-model="opus-4-5 opus-4-1" label="Claude Opus 4.5 or Claude Opus 4.1">

* **Remove beta headers:** Claude Opus 5.6 needs fewer headers, so update your requests:

  * Remove `interleaved-thinking-2025-05-14`. <Where from-model="opus-4-5" label="Claude Opus 4.5">Also remove `effort-2025-11-24`.</Where> <Where from-model="opus-4-1" label="Claude Opus 4.1">Also remove `token-efficient-tools-2025-02-19` and `output-128k-2025-02-19`.</Where>
  * Replace `fine-grained-tool-streaming-2025-05-14` with `eager_input_streaming: true` on each user-defined tool that needs fine-grained streaming.
  * Once a request uses no beta feature, send it with the SDK’s standard Messages method.

</Where>

## Migration checklist

The steps differ by starting model, so select yours under **Migrating from**.

Where an item changes `system` (ruby: `system_`; csharp, go: `System`) or `tools` (csharp, go: `Tools`), apply it in new conversations. To apply it in a running one, you might need to [drop the failing blocks](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#drop-failing-blocks).

<Where from-model="opus-5-5" label="Claude Opus 5.5">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="opus-5" label="Claude Opus 5">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="opus-4-8" label="Claude Opus 4.8">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="opus-4-7" label="Claude Opus 4.7">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="opus-4-6" label="Claude Opus 4.6">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="opus-4-5" label="Claude Opus 4.5">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="opus-4-1" label="Claude Opus 4.1">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="sonnet-5" label="Claude Sonnet 5">

To migrate to Claude Opus 5.6, make these changes:

</Where>

<Where from-model="sonnet-5-6" label="Claude Sonnet 5.6">

To migrate to Claude Opus 5.6, make these changes:

</Where>

* Check that your platform offers Claude Opus 5.6. Then, [update the model ID](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#use-the-claude-opus-5-6-model-id) and any SDK, framework, or gateway that needs to recognize it.
* [Check your endpoint and regional prefix](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#use-the-claude-opus-5-6-model-id) on Amazon Bedrock.
* [Create a deployment hosted on Anthropic](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#use-the-claude-opus-5-6-model-id) if you use Microsoft Foundry.

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* [Use a global or multi-region endpoint](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#use-the-claude-opus-5-6-model-id) if you call the model through Claude Models on Google Cloud (Google managed).

</Where>

<Where from-model="opus-4-8 opus-4-7 opus-4-6 sonnet-5" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Sonnet 5">

* [Use a supported advisor](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#request-requirements) with the advisor tool, and expect encrypted advice.

</Where>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

* [Replace any Sonnet model](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#request-requirements) that you name as an advisor or a fallback.

</Where>

<Where from-model="sonnet-5-6" label="Claude Sonnet 5.6">

* [Replace any Sonnet model](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#request-requirements) that you name as an advisor or a fallback.

</Where>

* [Meet the data retention requirement](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#data-retention) if you have ZDR or use a cloud platform.

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

* [Remove the `disabled` thinking type](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#thinking-cant-be-disabled).

</Where>

<Where from-model="sonnet-5-5" label="Claude Sonnet 5.5">

* [Remove the `between_tools` thinking type](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#remove-between-tools).

</Where>

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* [Replace thinking budgets](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#choosing-an-effort-level) with an effort level.

</Where>

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Handle thinking blocks](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#thinking-in-every-response) in every response, and budget for their tokens.
* [Ask for summaries](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#text-between-tool-calls) with `display` (ruby: `display_`; csharp, go: `Display`) if you show thinking or the text between tool calls.

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Keep earlier turns unchanged](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#keep-earlier-turns-unchanged), and send every thinking block back.
* [Pin MCP tool lists](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#keep-earlier-turns-unchanged) (beta) if you use the MCP connector.

</Where>

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

* [Replace forced tool use](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#forced-tool-use) with `auto`.

</Where>

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* [Remove sampling parameters](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#opus-46-breaking-changes).

</Where>

<Where from-model="opus-4-5 opus-4-1" label="Claude Opus 4.5 or Claude Opus 4.1">

* [Remove prefilled assistant turns](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#breaking-changes-from-claude-opus-45).

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Handle output that fails your schema](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#schema-checks) if you use structured outputs or strict tools.
* [Remove nonstandard schema keywords](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#schema-keywords), such as `nullable`, from output schemas and strict tools.

</Where>

<Where from-model="opus-4-5 opus-4-1" label="Claude Opus 4.5 or Claude Opus 4.1">

* [Replace `output_format`](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#output-format) with `output_config.format` (ruby: `output_config.format_`; java, php: `outputConfig.format`; csharp, go: `OutputConfig.Format`).

</Where>

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

* [Move computer use to the toolset](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#computer-use-toolset), and update your agent loop.

</Where>

<Where from-model="opus-5-5 sonnet-5-5" label="Claude Opus 5.5 or Claude Sonnet 5.5">

* [Replace the `computer_20251124` tool](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#computer-use-on-amazon-bedrock) with the toolset on Amazon Bedrock.

</Where>

<Where from-model="opus-4-1" label="Claude Opus 4.1">

* [Update the text editor tool](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#additional-breaking-changes) if you use an earlier version.

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Rename any MCP server](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#mcp-server-names) that the API rejects.

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-6" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.6">

* [Check requests that ask for fast mode](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#fast-mode).

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Limit each batch request](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#batch-output) to 128,000 output tokens.

</Where>

<Where from-model="opus-4-1" label="Claude Opus 4.1">

* [Handle the `model_context_window_exceeded` stop reason](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#context-window-stop-reason).

</Where>

<Where from-model="opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 sonnet-5-5 sonnet-5" label="Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Set the effort level](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes) explicitly.

</Where>

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Show progress and avoid timeouts](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#thinking-summaries) if you stream summaries, use LiteLLM, or have a client that waits for text.

</Where>

* [Keep sending the full history](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#switching-models) when a conversation changes models.

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5">

* [Keep each conversation in its original account](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#replay-thinking-blocks-through-the-producing-account), or a linked one, if you use several accounts.

</Where>

* [Leave room for long summaries](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#compaction-max-tokens) if you use compaction.

<Where from-model="opus-5-5 opus-5 opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1 sonnet-5-5 sonnet-5" label="Claude Opus 5.5 or Claude Opus 5 or Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1 or Claude Sonnet 5.5 or Claude Sonnet 5">

* [Check that your agent saves tool results](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#context-editing-warning) if it uses context editing.

</Where>

* [Add an introductory line](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#system-messages-after-tool-results) if you send a decision or a handoff note in a system message after tool results.
* [Handle responses with no text](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#responses-with-no-text) if the model answers through a tool.
* [Move heavy traffic gradually](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#rate-limits) on the Claude API.

<Where from-model="opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* [Allow for higher token counts](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#token-counting) in your limits and estimates.
* [Recheck costs and coordinates](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#image-limits) if you send images.
* [Replace forced status messages](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#behavior-changes) with progress updates.

</Where>

<Where from-model="opus-4-5 opus-4-1" label="Claude Opus 4.5 or Claude Opus 4.1">

* [Check how you read tool input](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#tool-parameter-quoting).

</Where>

<Where from-model="opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* [Plan capacity without Priority Tier](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#other-differences) if you have a commitment.

</Where>

* [Plan for refusals](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#fallback-models), and set up a fallback.
* [Test several effort levels](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5).
* [Revisit your output token limit](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5).
* [Check your tool loop](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5) if you use both server and client tools.
* [Review your prompts](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5).

<Where from-model="opus-4-8 opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.8 or Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* [Try task budgets](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-4-8) (beta) for agentic work.

</Where>

<Where from-model="opus-4-7 opus-4-6 opus-4-5 opus-4-1" label="Claude Opus 4.7 or Claude Opus 4.6 or Claude Opus 4.5 or Claude Opus 4.1">

* [Remove beta headers](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5) that the model doesn’t need.

</Where>

* Test in a development environment before you switch production traffic.

## More on Claude Opus 5.6

<CardGroup cols={3}>
  <Card title="Claude Opus 5.6" icon="book" href="https://platform.claude.com/docs/en/models/opus-5-6/overview">
    Model IDs, limits, and prices.
  </Card>

  <Card title="What’s new in Claude Opus 5.6" icon="sparkle" href="https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6">
    Changes from Claude Opus 5.5.
  </Card>

  <Card title="Prompting Claude Opus 5.6" icon="lightbulb" href="https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6">
    What to change in your prompts.
  </Card>
</CardGroup>
