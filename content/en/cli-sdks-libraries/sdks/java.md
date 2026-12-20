---
title: Java SDK
url: https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java
description: Install and configure the Anthropic Java SDK with builder patterns and async support
---

The Anthropic Java SDK provides convenient access to the Claude API from applications written in Java. It uses the builder pattern for creating requests and supports both synchronous and asynchronous operations.

<Info>
  This page covers what’s specific to the Java SDK. To use Claude’s features, such as tools and structured outputs, see the guides in the [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview). For every API method and parameter, see the [Java API Reference](https://platform.claude.com/docs/en/api/java).
</Info>

## Installation

<Tabs>
  <Tab title="Gradle">
    ```kotlin
    implementation("com.anthropic:anthropic-java:3.25.0")
    ```
  </Tab>

  <Tab title="Maven">
    ```xml
    <dependency>
        <groupId>com.anthropic</groupId>
        <artifactId>anthropic-java</artifactId>
        <version>3.25.0</version>
    </dependency>
    ```
  </Tab>
</Tabs>

### Add-ons

Cloud platform integrations and the client-side MCP helpers ship as separate add-on artifacts. Install an add-on alongside `anthropic-java`, which provides `AnthropicOkHttpClient`. Use the same version for both. This example adds the client-side MCP helpers:

<Tabs>
  <Tab title="Gradle">
    ```kotlin
    implementation("com.anthropic:anthropic-java:3.25.0")
    implementation("com.anthropic:anthropic-java-mcp:3.25.0")
    ```
  </Tab>

  <Tab title="Maven">
    ```xml
    <dependency>
        <groupId>com.anthropic</groupId>
        <artifactId>anthropic-java</artifactId>
        <version>3.25.0</version>
    </dependency>
    <dependency>
        <groupId>com.anthropic</groupId>
        <artifactId>anthropic-java-mcp</artifactId>
        <version>3.25.0</version>
    </dependency>
    ```
  </Tab>
</Tabs>

For another add-on, replace `anthropic-java-mcp` with its artifact name. [Platform integrations](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#platform-integrations) lists the artifact for each cloud platform. [Client-side MCP helpers](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector#client-side-mcp-helpers) covers `anthropic-java-mcp` and the Java version it requires.

## Requirements

This library requires Java 8 or later.

<Note>
  The SDK supports Java 8 and later. Code examples in this documentation are written as [JDK 25 compact source files](https://openjdk.org/jeps/512), using a bare `void main()` entry point and `IO.println()` for output. The API calls themselves are identical on every supported JDK; to compile an example on an earlier version, replace `IO.println(...)` with `System.out.println(...)` and place the body inside `public static void main(String[] args)` within a class.
</Note>

## Quick start

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

// Configures using the `anthropic.apiKey`, `anthropic.authToken`, and `anthropic.baseUrl` system properties
// Or configures using the `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, and `ANTHROPIC_BASE_URL` environment variables
AnthropicClient client = AnthropicOkHttpClient.fromEnv();

MessageCreateParams params = MessageCreateParams.builder()
    .maxTokens(1024L)
    .addUserMessage("Hello, Claude")
    .model(Model.CLAUDE_OPUS_5_5)
    .build();

Message message = client.messages().create(params);

message.content().forEach(contentBlock ->
    contentBlock.text().ifPresent(textBlock -> IO.println(textBlock.text())));
```

## Client configuration

### API key setup

Configure the client using system properties or environment variables:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;

// Configures using the `anthropic.apiKey`, `anthropic.authToken`, and `anthropic.baseUrl` system properties
// Or configures using the `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, and `ANTHROPIC_BASE_URL` environment variables
AnthropicClient client = AnthropicOkHttpClient.fromEnv();
```

Or configure manually:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;

AnthropicClient client = AnthropicOkHttpClient.builder()
    .apiKey("my-anthropic-api-key")
    .build();
```

Or use a combination of both approaches:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;

AnthropicClient client = AnthropicOkHttpClient.builder()
    // Configures using system properties or environment variables
    .fromEnv()
    .apiKey("my-anthropic-api-key")
    .build();
```

For authentication options, including Workload Identity Federation, see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication). If your API key is a [personal or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to the organization, set the workspace ID in the `anthropic-workspace-id` request header. For this SDK’s per-request option, see [Select a workspace](https://platform.claude.com/docs/en/manage-claude/api-keys#select-a-workspace) on the Developer API keys page.

### Configuration options

The options in this table set the credential and the base URL. Other sections cover more options, such as [request timeouts](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#timeouts) and [retry settings](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#retries).

| Builder method | System property | Environment variable | Default value |
| ----- | ----- | ----- | ----- |
| `apiKey()` | `anthropic.apiKey` | `ANTHROPIC_API_KEY` | None |
| `authToken()` | `anthropic.authToken` | `ANTHROPIC_AUTH_TOKEN` | None |
| `baseUrl()` | `anthropic.baseUrl` | `ANTHROPIC_BASE_URL` | `"https://api.anthropic.com"` |

Each system property takes precedence over the environment variable in the same row. If you set a credential outside your code, use its environment variable instead of the `-D` flag. Other users of the same computer might be able to read the command line.

To call the API, the client needs a credential. Without one, the API returns a 401 error. `fromEnv()` can find one from a [CLI sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication) or [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation), so you don’t have to set one with these options.

To pass a credential yourself, give `authToken()` an access token, such as one that federation issues, or give `apiKey()` a [Developer API key](https://platform.claude.com/docs/en/manage-claude/api-keys). For which source wins, see the SDK’s [credential precedence](https://platform.claude.com/docs/en/manage-claude/wif-reference#credential-precedence).

<Tip>
  Don’t create more than one client in the same application. Each client has a connection pool and thread pools, which are more efficient to share between requests.
</Tip>

### Modifying configuration

To temporarily use a modified client configuration while reusing the same connection and thread pools, call `withOptions()` on any client or service:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;

AnthropicClient client = AnthropicOkHttpClient.fromEnv();

AnthropicClient clientWithOptions = client.withOptions(optionsBuilder -> {
    optionsBuilder.baseUrl("https://example.com");
    optionsBuilder.maxRetries(42);
});
```

The `withOptions()` method does not affect the original client or service.

## Async usage

The default client is synchronous. To switch to asynchronous execution, call the `async()` method:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;
import java.util.concurrent.CompletableFuture;

AnthropicClient client = AnthropicOkHttpClient.fromEnv();

MessageCreateParams params = MessageCreateParams.builder()
    .maxTokens(1024L)
    .addUserMessage("Hello, Claude")
    .model(Model.CLAUDE_OPUS_5_5)
    .build();

CompletableFuture<Message> message = client.async().messages().create(params);
```

Or create an asynchronous client from the beginning:

```java
import com.anthropic.client.AnthropicClientAsync;
import com.anthropic.client.okhttp.AnthropicOkHttpClientAsync;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;
import java.util.concurrent.CompletableFuture;

AnthropicClientAsync client = AnthropicOkHttpClientAsync.fromEnv();

MessageCreateParams params = MessageCreateParams.builder()
    .maxTokens(1024L)
    .addUserMessage("Hello, Claude")
    .model(Model.CLAUDE_OPUS_5_5)
    .build();

CompletableFuture<Message> message = client.messages().create(params);
```

The asynchronous client supports the same options as the synchronous one, except most methods return `CompletableFuture`s.

On Java 9 or later, canceling a call’s future also aborts its HTTP request and stops any retries.

### Choose where async callbacks run

Each client has a completion executor, which starts async requests and processes their responses. When a call completes, that executor also runs the callbacks that you chained onto its future with methods such as `thenApply`. A callback that you add after the future has completed runs on the thread that adds it. Methods with an `Async` suffix, such as `thenApplyAsync`, don’t use the completion executor. Handlers for [async streams](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#asynchronous-streaming) run on the `streamHandlerExecutor` instead.

By default, the completion executor has up to 64 threads. When all 64 are busy, for example with callbacks that block, work runs on the thread that submits it. That can block the thread that made the call or one of the HTTP client’s threads.

If your callbacks block, for example to query a database, pass your own executor with the `completionExecutor` method, available in the [latest version of the Java SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#installation):

```java
import com.anthropic.client.AnthropicClientAsync;
import com.anthropic.client.okhttp.AnthropicOkHttpClientAsync;
import java.util.concurrent.Executors;

AnthropicClientAsync client = AnthropicOkHttpClientAsync.builder()
    .fromEnv()
    .completionExecutor(Executors.newVirtualThreadPerTaskExecutor())
    .build();
```

Virtual threads require Java 21 or later. On earlier versions, use `Executors.newCachedThreadPool()`.

Don’t pass the same bounded executor to `completionExecutor` and `streamHandlerExecutor`. Each async stream holds a `streamHandlerExecutor` thread until it ends, so a few streams could take every thread and delay all other async calls.

If your executor is an `ExecutorService`, closing the client shuts it down. Don’t share that executor with other clients or with the rest of your application.

Wait for async calls to finish before you close the client. Otherwise, a call can fail with `RejectedExecutionException`.

## Streaming

The SDK defines methods that return response “chunk” streams, where each chunk can be individually processed as soon as it arrives instead of waiting on the full response.

### Synchronous streaming

These streaming methods return `StreamResponse` for synchronous clients:

```java
import com.anthropic.core.http.StreamResponse;
import com.anthropic.models.messages.RawMessageStreamEvent;

try (StreamResponse<RawMessageStreamEvent> streamResponse = client.messages().createStreaming(params)) {
    streamResponse.stream().forEach(chunk -> {
        IO.println(chunk);
    });
    IO.println("No more chunks!");
}
```

### Asynchronous streaming

For asynchronous clients, the method returns `AsyncStreamResponse`:

```java
import com.anthropic.core.http.AsyncStreamResponse;
import com.anthropic.models.messages.RawMessageStreamEvent;
import java.util.Optional;

client.async().messages().createStreaming(params).subscribe(chunk -> {
    IO.println(chunk);
});

// If you need to handle errors or completion of the stream
client.async().messages().createStreaming(params).subscribe(new AsyncStreamResponse.Handler<>() {
    @Override
    public void onNext(RawMessageStreamEvent chunk) {
        IO.println(chunk);
    }

    @Override
    public void onComplete(Optional<Throwable> error) {
        if (error.isPresent()) {
            IO.println("Something went wrong!");
            throw new RuntimeException(error.get());
        } else {
            IO.println("No more chunks!");
        }
    }
});

// Or use futures
client.async().messages().createStreaming(params)
    .subscribe(chunk -> {
        IO.println(chunk);
    })
    .onCompleteFuture()
    .whenComplete((unused, error) -> {
        if (error != null) {
            IO.println("Something went wrong!");
            throw new RuntimeException(error);
        } else {
            IO.println("No more chunks!");
        }
    });
```

Async streaming uses a dedicated per-client cached thread pool `Executor` to stream without blocking the current thread. To use a different `Executor`:

```java
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

Executor executor = Executors.newFixedThreadPool(4);
client.async().messages().createStreaming(params).subscribe(
    chunk -> IO.println(chunk), executor
);
```

Or configure the client globally using the `streamHandlerExecutor` method:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import java.util.concurrent.Executors;

AnthropicClient client = AnthropicOkHttpClient.builder()
    .fromEnv()
    .streamHandlerExecutor(Executors.newFixedThreadPool(4))
    .build();
```

### Streaming with message accumulator

A `MessageAccumulator` can record the stream of events in the response as they are processed and accumulate a `Message` object similar to what would have been returned by the non-streaming API.

For a synchronous response, add a `Stream.peek()` call to the stream pipeline to accumulate each event:

```java
import com.anthropic.core.http.StreamResponse;
import com.anthropic.helpers.MessageAccumulator;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.RawMessageStreamEvent;

MessageAccumulator messageAccumulator = MessageAccumulator.create();

try (StreamResponse<RawMessageStreamEvent> streamResponse =
         client.messages().createStreaming(createParams)) {
    streamResponse.stream()
        .peek(messageAccumulator::accumulate)
        .flatMap(event -> event.contentBlockDelta().stream())
        .flatMap(deltaEvent -> deltaEvent.delta().text().stream())
        .forEach(textDelta -> IO.print(textDelta.text()));
}

Message message = messageAccumulator.message();
```

For an asynchronous response, add the `MessageAccumulator` to the `subscribe()` call:

```java
import com.anthropic.helpers.MessageAccumulator;
import com.anthropic.models.messages.Message;

MessageAccumulator messageAccumulator = MessageAccumulator.create();

client.async().messages()
    .createStreaming(createParams)
    .subscribe(event -> messageAccumulator.accumulate(event).contentBlockDelta().stream()
        .flatMap(deltaEvent -> deltaEvent.delta().text().stream())
        .forEach(textDelta -> IO.print(textDelta.text())))
    .onCompleteFuture()
    .join();

Message message = messageAccumulator.message();
```

A `BetaMessageAccumulator` is also available for the accumulation of a `BetaMessage` object. It is used in the same manner as the `MessageAccumulator`.

## Structured outputs

For a first example, see [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs). For more options, see [Java SDK helpers](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/sdk-helpers#java).

## Tool use

[Tool use with Claude](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview) lets you integrate external tools and functions directly into the AI model’s responses. Instead of producing plain text, the model can output instructions (with parameters) for calling a tool or function when appropriate. You define JSON schemas for tools, and the model uses the schemas to determine when and how to use these tools.

The tool use feature supports a “strict” mode that guarantees that the JSON output from the AI model conforms to the JSON schema you provide in the input parameters.

The SDK can derive a tool and its parameters automatically from the structure of an arbitrary Java class: the class’s name (converted to snake case) provides the tool name, and the class’s fields define the tool’s parameters.

<Note>
  Declare your tool classes as top-level classes or `static` nested classes. This requirement comes from the Jackson Databind library (`com.fasterxml.jackson.databind`), which the SDK uses to deserialize tool inputs into your class instances and cannot instantiate non-static inner classes.
</Note>

### Defining tools with annotations

```java
import com.fasterxml.jackson.annotation.JsonClassDescription;
import com.fasterxml.jackson.annotation.JsonPropertyDescription;

enum Unit {
    CELSIUS,
    FAHRENHEIT;

    public String toString() {
        return switch (this) {
            case CELSIUS -> "C";
            case FAHRENHEIT -> "F";
        };
    }

    public double fromKelvin(double temperatureK) {
        return switch (this) {
            case CELSIUS -> temperatureK - 273.15;
            case FAHRENHEIT -> (temperatureK - 273.15) * 1.8 + 32.0;
        };
    }
}

@JsonClassDescription("Get the weather in a given location")
static class GetWeather {

    @JsonPropertyDescription("The city and state, e.g. San Francisco, CA")
    public String location;

    @JsonPropertyDescription("The unit of temperature")
    public Unit unit;

    public Weather execute() {
        double temperatureK = switch (location) {
            case "San Francisco, CA" -> 300.0;
            case "New York, NY" -> 310.0;
            case "Dallas, TX" -> 305.0;
            default -> 295;
        };
        return new Weather(String.format("%.0f%s", unit.fromKelvin(temperatureK), unit));
    }
}

static class Weather {

    public String temperature;

    public Weather(String temperature) {
        this.temperature = temperature;
    }
}
```

### Calling tools

After you define your tool classes, add them to the message parameters using `MessageCreateParams.Builder.addTool(Class<T>)` and then call them if requested to do so in the AI model’s response. `BetaToolUseBlock.input(Class<T>)` can be used to parse a tool’s parameters in JSON form to an instance of your tool-defining class.

After calling the tool, use `BetaToolResultBlockParam.Builder.contentAsJson(Object)` to pass the tool’s result back to the AI model:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.messages.*;
import com.anthropic.models.messages.Model;
import java.util.List;

AnthropicClient client = AnthropicOkHttpClient.fromEnv();

MessageCreateParams.Builder createParamsBuilder = MessageCreateParams.builder()
    .model(Model.CLAUDE_OPUS_5_5)
    .maxTokens(2048)
    .addTool(GetWeather.class)
    .addUserMessage("What's the temperature in New York?");

BetaMessage response = client.beta().messages().create(createParamsBuilder.build());

// Claude can ask for more tools after it gets tool results, so keep looping.
while (response.stopReason().map(BetaStopReason.TOOL_USE::equals).orElse(false)) {
    List<BetaContentBlockParam> toolResults = response.content().stream()
        .flatMap(contentBlock -> contentBlock.toolUse().stream())
        .map(toolUseBlock -> BetaContentBlockParam.ofToolResult(BetaToolResultBlockParam.builder()
            .toolUseId(toolUseBlock.id())
            .contentAsJson(callTool(toolUseBlock))
            .build()))
        .toList();

    createParamsBuilder
        // Add Claude's response unchanged, including any thinking blocks.
        .addMessage(response)
        // Add one user message with one tool_result per tool_use block.
        .addUserMessageOfContentBlockParams(toolResults);

    response = client.beta().messages().create(createParamsBuilder.build());
}

response.content().stream()
    .flatMap(contentBlock -> contentBlock.text().stream())
    .forEach(textBlock -> IO.println(textBlock.text()));

private static Object callTool(BetaToolUseBlock toolUseBlock) {
    if (!"get_weather".equals(toolUseBlock.name())) {
        throw new IllegalArgumentException("Unknown tool: " + toolUseBlock.name());
    }

    GetWeather tool = toolUseBlock.input(GetWeather.class);
    return tool != null ? tool.execute() : new Weather("unknown");
}
```

If you don’t need custom control over tool execution, use the SDK’s tool runner, which runs your tools and sends the results for you. See [Tool runner (SDK)](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner).

### Tool name conversion

Each tool’s name comes from the simple name of your tool class. Claude’s tool calls carry this name, and `toolUseBlock.name()` returns it. The SDK converts camel case to snake case, so `GetWeather` becomes `get_weather`. Every letter becomes lowercase. The characters around each uppercase letter decide whether an underscore goes before it:

* After a lowercase letter, the SDK adds one: `ParseJSON` becomes `parse_json`.
* After an uppercase letter and before a lowercase letter, it adds one: `MyJSONParser` becomes `my_json_parser`.
* In all other cases, such as after a digit, it adds none: `S3Upload` becomes `s3upload`.

To use a different name, annotate the class with `@JsonTypeName`. The SDK uses that value as written.

### Local tool JSON schema validation

The builder of the beta `MessageCreateParams` class has an `addTool()` method that takes a tool class. By default, it checks the JSON schema that the SDK derives from the class. It throws an `IllegalArgumentException` for anything that the check doesn’t allow, such as `minimum` or a `Map` field. The check is close to the API’s [supported subset of JSON Schema](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#json-schema-limitations), but it isn’t the same. For example, it rejects `pattern` and `default`. To leave the check to the API for one tool, also pass `JsonSchemaLocalValidation.NO`:

```java
import com.anthropic.core.JsonSchemaLocalValidation;
import com.anthropic.models.beta.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

MessageCreateParams.Builder createParamsBuilder = MessageCreateParams.builder()
    .model(Model.CLAUDE_OPUS_5_5)
    .maxTokens(2048)
    .addTool(GetWeather.class, JsonSchemaLocalValidation.NO)
    .addUserMessage("What's the temperature in New York?");
```

### Annotating tool classes

You can use annotations to add further information about tools to the JSON schemas:

* `@JsonClassDescription` - Add a description to a tool class detailing when and how to use that tool.
* `@JsonTypeName` - Set the tool name to something other than the simple name of the class converted to snake case.
* `@JsonPropertyDescription` - Add a detailed description to a tool parameter.
* `@JsonIgnore` - Exclude a `public` field or getter method from the generated JSON schema for a tool’s parameters.
* `@JsonProperty` - Include a non-`public` field or getter method in the generated JSON schema for a tool’s parameters.

## Message batches

The SDK provides support for [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) under the `client.messages().batches()` namespace. See [Pagination](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#pagination) for how to list and paginate through batches.

## File uploads

The SDK defines methods that accept files through the `MultipartField` class:

```java
import com.anthropic.core.MultipartField;
import com.anthropic.models.files.FileMetadata;
import com.anthropic.models.files.FileUploadParams;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;

FileUploadParams params = FileUploadParams.builder()
    .file(
        MultipartField.<InputStream>builder()
            .value(Files.newInputStream(Paths.get("/path/to/file.pdf")))
            .contentType("application/pdf")
            .build()
    )
    .build();

FileMetadata fileMetadata = client.files().upload(params);
```

Or from an `InputStream`:

```java
import com.anthropic.core.MultipartField;
import com.anthropic.models.files.FileMetadata;
import com.anthropic.models.files.FileUploadParams;
import java.io.InputStream;
import java.net.URI;

FileUploadParams params = FileUploadParams.builder()
    .file(
        MultipartField.<InputStream>builder()
            .value(URI.create("https://example.com/path/to/file").toURL().openStream())
            .filename("document.pdf")
            .contentType("application/pdf")
            .build()
    )
    .build();

FileMetadata fileMetadata = client.files().upload(params);
```

Or from in-memory bytes:

```java
import com.anthropic.core.MultipartField;
import com.anthropic.models.files.FileMetadata;
import com.anthropic.models.files.FileUploadParams;
import java.io.ByteArrayInputStream;
import java.io.InputStream;

FileUploadParams params = FileUploadParams.builder()
    .file(
        MultipartField.<InputStream>builder()
            .value(new ByteArrayInputStream("content".getBytes()))
            .filename("document.txt")
            .contentType("text/plain")
            .build()
    )
    .build();

FileMetadata fileMetadata = client.files().upload(params);
```

### Binary responses

The SDK defines methods that return binary responses for API responses that aren’t necessarily parsed as JSON:

```java
import com.anthropic.core.http.HttpResponse;

HttpResponse response = client.files().download("file_abc123");
```

To save the response content to a file:

```java
import com.anthropic.core.http.HttpResponse;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

try (HttpResponse response = client.files().download(params)) {
    Files.copy(
        response.body(),
        Paths.get(path),
        StandardCopyOption.REPLACE_EXISTING
    );
} catch (Exception e) {
    IO.println("Something went wrong!");
    throw new RuntimeException(e);
}
```

Or transfer the response content to any `OutputStream`:

```java
import com.anthropic.core.http.HttpResponse;
import java.nio.file.Files;
import java.nio.file.Paths;

try (HttpResponse response = client.files().download(params)) {
    response.body().transferTo(Files.newOutputStream(Paths.get(path)));
} catch (Exception e) {
    IO.println("Something went wrong!");
    throw new RuntimeException(e);
}
```

## Error handling

The SDK throws a subclass of `AnthropicException` when a request fails. Causes include a connection failure and an error response from the API. These exceptions are unchecked. [SDK error types](https://platform.claude.com/docs/en/api/errors#sdk-error-types) lists the cases (including errors in a stream), and [Handle errors](https://platform.claude.com/docs/en/api/handle-errors) shows how to catch these exceptions.

Each exception for an error response extends `AnthropicServiceException`. To read the response’s headers, catch that class and call `headers()`. For example, `e.headers().values("retry-after")` returns that header’s values as a list.

## Request IDs

When using [raw responses](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#raw-response-access), you can access the `request-id` response header using the `requestId()` method:

```java
import com.anthropic.core.http.HttpResponseFor;
import com.anthropic.models.messages.Message;
import java.util.Optional;

HttpResponseFor<Message> message = client.messages().withRawResponse().create(params);

Optional<String> requestId = message.requestId();
```

Include this ID when you report a request to Anthropic. For more information on debugging requests, see the [Request ID](https://platform.claude.com/docs/en/api/errors#request-id) section of the API errors page.

## Retries

By default, the SDK retries certain errors up to two times (three attempts in all).

The SDK retries the following error types:

* Connection errors and timeouts
* 408 Request Timeout
* 409 Conflict
* 429 Too Many Requests
* 5xx server errors

If a response has an `x-should-retry` header (`true` or `false`), the SDK follows it instead of the status. Between attempts, the SDK waits as long as the `retry-after` header says, or it uses a short exponential backoff.

To set a custom number of retries, configure the client using the `maxRetries` method:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;

AnthropicClient client = AnthropicOkHttpClient.builder()
    .fromEnv()
    .maxRetries(4)
    .build();
```

## Timeouts

Non-streaming requests time out after 10 minutes by default.

To set a custom timeout per-request:

```java
import com.anthropic.core.RequestOptions;
import com.anthropic.models.messages.Message;
import java.time.Duration;

Message message = client
    .messages()
    .create(params, RequestOptions.builder()
        .timeout(Duration.ofSeconds(30))
        .build());
```

Or configure the default for all method calls at the client level:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import java.time.Duration;

AnthropicClient client = AnthropicOkHttpClient.builder()
    .fromEnv()
    .timeout(Duration.ofSeconds(30))
    .build();
```

A stream that has started fails after 5 minutes with no data. To change that limit, pass `Timeout.builder().read(Duration.ofMinutes(15)).build()` as the `timeout` of the streaming request (`Duration.ZERO` means no limit). A `timeout` for the whole request, such as `Duration.ofSeconds(30)`, also ends any stream that runs longer than that.

## Long requests

<Warning>
  Consider using [streaming](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#streaming) for longer-running requests.
</Warning>

Avoid setting a large `maxTokens` value without using streaming. Some networks might drop idle connections after a certain period of time, which can cause the request to fail or [time out](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#timeouts) without receiving a response from Anthropic. The SDK periodically pings the API to keep the connection alive and reduce the impact of these networks.

## Pagination

The SDK provides convenient ways to access paginated results either one page at a time or item-by-item across all pages.

### Auto-pagination

To iterate through all results across all pages, use the `autoPager()` method, which automatically fetches more pages as needed.

```java
import com.anthropic.models.messages.batches.BatchListPage;
import com.anthropic.models.messages.batches.MessageBatch;

BatchListPage page = client.messages().batches().list();

// Process as an Iterable
for (MessageBatch batch : page.autoPager()) {
    IO.println(batch);
}

// Process as a Stream
page.autoPager()
    .stream()
    .limit(50)
    .forEach(batch -> IO.println(batch));
```

When using the asynchronous client, the method returns an `AsyncStreamResponse`:

```java
import com.anthropic.core.http.AsyncStreamResponse;
import com.anthropic.models.messages.batches.BatchListPageAsync;
import com.anthropic.models.messages.batches.MessageBatch;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;

CompletableFuture<BatchListPageAsync> pageFuture = client.async().messages().batches().list();

pageFuture.thenAccept(page -> page.autoPager().subscribe(batch -> {
    IO.println(batch);
}));

// If you need to handle errors or completion of the stream
pageFuture.thenAccept(page -> page.autoPager().subscribe(new AsyncStreamResponse.Handler<>() {
    @Override
    public void onNext(MessageBatch batch) {
        IO.println(batch);
    }

    @Override
    public void onComplete(Optional<Throwable> error) {
        if (error.isPresent()) {
            IO.println("Something went wrong!");
            throw new RuntimeException(error.get());
        } else {
            IO.println("No more!");
        }
    }
}));

// Or use futures
pageFuture.thenAccept(page -> page.autoPager()
    .subscribe(batch -> {
        IO.println(batch);
    })
    .onCompleteFuture()
    .whenComplete((unused, error) -> {
        if (error != null) {
            IO.println("Something went wrong!");
            throw new RuntimeException(error);
        } else {
            IO.println("No more!");
        }
    }));
```

### Manual pagination

To access individual page items and manually request the next page:

```java
import com.anthropic.models.messages.batches.BatchListPage;
import com.anthropic.models.messages.batches.MessageBatch;

BatchListPage page = client.messages().batches().list();
while (true) {
    for (MessageBatch batch : page.items()) {
        IO.println(batch);
    }

    if (!page.hasNextPage()) {
        break;
    }

    page = page.nextPage();
}
```

## Type system

### Immutability and builders

Request and response objects have no setters. Most of their classes have a builder and a `toBuilder()` method, which converts an instance back to a builder for making a modified copy. Unions and enum-like classes have neither. To create a union, call one of its static methods, such as `ContentBlockParam.ofText()`. For an enum-like class, such as `Model`, use its constants, or call `of()` for a value that has no constant.

```java
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

MessageCreateParams params = MessageCreateParams.builder()
    .maxTokens(1024L)
    .addUserMessage("Hello, Claude")
    .model(Model.CLAUDE_OPUS_5_5)
    .build();

// Create a modified copy using toBuilder()
MessageCreateParams modified = params.toBuilder()
    .maxTokens(2048L)
    .build();
```

Changing a builder doesn’t change an object that you already built, so `params` keeps its original values.

### Requests and responses

To send a request to the Claude API, build an instance of some `Params` class and pass it to the corresponding client method. When the response is received, it is deserialized into an instance of a Java class.

For example, `client.messages().create(...)` takes an instance of `MessageCreateParams` and returns an instance of `Message`.

### Undocumented parameters

To set undocumented parameters, call the `putAdditionalHeader()`, `putAdditionalQueryParam()`, or `putAdditionalBodyProperty()` method on the builder of a params class, such as `MessageCreateParams`:

```java
import com.anthropic.core.JsonValue;
import com.anthropic.models.messages.MessageCreateParams;

MessageCreateParams params = MessageCreateParams.builder()
    .putAdditionalHeader("Secret-Header", "42")
    .putAdditionalQueryParam("secret_query_param", "42")
    .putAdditionalBodyProperty("secretProperty", JsonValue.from("42"))
    .build();
```

These can be accessed on the built object later using the `_additionalHeaders()`, `_additionalQueryParams()`, and `_additionalBodyProperties()` methods.

<Warning>
  A value that you pass to a `putAdditional` method can replace a value that the client sets, such as a header. If you already set that name on the builder, the SDK can send both values. For security reasons, use these methods only with trusted input data.
</Warning>

To set undocumented parameters on nested headers, query parameters, or body classes:

```java
import com.anthropic.core.JsonValue;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Metadata;

MessageCreateParams params = MessageCreateParams.builder()
    .metadata(
        Metadata.builder()
            .putAdditionalProperty("secretProperty", JsonValue.from("42"))
            .build()
    )
    .build();
```

These properties can be accessed on the nested built object later using the `_additionalProperties()` method.

To set a documented JSON body parameter or property to a value that isn’t documented or that the SDK doesn’t support, pass a `JsonValue` object to its builder method:

```java
import com.anthropic.core.JsonValue;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

MessageCreateParams params = MessageCreateParams.builder()
    .maxTokens(1024L)
    .addUserMessage("Hello, Claude")
    .model(Model.CLAUDE_OPUS_5_5)
    // For illustration: a string in place of the documented list
    .stopSequences(JsonValue.from("STOP"))
    .build();
```

This doesn’t work for `model`, `maxTokens`, or a non-null `thinking` value on a Messages request. The SDK reads these before it sends the request, so `create()` and `createStreaming()` throw an `AnthropicInvalidDataException`. For a model that has no constant, see [New or unreleased enum values](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#new-or-unreleased-enum-values).

### JsonValue creation

The most straightforward way to create a `JsonValue` is using its `from(...)` method:

```java
import com.anthropic.core.JsonValue;
import java.util.List;
import java.util.Map;

// Create primitive JSON values
JsonValue nullValue = JsonValue.from(null);

JsonValue booleanValue = JsonValue.from(true);

JsonValue numberValue = JsonValue.from(42);

JsonValue stringValue = JsonValue.from("Hello World!");

// Create a JSON array value equivalent to `["Hello", "World"]`
JsonValue arrayValue = JsonValue.from(List.of("Hello", "World"));

// Create a JSON object value equivalent to `{ "a": 1, "b": 2 }`
JsonValue objectValue = JsonValue.from(Map.of("a", 1, "b", 2));

// Create an arbitrarily nested JSON equivalent to:
// { "a": [1, 2], "b": [3, 4] }
JsonValue complexValue = JsonValue.from(Map.of("a", List.of(1, 2), "b", List.of(3, 4)));
```

### Forcibly omitting required parameters

Normally, a builder’s `build()` method throws an `IllegalStateException` if a required body parameter or property is unset. To forcibly omit one, pass `JsonMissing.of()` to its builder method:

```java
import com.anthropic.core.JsonMissing;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

MessageCreateParams params = MessageCreateParams.builder()
    .maxTokens(1024L)
    .model(Model.CLAUDE_OPUS_5_5)
    // For illustration: omits messages, so create() gets an error from the API
    .messages(JsonMissing.of())
    .build();
```

This works for only some required parameters. On a Messages request, `create()` and `createStreaming()` throw an exception if you omit `model` or `maxTokens`. `createStreaming()` also throws one if you omit `messages`.

### Response properties

To access undocumented response properties, call the `_additionalProperties()` method:

```java
import com.anthropic.core.JsonValue;
import java.util.Map;

Map<String, JsonValue> additionalProperties = client
    .messages()
    .create(params)
    ._additionalProperties();

JsonValue secretPropertyValue = additionalProperties.get("secretProperty");

String result = secretPropertyValue.accept(new JsonValue.Visitor<>() {
    @Override
    public String visitNull() {
        return "It's null!";
    }

    @Override
    public String visitBoolean(boolean value) {
        return "It's a boolean!";
    }

    @Override
    public String visitNumber(Number value) {
        return "It's a number!";
    }

    // Other methods include `visitMissing`, `visitString`, `visitArray`, and `visitObject`
    // The default implementation of each unimplemented method delegates to `visitDefault`,
    // which throws by default, but can also be overridden
});
```

To access a property’s raw JSON value, call its `_` prefixed method:

```java
import java.util.Optional;
import com.anthropic.core.JsonField;

JsonField<String> id = client.messages().create(params)._id();

if (id.isMissing()) {
    // The property is absent from the JSON response
} else if (id.isNull()) {
    // The property was set to literal null
} else {
    // Check if value was provided as a string
    // Other methods include `asNumber()` and `asBoolean()`.
    Optional<String> jsonString = id.asString();

    // If the value isn't the documented type, try to deserialize into a custom type
    Optional<MyClass> myObject = id.asUnknown().map(value -> value.convert(MyClass.class));
}
```

### Response validation

By default, the SDK does not throw an exception when the API returns a response that doesn’t match the expected type. It throws `AnthropicInvalidDataException` only if you directly access the property.

To check that the response is completely well-typed upfront, call `validate()`:

```java
import com.anthropic.models.messages.Message;

Message message = client.messages().create(params).validate();
```

Or configure per-request:

```java
import com.anthropic.core.RequestOptions;
import com.anthropic.models.messages.Message;

Message message = client
    .messages()
    .create(params, RequestOptions.builder()
        .responseValidation(true)
        .build());
```

Or configure the default for all method calls at the client level:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;

AnthropicClient client = AnthropicOkHttpClient.builder()
    .fromEnv()
    .responseValidation(true)
    .build();
```

## HTTP client customization

### Proxy configuration

By default, the client uses the JVM’s proxy settings, such as `-Dhttps.proxyHost`. To set a proxy in your code, pass `proxy()` a `Proxy` object with the proxy’s hostname and port:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import java.net.InetSocketAddress;
import java.net.Proxy;

AnthropicClient client = AnthropicOkHttpClient.builder()
    .fromEnv()
    .proxy(new Proxy(Proxy.Type.HTTP, new InetSocketAddress("proxy.example.com", 8080)))
    .build();
```

`Proxy.Type.HTTP` also carries HTTPS requests. If the proxy needs a password, call `proxyAuthenticator()` on the builder too.

### HTTPS / SSL configuration

<Note>
  Most applications should not call these methods, and instead use the system defaults. The defaults include special optimizations that can be lost if the implementations are modified.
</Note>

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;

AnthropicClient client = AnthropicOkHttpClient.builder()
    .fromEnv()
    .sslSocketFactory(yourSSLSocketFactory)
    .trustManager(yourTrustManager)
    .hostnameVerifier(yourHostnameVerifier)
    .build();
```

### Custom HTTP client

The SDK consists of three artifacts:

* `anthropic-java-core` - Contains core SDK logic and does not depend on OkHttp. Exposes `AnthropicClient`, `AnthropicClientAsync`, and their implementation classes, all of which can work with any HTTP client.
* `anthropic-java-client-okhttp` - Depends on OkHttp. Exposes `AnthropicOkHttpClient` and `AnthropicOkHttpClientAsync`.
* `anthropic-java` - Depends on and exposes the APIs of both `anthropic-java-core` and `anthropic-java-client-okhttp`. Does not have its own logic.

This structure allows replacing the SDK’s default HTTP client without pulling in unnecessary dependencies.

#### Customized OkHttpClient

<Tip>
  Try the available [network options](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#retries) before replacing the default client.
</Tip>

To use a customized `OkHttpClient`:

1. Replace your `anthropic-java` dependency with `anthropic-java-core`.
2. Copy `anthropic-java-client-okhttp`’s `OkHttpClient` class into your code and customize it.
3. Construct `AnthropicClientImpl` or `AnthropicClientAsyncImpl` using your customized client.

#### Completely custom HTTP client

To use a completely custom HTTP client:

1. Replace your `anthropic-java` dependency with `anthropic-java-core`.
2. Write a class that implements the `HttpClient` interface.
3. Construct `AnthropicClientImpl` or `AnthropicClientAsyncImpl` using your new client class.

## Platform integrations

<Note>
  For detailed platform setup guides with code examples, see:

  * [Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)
  * [Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)
  * [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)
  * [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed)
  * [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

  See also [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed).
</Note>

The Java SDK supports the following platforms through separate dependencies that provide platform-specific `Backend` implementations:

* **Claude Models on Google Cloud (Google managed):** `com.anthropic:anthropic-java-vertex`: Use `VertexBackend.builder()` or `VertexBackend.fromEnv()`. `fromEnv()` reads `CLOUD_ML_REGION` and `ANTHROPIC_VERTEX_PROJECT_ID` and uses Application Default Credentials.
* **Bedrock:** `com.anthropic:anthropic-java-bedrock`: Use `BedrockMantleBackend.fromEnv()` or `BedrockMantleBackend.builder()` for the `bedrock-mantle` endpoint, or `BedrockBackend.fromEnv()` or `BedrockBackend.builder()` for the `InvokeModel` API on the `bedrock-runtime` endpoint.
* **Claude Platform on AWS:** `com.anthropic:anthropic-java-aws`: Use `AwsBackend.fromEnv()` (reads `ANTHROPIC_AWS_WORKSPACE_ID` and the AWS default region/credential chain) or `AwsBackend.builder()`. Available in beta.
* **Foundry:** `com.anthropic:anthropic-java-foundry`: Use `FoundryBackend.fromEnv()` or `FoundryBackend.builder()`.

The Java SDK also supports Claude Models on Google Cloud (Anthropic managed) through `GoogleCloudBackend`, from the `com.anthropic:anthropic-java-google-cloud` dependency. This backend is in beta. Create it with `GoogleCloudBackend.builder()` or `GoogleCloudBackend.fromEnv()`. `fromEnv()` reads `ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID`, `ANTHROPIC_GOOGLE_CLOUD_PROJECT`, and Google Application Default Credentials. See [Project, location, and workspace resolution](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#project-location-and-workspace-resolution).

Install each platform artifact alongside the base `anthropic-java` dependency, as shown in [Add-ons](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#add-ons). Each `Backend` implementation is passed to the client with `.backend()` on `AnthropicOkHttpClient.builder()`.

## Advanced usage

### Raw response access

To access HTTP headers, status codes, and the raw response body, prefix any HTTP method call with `withRawResponse()`:

```java
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.core.http.Headers;
import com.anthropic.core.http.HttpResponseFor;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

AnthropicClient client = AnthropicOkHttpClient.fromEnv();

MessageCreateParams params = MessageCreateParams.builder()
    .maxTokens(1024L)
    .addUserMessage("Hello, Claude")
    .model(Model.CLAUDE_OPUS_5_5)
    .build();

HttpResponseFor<Message> message = client.messages().withRawResponse().create(params);

int statusCode = message.statusCode();

Headers headers = message.headers();
```

You can still deserialize the response into an instance of a Java class if needed:

```java
import com.anthropic.models.messages.Message;

Message parsedMessage = message.parse();
```

### Logging

Enable logging by setting the `ANTHROPIC_LOG` environment variable to `info`:

```bash
export ANTHROPIC_LOG=info
```

Or to `debug` for more verbose logging:

```bash
export ANTHROPIC_LOG=debug
```

<Accordion title="Jackson compatibility">
  The SDK depends on Jackson for JSON serialization/deserialization. It is compatible with version 2.13.4 or higher, but depends on version 2.19.4 by default.

  The SDK throws an exception if it detects an incompatible Jackson version at runtime (for example, if the default version was overridden in your Maven or Gradle config).

  If the SDK threw an exception, but you’re certain the version is compatible, then disable the version check using `checkJacksonVersionCompatibility` on `AnthropicOkHttpClient` or `AnthropicOkHttpClientAsync`.

  <Warning>
    There is no guarantee that the SDK works correctly when the Jackson version check is disabled.
  </Warning>

  There are also bugs in older Jackson versions that can affect the SDK. The SDK doesn’t work around all Jackson bugs and expects users to upgrade Jackson for those instead.
</Accordion>

<Accordion title="ProGuard/R8 configuration">
  Although the SDK uses reflection, it is still usable with ProGuard and R8 because `anthropic-java-core` is published with a configuration file containing keep rules.

  ProGuard and R8 should automatically detect and use the published rules, but you can also manually copy the keep rules if necessary.
</Accordion>

### OpenTelemetry tracing

When your application registers an OpenTelemetry tracer provider, the SDK emits a span for each request that it sends. To send the spans to your observability platform, see [Set up OpenTelemetry with the Anthropic SDK](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk).

### Undocumented API functionality

The SDK is typed for convenient usage of the documented API. However, it also supports working with undocumented or not yet supported parts of the API.

#### Undocumented request parameters

To set undocumented request parameters, use the `putAdditionalHeader`, `putAdditionalQueryParam`, or `putAdditionalBodyProperty` methods as described in [Undocumented parameters](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#undocumented-parameters).

#### Undocumented response properties

To access undocumented response properties, use the `_additionalProperties()` method as described in [Response properties](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#response-properties).

#### New or unreleased enum values

Enum-like classes in the SDK, such as `Model` and `AnthropicBeta`, are not closed Java `enum` types. Each one provides an `of(String)` factory method that accepts any string, so you can use values that have not been added to the SDK yet, such as a model or beta header released after your SDK version:

```java
import com.anthropic.models.beta.AnthropicBeta;
import com.anthropic.models.messages.Model;

Model model = Model.of("some-new-model");
AnthropicBeta beta = AnthropicBeta.of("some-new-beta-2026-01-01");
```

Builder methods that take these types often also provide a `String` overload that calls `of(...)` for you:

```java
import com.anthropic.models.messages.MessageCreateParams;

MessageCreateParams params = MessageCreateParams.builder()
    .model("some-new-model") // same as .model(Model.of("some-new-model"))
    .maxTokens(1024L)
    .addUserMessage("Hello, Claude")
    .build();
```

Prefer the well-typed constants (for example, `Model.CLAUDE_OPUS_5`) so you get auto-complete and deprecation warnings. The `String` overloads and `of(...)` are primarily for setting the field to an undocumented or not yet supported value while waiting for an SDK release that includes it.

## Beta features

Beta features are available before general release to get early feedback and test new functionality. You can check the availability of all of Claude’s capabilities and tools in the [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview).

You can access most beta API features through the `beta()` method on the client. To enable a particular beta feature, add the appropriate [beta header](https://platform.claude.com/docs/en/api/beta-headers) with `.addBeta()` when building the message parameters.

For example, to enable [context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing):

```java
import com.anthropic.models.beta.AnthropicBeta;
import com.anthropic.models.beta.messages.BetaMessage;
import com.anthropic.models.beta.messages.MessageCreateParams;
// ...
void main() {
    AnthropicClient client = AnthropicOkHttpClient.fromEnv();

    BetaMessage message = client.beta().messages().create(
        MessageCreateParams.builder()
            .model(Model.CLAUDE_OPUS_5_5)
            .maxTokens(1024L)
            .addBeta(AnthropicBeta.CONTEXT_MANAGEMENT_2025_06_27)
            .addUserMessage("Hello, Claude")
            .build());
}
```

## Frequently asked questions

<AccordionGroup>
  <Accordion title="Why doesn’t the SDK use plain enum classes?">
    Java `enum` classes are not trivially forward compatible. Using them in the SDK could cause runtime exceptions if the API is updated to respond with a new enum value.

    Because these classes are open, you can also construct them with any string value through their `of(String)` factory method. See [New or unreleased enum values](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#new-or-unreleased-enum-values) if you need to use a value that isn’t in your SDK version yet.
  </Accordion>

  <Accordion title="Why are fields represented using JsonField<T> instead of just plain T?">
    Using `JsonField<T>` enables a few features:

    * Allowing usage of undocumented API functionality
    * Lazily validating the API response against the expected shape
    * Representing absent versus explicitly null values
  </Accordion>

  <Accordion title="Why doesn’t the SDK use data classes?">
    It is not backwards compatible to add new fields to a data class, and the SDK avoids introducing a breaking change every time a field is added to a class.
  </Accordion>

  <Accordion title="Why doesn’t the SDK use checked exceptions?">
    Checked exceptions are widely considered a mistake in the Java programming language. In fact, they were omitted from Kotlin for this reason.

    Checked exceptions:

    * Are verbose to handle
    * Encourage error handling at the wrong level of abstraction, where nothing can be done about the error
    * Are tedious to propagate because of the function coloring problem
    * Don’t work well with lambdas (also because of the function coloring problem)
  </Accordion>
</AccordionGroup>

## Semantic versioning

This package generally follows [SemVer](https://semver.org/spec/v2.0.0.html) conventions, though certain backward-incompatible changes may be released as minor versions:

1. Changes to library internals that are technically public but not intended or documented for external use.
2. Changes that aren’t expected to impact the vast majority of users in practice.

Every request to the Claude API uses an API version. With this SDK, your requests use the API version that was current when your SDK’s major version was released, so you move to a new API version by upgrading to a new major version. Version 3.0.0 is the first to use `2026-10-21`. See [Migrating to API version 2026-10-21](https://platform.claude.com/docs/en/api/migration-2026-10-21#upgrade) for how to upgrade.

## Additional resources

* [GitHub repository](https://github.com/anthropics/anthropic-sdk-java)
* [Javadocs](https://javadoc.io/doc/com.anthropic/anthropic-java)
* [Java API Reference](https://platform.claude.com/docs/en/api/java)
* [Streaming messages](https://platform.claude.com/docs/en/build-with-claude/streaming)
* [Tool use with Claude](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview)
