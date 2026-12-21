---
title: Structured outputs schema rules
url: https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules
description: The JSON Schema features that structured outputs support, property order, complexity limits, and schema caching.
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

## JSON Schema limitations

Structured outputs support standard JSON Schema with some limitations. JSON outputs and [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) share these limitations.

### Supported features

You can use these features in a schema:

* All basic types: object, array, string, integer, number, boolean, null
* `enum` and `const` (strings, numbers, booleans, or nulls only), with a [capitalization caveat](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#enum-value-casing)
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

On models later than Claude 5.5, [more keywords return an error](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#schema-keywords).

The API accepts `minLength` and `maxLength` but doesn’t enforce them, so check string lengths in your own code.

The API also accepts a reference to the root schema (`"$ref": "#"`) outside `$defs` and `definitions`. On Claude 5.5 and earlier models, Claude can’t nest a value there, so the output has an empty or invalid value, with no error. To return a tree, use a flat array in which each item names its parent.

Most SDK helpers can [transform a schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers#how-sdk-transformation-works) that uses unsupported constraints.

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

This section describes Claude 5.5 and earlier models. For later models, see [Responses on later models](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#responses).

Claude writes properties in the order that your schema lists them, whether they’re required or optional. It can skip an optional property, and it can’t go back to that property after it writes a later one.

In this schema, the optional `notes` comes before the required properties:

```json
{
  "type": "object",
  "properties": {
    "notes": { "type": "string" },
    "name": { "type": "string" },
    "email": { "type": "string" },
    "age": { "type": "integer" }
  },
  "required": ["name", "email"],
  "additionalProperties": false
}
```

If Claude starts with `name`, the output can’t include `notes`, even when your input has a value for it. The request still succeeds:

```json
{
  "name": "John Smith",
  "email": "john@example.com",
  "age": 35
}
```

To avoid a lost value, mark all properties as required, and allow `null` for a value that your input might lack. If you keep optional properties, list them after the required ones.

## Schema complexity limits

Structured outputs work by compiling your JSON schemas into a grammar. More complex schemas produce larger grammars that take longer to compile. To protect against excessive compilation times, the API enforces several complexity limits.

### Explicit limits

The following limits apply to Claude 5.5 and earlier models. On later models, the only complexity limits are 256 strict tools per request and the [additional internal limits](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#additional-internal-limits).

| Limit | Value | Description |
| ----- | ----- | ----- |
| Strict tools per request | 20 | Maximum number of tools with `strict: true`. Non-strict tools don’t count toward this limit. |
| Optional parameters | 24 | Total optional parameters across all strict tool schemas and JSON output schemas. Each parameter not listed in `required` counts toward this limit. |
| Parameters with union types | 16 | Total parameters that use `anyOf` or type arrays (for example, `"type": ["string", "null"]`) across all strict schemas. These are especially expensive because they create exponential compilation cost. |

These limits apply to the combined total across all strict schemas in a single request. For example, four strict tools with six optional parameters each reach the 24-parameter limit, even though no single tool seems complex.

### Additional internal limits

Additional internal limits apply to the compiled grammar size. Features such as optional parameters, union types, nested objects, and the number of tools interact in ways that can make the compiled grammar disproportionately large. A request can exceed these limits even if it meets each explicit limit.

A request that exceeds the internal limits returns a 400 error with the message `Schema is too complex for compilation.` The error means that the combined complexity of your schemas exceeds what can be efficiently compiled. As a final limit, the API also enforces a **compilation timeout of 180 seconds**. Schemas that pass all explicit checks but produce very large compiled grammars might reach it. To fix either one, [reduce your schema’s complexity](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#tips-for-reducing-schema-complexity).

## Grammar compilation and caching

This section describes Claude 5.5 and earlier models. For later models, see [Schema compilation](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/later-models#schema-compilation) in Structured outputs on later models.

The API compiles each schema into a grammar and caches it:

* **First request latency:** The first time you use a specific schema, there is additional latency while the grammar compiles.
* **Automatic caching:** Compiled grammars are cached for 24 hours from last use, making subsequent requests much faster.
* **Cache invalidation:** Changing the JSON schema structure invalidates the grammar cache. When a request uses both structured outputs and tool use, changing its set of tools does too. Changing only `description` fields doesn’t.
* **Grammar state:** Grammar state resets between sections, so [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) stays free of the schema.

## Next steps

<CardGroup cols={2}>
  <Card title="Troubleshooting structured outputs" icon="wrench" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting">
    Fix schema errors and output that doesn’t match your schema.
  </Card>

  <Card title="Structured outputs SDK helpers" icon="terminal" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers">
    How the SDKs transform schemas, and the Java, PHP, and Ruby options.
  </Card>
</CardGroup>
