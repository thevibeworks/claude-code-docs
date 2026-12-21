---
title: Reading the requests of a Messages API tool loop
url: https://platform.claude.com/docs/en/build-with-claude/thinking/examples/reading-the-requests-of-a-tool-loop
description: Follow the two requests and responses behind one tool call, field by field.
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

The [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) takes a conversation and returns Claude’s next message. When Claude calls a tool, one answer takes two requests, and your code builds the second from the first response. Read the bodies when you call the API without an SDK, or debug what your code sends.

## The first request and the tool call

The request defines the tool and asks the question.

```json Request
{
  "model": "claude-opus-5-6",
  "max_tokens": 4096,
  "tools": [
    {
      "name": "get_weather",
      "description": "Get the weather forecast for a city.",
      "input_schema": {
        "type": "object",
        "properties": { "city": { "type": "string" } },
        "required": ["city"]
      }
    }
  ],
  "messages": [{ "role": "user", "content": "What should I pack for Lands End today?" }]
}
```

Claude thinks, calls the tool, and stops.

```json Response
{
  "id": "msg_014p7gG3wDgGV9EUtLvnow3U",
  "role": "assistant",
  "content": [
    { "type": "thinking", "thinking": "", "signature": "EosnCkYICxIMMb3L" },
    {
      "type": "tool_use",
      "id": "toolu_01T1x1fJ34qAmk2tNTrN7Up6",
      "name": "get_weather",
      "input": { "city": "San Francisco" }
    }
  ],
  "model": "claude-opus-5-6",
  "stop_reason": "tool_use",
  "usage": { "input_tokens": 610, "output_tokens": 74 }
}
```

## The second request and the answer

The request repeats everything, then adds the response’s content and the tool’s result.

```json Request
{
  "model": "claude-opus-5-6",
  "max_tokens": 4096,
  "tools": [
    {
      "name": "get_weather",
      "description": "Get the weather forecast for a city.",
      "input_schema": {
        "type": "object",
        "properties": { "city": { "type": "string" } },
        "required": ["city"]
      }
    }
  ],
  "messages": [
    { "role": "user", "content": "What should I pack for Lands End today?" },
    {
      "role": "assistant",
      "content": [
        { "type": "thinking", "thinking": "", "signature": "EosnCkYICxIMMb3L" },
        {
          "type": "tool_use",
          "id": "toolu_01T1x1fJ34qAmk2tNTrN7Up6",
          "name": "get_weather",
          "input": { "city": "San Francisco" }
        }
      ]
    },
    {
      "role": "user",
      "content": [
        {
          "type": "tool_result",
          "tool_use_id": "toolu_01T1x1fJ34qAmk2tNTrN7Up6",
          "content": "Morning fog, then sun. High of 64°F, wind 15 mph."
        }
      ]
    }
  ]
}
```

```json Response
{
  "id": "msg_018gCsTGsXkYJVqYPxTgDHBU",
  "role": "assistant",
  "content": [{ "type": "text", "text": "Bring a windbreaker, sunglasses, and water." }],
  "model": "claude-opus-5-6",
  "stop_reason": "end_turn",
  "usage": { "input_tokens": 720, "output_tokens": 41 }
}
```

## What you’ll notice

* **The stop reason drives the loop:** `tool_use` calls for another request, and `end_turn` ends it. [Stop reasons](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons) lists the rest.
* **The thinking block goes back:** Its text is empty, and it’s still required during tool use. [Thinking with tool use](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/tool-use) has the rules.
* **The IDs match:** `tool_use_id` repeats the call’s `id`, and the result is in a `user` message. [Handle tool calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-tool-calls) has the fields.
* **Input grows:** The second request is billed for the tool, the question, the call, and the result.
