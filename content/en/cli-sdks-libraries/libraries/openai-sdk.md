---
title: OpenAI SDK compatibility
url: https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk
description: Anthropic provides a compatibility layer that lets you use the OpenAI SDK to test the Claude API. With a few code changes, you can evaluate Anthropic model capabilities.
featureMetadata:
  status: stable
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
---

<Note>
  This compatibility layer is primarily intended to test and compare model capabilities, and is not considered a long-term or production-ready solution for most use cases. Although it is intended to remain fully functional and not have breaking changes, the priority is the reliability and effectiveness of the [Claude API](https://platform.claude.com/docs/en/api/overview).

  For more information on known compatibility limitations, see [Important OpenAI compatibility limitations](https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk#important-openai-compatibility-limitations).

  If you encounter any issues with the OpenAI SDK compatibility feature, share your feedback through this [compatibility feedback form](https://forms.gle/oQV4McQNiuuNbz9n8).
</Note>

<Tip>
  For the best experience and access to the full Claude API feature set ([PDF processing](https://platform.claude.com/docs/en/build-with-claude/pdf-support), [citations](https://platform.claude.com/docs/en/build-with-claude/citations), [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking), and [prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching)), use the native [Claude API](https://platform.claude.com/docs/en/api/overview).
</Tip>

## Getting started with the OpenAI SDK

To use the OpenAI SDK compatibility feature, you need to:

1. Use an official OpenAI SDK.

2. Change the following:

   * Update your base URL to point to the Claude API.
   * Replace your OpenAI key with a [Developer API key](https://platform.claude.com/keys/api-keys) from the Claude Console.
   * If your key is a [personal or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to the organization, also send the `anthropic-workspace-id` header on every request. For example, set it as a default header on the client. See [Select a workspace](https://platform.claude.com/docs/en/manage-claude/api-keys#select-a-workspace) on the Developer API keys page.
   * Update your model name to use a [Claude model](https://platform.claude.com/docs/en/models/overview).

3. Review the following sections for what features are supported.

### Quick start example

<CodeGroup exclude="shell, php">
  ```python Python
  import os

  from openai import OpenAI

  client = OpenAI(
      api_key=os.environ.get("ANTHROPIC_API_KEY"),  # Your Developer API key
      base_url="https://api.anthropic.com/v1/",  # the Claude API endpoint
  )

  response = client.chat.completions.create(
      model="claude-opus-5-6",  # Claude model name
      messages=[
          {"role": "system", "content": "You are a helpful assistant."},
          {"role": "user", "content": "Who are you?"},
      ],
  )

  print(response.choices[0].message.content)
  ```

  ```typescript TypeScript
  import OpenAI from "openai";

  const openai = new OpenAI({
    apiKey: process.env.ANTHROPIC_API_KEY, // Your Developer API key
    baseURL: "https://api.anthropic.com/v1/" // Claude API endpoint
  });

  const response = await openai.chat.completions.create({
    messages: [
      { role: "system", content: "You are a helpful assistant." },
      { role: "user", content: "Who are you?" }
    ],
    model: "claude-opus-5-6" // Claude model name
  });

  console.log(response.choices[0].message.content);
  ```

  ```csharp C#
  using System.ClientModel;
  using OpenAI;
  using OpenAI.Chat;

  ChatClient chatClient = new(
      model: "claude-opus-5-6", // Claude model name
      credential: new ApiKeyCredential(
          Environment.GetEnvironmentVariable("ANTHROPIC_API_KEY")), // Your Developer API key
      options: new OpenAIClientOptions()
      {
          Endpoint = new Uri("https://api.anthropic.com/v1/") // the Claude API endpoint
      });

  ChatCompletion completion = chatClient.CompleteChat(
      new SystemChatMessage("You are a helpful assistant."),
      new UserChatMessage("Who are you?"));

  Console.WriteLine(completion.Content[0].Text);
  ```

  ```go Go
  package main

  import (
  	"context"
  	"fmt"
  	"os"

  	"github.com/openai/openai-go/v3"
  	"github.com/openai/openai-go/v3/option"
  )

  func main() {
  	client := openai.NewClient(
  		option.WithAPIKey(os.Getenv("ANTHROPIC_API_KEY")),   // Your Developer API key
  		option.WithBaseURL("https://api.anthropic.com/v1/"), // the Claude API endpoint
  	)

  	response, err := client.Chat.Completions.New(context.Background(), openai.ChatCompletionNewParams{
  		Model: "claude-opus-5-6", // Claude model name
  		Messages: []openai.ChatCompletionMessageParamUnion{
  			openai.SystemMessage("You are a helpful assistant."),
  			openai.UserMessage("Who are you?"),
  		},
  	})
  	if err != nil {
  		panic(err)
  	}

  	fmt.Println(response.Choices[0].Message.Content)
  }
  ```

  ```java Java
  import com.openai.client.OpenAIClient;
  import com.openai.client.okhttp.OpenAIOkHttpClient;
  import com.openai.models.chat.completions.ChatCompletion;
  import com.openai.models.chat.completions.ChatCompletionCreateParams;

  void main() {
      OpenAIClient client = OpenAIOkHttpClient.builder()
          .apiKey(System.getenv("ANTHROPIC_API_KEY")) // Your Developer API key
          .baseUrl("https://api.anthropic.com/v1/") // the Claude API endpoint
          .build();

      ChatCompletionCreateParams params = ChatCompletionCreateParams.builder()
          .model("claude-opus-5-6") // Claude model name
          .addSystemMessage("You are a helpful assistant.")
          .addUserMessage("Who are you?")
          .build();

      ChatCompletion completion = client.chat().completions().create(params);
      IO.println(completion.choices().get(0).message().content().orElse(""));
  }
  ```

  <CodeGroupItem language="PHP">
    OpenAI has no official PHP SDK. To use Claude from PHP, use the Anthropic [PHP SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/php) instead.
  </CodeGroupItem>

  ```ruby Ruby
  require "openai"

  openai = OpenAI::Client.new(
    api_key: ENV["ANTHROPIC_API_KEY"], # Your Developer API key
    base_url: "https://api.anthropic.com/v1/" # the Claude API endpoint
  )

  response = openai.chat.completions.create(
    model: "claude-opus-5-6", # Claude model name
    messages: [
      {role: "system", content: "You are a helpful assistant."},
      {role: "user", content: "Who are you?"}
    ]
  )

  puts response.choices.first.message.content
  ```
</CodeGroup>

## Important OpenAI compatibility limitations

### API behavior

Here are the most substantial differences from using OpenAI:

* The Responses API (`POST /v1/responses`) is not supported. Use Chat Completions (`POST /v1/chat/completions`).
* The `strict` parameter for function calling is ignored, which means the tool use JSON is not guaranteed to follow the supplied schema. For schema enforcement, use the native [Claude API with structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs).
* `response_format` accepts only `json_schema` with `strict: true`. A request that sets `json_object` or `text` returns a 400 error.
* If a request with `response_format` ends with `finish_reason: "length"`, the JSON can be cut short or absent. Discard it, and send the request again with a higher `max_tokens` or `max_completion_tokens`. If it ends the same way, stop resending, and check that your prompt and your schema ask for the same keys and values. On models later than Claude 5.5, this value can also mean that the response doesn’t match your schema. To learn more, see [Troubleshooting structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#schema-enforcement-failed).
* Except on [Claude 5.5 and earlier models](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/earlier-models#schema-rules), a `response_format` schema can’t have a [keyword that isn’t part of JSON Schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#schema-keywords), such as a custom `x-order`. Such a request returns a 400 error. `nullable` is the exception: this layer accepts it on strings, numbers, booleans, arrays, and enums. `nullable` returns a 400 error on objects, next to `anyOf`, `allOf`, or `$ref`, and inside `allOf`.
* On Claude 4.7 and later models and Claude Mythos Preview, a `temperature` below 1 or a `top_p` other than `0.99` returns a 400 error. Omit both fields.
* On [some models](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use), a `tool_choice` that forces a tool call (`"required"` or a named function) returns a 400 error. Use `"auto"` instead.
* `reasoning_effort` is ignored. For how thinking works through the compatibility layer, see [Thinking support](https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk#thinking-support).
* Audio and file inputs are not supported. A request that includes an `input_audio` or `file` content part returns a 400 error.
* Prompt caching is not supported. To use prompt caching, use the native [Claude API](https://platform.claude.com/docs/en/api/overview).
* System/developer messages are hoisted and concatenated into the top-level `system` field, wherever they appear in the conversation. To add system instructions partway through a conversation, use [mid-conversation system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages) in the native Claude API.
* Depending on the model, text generated for a request that sets `temperature` or `top_p` to a value other than the Claude API’s default might not carry the [text watermark](https://platform.claude.com/docs/en/build-with-claude/text-watermark#sampling-settings). If you rely on the watermark, omit both parameters.

Most other unsupported fields are ignored without an error. [Request fields](https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk#request-fields) says how each field behaves.

### Output quality considerations

If you’ve adjusted your prompt extensively, it’s likely to be well-tuned to OpenAI specifically. Consider reworking it for Claude using the [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices) guide.

### System / developer message hoisting

Most of the inputs to the OpenAI SDK clearly map directly to Claude API parameters, but one distinct difference is the handling of system / developer prompts. These two prompts can be put throughout a chat conversation in the OpenAI API. The compatibility layer takes all system/developer messages and concatenates them together with a single newline (`\n`) in between them. This full string is then supplied as the top-level `system` field, ahead of every message.

### Thinking support

How you use [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) depends on the model:

* **Claude 5 and later models and Claude Mythos Preview:** Omit the `thinking` field. Thinking is on by default.
* **Other models:** Set `thinking` to `{"type": "enabled", "budget_tokens": N}`. `N` must be at least 1,024 and less than `max_tokens` or `max_completion_tokens`, whichever you set.

The OpenAI SDK has no `thinking` parameter, so the following Claude Sonnet 4.6 example sends it as an extra field in the request body.

<CodeGroup exclude="shell, php">
  ```python Python
  response = client.chat.completions.create(
      model="claude-sonnet-4-6",
      messages=[{"role": "user", "content": "Who are you?"}],
      extra_body={"thinking": {"type": "enabled", "budget_tokens": 2000}},
  )
  ```

  ```typescript TypeScript
  const response = await openai.chat.completions.create({
    messages: [{ role: "user", content: "Who are you?" }],
    model: "claude-sonnet-4-6",
    // @ts-expect-error
    thinking: { type: "enabled", budget_tokens: 2000 }
  });
  ```

  ```csharp C#
  // The .NET SDK has no parameter for extra body fields, so this example
  // sends the thinking parameter with the SDK's documented protocol method
  // (a raw JSON request body).
  BinaryData input = BinaryData.FromString("""
      {
        "model": "claude-sonnet-4-6",
        "messages": [{ "role": "user", "content": "Who are you?" }],
        "thinking": { "type": "enabled", "budget_tokens": 2000 }
      }
      """);

  using BinaryContent content = BinaryContent.Create(input);
  ClientResult result = chatClient.CompleteChat(content);
  ```

  ```go Go
  response, err := client.Chat.Completions.New(
  	context.Background(),
  	openai.ChatCompletionNewParams{
  		Model: "claude-sonnet-4-6",
  		Messages: []openai.ChatCompletionMessageParamUnion{
  			openai.UserMessage("Who are you?"),
  		},
  	},
  	option.WithJSONSet("thinking", map[string]any{"type": "enabled", "budget_tokens": 2000}),
  )
  ```

  ```java Java
  ChatCompletionCreateParams params = ChatCompletionCreateParams.builder()
      .model("claude-sonnet-4-6")
      .addUserMessage("Who are you?")
      .putAdditionalBodyProperty("thinking",
          JsonValue.from(Map.of("type", "enabled", "budget_tokens", 2000)))
      .build();

  ChatCompletion completion = client.chat().completions().create(params);
  ```

  <CodeGroupItem language="PHP">
    OpenAI has no official PHP SDK. To use Claude from PHP, use the Anthropic [PHP SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/php) instead.
  </CodeGroupItem>

  ```ruby Ruby
  response = openai.chat.completions.create(
    model: "claude-sonnet-4-6",
    messages: [{role: "user", content: "Who are you?"}],
    request_options: {extra_body: {thinking: {type: "enabled", budget_tokens: 2000}}}
  )
  ```
</CodeGroup>

Thinking works differently in the compatibility layer than in the native Claude API:

* The response doesn’t include Claude’s thinking. The native Claude API can return [summarized thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries).
* Setting `thinking` to `{"type": "adaptive"}` returns a 400 error.
* On [models that reject `enabled`](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#thinking-types-by-model) in the native Claude API, the compatibility layer converts `enabled` to adaptive thinking. On those models, `budget_tokens` is required but has no effect.

## Rate limits

Rate limits follow Anthropic’s [standard limits](https://platform.claude.com/docs/en/api/rate-limits) for the `/v1/messages` endpoint.

## Detailed OpenAI compatible API support

### Request fields

#### Simple fields

| Field | Support status |
| ----- | ----- |
| `model` | Use Claude model names |
| `max_tokens` | Fully supported |
| `max_completion_tokens` | Fully supported |
| `stream` | Fully supported |
| `stream_options` | Fully supported |
| `top_p` | Passed through to the model. Claude 4.7 and later models and Claude Mythos Preview return a 400 error for any value other than `0.99`, the default, so omit it. A request that sets both `temperature` and `top_p` also returns a 400 error. See [Using the Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages). |
| `parallel_tool_calls` | Fully supported |
| `tool_choice` | Supported with limits. On [some models](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use), forcing a tool call with `"required"` or a named function returns a 400 error. Use `"auto"` on those models. |
| `stop` | All non-whitespace stop sequences work |
| `temperature` | Between 0 and 1 (inclusive). Values greater than 1 are capped at 1. On Claude 4.7 and later models and Claude Mythos Preview, any value below 1 returns a 400 error, so omit it. See [Using the Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages). |
| `n` | Must be exactly 1. Any other value returns a 400 error. |
| `response_format` | Supported with limits. Only `json_schema` with `strict: true` is accepted, and the structured outputs [JSON Schema limitations](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#json-schema-limitations) apply. Any other value, including `json_object` and `text`, returns a 400 error. |
| `response_format.json_schema.description` | Ignored. Put the text in a `description` inside `schema` instead. |
| `logprobs` | Ignored |
| `metadata` | Ignored |
| `prediction` | Ignored |
| `presence_penalty` | Ignored |
| `frequency_penalty` | Ignored |
| `seed` | Ignored |
| `service_tier` | Ignored |
| `audio` | Ignored |
| `logit_bias` | Ignored |
| `store` | Ignored |
| `user` | Ignored |
| `modalities` | Ignored |
| `top_logprobs` | Ignored |
| `reasoning_effort` | Ignored |

#### `tools` / `functions` fields

<Accordion title="Show fields">
  <Tabs>
    <Tab title="Tools">
      `tools[n].function` fields

      | Field | Support status |
      | ----- | ----- |
      | `name` | Fully supported |
      | `description` | Fully supported |
      | `parameters` | Fully supported |
      | `strict` | Ignored. Use [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) with the native Claude API for strict schema validation. |
    </Tab>

    <Tab title="Functions">
      `functions[n]` fields

      <Info>
        OpenAI has deprecated the `functions` field and recommends using `tools` instead.
      </Info>

      | Field | Support status |
      | ----- | ----- |
      | `name` | Fully supported |
      | `description` | Fully supported |
      | `parameters` | Fully supported |
      | `strict` | Ignored. Use [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) with the native Claude API for strict schema validation. |
    </Tab>
  </Tabs>
</Accordion>

#### `messages` array fields

<Accordion title="Show fields">
  <Tabs>
    <Tab title="Developer role">
      Fields for `messages[n].role == "developer"`

      <Info>
        Developer messages are hoisted to the beginning of the conversation as part of the initial system message.
      </Info>

      | Field | Support status |
      | ----- | ----- |
      | `content` | Fully supported, but hoisted |
      | `name` | Ignored |
    </Tab>

    <Tab title="System role">
      Fields for `messages[n].role == "system"`

      <Info>
        System messages are hoisted to the beginning of the conversation as part of the initial system message.
      </Info>

      | Field | Support status |
      | ----- | ----- |
      | `content` | Fully supported, but hoisted |
      | `name` | Ignored |
    </Tab>

    <Tab title="User role">
      Fields for `messages[n].role == "user"`

      | Field | Variant | Sub-field | Support status |
      | ----- | ----- | ----- | ----- |
      | `content` | `string` |  | Fully supported |
      |  | `array`, `type == "text"` |  | Fully supported |
      |  | `array`, `type == "image_url"` | `url` | Fully supported |
      |  |  | `detail` | Ignored |
      |  | `array`, `type == "input_audio"` |  | Returns a 400 error |
      |  | `array`, `type == "file"` |  | Returns a 400 error |
      | `name` |  |  | Ignored |
    </Tab>

    <Tab title="Assistant role">
      Fields for `messages[n].role == "assistant"`

      | Field | Variant | Support status |
      | ----- | ----- | ----- |
      | `content` | `string` | Fully supported |
      |  | `array`, `type == "text"` | Fully supported |
      |  | `array`, `type == "refusal"` | Ignored |
      | `tool_calls` |  | Fully supported |
      | `function_call` |  | Fully supported |
      | `audio` |  | Ignored |
      | `refusal` |  | Ignored |
    </Tab>

    <Tab title="Tool role">
      Fields for `messages[n].role == "tool"`

      | Field | Variant | Support status |
      | ----- | ----- | ----- |
      | `content` | `string` | Fully supported |
      |  | `array`, `type == "text"` | Fully supported |
      | `tool_call_id` |  | Fully supported |
      | `name` |  | Ignored |
    </Tab>

    <Tab title="Function role">
      Fields for `messages[n].role == "function"`

      | Field | Variant | Support status |
      | ----- | ----- | ----- |
      | `content` | `string` | Fully supported |
      | `name` |  | Required, but the value is ignored |
    </Tab>
  </Tabs>
</Accordion>

### Response fields

| Field | Support status |
| ----- | ----- |
| `id` | Fully supported |
| `choices[]` | Always has a length of 1 |
| `choices[].finish_reason` | Fully supported |
| `choices[].index` | Fully supported |
| `choices[].message.role` | Fully supported |
| `choices[].message.content` | Fully supported |
| `choices[].message.tool_calls` | Fully supported |
| `object` | Fully supported |
| `created` | Fully supported |
| `model` | Fully supported |
| `usage.completion_tokens` | Fully supported |
| `usage.prompt_tokens` | Fully supported |
| `usage.total_tokens` | Fully supported |
| `usage.completion_tokens_details` | Always empty |
| `usage.prompt_tokens_details` | Always empty |
| `choices[].message.refusal` | Always empty |
| `choices[].message.audio` | Always empty |
| `logprobs` | Always empty |
| `service_tier` | Always empty |
| `system_fingerprint` | Always empty |

### Error message compatibility

The compatibility layer maintains consistent error formats with the OpenAI API. However, the detailed error messages are not equivalent. Only use the error messages for logging and debugging.

### Header compatibility

If your code reads or sets headers directly, the following table shows how the Claude API handles OpenAI’s headers.

| Header | Support status |
| ----- | ----- |
| `x-ratelimit-limit-requests` | Not returned. The request limit is in `x-ratelimit-requests`. |
| `x-ratelimit-limit-tokens` | Not returned. The token limit is in `x-ratelimit-tokens`. |
| `x-ratelimit-remaining-requests` | Fully supported |
| `x-ratelimit-remaining-tokens` | Fully supported |
| `x-ratelimit-reset-requests` | Fully supported |
| `x-ratelimit-reset-tokens` | Fully supported |
| `retry-after` | Fully supported |
| `x-request-id` | Fully supported. Carries the Claude API [request ID](https://platform.claude.com/docs/en/api/errors#request-id) in place of the `request-id` header. |
| `openai-version` | Not returned |
| `openai-processing-ms` | Not returned |
| `authorization` | Fully supported |

## Availability

OpenAI SDK compatibility is available on every model.

### API support

#### Claude API

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | [All models](https://platform.claude.com/docs/en/models/overview) |
