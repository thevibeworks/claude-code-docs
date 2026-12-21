---
title: Structured outputs on later models
url: https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models
description: How schemas, streaming, early stops, and billing differ for structured outputs on models later than Claude 5.5.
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

This page describes models later than Claude 5.5. A later model has a version number above 5.5. All other models, such as Claude Fable 5.2 and Claude Mythos Preview, are earlier models. Where another structured outputs page says how a grammar enforces the schema, it describes Claude 5.5 and earlier models.

A request with a schema runs on a later model only if you name that model in `model` or in a `fallbacks` entry (see [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback)). A model alias or `fallbacks: "default"` doesn’t move it there from an earlier model.

## Responses

Plan for these differences in the response:

* **Output might never match:** The response can then stop with `stop_reason: "schema_enforcement_failed"`. See [Handling output that never matches a schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/output-that-never-matches).
* **Missing values:** Claude might make up a value. If your input might lack one, keep the property required and allow `null`. Claude might skip an optional property, even when your input has a value for it.
* **Short arrays:** In JSON outputs, an array might stop after its first item. This can happen when the last property of each item is long free text, such as a note. Make that property required, allowing `null` if your input might lack it, and list a short required property after it.
* **Server tools:** Read the JSON from the last `text` block. An earlier block can hold JSON or text that Claude wrote around a tool call, such as a web search. The Python and TypeScript parse helpers read the first `text` block, so call `client.messages.create()` for these requests.
* **Web search citations:** The request succeeds, but the JSON carries no citations.
* **Enum values:** `enum` and `const` values match your schema exactly.
* **Property order:** Read values by key, not by position. Required properties in JSON outputs keep the order of your schema’s `properties`. With most schemas, an optional property can appear in any position. In strict tool inputs, properties can appear in any order.

## Early stops

These cases can end a response early:

* **Token limit:** Leave room for about twice the output you expect, including thinking. Output that the response doesn’t return can count toward `max_tokens`, so `content` can be short or empty. The response can stop with `max_tokens` before it reaches the limit.
* **Stop sequences:** A stop sequence ends the JSON early only at a place where your schema allows that text, such as inside a string. Elsewhere, it counts as output that doesn’t match.
* **Cut-off tool calls:** Run tools only when the stop reason is `tool_use`. At an early stop, a strict tool call that doesn’t match is left out, with the calls after it. On a stream, its block can stay open. At a stop sequence, a refusal, or the context window limit, the response can keep a cut-off call if it matches. A value in it can be incomplete.

## Streaming

Structured outputs stream in larger pieces, and their size might change. During a long pause, the API sends [`ping` events](https://platform.claude.com/docs/en/build-with-claude/streaming#ping-events). They can be 30 seconds apart, so set idle timeouts higher than that.

* **JSON outputs** arrive one key and value at a time. After its first 200 bytes, a long string value usually arrives word by word.
* **Strict tool inputs** can arrive all at once at the end of the call or one parameter at a time. See [Streaming strict tool calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use#streaming-strict-tool-calls).

In JSON outputs, the following values can arrive all at once:

* A list of strings or numbers
* A string with `enum`, `const`, `format`, or `pattern`
* Any long string on Claude Models on Google Cloud (Google managed) or Amazon Bedrock

A stream can end without matching output, so check the stop reason in the `message_delta` event before you use the output.

## Schema keywords

The [unsupported features](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#unsupported-features) apply to all models. On later models, most keywords that aren’t part of JSON Schema also return a 400 error that names the keyword:

* **Examples:** OpenAPI’s `nullable` and a custom `x-order`.
* **Sources:** Pydantic’s `json_schema_extra`, Zod’s `.meta()`, ArkType’s `.configure()`, or an MCP server’s schema that you send as a strict tool. The Python and TypeScript helpers for JSON outputs move these keywords into `description`. Strict tools and raw schemas keep them, so remove them there.
* **Instead of `nullable`:** Use a type list with `null`, such as `"type": ["string", "null"]`. If the schema has `enum`, `const`, or `allOf`, make it one branch of an `anyOf` and make `{"type": "null"}` the other.

The following keywords return a 400 error only on an object or next to `anyOf` or `$ref`. Elsewhere, the API accepts them but doesn’t enforce them:

* `example`
* Pydantic’s `ge`, `gt`, `le`, and `lt`
* Pydantic’s `multiple_of`, `max_digits`, and `decimal_places`

The [explicit limits](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#explicit-limits) on schema complexity also differ.

## Schema compilation

The API compiles a JSON output schema, which adds latency. It happens after any change to the schema, including a `description`, and it can happen again with the same schema.

A request with a JSON output schema can return one of these errors before Claude runs:

* **429 `rate_limit_error`** with the error code `schema_compilation_rate_limit_exceeded`. Your organization used up its share of compile time, for example by sending many different schemas. A schema that was compiled before can then get this error too. Retry later, or send fewer different schemas. On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, this case returns a 529 error.
* **529 `overloaded_error`** while the API is busy compiling schemas. Retry later.

In a batch, the API retries the request until the batch expires.

The following requests are more likely to get these errors, even with one schema. Send them more slowly:

* Requests on Claude Models on Google Cloud (Google managed) or Amazon Bedrock
* Requests from an organization with [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) enabled
* Requests in a workspace with a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek)

## Billing

Plan for these costs:

* You can be billed for output that the response doesn’t return.
* With JSON outputs, plain text that Claude writes before the JSON or a tool call isn’t returned as text, and it counts as output tokens.
* You’re billed for a response that stops with `schema_enforcement_failed`, and it reports `usage`, including in a batch.
* The [added system prompt](https://platform.claude.com/docs/en/build-with-claude/structured-outputs#prompt-modification-and-token-costs) for JSON outputs usually also lists your schema’s keys.

## Next steps

<CardGroup cols={2}>
  <Card title="Handling output that never matches a schema" icon="triangle-alert" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/output-that-never-matches">
    Detect the stop reason and recover.
  </Card>

  <Card title="Structured outputs schema rules" icon="check" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules">
    Supported JSON Schema features, property order, complexity limits, and caching.
  </Card>
</CardGroup>
