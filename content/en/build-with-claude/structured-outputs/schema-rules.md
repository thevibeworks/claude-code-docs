---
title: Structured outputs schema rules
url: https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules
description: The JSON Schema features that structured outputs support, property order, complexity limits, and schema compilation.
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

Some rules and limits differ on Claude 5.5 and earlier models. See [Structured outputs on Claude 5.5 and earlier](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/earlier-models).

## JSON Schema limitations

Structured outputs support standard JSON Schema with some limitations. JSON outputs and [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) share these limitations.

### Supported features

You can use these features in a schema:

* All basic types: object, array, string, integer, number, boolean, null
* `enum` and `const` (strings, numbers, booleans, or nulls only), which the output matches exactly
* `anyOf` and `allOf`, except the uses listed under [Unsupported features](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#unsupported-features)
* `$ref`, `$defs`, and `definitions`
* `default` property for all supported types
* `required` and `additionalProperties` (must be set to `false` for objects)
* String formats: `date-time`, `time`, `date`, `duration`, `email`, `hostname`, `uri`, `ipv4`, `ipv6`, `uuid`
* `pattern`, with the features listed under [Regex patterns](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#regex-patterns)
* Array `minItems` (only values 0 and 1 supported)

### Unsupported features

These features return a 400 error with details:

* Recursive schemas that use `$defs` or `definitions`
* `oneOf` (use `anyOf` instead)
* `not`
* `anyOf` in the same schema object as keywords such as `type` or `properties` (annotations such as `title` and `description` are fine)
* `allOf` with schemas that conflict (for example, different `type` values)
* `allOf` with two or more schemas when one of them directly contains `$ref`, `anyOf`, or `allOf`
* Complex types within enums
* External `$ref` (for example, `'$ref': 'http://...'`)
* Numerical constraints (such as `minimum`, `maximum`, `multipleOf`)
* Array constraints beyond `minItems` of 0 or 1
* `additionalProperties` set to anything other than `false` (see [Objects with arbitrary keys](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#objects-with-arbitrary-keys))

Most [keywords that aren’t part of JSON Schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#schema-keywords) also return a 400 error.

The API accepts `minLength` and `maxLength` but doesn’t enforce them, so check string lengths in your own code.

The API also accepts a reference to the root schema (`"$ref": "#"`) outside `$defs` and `definitions`, but recursive schemas aren’t supported. To return a tree, use a flat array in which each item names its parent.

Most SDK helpers can [transform a schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers#how-sdk-transformation-works) that uses unsupported constraints.

### Nonstandard keywords

Most keywords that aren’t part of JSON Schema return a 400 error that names the keyword:

* **Examples:** OpenAPI’s `nullable` and a custom `x-order`.
* **Sources:** Pydantic’s `json_schema_extra`, Zod’s `.meta()`, ArkType’s `.configure()`, or an MCP server’s schema that you send as a strict tool. The Python and TypeScript helpers for JSON outputs move these keywords into `description`. Strict tools and raw schemas keep them, so remove them there.
* **Instead of `nullable`:** Use a type list with `null`, such as `"type": ["string", "null"]`. If the schema has `enum`, `const`, or `allOf`, make it one branch of an `anyOf` and make `{"type": "null"}` the other.

The following keywords return a 400 error only on an object or next to `anyOf` or `$ref`. Elsewhere, the API accepts them but doesn’t enforce them:

* `example`
* Pydantic’s `ge`, `gt`, `le`, and `lt`
* Pydantic’s `multiple_of`, `max_digits`, and `decimal_places`

### Regex patterns

The `pattern` keyword supports these regex features:

* Full matching (`^...$`) and partial matching
* Quantifiers: `*`, `+`, `?`, simple `{n,m}` cases
* Character classes: `[]`, `.`, `\d`, `\w`, `\s`
* Groups: `(...)`

It doesn’t support these features:

* Backreferences to groups (for example, `\1`, `\2`)
* Lookahead/lookbehind assertions (for example, `(?=...)`, `(?!...)`)
* Word boundaries: `\b`, `\B`
* Complex `{n,m}` quantifiers with large ranges

Simple regex patterns work well. Complex patterns might result in 400 errors.

## Objects with arbitrary keys

List every key of an object, either in `properties` or as a field of the class or schema you pass to the SDK. Because `additionalProperties` must be `false`, Claude can only return the keys you list.

The API accepts an object with empty or missing `properties`, but Claude can only return `{}` for it. A map, dictionary, or record type lists no keys:

* **Python and TypeScript:** The SDK sends a `dict` or `z.record()` field as an object with empty `properties`. If you know the keys, use a nested Pydantic model or `z.object()`.
* **Java and Ruby:** The SDK raises an error.

If you don’t know the keys in advance, use an array instead. Give each item a `key` and a `value`, as in this schema:

```json
{
  "type": "array",
  "items": {
    "type": "object",
    "properties": {
      "key": { "type": "string" },
      "value": { "type": "string" }
    },
    "required": ["key", "value"],
    "additionalProperties": false
  }
}
```

## Property ordering

Read values by key, not by position:

* **Required properties:** In JSON outputs, they keep the order of your schema’s `properties`.
* **Optional properties:** With most schemas, they can appear in any position.
* **Strict tool inputs:** Properties can appear in any order.

To avoid losing values on any model, it’s good practice to make each property required and to allow `null` for a value that your input might lack. On Claude 5.5 and earlier models, properties that allow `null` count toward the [limit on union types](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/earlier-models#complexity-limits). See [A value is made up or missing](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#a-value-is-made-up-or-missing) and [An array stops after its first item](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#an-array-stops-after-its-first-item) in Troubleshooting structured outputs.

## Schema complexity limits

The API compiles your JSON schemas. More complex schemas take longer to compile. To protect against excessive compilation times, the API limits how complex your schemas can be.

### Explicit limits

The only explicit limit is 256 tools with `strict: true` in each request.

### Additional internal limits

Additional internal limits apply to the size of the compiled schemas. Features such as optional parameters, union types, nested objects, and the number of tools interact in ways that can make the compiled result disproportionately large. A request can exceed these limits even if it meets the explicit limit.

A request that exceeds the internal limits returns a 400 error with the message `Schema is too complex for compilation.` The error means that the combined complexity of your schemas exceeds what can be efficiently compiled. As a final limit, the API also enforces a **compilation timeout of 180 seconds**. Schemas that pass the explicit check but produce very large compiled results might reach it. To fix either one, [reduce your schema’s complexity](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#tips-for-reducing-schema-complexity).

## Schema compilation

The API compiles a JSON output schema before Claude runs, which can add latency for a large schema. It happens after any change to the schema, including a `description`, and it can happen again with the same schema.

A request with a JSON output schema can return one of these errors before Claude runs:

* **429 `rate_limit_error`** with the error code `schema_compilation_rate_limit_exceeded`. Your organization used up its share of compile time, for example by sending many different schemas. A schema that was compiled before can then get this error too. Retry later, or send fewer different schemas. On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, this case returns a 529 error.
* **529 `overloaded_error`** while the API is busy compiling schemas. Retry later.

In a batch, the API retries the request until the batch expires.

The following requests are more likely to get these errors, even with one schema. Send them more slowly:

* Requests on Claude Models on Google Cloud (Google managed) or Amazon Bedrock
* Requests from an organization with [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) enabled
* Requests in a workspace with a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek)

## Next steps

<CardGroup cols={2}>
  <Card title="Troubleshooting structured outputs" icon="wrench" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting">
    Fix cut-off JSON, schema errors, and unexpected values.
  </Card>

  <Card title="Structured outputs SDK helpers" icon="terminal" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers">
    How the SDKs transform schemas, and the Java, PHP, and Ruby options.
  </Card>
</CardGroup>
