---
title: Troubleshooting structured outputs
url: https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting
description: Fix responses that don't match your schema, unexpected values, and schema errors.
featureMetadata:
  status: stable
  zdr:
    eligibility: qualified
    note: "Restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). Your prompts and Claude's outputs are not stored. Only the JSON schema is cached, for up to 24 hours since last use. This also covers strict tool use (`strict: true` on tools), which uses the same grammar pipeline."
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

Parse JSON output only when `stop_reason` is `end_turn`, and a strict tool’s input only when it’s `tool_use`. With any other stop reason, the output might not match your schema.

Some causes differ on Claude 5.5 and earlier models, such as enum values with different capitalization. See [Structured outputs on Claude 5.5 and earlier](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/earlier-models).

## The JSON is cut off

Retry with a higher `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) value to get the complete structured output. Leave room for about twice the output you expect, including thinking. Thinking tokens count toward that limit, and [thinking is on by default for many models](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#thinking-types-by-model). Output that the response doesn’t return can count toward it too.

A response that is cut off this way has `stop_reason: "max_tokens"` and can stop before it reaches the limit. Its output might be short, empty, or incomplete, and not match your schema.

A [stop sequence](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons#stop-sequence) ends the JSON early only at a place where your schema allows that text, such as inside a string. Elsewhere, it counts as output that doesn’t match.

## A request returns a 429 or 529 error before Claude runs

Retry later. The API can return these errors while it compiles a JSON output schema. For the causes, see [Schema compilation](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#schema-compilation) in Structured outputs schema rules.

## Claude refuses the request

If a property asks for the model’s thinking or step-by-step reasoning, ask for a short explanation instead. Such a property might lead to a `reasoning_extraction` refusal. For the details, see [Reasoning extraction](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) in Refusal categories.

Claude keeps its safety and helpfulness properties with structured outputs. If Claude refuses a request for safety reasons:

* The response has a 200 status code and `stop_reason: "refusal"`.
* You’re billed for the tokens generated.
* The output might not match your schema, because the refusal message takes precedence over schema constraints.

## A strict tool call is missing or cut off

Run tools only when the stop reason is `tool_use`. At an early stop, a strict tool call that doesn’t match its schema is left out, with the calls after it. On a stream, its block can stay open. At a stop sequence, a refusal, or the context window limit, the response can keep a cut-off call if it matches. A value in it can be incomplete.

## A value is made up or missing

Keep the property required, and allow `null` if your input might lack a value for it. Otherwise, Claude might make up a value. Claude might also skip an optional property, even when your input has a value for it.

## An array stops after its first item

In JSON outputs, this can happen when the last property of each item is long free text, such as a note. Make that property required, allowing `null` if your input might lack it, and list a short required property after it.

## A field comes back as an empty object

List the object’s keys, or use an array if you don’t know them. See [Objects with arbitrary keys](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#objects-with-arbitrary-keys) in Structured outputs schema rules.

## The API rejects the schema with a 400 error

Remove the [unsupported features](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#unsupported-features) from your schema, and any [nonstandard keyword](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#schema-keywords) that the error names. Most SDK helpers can [transform a schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers#how-sdk-transformation-works) that uses unsupported constraints.

## The schema is too complex

If a request hits the [complexity limits](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#schema-complexity-limits) or returns `Schema is too complex for compilation.`, try these strategies in order:

1. **Mark only critical tools as strict.** If you have many tools, reserve strict tool use for those where schema violations cause real problems, and rely on Claude’s natural adherence for simpler tools.
2. **Simplify nested structures.** Deeply nested objects with optional fields compound the complexity. Flatten structures where possible.
3. **Split into multiple requests.** If you have many strict tools, consider splitting them across separate requests or subagents.

On Claude 5.5 and earlier models, also [reduce optional parameters](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/earlier-models#complexity-limits).

For persistent issues with valid schemas, [contact support](https://support.claude.com/en/articles/9015913-how-to-get-support) with your schema definition.

## The stop reason is `schema_enforcement_failed`

In rare cases, a response might not match your schema. On models later than Claude 5.5, this stop reason can tell you when. To recover, follow these steps:

1. Discard the response. Don’t run its tool calls, and leave it out of your conversation history.
2. Server tools might have run already, and they can run again. Send the request again from your own code. Your request is valid, so it can succeed. On a message thread, send it in a new create request.
3. If it fails again, check that your prompt and your schema ask for the same keys and values.
4. If they do, log the request or send it to a person instead of dropping it. Sending it again might not help if the input lacks a value that your schema requires or is a case that your schema can’t express.

The following example shows the check for step 1. It parses the JSON only if the stop reason is `end_turn`:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    This workflow needs more logic than a single shell command. Use the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) to run it.
  </CodeGroupItem>

  ```python Python
  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[
          {
              "role": "user",
              "content": "Extract the name: John Smith wants a demo.",
          }
      ],
      output_config={
          "format": {
              "type": "json_schema",
              "schema": {
                  "type": "object",
                  "properties": {"name": {"type": "string"}},
                  "required": ["name"],
                  "additionalProperties": False,
              },
          }
      },
  )

  if response.stop_reason == "end_turn":
      texts = [block.text for block in response.content if block.type == "text"]
      print(json.loads(texts[-1])["name"])
  else:
      print(f"No usable output: {response.stop_reason}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{ role: "user", content: "Extract the name: John Smith wants a demo." }],
    output_config: {
      format: {
        type: "json_schema",
        schema: {
          type: "object",
          properties: { name: { type: "string" } },
          required: ["name"],
          additionalProperties: false
        }
      }
    }
  });

  const textBlock = response.content.filter((block) => block.type === "text").at(-1);
  if (response.stop_reason === "end_turn" && textBlock) {
    console.log(JSON.parse(textBlock.text).name);
  } else {
    console.log(`No usable output: ${response.stop_reason}`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var response = await client.Messages.Create(new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 1024,
      Messages = [new UserMessageParam { Content = "Extract the name: John Smith wants a demo." }],
      OutputConfig = new OutputConfig
      {
          Format = new JsonOutputFormat
          {
              Schema = new Dictionary<string, JsonElement>
              {
                  ["type"] = JsonSerializer.SerializeToElement("object"),
                  ["properties"] = JsonSerializer.SerializeToElement(new { name = new { type = "string" } }),
                  ["required"] = JsonSerializer.SerializeToElement(new[] { "name" }),
                  ["additionalProperties"] = JsonSerializer.SerializeToElement(false),
              },
          },
      },
  });

  if (response.StopReason == "end_turn")
  {
      var textBlock = response.Content.Select(block => block.Value).OfType<TextBlock>().Last();
      var contact = JsonSerializer.Deserialize<JsonElement>(textBlock.Text);
      Console.WriteLine(contact.GetProperty("name"));
  }
  else
  {
      Console.WriteLine($"No usable output: {response.StopReason?.Raw()}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 1024,
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Extract the name: John Smith wants a demo.")),
  	},
  	OutputConfig: anthropic.OutputConfigParam{
  		Format: anthropic.JSONOutputFormatParam{
  			Schema: map[string]any{
  				"type":                 "object",
  				"properties":           map[string]any{"name": map[string]string{"type": "string"}},
  				"required":             []string{"name"},
  				"additionalProperties": false,
  			},
  		},
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }

  if response.StopReason != anthropic.StopReasonEndTurn {
  	fmt.Printf("No usable output: %s\n", response.StopReason)
  	return
  }

  var text string
  for _, block := range response.Content {
  	if variant, ok := block.AsAny().(anthropic.TextBlock); ok {
  		text = variant.Text
  	}
  }
  var contact struct {
  	Name string `json:"name"`
  }
  if err := json.Unmarshal([]byte(text), &contact); err != nil {
  	log.Fatal(err)
  }
  fmt.Println(contact.Name)
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  JsonOutputFormat.Schema schema = JsonOutputFormat.Schema.builder()
      .putAdditionalProperty("type", JsonValue.from("object"))
      .putAdditionalProperty("properties", JsonValue.from(Map.of("name", Map.of("type", "string"))))
      .putAdditionalProperty("required", JsonValue.from(List.of("name")))
      .putAdditionalProperty("additionalProperties", JsonValue.from(false))
      .build();

  Message response = client.messages().create(MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(1024)
      .outputConfig(OutputConfig.builder()
          .format(JsonOutputFormat.builder().schema(schema).build())
          .build())
      .addUserMessage("Extract the name: John Smith wants a demo.")
      .build());

  StopReason stopReason = response.stopReason().orElseThrow();
  if (stopReason.equals(StopReason.END_TURN)) {
      String text = response.content().stream()
          .flatMap(block -> block.text().stream())
          .toList()
          .getLast()
          .text();
      IO.println(new ObjectMapper().readTree(text).get("name").asText());
  } else {
      IO.println("No usable output: " + stopReason);
  }
  ```

  ```php PHP
  use Anthropic\Messages\JSONOutputFormat;
  use Anthropic\Messages\Model;
  use Anthropic\Messages\OutputConfig;
  use Anthropic\Messages\TextBlock;

  $client = new Client();

  $response = $client->messages->create(
      maxTokens: 1024,
      messages: [['role' => 'user', 'content' => 'Extract the name: John Smith wants a demo.']],
      model: Model::CLAUDE_OPUS_5_6,
      outputConfig: OutputConfig::with(format: JSONOutputFormat::with(schema: [
          'type' => 'object',
          'properties' => ['name' => ['type' => 'string']],
          'required' => ['name'],
          'additionalProperties' => false,
      ])),
  );

  $textBlock = array_find(array_reverse($response->content), static fn ($block): bool => $block instanceof TextBlock);
  if ($response->stopReason === 'end_turn' && $textBlock instanceof TextBlock) {
      /** @var array{name: string} $contact */
      $contact = json_decode($textBlock->text, associative: true);
      echo $contact['name'], "\n";
  } else {
      echo "No usable output: {$response->stopReason}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  response = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    messages: [{ role: "user", content: "Extract the name: John Smith wants a demo." }],
    output_config: {
      format: {
        type: "json_schema",
        schema: {
          type: "object",
          properties: { name: { type: "string" } },
          required: ["name"],
          additionalProperties: false
        }
      }
    }
  )

  if response.stop_reason == :end_turn
    text = response.content.grep(Anthropic::Models::TextBlock).last.text
    puts JSON.parse(text)["name"]
  else
    puts "No usable output: #{response.stop_reason}"
  end
  ```

  ```rust Rust
  // cargo add anthropic schemars serde --features anthropic/schemars,serde/derive
  #[derive(Deserialize, JsonSchema)]
  struct Contact {
      name: String,
  }

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let format = JsonOutputFormat::for_type::<Contact>();
      let question = MessageParam::user("Extract the name: John Smith wants a demo.");
      let params = MessageCreateParams::builder()
          .model(Model::ClaudeOpus5_6)
          .max_tokens(1024)
          .messages([question])
          .output_config(OutputConfig::new().format(format))
          .build();
      let response = client.messages().create(params).await?;

      if response.stop_reason == Some(StopReason::EndTurn) {
          let contact: Contact = response.parse_output()?;
          println!("{}", contact.name);
      } else if let Some(stop_reason) = response.stop_reason {
          println!("No usable output: {stop_reason}");
      }
      Ok(())
  }
  ```
</CodeGroup>

### What the response contains

Except in the cases under [Where the result differs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#where-the-result-differs), this stop reason isn’t an error:

* The response has a 200 status code and `stop_reason: "schema_enforcement_failed"`. `stop_details` is `null` (python: `None`; ruby: `nil`; java: `Optional.empty()`). On a stream, the `message_delta` event carries the stop reason.
* `content` can be empty, and the JSON can be cut short or absent.
* You’re billed for the response.
* A strict tool call that doesn’t match is left out, with the calls after it. Earlier calls can stay. On a stream, its block can stay open. See [Streaming strict tool calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use#streaming-strict-tool-calls).

### Where the result differs

These platforms and features change what you receive:

* **Amazon Bedrock:** The request returns a 400 error or, on a stream, ends with an error. For JSON outputs, the 400 error says that “the response could not be completed to match the schema.” The error on a stream might not give the reason.
* **[Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads#after-output-that-does-not-match):** The response can stay in the thread, so start a new thread without it. A stream that has already sent part of a strict tool call ends with an `error` event.
* **[Batch results](https://platform.claude.com/docs/en/build-with-claude/batch-processing#retrieving-batch-results):** The result type is `succeeded`.
* **[OpenAI SDK compatibility](https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk):** `finish_reason` is `length`, as at the token limit.

### SDK helpers

At `schema_enforcement_failed`, the SDK doesn’t retry the request. In Python and TypeScript, the helpers behave as follows:

* `client.messages.parse()` raises `pydantic.ValidationError` (typescript: `AnthropicError`) if the JSON is cut short. So does a stream helper with an output format. The error doesn’t name the stop reason. Catch it, or call `client.messages.create()` and check the stop reason before you parse.
* If `content` has no `text` block, `parsed_output` is `null` (python: `None`). Check the stop reason before you read it.
* A stream helper’s final message can end with a `tool_use` block whose `input` is incomplete.
* A tool runner doesn’t run the calls that stay. With an output format, it can raise the same error as `parse()`. For the exceptions, see [When output doesn’t match its schema](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner#when-output-does-not-match-its-schema) in Tool runner (SDK).

### Test your handling

To get this stop reason on purpose, send the following [raw JSON schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/raw-json-schema) with a short prompt to a [model that returns it](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons#schema-enforcement-failed). Each object must hold another one, so no JSON can match. [Recursive schemas aren’t supported](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#unsupported-features), but the API accepts this one, so use it only for this test. Set `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) to at least 1,024, or the request can stop at that limit first.

```json
{
  "type": "object",
  "properties": {
    "next": { "$ref": "#" }
  },
  "required": ["next"],
  "additionalProperties": false
}
```

With or without streaming, `content` holds only thinking or is empty, so this test doesn’t cover JSON that is cut short or strict tool calls. You’re billed for the request like any other.

## Next steps

<CardGroup cols={2}>
  <Card title="Structured outputs schema rules" icon="check" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules">
    Supported JSON Schema features, property order, complexity limits, and schema compilation.
  </Card>

  <Card title="Structured outputs" icon="book" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs">
    What structured outputs are, when to use them, and a first request.
  </Card>
</CardGroup>
