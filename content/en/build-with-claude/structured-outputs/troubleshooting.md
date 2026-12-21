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

Structured outputs guarantee schema compliance in most cases. Parse JSON output only when `stop_reason` is `end_turn`, and a strict tool’s input only when it’s `tool_use`. With any other stop reason, the output might not match your schema.

## The JSON is cut off

Retry with a higher `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) value to get the complete structured output. Leave room for both thinking and the JSON: thinking tokens count toward that limit, and [thinking is on by default for many models](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#thinking-types-by-model).

A response that reaches the limit has `stop_reason: "max_tokens"`. Its output might be incomplete and not match your schema.

On models later than Claude 5.5, the response can stop before it reaches the limit. See [Early stops](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#early-stops) in Structured outputs on later models.

## The stop reason is `schema_enforcement_failed`

Discard the response, and don’t run its tool calls. Only models later than Claude 5.5 return this stop reason. For the full steps, see [Handling output that never matches a schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/output-that-never-matches).

## A request returns a 429 or 529 error before Claude runs

Retry later. Models later than Claude 5.5 can return these errors while the API compiles a JSON output schema. For the causes, see [Schema compilation](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#schema-compilation) in Structured outputs on later models.

## Claude refuses the request

If a property asks for the model’s thinking or step-by-step reasoning, ask for a short explanation instead. Such a property might lead to a `reasoning_extraction` refusal. For the details, see [Reasoning extraction](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) in Refusal categories.

Claude keeps its safety and helpfulness properties with structured outputs. If Claude refuses a request for safety reasons:

* The response has a 200 status code and `stop_reason: "refusal"`.
* You’re billed for the tokens generated.
* The output might not match your schema, because the refusal message takes precedence over schema constraints.

## An enum value has different capitalization

This section describes Claude 5.5 and earlier models. On later models, values [match your schema exactly](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#responses).

Compare enum values case-insensitively, and avoid enum values that differ only in capitalization.

Structured outputs don’t guarantee the capitalization of string `enum` and `const` values. Claude might return a value that differs from your schema only in capitalization, typically in the first letter of a word following a space. For example, given this schema:

```json
{
  "type": "string",
  "enum": ["Conversation Topic 1", "Conversation Topic 2", "Conversation topic 3"]
}
```

The output might contain `"Conversation Topic 3"` (capital “T”) even though that exact value isn’t in the enum. The response completes normally, with no error and no special `stop_reason`. This applies to both JSON outputs and strict tool use.

## A field comes back as an empty object

List the object’s keys, or use an array if you don’t know them. See [Objects with arbitrary keys](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#objects-with-arbitrary-keys) in Structured outputs schema rules.

## The API rejects the schema with a 400 error

Remove the [unsupported features](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#unsupported-features) from your schema. On models later than Claude 5.5, also remove the [keyword that the error names](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#schema-keywords). Most SDK helpers can [transform a schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers#how-sdk-transformation-works) that uses unsupported constraints.

## The schema is too complex

If a request hits the [complexity limits](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#schema-complexity-limits) or returns `Schema is too complex for compilation.`, try these strategies in order (the advice about optional parameters describes Claude 5.5 and earlier models):

1. **Mark only critical tools as strict.** If you have many tools, reserve strict tool use for those where schema violations cause real problems, and rely on Claude’s natural adherence for simpler tools.
2. **Reduce optional parameters.** Make parameters `required` where possible. Each optional parameter roughly doubles a portion of the grammar’s state space. If a parameter always has a reasonable default, consider making it required and having Claude provide that default explicitly.
3. **Simplify nested structures.** Deeply nested objects with optional fields compound the complexity. Flatten structures where possible.
4. **Split into multiple requests.** If you have many strict tools, consider splitting them across separate requests or subagents.

For persistent issues with valid schemas, [contact support](https://support.claude.com/en/articles/9015913-how-to-get-support) with your schema definition.

## Next steps

<CardGroup cols={2}>
  <Card title="Structured outputs schema rules" icon="check" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules">
    Supported JSON Schema features, property order, complexity limits, and caching.
  </Card>

  <Card title="Structured outputs" icon="book" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs">
    What structured outputs are, when to use them, and a first request.
  </Card>
</CardGroup>
