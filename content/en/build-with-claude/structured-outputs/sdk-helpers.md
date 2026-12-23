---
title: Structured outputs SDK helpers
url: https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers
description: How the SDKs transform schemas for structured outputs, and the schema options in Java, PHP, and Ruby.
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

## How SDK transformation works

Most SDK helpers transform schemas that use unsupported features, in these steps:

1. **Remove unsupported constraints** (for example, `minimum`, `maximum`, `minLength`, `maxLength`).
2. **Update descriptions** by adding each unsupported constraint to the field’s description (for example, `{minimum: 100}`).
3. **Add `additionalProperties: false`** to all objects.
4. **Filter string formats** to the supported list only.
5. **Validate responses** against your original schema and all its constraints, if the helper validates responses.

Claude receives a simplified schema. For example, a field with `minimum: 100` becomes a plain integer in the sent schema, and the SDK adds `{minimum: 100}` to the field’s description. A helper that validates responses still checks the response against `minimum: 100` in your code.

The Java SDK doesn’t transform schemas. Its [local schema validation](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers#local-schema-validation) rejects unsupported constraints.

## Java

Declare your schema classes as top-level classes or `static` nested classes. The SDK uses the Jackson Databind library (`com.fasterxml.jackson.databind`) to deserialize JSON responses into your class instances, and Jackson can’t instantiate non-static inner classes.

### Generic type erasure

Java retains generic type information for fields in the class’s metadata, but generic type erasure applies in other scopes. Although a JSON schema can be derived from a `BookList.books` field with type `List<Book>`, a valid JSON schema cannot be derived from a local variable of that same type.

### Conversion errors

If an error occurs while converting a JSON response to a Java class instance, the error message includes the JSON response to help with diagnosis. If your JSON response might contain sensitive information, avoid logging it directly, or ensure that you redact any sensitive details from the error message.

### Local schema validation

Structured outputs support a [subset of the JSON Schema language](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#json-schema-limitations). The SDK generates schemas automatically from classes to align with this subset. The `outputConfig(Class<T>)` method performs a validation check on the schema derived from the specified class.

* **Local validation:** The SDK validates the schema without sending a request.
* **Remote validation:** The API also validates the JSON schema when it receives the request.
* **Version compatibility:** If the SDK version is outdated, local validation might reject a schema that remote validation accepts.
* **Disabling local validation:** Pass `JsonSchemaLocalValidation.NO` if you encounter compatibility issues:

```java
import com.anthropic.core.JsonSchemaLocalValidation;
// ...

static class BookList {
    public List<String> books;
}

void main() {
    StructuredMessageCreateParams<BookList> createParams = MessageCreateParams.builder()
        .model(Model.CLAUDE_OPUS_5_6)
        .maxTokens(2048)
        .outputConfig(BookList.class, JsonSchemaLocalValidation.NO)
        .addUserMessage("List some famous late twentieth century novels.")
        .build();
}
```

### Streaming

Structured outputs also work with streaming. As responses arrive in stream events, you need to accumulate the full response before deserializing the JSON.

Use `MessageAccumulator` to collect the JSON strings from the stream. Once accumulated, call `MessageAccumulator.message(Class<T>)` to convert the accumulated `Message` into a `StructuredMessage`, which automatically deserializes the JSON into your Java class.

### JSON schema properties

When the SDK derives a JSON schema from your Java classes, it includes all properties represented by `public` fields or `public` getter methods by default and excludes non-`public` fields and getter methods.

To change what’s included, use [Jackson annotations](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers#annotations-jackson-and-swagger).

If you define `private` fields with `public` getter methods, the SDK derives the property name from the getter (for example, `private` field `myValue` with `public` method `getMyValue()` produces a `"myValue"` property). To use a non-conventional getter name, annotate the method with `@JsonProperty`.

Each class must define at least one property for the JSON schema. A validation error occurs if no fields or getter methods can produce schema properties, such as when:

* There are no fields or getter methods in the class
* All `public` members are annotated with `@JsonIgnore`
* All non-`public` members lack `@JsonProperty` annotations
* A field uses a `Map` type, which produces an empty `"properties"` field (to avoid this, see [Objects with arbitrary keys](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#objects-with-arbitrary-keys))

### Composition and inheritance

Your Java classes can use composition and inheritance to share structure when defining JSON schemas. Each pattern affects the output structure differently.

**Composition** produces nested JSON output. Deriving a schema from class `Composed` that composes `A` and `B`:

```java
static class A {
    public String a;
}

static class B {
    public String b;
}

static class Composed {
    public A composedA;
    public B composedB;
}
```

The JSON output has this nested structure:

```json Output
{
  "composedA": { "a": "hello" },
  "composedB": { "b": "world" }
}
```

**Inheritance** produces flat JSON output. Deriving a schema from class `Derived` that extends `Base`:

```java
static class Base {
    public String a;
}

static class Derived extends Base {
    public String b;
}
```

The JSON output has this flat structure:

```json Output
{
  "a": "hello",
  "b": "world"
}
```

### Annotations (Jackson and Swagger)

You can use Jackson Databind annotations to enrich the JSON schema derived from your Java classes:

```java
import com.fasterxml.jackson.annotation.JsonClassDescription;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonPropertyDescription;

static class Person {

    @JsonPropertyDescription("The first name and surname of the person")
    public String name;

    public int birthYear;

    @JsonPropertyDescription("The year the person died, or 'present' if the person is living.")
    public String deathYear;
}

@JsonClassDescription("The details of one published book")
static class Book {

    public String title;
    public Person author;

    @JsonPropertyDescription("The year in which the book was first published.")
    public int publicationYear;

    @JsonIgnore
    public String genre;
}

static class BookList {
    public List<Book> books;
}
```

Annotation summary:

* `@JsonClassDescription`: Add a description to a class
* `@JsonPropertyDescription`: Add a description to a field or getter method
* `@JsonIgnore`: Exclude a `public` field or getter from the schema
* `@JsonProperty`: Include a non-`public` field or getter in the schema

If you use `@JsonProperty(required = false)`, the SDK ignores the `false` value. Class-derived schemas always mark all properties as required.

You can also use Swagger Core (OpenAPI 3) `@Schema` and `@ArraySchema` annotations for type-specific constraints:

```java
import io.swagger.v3.oas.annotations.media.ArraySchema;
import io.swagger.v3.oas.annotations.media.Schema;

static class Article {

    @ArraySchema(minItems = 1)
    public List<String> authors;

    public String title;

    @Schema(format = "date")
    public String publicationDate;

    public int pageCount;
}
```

Local validation checks that you haven’t used any unsupported constraint keywords, but constraint values aren’t validated locally. For example, an unsupported `"format"` value might pass local validation but cause a remote error.

If you use both Jackson and Swagger annotations to set the same schema field, the Jackson annotation takes precedence.

## PHP

### Type inference

The SDK maps native PHP 8 property types to JSON Schema:

| PHP type | JSON Schema |
| ----- | ----- |
| `string` | `"string"` |
| `int` | `"integer"` |
| `float` | `"number"` |
| `bool` | `"boolean"` |
| `array` | `"array"` (see the paragraph after this table) |
| `?type` (nullable) | Optional field |
| Class implementing `StructuredOutputModel` | Nested object |

For `array` properties, the SDK adds an `items` schema only when the element type is a nested `StructuredOutputModel`, declared with `#[Constrained(itemClass: MyModel::class)]` or a `/** @var MyModel[] */` docblock. Arrays of scalars (`string[]`, `int[]`) emit an unconstrained `{"type":"array"}`.

All non-nullable properties become required fields.

### Constraints

Add constraints with the `#[Constrained]` attribute:

```php
use Anthropic\Lib\Attributes\Constrained;
use Anthropic\Lib\Concerns\StructuredOutputModelTrait;
use Anthropic\Lib\Contracts\StructuredOutputModel;

class Address implements StructuredOutputModel { use StructuredOutputModelTrait; public string $street; }

class Profile implements StructuredOutputModel
{
    use StructuredOutputModelTrait;

    #[Constrained(description: 'Age in years', minimum: 0, maximum: 150)]
    public int $age;

    #[Constrained(format: 'email')]
    public string $email;

    #[Constrained(itemClass: Address::class, minItems: 1)]
    public array $addresses;
}
```

**API-enforced constraints** (sent in the schema): `description`, `format`, `const`, `itemClass`, `minItems` (0 or 1 only).

**SDK-validated constraints** (removed from the sent schema, appended to the description, and validated against the response): `minimum`, `maximum`, `multipleOf`, `minLength`, `maxLength`.

## Ruby

The Ruby SDK supports additional model definition features for richer schemas:

* **`doc:` keyword:** Add descriptions to fields for more informative schema output
* **`Anthropic::ArrayOf[T]`:** Typed arrays. Pass array-level constraints (`min_items:`, `max_items:`) as keywords on `required`/`optional`, not on `ArrayOf` itself
* **`Anthropic::EnumOf[:a, :b]`:** Enum fields with constrained values
* **`Anthropic::UnionOf[T1, T2]`:** Union types mapped to `anyOf`

```ruby
class FamousNumber < Anthropic::BaseModel
  required :value, Float
  optional :reason, String, doc: "why is this number mathematically significant?"
end

class Output < Anthropic::BaseModel
  required :numbers, Anthropic::ArrayOf[FamousNumber], min_items: 3, max_items: 5
end

message = client.messages.create(
  model: Anthropic::Model::CLAUDE_OPUS_5_6,
  max_tokens: 1024,
  messages: [{ role: "user", content: "give me some famous numbers" }],
  output_config: { format: Output }
)

message.parsed_output
# => #<Output numbers=[#<FamousNumber value=3.14159... reason="Pi is...">...]>
```

## Next steps

<CardGroup cols={2}>
  <Card title="Structured outputs schema rules" icon="check" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules">
    Supported JSON Schema features, property order, complexity limits, and schema compilation.
  </Card>

  <Card title="Using a raw JSON schema for structured outputs" icon="code-brackets" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs/raw-json-schema">
    Send a schema from a file, an OpenAPI spec, or code.
  </Card>
</CardGroup>
