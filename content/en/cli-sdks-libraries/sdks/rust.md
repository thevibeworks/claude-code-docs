---
title: Rust SDK
url: https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust
description: Install and configure the Anthropic Rust SDK with async calls, typed requests and responses, and streaming helpers
---

The Anthropic Rust library provides convenient access to the Claude API from Rust applications. It’s async, and every request and response has a type.

<Info>
  The Rust SDK is in beta. Minor releases before version 1.0 can include breaking changes.
</Info>

## Installation

Add the SDK and the [Tokio runtime](https://tokio.rs) to your project:

```bash
cargo add anthropic
cargo add tokio --features macros,rt-multi-thread
```

## Requirements

Rust 1.94.1 or later.

## Usage

```rust
use anthropic::Client;
use anthropic::types::messages::{MessageCreateParams, MessageParam};

#[tokio::main]
async fn main() -> anthropic::Result<()> {
    let client = Client::from_env()?;

    let params = MessageCreateParams::new(
        "claude-opus-5-6",
        [MessageParam::user("Hello, Claude")],
        1024, // max_tokens
    );
    let message = client.messages().create(params).await?;
    println!("{}", message.text());
    Ok(())
}
```

To configure the client in code, use `ClientBuilder::from_env()`:

```rust
let client = anthropic::ClientBuilder::from_env()
    .api_key("my-anthropic-api-key")
    .build()?;
```

For authentication options, including Workload Identity Federation, see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication). If your API key is a [personal or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to the organization, set the workspace ID in the `anthropic-workspace-id` request header. For this SDK’s per-request option, see [Select a workspace](https://platform.claude.com/docs/en/manage-claude/api-keys#select-a-workspace) on the Developer API keys page.

### Request parameters

`new()` takes the required parameters. Set optional ones with the method of the same name:

```rust
use anthropic::types::messages::{EffortLevel, OutputConfig, ThinkingConfigAdaptive};

let question = MessageParam::user("Hello, Claude");
let params = MessageCreateParams::new("claude-opus-5-6", [question], 1024)
    .system("Be brief.")
    .thinking(ThinkingConfigAdaptive::new())
    .output_config(OutputConfig::new().effort(EffortLevel::High));
let message = client.messages().create(params).await?;
```

### Content blocks

`text()` returns a reply’s text. To read other content, match on its blocks:

```rust
use anthropic::types::messages::ContentBlock;

let message = client.messages().create(params).await?;
for block in &message.content {
    match block {
        ContentBlock::Thinking(block) => println!("Thinking: {}", block.thinking),
        ContentBlock::Text(block) => println!("{}", block.text),
        _ => {}
    }
}
```

### Conversations

To continue a conversation, add the reply and your next message to the parameters:

```rust
let reply = client.messages().create(&params).await?;
let params = params
    .add_message(reply)
    .add_message(MessageParam::user("Tell me more."));
let reply = client.messages().create(&params).await?;
```

### Images and documents

Create images and documents from bytes, a URL, base64 data, or an [uploaded file](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#file-uploads):

```rust
use anthropic::types::messages::{
    Base64ImageSourceMediaType, ContentBlockParam, DocumentBlockParam, ImageBlockParam,
    MessageParam,
};

let chart = std::fs::read("chart.png")?;
let question = MessageParam::user([
    ImageBlockParam::from_bytes(chart, Base64ImageSourceMediaType::Png).into(),
    ImageBlockParam::from_url("https://example.com/photo.jpg").into(),
    ImageBlockParam::from_base64("iVBORw0KGgo=", Base64ImageSourceMediaType::Png).into(),
    DocumentBlockParam::from_file_id("file_abc123").into(),
    ContentBlockParam::text("How do these compare?"),
]);
```

## Streaming

`create_stream()` returns events as they arrive. Call `accumulate()` before `.await` to also build the message:

```rust
let mut stream = client.messages().create_stream(params).accumulate().await?;
while let Some(event) = stream.try_next().await? {
    if let Some(text) = event.text_delta() {
        print!("{text}");
    }
}
let message = stream.final_message().await?;
println!("\n{} output tokens", message.usage.output_tokens);
```

To cancel a stream, or any other request that hasn’t finished, drop it.

Use streaming for replies with a large `max_tokens` value, because the SDK returns an error if they aren’t streamed. To get only the finished message, skip the loop:

```rust
let call = client.messages().create_stream(params.max_tokens(64_000));
let message = call.accumulate().await?.final_message().await?;
```

## Tool use

Define a tool’s input as a Rust type instead of writing a JSON schema by hand. [`schemars`](https://docs.rs/schemars) derives the schema from the type and its doc comments, and `parse_input()` gives you each tool call’s input as that type:

```rust
use anthropic::types::messages::{StopReason, Tool, ToolInputSchema};

#[derive(serde::Deserialize, schemars::JsonSchema)]
struct GetWeather {
    /// The city to look up
    city: String,
}

let schema = ToolInputSchema::try_from(schemars::schema_for!(GetWeather).to_value())?;
let tool = Tool::new("get_weather", schema).description("Get the weather in a city");

let question = MessageParam::user("What's the weather in Paris?");
let mut params =
    MessageCreateParams::new("claude-opus-5-6", [question], 1024).add_tool(tool);
let mut reply = client.messages().create(&params).await?;

// Answer tool calls until Claude is done
while reply.stop_reason == Some(StopReason::ToolUse) {
    let results: Vec<_> = reply
        .tool_uses()
        .map(|call| match call.parse_input::<GetWeather>() {
            Ok(input) => call.result(format!("It's sunny in {}", input.city)),
            Err(error) => call.error_result(error.to_string()),
        })
        .collect();
    params = params
        .add_message(reply)
        .add_message(MessageParam::user(results));
    reply = client.messages().create(&params).await?;
}
println!("{}", reply.text());
```

## Structured outputs

With the `schemars` [Cargo feature](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#cargo-features), `parse()` makes Claude reply with JSON that matches your Rust type, and deserializes it:

```rust
#[derive(serde::Deserialize, schemars::JsonSchema)]
struct Order {
    product: String,
    /// Unit price in dollars
    price: f64,
}

let question = MessageParam::user("Extract the order: one notebook for $4.50");
let params = MessageCreateParams::new("claude-opus-5-6", [question], 1024);
let reply = client.messages().parse::<Order>(params).await?;

let order = reply.parsed_output?;
println!("{}: ${}", order.product, order.price);
```

For more on structured outputs, see [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs).

## Handling errors

A failed call returns a `CallError`. Match on `CallError::Api` to handle an [error from the API](https://platform.claude.com/docs/en/api/errors), such as a rate limit:

```rust
use anthropic::{ApiErrorKind, CallError};

match client.messages().create(params).await {
    Ok(message) => println!("{}", message.text()),
    Err(CallError::Api(error)) if error.kind() == ApiErrorKind::RateLimit => {
        eprintln!("Rate limited: {error}");
    }
    Err(error) => return Err(error.into()),
}
```

### Response validation

If a response doesn’t match its type, the call returns a `Decode` error. Call `unvalidated()` on the error to read the response one field at a time:

```rust
use anthropic::CallError;
use anthropic::types::messages::Message;

match client.messages().create(params).await {
    Ok(message) => println!("{}", message.id),
    Err(CallError::Decode(error)) => {
        eprintln!("{error}");
        if let Some(message) = error.unvalidated::<Message>() {
            println!("{}", message.id()?);
        }
    }
    Err(error) => return Err(error.into()),
}
```

## Retries

By default, the SDK retries certain errors up to two times (three attempts in all). It retries connection errors, timeouts, 408 Request Timeout, 409 Conflict, 429 Too Many Requests, and 5xx server errors.

If a response has an `x-should-retry` header (`true` or `false`), the SDK follows it instead of the status. Between attempts, the SDK waits as long as the `retry-after` header says, or it uses a short exponential backoff.

To avoid duplicate resources, the SDK retries some create methods, such as `client.messages().batches().create()`, only after a 429 or if it can’t connect.

Use `max_retries()` to configure or disable retries:

```rust
use anthropic::ClientBuilder;

// Configure the default for all requests:
let client = ClientBuilder::from_env().max_retries(0).build()?;
// Or, configure per-request:
let message = client.messages().create(params).max_retries(5).await?;
```

## Timeouts

By default, requests time out after 10 minutes. Use `timeout()` to change this for the client or for one request:

```rust
use anthropic::ClientBuilder;
use std::time::Duration;

// Configure the default for all requests:
let client = ClientBuilder::from_env()
    .timeout(Duration::from_secs(60))
    .build()?;
// Or, configure per-request:
let message = client
    .messages()
    .create(params)
    .timeout(Duration::from_secs(20))
    .await?;
```

## Pagination

List methods return one page at a time. Use `auto_pager()` to read every item, and the SDK fetches more pages as needed:

```rust
use anthropic::types::models::ModelListParams;

let mut models = client.models().list(ModelListParams::new()).auto_pager();
while let Some(model) = models.try_next().await? {
    println!("{}", model.id);
}
```

## File uploads

Upload a file from disk or from memory, then use its ID in a message:

```rust
use anthropic::Upload;
use anthropic::types::messages::DocumentBlockParam;

// From disk:
let upload = Upload::from_path("report.pdf")
    .await?
    .content_type("application/pdf");
// Or, from memory:
let upload = Upload::from_bytes("Crabs walk sideways.", "notes.txt").content_type("text/plain");

let file = client.files().upload(upload).await?;
let document = DocumentBlockParam::from_file_id(&file.id);
```

## Response headers

Add `with_response()` to a call to get the status, the headers, and the body:

```rust
let response = client.messages().create(params).with_response().await?;
println!("{} {:?}", response.status(), response.headers());
println!("{}", response.into_body().text());
```

## Middleware

Middleware runs your code around each request, for example to log it. For more, see [SDK middleware](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware).

```rust
use anthropic::{ClientBuilder, middleware};

let log = middleware::from_fn(|request, next| async move {
    let response = next.run(request).await?;
    println!("{}", response.status());
    Ok(response)
});
let client = ClientBuilder::from_env().middleware(log).build()?;
```

## Logging

The SDK logs through the [`tracing` crate](https://docs.rs/tracing). To see each request and response, add a subscriber, such as `tracing_subscriber::fmt::init()`, and run your program with `RUST_LOG=anthropic=debug`.

## OpenTelemetry tracing

With the `opentelemetry-0_33` [Cargo feature](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#cargo-features), the SDK emits a span for each request to the OpenTelemetry tracer provider that your application registers. The [docs.rs reference](https://docs.rs/anthropic) for `telemetry` shows the setup.

## Testing

With the `test-util` [Cargo feature](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#cargo-features), you can test your code against a mock client. Queue responses on the mock, and check the requests that it recorded:

```rust
use anthropic::transport::mock::MockHttpClient;
use anthropic::types::messages::Message;

let api = MockHttpClient::new();
api.push_message(Message::mock("Hi!"));

let message = api.client().messages().create(params).await?;
assert_eq!(message.text(), "Hi!");
assert_eq!(api.last_request().json()["max_tokens"], 1024);
```

## Beta features

To use a beta API feature, call `client.beta()` with the types in `anthropic::types::beta`, and name the beta with `add_beta()`:

```rust
use anthropic::types::beta::AnthropicBeta;
use anthropic::types::beta::messages::{BetaMessageParam, MessageCreateParams};

let question = BetaMessageParam::user("Hello, Claude");
let params = MessageCreateParams::new("claude-opus-5-6", [question], 1024)
    .add_beta(AnthropicBeta::ContextManagement2025_06_27);
let message = client.beta().messages().create(params).await?;
```

## Forward compatibility

You can use API features that the SDK has no types for. Send a parameter with `extra_field()`. To read a response field, turn the response into JSON with the `serde_json` crate (`cargo add serde_json`):

```rust
let message = client
    .messages()
    .create(params.extra_field("new_parameter", true))
    .await?;
let fields = serde_json::to_value(&message)?;
println!("{}", fields["new_field"]); // null if the response has no such field
```

To call an endpoint that the SDK has no method for, use `get()`, `post()`, and the other HTTP methods of the client:

```rust
let body = serde_json::json!({"name": "my-widget"});
let widget: serde_json::Value = client.post("/v1/widgets").json_body(&body).await?;
```

## Platform integrations

The SDK has a client for each cloud platform. Turn on the platform’s [Cargo feature](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#cargo-features), and import its module from `anthropic::platforms`:

| Platform | Feature | Module |
| ----- | ----- | ----- |
| [Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock) | `bedrock` | `bedrock_mantle` |
| [Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy) | `bedrock` | `bedrock` |
| [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws) | `aws` | `aws` |
| [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed) | `vertex` | `vertex` |
| [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed) | `google-cloud` | `google_cloud` |
| [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry) | `foundry` | `foundry` |

For example, with the `vertex` feature:

```rust
use anthropic::platforms::vertex;

let client = vertex::ClientBuilder::from_env()
    .region("global")
    .project("my-project")
    .build()?;
```

## Cargo features

To turn a feature on, run `cargo add anthropic --features <feature>`.

| Feature | What it adds |
| ----- | ----- |
| `admin` | The [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api) |
| `schemars` | JSON schemas derived from your types, for [structured outputs](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#structured-outputs) |
| `bedrock`, `aws`, `vertex`, `google-cloud`, `foundry` | Clients for [cloud platforms](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#platform-integrations) |
| `opentelemetry-0_33` | [OpenTelemetry spans](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#open-telemetry-tracing) |
| `test-util` | A [mock client](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/rust#testing) for your tests |
| `native-tls` | The system’s TLS library in place of rustls |

The [docs.rs reference](https://docs.rs/anthropic) lists the others.

## Semantic versioning

The SDK follows [SemVer as Cargo defines it](https://doc.rust-lang.org/cargo/reference/semver.html).

Every request to the Claude API uses an API version. This version of the SDK sends `2026-10-21`.

To ask a question, report a bug, or make a suggestion, [open an issue on GitHub](https://github.com/anthropics/anthropic-sdk-rust/issues).

## Additional resources

* [GitHub repository](https://github.com/anthropics/anthropic-sdk-rust)
* [Reference on docs.rs](https://docs.rs/anthropic)
* [API overview](https://platform.claude.com/docs/en/api/overview)
* [Streaming messages](https://platform.claude.com/docs/en/build-with-claude/streaming)
