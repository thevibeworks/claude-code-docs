---
title: API usage primer for Claude
url: https://platform.claude.com/docs/en/claude_api_primer
description: The basics of the Claude API on one page, written for Claude and other agents.
---

This page gives Claude, or any other agent that writes code against the Claude API, the basics in one place. It covers model IDs, Messages API requests with text and images, thinking, tool use and its errors, JSON output, and streaming. The instructions on this page are for whoever sends the request, and “Claude” is the model that answers it.

For the rest, see the [Messages API reference](https://platform.claude.com/docs/en/api/messages/create) and the guides that each section links to.

## Models

| Role | Model and ID |
| ----- | ----- |
| Recommended default for most work, including complex agentic coding | Claude Opus 5.6 (`claude-opus-5-6`) |
| Step up for the hardest long-running agentic and research tasks, at 2x Claude Opus 5.6 pricing | Claude Fable 5.2 (`claude-fable-5-2`) |
| For tasks that need both speed and intelligence | Claude Sonnet 5.6 (`claude-sonnet-5-6`) |
| For fast, cost-effective tasks | Claude Haiku 5.5 (`claude-haiku-5-5`) |
| Previous Opus model | Claude Opus 5.5 (`claude-opus-5-5`) |
| Previous Sonnet model | Claude Sonnet 5.5 (`claude-sonnet-5-5`) |
| Previous Haiku model | Claude Haiku 4.5 (`claude-haiku-4-5-20251001`) |

Of these models, only Claude Opus 5.6 and Claude Fable 5.2 require 30-day data retention. Some organizations qualify to use them with zero data retention (ZDR) instead. If you have a ZDR arrangement or use a cloud platform, check the [model-specific data retention requirements](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) first. The Claude API returns a 400 error if your configuration doesn’t meet them.

## Calling the API

### Basic request and response

<CodeGroup exclude="shell:cURL, typescript, csharp, go, java, php, ruby">
  ```bash CLI
  ant messages create \
    --model claude-opus-5-6 \
    --max-tokens 1024 \
    --message '{"role": "user", "content": "Hello, Claude"}'
  ```

  ```python Python
  import anthropic

  message = anthropic.Anthropic().messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello, Claude"}],
  )
  print(message)
  ```
</CodeGroup>

```json Output
{
  "id": "msg_01XFDUDYJgAACzvnptvVoYEL",
  "type": "message",
  "role": "assistant",
  "content": [
    {
      "type": "text",
      "text": "Hello!"
    }
  ],
  "model": "claude-opus-5-6",
  "stop_reason": "end_turn",
  "stop_sequence": null,
  "usage": {
    "input_tokens": 12,
    "output_tokens": 6
  }
}
```

### Multiple conversational turns

By default, the Messages API is stateless, so you send the full conversation history with each request. To continue a conversation, add two messages to `messages`:

1. An `assistant` message with the response’s `content` array, unchanged. During tool use, its `thinking` and `tool_use` blocks must go back as they came.
2. The next `user` message.

You can also write `assistant` messages yourself, as the following example does. If you put one last in `messages`, it [prefills Claude’s response](https://platform.claude.com/docs/en/claude_api_primer#putting-words-in-claudes-mouth). In a request, `content` can be a string or an array of blocks.

<CodeGroup exclude="shell:cURL, typescript, csharp, go, java, php, ruby">
  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 1024
  messages:
    - role: user
      content: Hello, Claude
    - role: assistant
      content: Hello!
    - role: user
      content: Can you describe LLMs to me?
  YAML
  ```

  ```python Python
  import anthropic

  message = anthropic.Anthropic().messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[
          {"role": "user", "content": "Hello, Claude"},
          {"role": "assistant", "content": "Hello!"},
          {"role": "user", "content": "Can you describe LLMs to me?"},
      ],
  )
  print(message)
  ```
</CodeGroup>

After you send a request, keep its `system`, `tools`, and messages unchanged for the rest of the conversation. Otherwise, sending `thinking` blocks back to a [model with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes) can return a 400 error.

With [message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads), in beta, the API can keep the conversation so that each later request sends only the new messages. A thread is best-effort and short-lived. Plan for it to expire 5 minutes after the last response that the API stored. The API deletes every thread no more than 1 hour after its last use. Keep your own copy of the conversation. If a later request returns a 404 error with `error.details.error_code` set to `thread_not_found`, send the full conversation again and start a new thread.

### Prefilling Claude’s response

A prefill is text that you write in an `assistant` message and put last in `messages`. An `assistant` message anywhere else in `messages` isn’t a prefill. Claude continues the prefilled text, and the response holds only the continuation.

Use a prefill to set how a response starts, for example, to start it in a fixed format or to skip a preamble.

Whether the API accepts a prefill depends on the model:

* **Claude 4.5 and earlier models:** The API accepts a prefill unless the model is retired on the platform that you use. All requests to a retired model fail. To check a model’s status, see [Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations).
* **All other models:** The API returns a 400 error (see the [Prefill not supported](https://platform.claude.com/docs/en/api/errors#prefill-not-supported) section of the Claude API errors page). Use one of the [alternatives to a prefill](https://platform.claude.com/docs/en/claude_api_primer#alternatives-to-a-prefill) instead.

Claude Opus 4.5 is deprecated on [Anthropic-operated platforms](https://platform.claude.com/docs/en/about-claude/model-deprecations#overview). Claude Sonnet 4.5 is retired on the same platforms. For retirement dates and recommended replacements, see [Deprecation history](https://platform.claude.com/docs/en/about-claude/model-deprecations#deprecation-history) on the Model deprecations page. [Partner-operated platforms](https://platform.claude.com/docs/en/about-claude/model-deprecations#overview) set their own retirement schedules.

The recommended replacements for Claude Opus 4.5 and Claude Sonnet 4.5 don’t accept a prefill.

The following example runs on Claude Opus 4.5 and sets the format of a multiple-choice answer. The prefill, `The answer is (`, ends right before the answer’s letter so that Claude writes the letter first. Because the answer is one letter, the example also sets `max_tokens` to `1`. For a longer answer, set a higher `max_tokens`.

<CodeGroup exclude="shell:cURL, typescript, csharp, go, java, php, ruby">
  ```bash CLI
  ant messages create \
    --model claude-opus-4-5-20251101 \
    --max-tokens 1 \
    --message '{role: user, content: "What is Latin for ant? (A) Apoidea, (B) Rhopalocera, (C) Formicidae"}' \
    --message '{role: assistant, content: "The answer is ("}'
  ```

  ```python Python
  import anthropic

  message = anthropic.Anthropic().messages.create(
      model="claude-opus-4-5-20251101",
      max_tokens=1,
      messages=[
          {
              "role": "user",
              "content": "What is Latin for ant? (A) Apoidea, (B) Rhopalocera, (C) Formicidae",
          },
          {"role": "assistant", "content": "The answer is ("},
      ],
  )
  print(message)
  ```
</CodeGroup>

```json Output
{
  "id": "msg_01Q8Faay6S7QPTvEUUQARt7h",
  "type": "message",
  "role": "assistant",
  "content": [
    {
      "type": "text",
      "text": "C"
    }
  ],
  "model": "claude-opus-4-5-20251101",
  "stop_reason": "max_tokens",
  "stop_sequence": null,
  "usage": {
    "input_tokens": 42,
    "output_tokens": 1
  }
}
```

Note two fields in this response:

* **`text`:** The value is `C`. It holds only the continuation, not the prefill.
* **`stop_reason`:** The value is `max_tokens` because the example ends the response after one token.

To get the full text, `The answer is (C`, join the prefill and the `text` value in your code.

On Claude 4.5 and earlier models, these limits apply to a prefill:

* **Whitespace:** If the prefill ends with whitespace, the API returns a 400 error.
* **Structured outputs:** If the request also sets `output_config.format`, the API returns a 400 error (see the [Feature compatibility](https://platform.claude.com/docs/en/build-with-claude/structured-outputs#feature-compatibility) section of the Structured outputs page).
* **[Extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking):** If the request also sets `thinking.type` to `enabled`, the prefill causes no error. The API treats thinking as off, so the response has no `thinking` block.

The `message` in each 400 error says what caused it.

#### Alternatives to a prefill

In place of a prefill, end `messages` with a `user` message. Then, choose an approach by what you want from the response:

* **JSON that follows a schema:** Use [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs), which make the response follow the schema. With an `enum` in the schema, they also limit a value to fixed options, apart from [capitalization on Claude 5.5 and earlier models](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/earlier-models#enum-value-casing).
* **Another output format:** Describe the format in the system prompt, which is the request’s [`system` field](https://platform.claude.com/docs/en/api/messages/create#create.system).
* **No preamble:** Ask in the system prompt for a direct answer.
* **A continuation, fewer refusals, or a consistent role:** See the [Migrating away from prefilled responses](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#migrating-away-from-prefilled-responses) section of the Prompting best practices page.

Unlike a prefill, a system prompt instruction doesn’t guarantee how the response starts, so check the response’s text in your code.

To move the multiple-choice example to a model that doesn’t accept a prefill, follow these steps:

1. Change the model and remove the `assistant` message.
2. Ask in the system prompt for only the answer’s letter.
3. Set `max_tokens` high enough for the whole response. On [models where thinking is always on or on by default](https://platform.claude.com/docs/en/claude_api_primer#thinking), thinking tokens also count toward `max_tokens`.
4. Read the letter from the response’s `text` block. This block can follow a `thinking` block. Don’t join the letter to the prefill.

For these steps as a request in code, see [Using the Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages#alternatives-to-a-prefill).

### Vision

Claude can read both text and images in requests. Both `base64` and `url` source types are supported for images, along with the `image/jpeg`, `image/png`, `image/gif`, and `image/webp` media types.

<CodeGroup exclude="shell:cURL, typescript, csharp, go, java, php, ruby">
  ```bash CLI
  # Option 1: base64-encoded image (@ prefix auto-encodes binary files as base64)
  curl -sSo vision-example.jpg \
    https://platform.claude.com/docs/images/vision-example.jpg

  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 1024
  messages:
    - role: user
      content:
        - type: image
          source:
            type: base64
            media_type: image/jpeg
            data: "@./vision-example.jpg"
        - type: text
          text: What is in the above image?
  YAML

  # Option 2: URL-referenced image
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 1024
  messages:
    - role: user
      content:
        - type: image
          source:
            type: url
            url: https://platform.claude.com/docs/images/vision-example.jpg
        - type: text
          text: What is in the above image?
  YAML
  ```

  ```python Python
  import anthropic
  import base64
  import httpx2

  # Option 1: base64-encoded image
  image_url = "https://platform.claude.com/docs/images/vision-example.jpg"
  image_media_type = "image/jpeg"
  image_data = base64.standard_b64encode(httpx2.get(image_url).content).decode("utf-8")

  message = anthropic.Anthropic().messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[
          {
              "role": "user",
              "content": [
                  {
                      "type": "image",
                      "source": {
                          "type": "base64",
                          "media_type": image_media_type,
                          "data": image_data,
                      },
                  },
                  {"type": "text", "text": "What is in the above image?"},
              ],
          }
      ],
  )
  print(next(block.text for block in message.content if block.type == "text"))

  # Option 2: URL-referenced image
  message_from_url = anthropic.Anthropic().messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[
          {
              "role": "user",
              "content": [
                  {
                      "type": "image",
                      "source": {
                          "type": "url",
                          "url": "https://platform.claude.com/docs/images/vision-example.jpg",
                      },
                  },
                  {"type": "text", "text": "What is in the above image?"},
              ],
          }
      ],
  )
  print(next(block.text for block in message_from_url.content if block.type == "text"))
  ```
</CodeGroup>

## Thinking

Thinking can help Claude with very hard tasks. With [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) (`thinking: {"type": "adaptive"}`), Claude determines when and how much to think.

In this mode, you steer thinking depth with the [`effort` parameter](https://platform.claude.com/docs/en/build-with-claude/effort), not a token budget. Set it in `output_config`, for example, `output_config: {"effort": "medium"}`. From least to most thinking, the levels are `low`, `medium`, `high`, `xhigh`, and `max`. The Effort page lists the [models that support `max` and `xhigh`](https://platform.claude.com/docs/en/build-with-claude/effort#models-that-support-max-and-xhigh).

Depending on the model, thinking is always on, on by default, or off by default.

**Always on:** The following models use adaptive thinking, and you can’t turn it off:

* Claude Fable 5.2 (`claude-fable-5-2`)
* Claude Mythos 5.2 (`claude-mythos-5-2`)
* Claude Opus 5.6 (`claude-opus-5-6`)
* Claude Opus 5.5 (`claude-opus-5-5`)
* Claude Sonnet 5.6 (`claude-sonnet-5-6`)
* Claude Fable 5.1 (`claude-fable-5-1`)
* Claude Mythos 5.1 (`claude-mythos-5-1`)
* Claude Fable 5 (`claude-fable-5`)
* Claude Mythos 5 (`claude-mythos-5`)

**On by default:** The following models use adaptive thinking when you omit the `thinking` parameter:

* Claude Sonnet 5.5 (`claude-sonnet-5-5`): To turn off up-front thinking, which comes ahead of the response, send `thinking: {"type": "between_tools"}` at `high` effort or below. The `between_tools` type takes no other field. The `disabled` type returns a 400 error.
* Claude Haiku 5.5 (`claude-haiku-5-5`) and Claude Opus 5 (`claude-opus-5`): To turn off thinking, send `thinking: {"type": "disabled"}` at `high` effort or below.
* Claude Sonnet 5 (`claude-sonnet-5`): To turn off thinking, send `thinking: {"type": "disabled"}`.

**Off by default:** The following models think only when you set `thinking`:

* Claude Opus 4.8 (`claude-opus-4-8`) and Claude Opus 4.7 (`claude-opus-4-7`): adaptive thinking only
* Claude Opus 4.6 (`claude-opus-4-6`) and Claude Sonnet 4.6 (`claude-sonnet-4-6`): adaptive thinking or legacy [manual extended thinking](https://platform.claude.com/docs/en/claude_api_primer#how-thinking-works)
* Claude Opus 4.5 (`claude-opus-4-5-20251101`, [deprecated on Anthropic-operated platforms](https://platform.claude.com/docs/en/about-claude/model-deprecations#overview)): manual extended thinking only
* Claude Sonnet 4.5 (retired, except on [Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#api-model-ids)): manual extended thinking only
* Claude Haiku 4.5 (`claude-haiku-4-5-20251001`): manual extended thinking only

For what each model, including Claude Mythos Preview, does with each `thinking` value, see [Thinking types by model](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#thinking-types-by-model) in Thinking configuration.

<Note>
  On Claude 4.7 and later models, manual extended thinking (`type: enabled` with a `budget_tokens` value) is not supported and returns a 400 error. Use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) (`type: adaptive`) instead.
</Note>

### How thinking works

When thinking is on, the API response can include `thinking` content blocks before its `text` content blocks. With adaptive thinking, Claude can skip thinking for a request that doesn’t need it, and the response then has no `thinking` block. So select blocks by `type`, not by position.

The `display` field of the `thinking` parameter sets what each `thinking` block returns. You can set it with `type: "adaptive"` or `type: "enabled"`:

* `"summarized"`: The block’s `thinking` field holds a summary of the thinking. This is the default on Claude 4.6 and earlier models.
* `"omitted"`: The block’s `thinking` field is empty. This is the default on Claude 4.7 and later models and Claude Mythos Preview. Even when the field is empty, pass the block back.

The following example sets `display: "summarized"`.

<CodeGroup exclude="shell:cURL, typescript, csharp, go, java, php, ruby">
  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 16000
  thinking:
    type: adaptive
    display: summarized
  messages:
    - role: user
      content: Plan a no-downtime move of a 2 TB orders table.
  YAML
  ```

  ```python Python
  import anthropic

  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "summarized"},
      messages=[
          {
              "role": "user",
              "content": "Plan a no-downtime move of a 2 TB orders table.",
          }
      ],
  )

  # The response contains summarized thinking blocks and text blocks
  for block in response.content:
      match block.type:
          case "thinking":
              print(f"\nThinking summary: {block.thinking}")
          case "text":
              print(f"\nResponse: {block.text}")
  ```
</CodeGroup>

Manual extended thinking (`thinking: {"type": "enabled", "budget_tokens": N}`) is the legacy mechanism. `budget_tokens` sets a target for how many tokens Claude uses for thinking, not a strict cap:

* The budget applies to the full thinking, not to the summary that the response returns.
* `budget_tokens` must be less than `max_tokens`, which leaves room for the response, unless you use [interleaved thinking](https://platform.claude.com/docs/en/claude_api_primer#interleaved-thinking).

## Thinking with tool use

You can use thinking alongside tool use, which lets Claude reason through tool selection and results processing.

Important limitations:

1. **Tool choice limitation:** With manual extended thinking (`thinking: {"type": "enabled"}`), only `tool_choice: {"type": "auto"}` (default) or `tool_choice: {"type": "none"}` is supported. Adaptive thinking accepts forced tool use, except on the models listed under [Forcing tool use](https://platform.claude.com/docs/en/claude_api_primer#forcing-tool-use). Where it’s accepted, a forced tool call skips thinking: the response starts with the tool call and has no `thinking` block.
2. **Preserving thinking blocks:** During tool use, you must pass `thinking` blocks back to the API for the last assistant message.

### Preserving thinking blocks

To preserve any `thinking` blocks, send the response’s whole `content` array back with the tool result:

<CodeGroup exclude="shell:cURL, shell:CLI, typescript, csharp, go, java, php, ruby">
  ```python Python
  import anthropic

  client = anthropic.Anthropic()

  weather_tool = {
      "name": "get_weather",
      "description": "Get the current weather for a location.",
      "input_schema": {
          "type": "object",
          "properties": {"location": {"type": "string", "description": "The city name."}},
          "required": ["location"],
      },
  }

  weather_data = {"temperature": 72}

  # First request: Claude calls the tool, and might think first
  response = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "summarized"},
      tools=[weather_tool],
      messages=[{"role": "user", "content": "What's the weather in Paris?"}],
  )

  tool_results = [
      {
          "type": "tool_result",
          "tool_use_id": block.id,
          "content": f"Current temperature: {weather_data['temperature']}°F",
      }
      for block in response.content
      if block.type == "tool_use"
  ]

  # Second request: send the response back with the tool results
  continuation = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=16000,
      thinking={"type": "adaptive", "display": "summarized"},
      tools=[weather_tool],
      messages=[
          {"role": "user", "content": "What's the weather in Paris?"},
          # Pass the content back unchanged, including any thinking blocks
          {"role": "assistant", "content": response.content},
          {"role": "user", "content": tool_results},
      ],
  )

  for block in continuation.content:
      if block.type == "text":
          print(block.text)
  ```
</CodeGroup>

### Interleaved thinking

Interleaved thinking lets Claude think between tool calls and reason about each tool result before the next step.

With [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking), interleaved thinking is automatic. On Claude Opus 4.6, only adaptive thinking interleaves.

With manual extended thinking, add the `interleaved-thinking-2025-05-14` [beta header](https://platform.claude.com/docs/en/api/beta-headers) to your request. This works on Claude Sonnet 4.6, Claude Opus 4.5, Claude Sonnet 4.5, and Claude Haiku 4.5. On Claude Sonnet 4.6, the header is deprecated. The following example sends the header:

<CodeGroup exclude="shell:cURL, typescript, csharp, go, java, php, ruby">
  ```bash CLI
  ant beta:messages create --beta interleaved-thinking-2025-05-14 <<'YAML'
  model: claude-sonnet-4-6
  max_tokens: 16000
  thinking:
    type: enabled
    budget_tokens: 10000
  tools:
    - name: calculator
      description: Perform arithmetic calculations.
      input_schema:
        type: object
        properties:
          expression:
            type: string
            description: The math expression to evaluate.
        required:
          - expression
    - name: database_query
      description: Query the product database.
      input_schema:
        type: object
        properties:
          query:
            type: string
            description: The database query.
        required:
          - query
  messages:
    - role: user
      content: "What's the total revenue if we sold 150 units of product A at $50 each?"
  YAML
  ```

  ```python Python
  import anthropic

  client = anthropic.Anthropic()

  calculator_tool = {
      "name": "calculator",
      "description": "Perform arithmetic calculations.",
      "input_schema": {
          "type": "object",
          "properties": {
              "expression": {
                  "type": "string",
                  "description": "The math expression to evaluate.",
              }
          },
          "required": ["expression"],
      },
  }

  database_tool = {
      "name": "database_query",
      "description": "Query the product database.",
      "input_schema": {
          "type": "object",
          "properties": {
              "query": {"type": "string", "description": "The database query."}
          },
          "required": ["query"],
      },
  }

  response = client.beta.messages.create(
      model="claude-sonnet-4-6",
      max_tokens=16000,
      thinking={"type": "enabled", "budget_tokens": 10000},
      tools=[calculator_tool, database_tool],
      messages=[
          {
              "role": "user",
              "content": "What's the total revenue if we sold 150 units of product A at $50 each?",
          }
      ],
      betas=["interleaved-thinking-2025-05-14"],
  )

  for block in response.content:
      match block.type:
          case "thinking":
              print(f"Thinking: {block.thinking}")
          case "tool_use":
              print(f"Tool call: {block.name}({block.input})")
          case "text":
              print(f"Response: {block.text}")
  ```
</CodeGroup>

With interleaved thinking, `budget_tokens` can exceed `max_tokens`, because the budget covers all thinking blocks within one assistant turn (a whole tool-use loop).

## Tool use

### Specifying client tools

Client tools are specified in the `tools` top-level parameter of the API request. Each tool definition includes:

| Parameter | Description |
| ----- | ----- |
| `name` | The name of the tool. Must match the regex `^[a-zA-Z0-9_-]{1,128}$`. |
| `description` | A detailed plain text description of what the tool does, when it should be used, and how it behaves. |
| `input_schema` | A [JSON Schema](https://json-schema.org/) object defining the expected parameters for the tool. |

```json
{
  "name": "get_weather",
  "description": "Get the current weather in a given location",
  "input_schema": {
    "type": "object",
    "properties": {
      "location": {
        "type": "string",
        "description": "The city and state, e.g. San Francisco, CA"
      },
      "unit": {
        "type": "string",
        "enum": ["celsius", "fahrenheit"],
        "description": "The unit of temperature, either 'celsius' or 'fahrenheit'"
      }
    },
    "required": ["location"]
  }
}
```

### Best practices for tool definitions

**Provide extremely detailed descriptions.** This is the most important factor in tool performance. Your descriptions should explain every detail about the tool, including:

* What the tool does
* When it should be used (and when it shouldn’t)
* What each parameter means and how it affects the tool’s behavior
* Any important caveats or limitations

Example of a good tool description:

```json
{
  "name": "get_stock_price",
  "description": "Retrieves the current stock price for a given ticker symbol. The ticker symbol must be a valid symbol for a publicly traded company on a major US stock exchange like NYSE or NASDAQ. The tool will return the latest trade price in USD. It should be used when the user asks about the current or most recent price of a specific stock. It will not provide any other information about the stock or company.",
  "input_schema": {
    "type": "object",
    "properties": {
      "ticker": {
        "type": "string",
        "description": "The stock ticker symbol, e.g. AAPL for Apple Inc."
      }
    },
    "required": ["ticker"]
  }
}
```

**Consider using `input_examples` for complex tools.** For tools with nested objects, optional parameters, or format-sensitive inputs, add an `input_examples` field to the tool definition. It takes an array of example input objects, each valid against the tool’s `input_schema`. See the [Providing tool use examples](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#providing-tool-use-examples) section of the Define tools page.

## Controlling Claude’s output

### Forcing tool use

The `tool_choice` parameter controls whether Claude calls a tool. It has four types:

* `auto` (default) lets Claude determine whether to call a tool.
* `any` forces a call to one of the provided tools.
* `tool` forces a call to the tool that you name.
* `none` prevents tool calls.

The following models don’t accept forced calls, so `any` and `tool` return a 400 error:

* Claude Fable 5.2 and Claude Fable 5.1
* Claude Mythos 5.2 and Claude Mythos 5.1
* Claude Opus 5.6 and Claude Opus 5.5
* Claude Sonnet 5.6 and Claude Sonnet 5.5

On these models, leave `tool_choice` at `auto` and say in the prompt when to use the tool. Claude might still answer without calling it, so check the response for a `tool_use` block. To make each completed call match the tool’s `input_schema`, turn on [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) with `"strict": true` in the tool definition.

On a model that accepts forced calls, such as Claude Haiku 5.5, the following value forces a call to `get_weather`:

```json
{
  "tool_choice": { "type": "tool", "name": "get_weather" }
}
```

With manual extended thinking, you can’t force a call on any model (see [Thinking with tool use](https://platform.claude.com/docs/en/claude_api_primer#thinking-with-tool-use)). Use `auto`, and say in the prompt when to use the tool.

### JSON output

To get a response that follows a JSON schema, use [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs). Send the schema in `output_config.format`:

```json
{
  "output_config": {
    "format": {
      "type": "json_schema",
      "schema": {
        "type": "object",
        "properties": { "city": { "type": "string" } },
        "required": ["city"],
        "additionalProperties": false
      }
    }
  }
}
```

When `stop_reason` is `end_turn`, read the JSON from the response’s last `text` block. With another stop reason, the [JSON can be missing or incomplete](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting).

### Parallel tool use

By default, Claude might call several tools in one response, which then has several `tool_use` blocks. To turn off parallel tool use, set `disable_parallel_tool_use: true` inside `tool_choice`. With the `auto` type, Claude then calls at most one tool in each response:

```json
{
  "tool_choice": { "type": "auto", "disable_parallel_tool_use": true }
}
```

## Handling tool use and tool result content blocks

### Handling results from client tools

The response has a `stop_reason` of `tool_use` and one or more `tool_use` content blocks that include:

* `id`: A unique identifier for this particular tool use block
* `name`: The name of the tool being used
* `input`: An object containing the input being passed to the tool

```json
{
  "role": "assistant",
  "content": [
    {
      "type": "tool_use",
      "id": "toolu_01A09q90qw90lq917835lq9",
      "name": "get_weather",
      "input": { "location": "San Francisco, CA" }
    }
  ]
}
```

When you receive a tool use response, you should:

1. Extract the `name`, `id`, and `input` from the `tool_use` block.

2. Run the actual tool in your code base corresponding to that tool name.

3. Continue the conversation in a new request. Add two messages to `messages`:

   1. An `assistant` message with the response’s `content`, unchanged.
   2. A `user` message with a `tool_result` for each `tool_use` block.

The `user` message looks like this:

```json
{
  "role": "user",
  "content": [
    {
      "type": "tool_result",
      "tool_use_id": "toolu_01A09q90qw90lq917835lq9",
      "content": "15 degrees"
    }
  ]
}
```

### Handling the `max_tokens` stop reason

If Claude’s response is cut off because it hits the `max_tokens` limit during tool use, retry the request with a higher `max_tokens` value.

### Handling the `pause_turn` stop reason

When you use server tools such as web search, the API might return a `pause_turn` stop reason. Continue the conversation by passing the paused response back as-is in a subsequent request.

## Troubleshooting errors

### Tool execution error

If the tool itself throws an error during execution, return the error message with `"is_error": true`:

```json
{
  "role": "user",
  "content": [
    {
      "type": "tool_result",
      "tool_use_id": "toolu_01A09q90qw90lq917835lq9",
      "content": "ConnectionError: the weather service API is not available (HTTP 500)",
      "is_error": true
    }
  ]
}
```

### Invalid tool call

If your code finds an invalid tool call (for example, one missing a required parameter), return a `tool_result` that states the error, with `"is_error": true`. Claude can then try the call again with corrections.

An invalid call usually means that Claude didn’t have enough information to use the tool. During development, give your tool definitions more detailed `description` values. To make each completed call match the tool’s `input_schema`, turn on [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) with `"strict": true` in the tool definition.

## Streaming messages

When creating a Message, you can set `"stream": true` to incrementally stream the response using server-sent events (SSE).

### Streaming with SDKs

<CodeGroup exclude="shell:cURL, typescript, csharp, go, java, php, ruby">
  ```bash CLI
  ant messages create --stream \
    --model claude-opus-5-6 \
    --max-tokens 1024 \
    --message '{role: user, content: "Hello"}'
  ```

  ```python Python
  import anthropic

  client = anthropic.Anthropic()

  with client.messages.stream(
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello"}],
      model="claude-opus-5-6",
  ) as stream:
      for text in stream.text_stream:
          print(text, end="", flush=True)
  ```
</CodeGroup>

### Event types

Each server-sent event includes a named event type and associated JSON data. Each stream uses the following event flow:

1. `message_start`: contains a `Message` object with empty `content`.
2. A series of content blocks, each with `content_block_start`, one or more `content_block_delta` events, and `content_block_stop`.
3. One or more `message_delta` events, indicating top-level changes to the final `Message` object.
4. A final `message_stop` event.

**Warning:** The token counts shown in the `usage` field of the `message_delta` event are *cumulative*.

### Content block delta types

#### Text delta

```json
{
  "type": "content_block_delta",
  "index": 0,
  "delta": { "type": "text_delta", "text": "Hello frien" }
}
```

#### Input JSON delta

For `tool_use` content blocks, deltas are *partial JSON strings*:

```json
{"type": "content_block_delta","index": 1,"delta": {"type": "input_json_delta","partial_json": "{\"location\": \"San Fra"}}
```

#### Thinking delta

With `display: "summarized"`, `thinking_delta` events carry a summary of the thinking, as in the following example. With `display: "omitted"`, each `thinking` block streams one or more of these events, all with an empty `thinking` string.

```json
{
  "type": "content_block_delta",
  "index": 0,
  "delta": {
    "type": "thinking_delta",
    "thinking": "Let me solve this step by step..."
  }
}
```

With either `display` value, the block’s last delta is a `signature_delta`. Keep its `signature` with the block.

On Claude Opus 5.6 and Claude Sonnet 5.6, [summaries don’t stream](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream) while Claude thinks. A block’s summary, if it gets one, arrives after its thinking ends. Until then, count empty `thinking_delta` events as progress so that your client doesn’t time out.

### Example event stream

The following events stream a short text response:

```sse
event: message_start
data: {"type": "message_start", "message": {"id": "msg_1nZdL29xx5MUA1yADyHTEsnR8uuvGzszyY", "type": "message", "role": "assistant", "content": [], "model": "claude-opus-5-6", "stop_reason": null, "stop_sequence": null, "usage": {"input_tokens": 25, "output_tokens": 1}}}

event: content_block_start
data: {"type": "content_block_start", "index": 0, "content_block": {"type": "text", "text": ""}}

event: content_block_delta
data: {"type": "content_block_delta", "index": 0, "delta": {"type": "text_delta", "text": "Hello"}}

event: content_block_delta
data: {"type": "content_block_delta", "index": 0, "delta": {"type": "text_delta", "text": "!"}}

event: content_block_stop
data: {"type": "content_block_stop", "index": 0}

event: message_delta
data: {"type": "message_delta", "delta": {"stop_reason": "end_turn", "stop_sequence":null}, "usage": {"output_tokens": 15}}

event: message_stop
data: {"type": "message_stop"}
```
