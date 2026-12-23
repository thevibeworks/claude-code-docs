---
title: Classifying content with structured outputs
url: https://platform.claude.com/docs/en/build-with-claude/structured-outputs/classify-content
description: Classify feedback by category, tags, and sentiment in JSON that matches a schema.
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

[Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) make Claude’s response follow a JSON schema that you send with the request. Use them to sort content, such as feedback, into categories that your code can act on.

## Classify customer feedback

This request asks for the feedback’s category, confidence score, tags, and sentiment:

<CodeGroup>
  <CodeGroupItem>
    This request sends the access token from your [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli). A workload, such as a CI job, uses a token from [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead. If you have a Developer API key, [send the key in place of the token](https://platform.claude.com/docs/en/manage-claude/api-keys#run-the-docs-samples-with-a-key).

    ```bash cURL
    curl https://api.anthropic.com/v1/messages \
      -H "content-type: application/json" \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -d '{
        "model": "claude-opus-5-6",
        "max_tokens": 1024,
        "messages": [
          {
            "role": "user",
            "content": "Classify this feedback: Great product, fast shipping!"
          }
        ],
        "output_config": {
          "format": {
            "type": "json_schema",
            "schema": {
              "type": "object",
              "properties": {
                "category": {"type": "string"},
                "confidence": {"type": "number"},
                "tags": {"type": "array", "items": {"type": "string"}},
                "sentiment": {"type": "string"}
              },
              "required": ["category", "confidence", "tags", "sentiment"],
              "additionalProperties": false
            }
          }
        }
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 1024
  messages:
    - role: user
      content: "Classify this feedback: Great product, fast shipping!"
  output_config:
    format:
      type: json_schema
      schema:
        type: object
        properties:
          category:
            type: string
          confidence:
            type: number
          tags:
            type: array
            items:
              type: string
          sentiment:
            type: string
        required:
          - category
          - confidence
          - tags
          - sentiment
        additionalProperties: false
  YAML
  ```

  ```python Python
  from pydantic import BaseModel

  client = Anthropic()


  class Classification(BaseModel):
      category: str
      confidence: float
      tags: list[str]
      sentiment: str


  feedback_text = "Great product, but the delivery was slow."
  response = client.messages.parse(
      model="claude-opus-5-6",
      max_tokens=1024,
      output_format=Classification,
      messages=[{"role": "user", "content": f"Classify this feedback: {feedback_text}"}],
  )

  print(response.parsed_output)
  ```

  ```typescript TypeScript
  import { z } from "zod";
  import { zodOutputFormat } from "@anthropic-ai/sdk/helpers/zod";

  const client = new Anthropic();

  const ClassificationSchema = z.object({
    category: z.string(),
    confidence: z.number(),
    tags: z.array(z.string()),
    sentiment: z.string()
  });

  const feedbackText = "Great product, but the delivery was slow.";
  const response = await client.messages.parse({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    output_config: { format: zodOutputFormat(ClassificationSchema) },
    messages: [{ role: "user", content: `Classify this feedback: ${feedbackText}` }]
  });

  console.log(response.parsed_output);
  ```

  ```csharp C#
  AnthropicClient client = new();

  string feedbackText = "Great product, fast shipping!";

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 1024,
      Messages = [new UserMessageParam { Content = $"Classify this feedback: {feedbackText}" }],
      OutputConfig = new OutputConfig
      {
          Format = new JsonOutputFormat
          {
              Schema = new Dictionary<string, JsonElement>
              {
                  ["type"] = JsonSerializer.SerializeToElement("object"),
                  ["properties"] = JsonSerializer.SerializeToElement(new
                  {
                      category = new { type = "string" },
                      confidence = new { type = "number" },
                      tags = new { type = "array", items = new { type = "string" } },
                      sentiment = new { type = "string" },
                  }),
                  ["required"] = JsonSerializer.SerializeToElement(new[] { "category", "confidence", "tags", "sentiment" }),
                  ["additionalProperties"] = JsonSerializer.SerializeToElement(false),
              },
          },
      },
  };

  var message = await client.Messages.Create(parameters);
  Console.WriteLine(message);
  ```

  ```go Go
  client := anthropic.NewClient()

  feedbackText := "Great product, fast shipping!"

  schema := map[string]any{
  	"type": "object",
  	"properties": map[string]any{
  		"category":   map[string]any{"type": "string"},
  		"confidence": map[string]any{"type": "number"},
  		"tags":       map[string]any{"type": "array", "items": map[string]any{"type": "string"}},
  		"sentiment":  map[string]any{"type": "string"},
  	},
  	"required":             []string{"category", "confidence", "tags", "sentiment"},
  	"additionalProperties": false,
  }

  response, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 1024,
  	OutputConfig: anthropic.OutputConfigParam{
  		Format: anthropic.JSONOutputFormatParam{
  			Schema: schema,
  		},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock(fmt.Sprintf("Classify this feedback: %s", feedbackText))),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }
  for _, block := range response.Content {
  	switch variant := block.AsAny().(type) {
  	case anthropic.TextBlock:
  		var result map[string]any
  		json.Unmarshal([]byte(variant.Text), &result)
  		fmt.Println(result)
  	}
  }
  ```

  ```java Java
  import com.fasterxml.jackson.annotation.JsonProperty;

  static class Classification {
      @JsonProperty("category")
      public String category;

      @JsonProperty("confidence")
      public double confidence;

      @JsonProperty("tags")
      public List<String> tags;

      @JsonProperty("sentiment")
      public String sentiment;
  }

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      String feedbackText = "Great product, fast shipping!";

      StructuredMessageCreateParams<Classification> params = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_6)
          .maxTokens(1024L)
          .outputConfig(Classification.class)
          .addUserMessage("Classify this feedback: " + feedbackText)
          .build();

      StructuredMessage<Classification> response = client.messages().create(params);
      Classification result = response.content().stream()
          .flatMap(block -> block.text().stream())
          .findFirst().orElseThrow().text();
      IO.println(result.category + " (" + result.confidence + ")");
  }
  ```

  ```php PHP
  use Anthropic\Lib\Concerns\StructuredOutputModelTrait;
  use Anthropic\Lib\Contracts\StructuredOutputModel;

  $client = new Client();

  class Classification implements StructuredOutputModel
  {
      use StructuredOutputModelTrait;

      public string $category;
      public float $confidence;
      public array $tags;
      public string $sentiment;
  }

  $feedbackText = 'Great product, fast shipping!';

  $message = $client->messages->create(
      maxTokens: 1024,
      messages: [
          ['role' => 'user', 'content' => "Classify this feedback: {$feedbackText}"]
      ],
      model: 'claude-opus-5-6',
      outputConfig: ['format' => Classification::class],
  );

  $result = $message->parsedOutput();
  if ($result instanceof Classification) {
      echo "{$result->category} ({$result->confidence}): {$result->sentiment}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  class Classification < Anthropic::BaseModel
    required :category, String
    required :confidence, Float
    required :tags, Anthropic::ArrayOf[String]
    required :sentiment, String
  end

  feedback_text = "Great product, fast shipping!"

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    output_config: { format: Classification },
    messages: [
      { role: "user", content: "Classify this feedback: #{feedback_text}" }
    ]
  )
  puts message.parsed_output
  ```

  ```rust Rust
  // cargo add anthropic schemars serde --features anthropic/schemars,serde/derive
  #[derive(Debug, Deserialize, JsonSchema)]
  struct Classification {
      category: String,
      confidence: f64,
      tags: Vec<String>,
      sentiment: String,
  }

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let feedback_text = "Great product, but the delivery was slow.";
      let question = MessageParam::user(format!("Classify this feedback: {feedback_text}"));
      let params = MessageCreateParams::builder()
          .model(Model::ClaudeOpus5_6)
          .max_tokens(1024)
          .messages([question])
          .build();
      let response = client.messages().parse::<Classification>(params).await?;
      println!("{:#?}", response.parsed_output?);
      Ok(())
  }
  ```
</CodeGroup>

## Next steps

<CardGroup cols={2}>
  <Card title="Structured outputs schema rules" icon="check" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules">
    Supported JSON Schema features, property order, complexity limits, and schema compilation.
  </Card>

  <Card title="Troubleshooting structured outputs" icon="wrench" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting">
    Fix cut-off JSON, schema errors, and unexpected values.
  </Card>
</CardGroup>
