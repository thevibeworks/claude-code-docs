---
title: SDK middleware
url: https://platform.claude.com/docs/en/cli-sdks-libraries/middleware
description: Intercept and modify the SDK's requests and responses.
featureMetadata:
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

The Anthropic SDK provides a middleware (or interceptor) hook. The hook runs your code before the HTTP client sends a request and after the HTTP client receives the response. Use middleware for cross-cutting concerns such as logging, custom retries, request annotation, and a [fallback model](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware#built-in-middleware) for declined requests.

```mermaid
sequenceDiagram
    accTitle: How a request and its response pass through middleware
    accDescr: Your code calls the SDK. On each attempt, including each automatic retry, the SDK passes the request to Middleware A. Middleware A forwards the request to Middleware B. Middleware B forwards the request to the HTTP client. The response returns from the HTTP client through Middleware B and then Middleware A to the SDK. After the last attempt, the SDK returns the result to your code.
    autonumber
    participant App as Your code
    participant SDK as SDK
    participant M1 as Middleware A
    participant M2 as Middleware B
    participant HTTP as HTTP client
    App->>SDK: API call
    loop Each attempt, including retries
        SDK->>M1: request
        M1->>M2: request
        M2->>HTTP: request
        HTTP-->>M2: response
        M2-->>M1: response
        M1-->>SDK: response
    end
    SDK-->>App: result
```

Each middleware can inspect or replace the request on the way out and the response on the way back.

Middleware runs on each attempt to send a request, so each of the SDK’s automatic retries passes through every middleware again. As a result, middleware that logs or times a request does so once for each attempt.

## Registering middleware

You can write each middleware as a function. The function’s parameters include the outgoing request and the next handler. The next handler is the next middleware. For the last middleware, the next handler sends the request with the HTTP client.

Call `call_next(request)` (typescript: `next(request)`; csharp: `next(request, cancellationToken)`; go: `next(req)`; java: `nextClient.execute(request, requestOptions)`; php: `$next($request)`; ruby: `call_next.call(request)`; rust: `next.run(request)`) to forward the request to the next handler. Return that call’s response or a replacement for it. Anything before that call runs on the way out; anything after that call runs on the way back.

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    Middleware is a feature of the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview). Raw HTTP requests have no equivalent.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    Middleware is a feature of the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview). The CLI has no equivalent.
  </CodeGroupItem>

  ```python Python
  from typing import Any

  from anthropic import Anthropic, APIRequest, APIResponse, CallNext


  def logging_middleware(request: APIRequest, call_next: CallNext) -> APIResponse[Any]:
      # Before the request
      print(f"-> {request.method} {request.url}")

      # Forward the request to the next handler
      response = call_next(request)

      # After the request
      print(f"<- {response.status_code}")

      return response


  # AsyncAnthropic accepts only async middleware. Declare the function with async def,
  # await call_next(request), and use the AsyncCallNext and AsyncAPIResponse types.
  client = Anthropic(middleware=[logging_middleware])
  ```

  ```typescript TypeScript
  import type { Middleware } from "@anthropic-ai/sdk";

  const loggingMiddleware: Middleware = async (request, next) => {
    // Before the request
    console.log("->", request.method, request.url);

    // Forward the request to the next handler
    const response = await next(request);

    // After the request
    console.log("<-", response.status);

    return response;
  };

  const client = new Anthropic({ middleware: [loggingMiddleware] });
  ```

  ```csharp C#
  using Anthropic.Core;

  AnthropicClient client = new()
  {
      Handlers =
      [
          Handler.Create(async (request, next, cancellationToken) =>
          {
              // Before the request
              Console.WriteLine($"Sending {request.Method} {request.RequestUri}");

              // Forward the request to the next handler
              var response = await next(request, cancellationToken);

              // After the request
              Console.WriteLine($"Received {(int)response.StatusCode}");

              return response;
          }),
      ],
  };
  ```

  ```go Go
  client := anthropic.NewClient(
  	// option.WithProfile(), option.WithConfig(), and option.WithFederationTokenProvider()
  	// can send a request again with a new token after a 401 response. As an exception,
  	// middleware registered before that option doesn't run on that attempt.
  	option.WithMiddleware(func(req *http.Request, next option.MiddlewareNext) (*http.Response, error) {
  		// Before the request
  		start := time.Now()
  		slog.Info("sending request", "method", req.Method, "url", req.URL)

  		// Forward the request to the next handler
  		res, err := next(req)
  		if err != nil {
  			return nil, err
  		}

  		// After the request
  		slog.Info("received response", "status", res.StatusCode, "duration", time.Since(start))

  		return res, nil
  	}),
  )
  ```

  ```java Java
  import com.anthropic.core.http.HttpResponse;
  import com.anthropic.core.http.Interceptor;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .fromEnv()
          // A syncOnly() interceptor makes asynchronous calls, such as calls through
          // client.async(), fail. An asyncOnly() interceptor makes synchronous calls fail.
          // In asyncOnly(), call nextClient.executeAsync(request, requestOptions).
          .addInterceptor(Interceptor.syncOnly((nextClient, request, requestOptions) -> {
              // Before the request
              IO.println(request.method() + " /" + String.join("/", request.pathSegments()));

              // Forward the request to the next handler
              HttpResponse response = nextClient.execute(request, requestOptions);

              // After the request
              IO.println(response.statusCode());

              return response;
          }))
          .build();
  }
  ```

  <CodeGroupItem>
    ```php PHP
    use Psr\Http\Message\RequestInterface;
    use Psr\Http\Message\ResponseInterface;

    $loggingMiddleware = function (RequestInterface $request, callable $next): ResponseInterface {
        // Before the request
        error_log("-> {$request->getMethod()} {$request->getUri()}");

        // Forward the request to the next handler
        $response = $next($request);

        // After the request
        error_log("<- {$response->getStatusCode()}");

        return $response;
    };

    $client = new Client(requestOptions: ['middleware' => [$loggingMiddleware]]);
    ```

    For middleware classes, the request options argument, and how middleware interacts with retries, errors, and request signing, see [Middleware in the PHP SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/php#middleware).
  </CodeGroupItem>

  ```ruby Ruby
  logging_middleware = lambda do |request, call_next|
    # Before the request
    puts "-> #{request.method.upcase} #{request.url}"

    # Forward the request to the next handler
    response = call_next.call(request)

    # After the request
    puts "<- #{response.status}"

    response
  end

  client = Anthropic::Client.new(middleware: [logging_middleware])
  ```

  ```rust Rust
  use anthropic::{ClientBuilder, middleware};

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let logging = middleware::from_fn(async |request, next| {
          // Before the request
          println!("-> {} {}", request.method(), request.uri());

          // Forward the request to the next handler
          let response = next.run(request).await?;

          // After the request
          println!("<- {}", response.status());

          Ok(response)
      });

      let client = ClientBuilder::from_env().middleware(logging).build()?;
      Ok(())
  }
  ```
</CodeGroup>

To register more than one middleware, pass all the middleware when you create the client (for example, `middleware=[first, second]` (typescript, ruby: `middleware: [first, second]`; csharp: `Handlers = [first, second]`; go: `option.WithMiddleware(first, second)`; java: `.addInterceptor(first).addInterceptor(second)`; php: `'middleware' => [$first, $second]`; rust: `.middleware(first).middleware(second)`)).

### Adding middleware for one request

You can add middleware to one request without changing the client. In this example, the client has a logging middleware. One request also runs a timing middleware, and other requests run only the logging middleware.

<CodeGroup exclude="shell">
  <CodeGroupItem language="cURL">
    Middleware is a feature of the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview). Raw HTTP requests have no equivalent.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    Middleware is a feature of the [Anthropic SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview). The CLI has no equivalent.
  </CodeGroupItem>

  ```python Python
  client = Anthropic(middleware=[logging_middleware])

  # with_middleware() returns a copy of the client. To add more than one middleware,
  # pass each as its own argument: with_middleware(first, second).
  # In the copy, the client's middleware comes first, and the added middleware comes last.
  # The copy shares the client's HTTP client, so don't close the copy.
  message = client.with_middleware(timing_middleware).messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello, Claude"}],
  )
  ```

  ```typescript TypeScript
  const client = new Anthropic({ middleware: [loggingMiddleware] });

  // For this request, the SDK adds timingMiddleware to the end of the client's
  // middleware list. The SDK doesn't replace the client's middleware.
  const message = await client.messages.create(
    {
      model: "claude-opus-5-6",
      max_tokens: 1024,
      messages: [{ role: "user", content: "Hello, Claude" }]
    },
    { middleware: [timingMiddleware] }
  );
  ```

  <CodeGroupItem>
    To add a handler for one request in C#, set a new list of handlers on a copy of the client. `WithOptions()` returns the copy, and setting `Handlers` in the `WithOptions()` call replaces the whole list. The handlers run in the order of the new list.

    ```csharp C#
    AnthropicClient client = new() { Handlers = [CreateLoggingHandler()] };

    var message = await client
        .WithOptions(options =>
            options with { Handlers = [CreateLoggingHandler(), CreateTimingHandler()] }
        )
        .Messages.Create(new MessageCreateParams
        {
            Model = Model.ClaudeOpus5_6,
            MaxTokens = 1024,
            Messages = [new UserMessageParam { Content = "Hello, Claude" }],
        });
    ```

    Create a new instance of each handler. Don’t reuse the client’s handler instances (for example, `[.. options.Handlers, extra]`). Reusing an instance causes an exception immediately or on a later request.

    The copy shares the client’s `HttpClient`, so don’t call `Dispose()` on the copy.
  </CodeGroupItem>

  <CodeGroupItem>
    ```go Go
    client := anthropic.NewClient(option.WithMiddleware(loggingMiddleware))

    // For this request, the SDK adds timingMiddleware to the end of the client's
    // middleware list. The SDK doesn't replace the client's middleware.
    message, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
    	Model:     anthropic.ModelClaudeOpus5_6,
    	MaxTokens: 1024,
    	Messages: []anthropic.MessageParam{
    		anthropic.NewUserMessage(anthropic.NewTextBlock("Hello, Claude")),
    	},
    }, option.WithMiddleware(timingMiddleware))
    if err != nil {
    	panic(err)
    }
    ```

    If you use the Go SDK’s `bedrock`, `vertex`, or `aws` package, the SDK prepares the request for that package’s platform before the added middleware runs. The added middleware sees the prepared request, which can differ from the original request. The `bedrock` and `vertex` packages can change the request’s URL and body. The `aws` package doesn’t change the URL or body. Code examples in this documentation import the `aws` package as `anthropicaws`, and the following paragraphs use that name.

    The `bedrock` and `anthropicaws` packages also sign the request with AWS Signature Version 4. Each package computes the signature from the request, so don’t change a signed request. These packages don’t sign the request if you authenticate with an API key.

    To change the request, register the middleware on the client. If you pass an option from the `bedrock` or `vertex` package to `anthropic.NewClient()`, put `option.WithMiddleware()` before that option. `bedrock.NewMantleClient()` and `anthropicaws.NewClient()` accept `option.WithMiddleware()` in any position.

    The [refusal-fallback middleware](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware#built-in-middleware) needs the original request, so register it on the client in the same way.
  </CodeGroupItem>

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.builder()
      .fromEnv()
      .addInterceptor(loggingInterceptor)
      .build();

  MessageCreateParams params = MessageCreateParams.builder()
      .model(Model.CLAUDE_OPUS_5_6)
      .maxTokens(1024)
      .addUserMessage("Hello, Claude")
      .build();

  // withOptions() returns a copy of the client with the client's interceptors.
  // The copy shares the client's HTTP client, so don't close the copy.
  // addInterceptor() puts timingInterceptor last in the copy's interceptor list.
  Message message = client
      .withOptions(options -> options.addInterceptor(timingInterceptor))
      .messages()
      .create(params);
  ```

  ```php PHP
  $client = new Client(requestOptions: ['middleware' => [$loggingMiddleware]]);

  // For this request, the SDK adds $timingMiddleware to the end of the client's
  // middleware list. The SDK doesn't replace the client's middleware.
  $message = $client->messages->create(
      maxTokens: 1024,
      messages: [['role' => 'user', 'content' => 'Hello, Claude']],
      model: Model::CLAUDE_OPUS_5_6,
      requestOptions: ['middleware' => [$timingMiddleware]],
  );
  ```

  ```ruby Ruby
  client = Anthropic::Client.new(middleware: [logging_middleware])

  # For this request, the SDK adds timing_middleware to the end of the client's
  # middleware list. The SDK doesn't replace the client's middleware.
  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    request_options: { middleware: [timing_middleware] }
  )
  ```

  ```rust Rust
  let client = ClientBuilder::from_env().middleware(logging).build()?;

  let question = MessageParam::user("Hello, Claude");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(1024)
      .messages([question])
      .build();

  // For this request, the SDK adds `timing` to the end of the client's middleware
  // list. The SDK doesn't replace the client's middleware.
  let message = client.messages().create(params).middleware(timing).await?;
  ```
</CodeGroup>

## Middleware ordering

Middleware runs in the order in which you register it, and each middleware wraps the next middleware. The first middleware’s “before” code runs first, and that middleware’s “after” code runs last.

For example, register a logging middleware first and a timing middleware second. The logging middleware wraps the timing middleware, and the code runs in this order:

1. The logging middleware’s “before” code.
2. The timing middleware’s “before” code.
3. The timing middleware’s “after” code.
4. The logging middleware’s “after” code.

When you add middleware for one request, every SDK except the C# SDK puts the added middleware after the client’s middleware. As a result, the client’s middleware wraps the added middleware. In the C# SDK, you set a whole new list of handlers for that request. The handlers run in the order of that list. In the example under [Adding middleware for one request](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware#adding-middleware-for-one-request), the logging middleware wraps the timing middleware. The code runs in the order of steps 1 to 4.

## Replacing the HTTP client

You can replace the HTTP client by setting `http_client` (typescript: `fetch`; csharp: `HttpClient`; go: `option.WithHTTPClient()`; java: `ClientOptions.builder().httpClient()`; php: `requestOptions: ['transporter' => $httpClient]`) when you create the client unless you use the Ruby SDK. In the Ruby SDK, `Anthropic::Client.new` takes a `proxy` option.

The [Python SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/python#configuring-the-http-client), [TypeScript SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#customizing-the-fetch-client), and [Java SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/java#http-client-customization) pages give the details for those SDKs.

A custom HTTP client doesn’t bypass middleware. A request reaches the HTTP client after all middleware has run its “before” code.

## Built-in middleware

The SDK includes a refusal-fallback middleware. When Claude declines a request sent through `client.beta.messages` (csharp, go: `client.Beta.Messages`; java: `client.beta().messages()`; php: `$client->beta->messages`) (`stop_reason: "refusal"`), this middleware automatically sends the request again to a fallback model. That second request passes through only the middleware registered after the refusal-fallback middleware. On a streaming request, the refusal-fallback middleware can return a refusal to your code without sending the request again, even when a fallback model remains. The refusal-fallback middleware runs only if you register it.

[Refusals and fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback) lists the models whose safety classifiers can decline requests. [Client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) covers setup and gives examples for each language.

## Availability

SDK middleware is available or in beta, depending on the API.

### API support

* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Runs on your SDK client’s calls to the Managed Agents API. It does not see the model calls the agent makes inside its loop.

#### Claude API, [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | [All models](https://platform.claude.com/docs/en/models/overview) |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Beta | All models |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock), [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | All models |
