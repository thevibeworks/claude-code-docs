---
title: TypeScript SDK
url: https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript
description: Install and configure the Anthropic TypeScript SDK for Node.js, Deno, Bun, and browser environments
---

This library provides convenient access to the Claude API from TypeScript or JavaScript.

<Info>
  This page covers what’s specific to the TypeScript SDK. To use Claude’s features, such as tools and structured outputs, see the guides in the [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview). For every API method and parameter, see the [TypeScript API Reference](https://platform.claude.com/docs/en/api/typescript).
</Info>

## Installation

```bash
npm install @anthropic-ai/sdk
```

## Requirements

TypeScript >= 5.0 is supported.

The following runtimes are supported:

* Node.js 20 LTS or later ([non-EOL](https://endoflife.date/nodejs)) versions.
* Deno v1.28.0 or higher.
* Bun 1.0 or later.
* Cloudflare Workers.
* Vercel Edge Runtime.
* Jest 28 or greater with the `"node"` environment (`"jsdom"` is not supported at this time).
* Nitro v2.6 or greater.
* Web browsers: disabled by default to avoid exposing your API credentials (see [Browser usage](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#runtime-support)).

Note that React Native is not supported at this time.

If you are interested in other runtime environments, open or upvote an issue on the [GitHub repository](https://github.com/anthropics/anthropic-sdk-typescript).

## Usage

```typescript
const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const message = await client.messages.create({
  max_tokens: 1024,
  messages: [{ role: "user", content: "Hello, Claude" }],
  model: "claude-opus-5-6"
});

for (const block of message.content) {
  if (block.type === "text") {
    console.log(block.text);
  }
}
```

For authentication options, including Workload Identity Federation, see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication). If your API key is a [personal or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to the organization, set the workspace ID in the `anthropic-workspace-id` request header. For this SDK’s per-request option, see [Select a workspace](https://platform.claude.com/docs/en/manage-claude/api-keys#select-a-workspace) on the Developer API keys page.

## Request and response types

This library includes TypeScript definitions for all request parameters and response fields. You can import and use them as follows:

```typescript
const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const params: Anthropic.MessageCreateParams = {
  max_tokens: 1024,
  messages: [{ role: "user", content: "Hello, Claude" }],
  model: "claude-opus-5-6"
};
const message: Anthropic.Message = await client.messages.create(params);
```

Documentation for each method, request parameter, and response field is available in docstrings and appears on hover in most modern editors.

## Counting tokens

You can see the exact usage for a given request through the `usage` response property, for example:

```typescript
const message = await client.messages.create({
  max_tokens: 1024,
  messages: [{ role: "user", content: "Hello, Claude" }],
  model: "claude-opus-5-6"
});
console.log(message.usage);
// { input_tokens: 25, output_tokens: 13 }
```

## Streaming responses

The SDK provides support for streaming responses using Server-Sent Events (SSE).

```typescript
const client = new Anthropic();

const stream = await client.messages.create({
  max_tokens: 1024,
  messages: [{ role: "user", content: "Hello, Claude" }],
  model: "claude-opus-5-6",
  stream: true
});
for await (const messageStreamEvent of stream) {
  console.log(messageStreamEvent.type);
}
```

If you need to cancel a stream, you can `break` from the loop or call `stream.controller.abort()`.

## Streaming helpers

This library provides several conveniences for streaming messages, for example:

```typescript
const anthropic = new Anthropic();

const stream = anthropic.messages
  .stream({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [
      {
        role: "user",
        content: "Say hello there!"
      }
    ]
  })
  .on("text", (text) => {
    console.log(text);
  });

const message = await stream.finalMessage();
console.log(message);
```

Streaming with `client.messages.stream(...)` exposes various helpers for your convenience, including event handlers and accumulation.

Alternatively, you can use `client.messages.create({ ..., stream: true })`, which only returns an async iterable of the events in the stream and thus uses less memory (it does not build up a final message object for you).

## Tool helpers

This SDK provides helpers for creating and running tools in the Messages API. You can use Zod schemas or JSON Schemas to describe the input to a tool. You can then run those tools using the `client.beta.messages.toolRunner()` method. This method handles passing the inputs generated by the chosen model into the right tool and passing the result back to the model.

For more details on tool use, see [Tool use with Claude](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview). To run the browser use tool or the computer use tool with this SDK, see [Browser and computer use with the SDK toolsets](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-sdk).

```typescript
import { betaZodTool } from "@anthropic-ai/sdk/helpers/beta/zod";
import { z } from "zod";

const anthropic = new Anthropic();

const weatherTool = betaZodTool({
  name: "get_weather",
  inputSchema: z.object({
    location: z.string()
  }),
  description: "Get the current weather in a given location",
  run: (input) => {
    return `The weather in ${input.location} is foggy and 60°F`;
  }
});

const finalMessage = await anthropic.beta.messages.toolRunner({
  model: "claude-opus-5-6",
  max_tokens: 1000,
  messages: [{ role: "user", content: "What is the weather in San Francisco?" }],
  tools: [weatherTool]
});

console.log(finalMessage.content);
```

### Tool errors

To report an error from a tool back to the model, throw a `ToolError` from the `run` function. Pass it a string or text blocks because the API rejects an error result with any other content:

```typescript
import { betaZodTool } from "@anthropic-ai/sdk/helpers/beta/zod";
import { ToolError } from "@anthropic-ai/sdk/resources/beta/messages";
import { z } from "zod";

const screenshotTool = betaZodTool({
  name: "take_screenshot",
  inputSchema: z.object({ url: z.string() }),
  description: "Take a screenshot of a webpage",
  run: async (input) => {
    if (!isValidUrl(input.url)) {
      throw new ToolError(`Invalid URL: ${input.url}`);
    }
    const result = await takeScreenshot(input.url);
    if (result.error) {
      throw new ToolError(`Failed to load page: ${result.error}`);
    }
    return [
      {
        type: "image",
        source: { type: "base64", data: result.screenshot, media_type: "image/png" }
      }
    ];
  }
});
```

If a plain `Error` is thrown, the message will be converted to a text content block.

To show the model an image of a failure, return the image from `run` instead of throwing an error.

## Tool use

This SDK provides support for tool use, also known as function calling. For more details, see [Tool use with Claude](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview).

## MCP helpers

This SDK provides helpers for integrating with [Model Context Protocol (MCP)](https://modelcontextprotocol.io/) servers. These helpers convert MCP types to Claude API types, reducing boilerplate when working with MCP tools, prompts, and resources.

<Tip>
  The Claude API also supports an [`mcp_servers` parameter](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector) that lets Claude connect directly to remote MCP servers. Use `mcp_servers` when you have remote servers accessible by URL and only need tool support. Use the MCP helpers when you need local MCP servers, prompts, resources, or more control over the MCP connection.
</Tip>

```typescript
import {
  mcpTools,
  mcpMessages,
  mcpResourceToContent,
  mcpResourceToFile
} from "@anthropic-ai/sdk/helpers/beta/mcp";
import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { StdioClientTransport } from "@modelcontextprotocol/sdk/client/stdio.js";

const anthropic = new Anthropic();

// Connect to an MCP server
const transport = new StdioClientTransport({ command: "mcp-server", args: [] });
const mcpClient = new Client({ name: "my-client", version: "1.0.0" });
await mcpClient.connect(transport);

// Use MCP prompts
const { messages } = await mcpClient.getPrompt({ name: "my-prompt" });
const response = await anthropic.beta.messages.create({
  model: "claude-opus-5-6",
  max_tokens: 1024,
  messages: mcpMessages(messages)
});
console.log(response.content);

// Use MCP tools with toolRunner
const { tools } = await mcpClient.listTools();
const finalMessage = await anthropic.beta.messages.toolRunner({
  model: "claude-opus-5-6",
  max_tokens: 1024,
  messages: [{ role: "user", content: "Use the available tools" }],
  tools: mcpTools(tools, mcpClient)
});
console.log(finalMessage.content);

// Use MCP resources as content
const resource = await mcpClient.readResource({ uri: "file:///path/to/doc.txt" });
await anthropic.beta.messages.create({
  model: "claude-opus-5-6",
  max_tokens: 1024,
  messages: [
    {
      role: "user",
      content: [
        mcpResourceToContent(resource),
        { type: "text", text: "Summarize this document" }
      ]
    }
  ]
});

// Upload MCP resources as files
const fileResource = await mcpClient.readResource({ uri: "file:///path/to/data.json" });
await anthropic.files.upload({ file: mcpResourceToFile(fileResource) });
```

### MCP error handling

`mcpMessages()` and `mcpResourceToContent()` throw `UnsupportedMCPValueError` if the Claude API doesn’t support a value, such as a resource link or an unsupported MIME type. If a tool from `mcpTools()` returns such a value, `toolRunner()` sends Claude a tool result with `is_error: true` instead. `mcpResourceToFile()` accepts any MIME type.

## Message batches

This SDK provides support for [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) under the `client.messages.batches` namespace.

### Creating a batch

Message Batches takes an array of requests, where each object has a `custom_id` identifier, and the exact same request `params` as the standard Messages API:

```typescript
const batch = await client.messages.batches.create({
  requests: [
    {
      custom_id: "my-first-request",
      params: {
        model: "claude-opus-5-6",
        max_tokens: 1024,
        messages: [{ role: "user", content: "Hello, world" }]
      }
    },
    {
      custom_id: "my-second-request",
      params: {
        model: "claude-opus-5-6",
        max_tokens: 1024,
        messages: [{ role: "user", content: "Hi again, friend" }]
      }
    }
  ]
});
```

### Getting results from a batch

Once a Message Batch has been processed, indicated by `.processing_status === 'ended'`, you can access the results with `.batches.results()`:

```typescript
const results = await client.messages.batches.results(batch.id);
for await (const entry of results) {
  if (entry.result.type === "succeeded") {
    console.log(entry.result.message.content);
  }
}
```

## File uploads

Request parameters that correspond to file uploads can be passed in many different forms:

* a `File`
* a `Response` from the built-in `fetch`
* an `fs.ReadStream`
* the return value of the `toFile` helper

For a `File` or a `Response` that you pass directly, the SDK sends the content type that the object already has. It sends an upload that has no type, such as a stream, as `application/octet-stream`. To choose the type yourself, set `type` in `toFile()` or `new File()`, as most uploads in this example do:

```typescript
import fs from "node:fs";
import Anthropic, { toFile } from "@anthropic-ai/sdk";

const client = new Anthropic();

// If you have access to Node `fs`, use `fs.createReadStream()`:
await client.files.upload({
  file: await toFile(fs.createReadStream("/path/to/file"), undefined, {
    type: "application/json"
  })
});

// Or if you have the web `File` API you can pass a `File` instance:
await client.files.upload({
  file: new File(["my bytes"], "file.txt", { type: "text/plain" })
});
// You can also pass a `fetch` `Response`:
await client.files.upload({
  file: await fetch("https://somesite/file")
});

// Or a `Buffer` / `Uint8Array`
await client.files.upload({
  file: await toFile(Buffer.from("my bytes"), "file", { type: "text/plain" })
});
await client.files.upload({
  file: await toFile(new Uint8Array([0, 1, 2]), "file", { type: "text/plain" })
});
```

## Handling errors

The SDK throws a subclass of `Anthropic.APIError` when it can’t connect to the API or when the API returns an error response (4xx or 5xx). [SDK error types](https://platform.claude.com/docs/en/api/errors#sdk-error-types) lists the classes, and [Handle errors](https://platform.claude.com/docs/en/api/handle-errors) shows how to catch them.

The error’s `status` and `headers` properties hold the response’s status and headers (for example, `err.headers?.get("retry-after")`). Both are `undefined` if there was no response.

Two errors don’t come from a failed connection or an error response. A check for `APIError` matches the first but not the second:

* **`APIUserAbortError`:** You aborted a request with the `signal` request option (an `AbortSignal`) or called `abort()` on a [`client.messages.stream()` stream](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#streaming-helpers).
* **`AnthropicError`:** The SDK itself failed. For example, it refused a long non-streaming request (see [Long requests](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#long-requests)). `AnthropicError` is the parent class of `APIError`.

## Request IDs

Most methods, such as `client.messages.create()`, return an object with a `_request_id` property. The SDK sets it from the `request-id` response header. Include it when you report a request to Anthropic.

```typescript
const message = await client.messages.create({
  max_tokens: 1024,
  messages: [{ role: "user", content: "Hello, Claude" }],
  model: "claude-opus-5-6"
});
console.log(message._request_id); // req_018EeWyXxfu5pfWkrYcMdjWG
```

Read `_request_id` on the top-level object. Nested objects and messages built from a stream don’t have it. For a stream from `client.messages.stream()`, read `stream.request_id` in a `text` event handler or after `await stream.finalMessage()`. For `stream: true`, errors, and other results, see the [Request ID](https://platform.claude.com/docs/en/api/errors#request-id) section of the API errors page.

## Retries

By default, the SDK retries certain errors up to two times (three attempts in all). It retries connection errors, timeouts, 408 Request Timeout, 409 Conflict, 429 Too Many Requests, and 5xx server errors.

If a response has an `x-should-retry` header (`true` or `false`), the SDK follows it instead of the status. Between attempts, the SDK waits as long as the `retry-after` header says, or it uses a short exponential backoff.

Use the `maxRetries` option to configure or disable retries:

```typescript
// Configure the default for all requests:
const client = new Anthropic({
  maxRetries: 0 // default is 2
});

// Or, configure per-request:
await client.messages.create(
  {
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    model: "claude-opus-5-6"
  },
  { maxRetries: 5 }
);
```

## Timeouts

By default, requests time out after 10 minutes. You can configure this with a `timeout` option:

```typescript
// Configure the default for all requests:
const client = new Anthropic({
  timeout: 60 * 1000 // 1 minute for each attempt
});

// Override per-request:
await client.messages.create(
  {
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    model: "claude-opus-5-6"
  },
  { timeout: 120 * 1000 }
);
```

The `timeout` option takes milliseconds and limits how long each attempt can take. What that covers depends on the request:

* **Non-streaming request:** The API sends the headers when the response is complete, so the limit covers the whole time that Claude takes to respond. The limit also covers reading the response body.
* **Streaming request or file download:** The limit covers only the wait for the response headers. It doesn’t end a stream that has started. To cancel a stream, see the [Streaming responses](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#streaming-responses) section.

If an attempt exceeds `timeout`, the SDK [retries the request](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#retries), twice by default. If the last attempt also times out, the SDK throws an `APIConnectionTimeoutError`, which is a subclass of `APIConnectionError`.

Setting `timeout` also turns off the SDK’s check for [long requests](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#long-requests).

By default, a stream that has started fails after 5 minutes with no data. To change that limit, set `streamIdleTimeout` (in milliseconds, or `null` for no limit) on the client or a request.

On Node.js, `fetch` has its own 5-minute limit, so this raises both:

```typescript
import { Agent } from "undici"; // version 7

const client = new Anthropic({
  streamIdleTimeout: 15 * 60 * 1000, // 15 minutes
  fetchOptions: { dispatcher: new Agent({ bodyTimeout: 15 * 60 * 1000 }) } // Node's own limit
});
```

## Long requests

<Warning>
  Consider using the [streaming Messages API](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#streaming-responses) for longer-running requests.
</Warning>

Avoid setting a large `max_tokens` value without using streaming. Some networks might drop idle connections after a certain period of time, which can cause the request to fail or [time out](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#timeouts) without receiving a response from Anthropic.

The SDK uses `max_tokens` to estimate how long a non-streaming Messages request could take. If `max_tokens` is greater than 21,333, the estimate is over 10 minutes. The SDK then throws an `AnthropicError` and doesn’t send the request. To avoid the error, do one of the following:

* **Stream the response (recommended):** To get the complete message, call `client.messages.stream()` and then `finalMessage()` (see the [Streaming helpers](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#streaming-helpers) section). To read the events yourself, pass `stream: true` instead.
* **Lower `max_tokens`:** Use 21,333 or less.
* **Set a timeout:** Any `timeout` value, on the client or the request, turns off the check. Choose this only if you can’t stream or lower `max_tokens`.

## Auto-pagination

List methods in the Claude API are paginated. You can use the `for await ... of` syntax to iterate through items across all pages:

```typescript
async function fetchAllMessageBatches() {
  const allMessageBatches = [];
  // Automatically fetches more pages as needed.
  for await (const messageBatch of client.messages.batches.list({ limit: 20 })) {
    allMessageBatches.push(messageBatch);
  }
  return allMessageBatches;
}
```

Alternatively, you can request a single page at a time:

```typescript
let page = await client.messages.batches.list({ limit: 20 });
for (const messageBatch of page.data) {
  console.log(messageBatch);
}

// Convenience methods are provided for manually paginating:
while (page.hasNextPage()) {
  page = await page.getNextPage();
  // ...
}
```

## Default headers

The SDK automatically sends the `anthropic-version` header set to the API version for this major version of the SDK (see [Semantic versioning](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/typescript#semantic-versioning)).

If you need to, you can override it by setting default headers on a per-request basis.

Be aware that doing so might result in incorrect types and other unexpected or undefined behavior in the SDK.

```typescript
const client = new Anthropic();

const message = await client.messages.create(
  {
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    model: "claude-opus-5-6"
  },
  { headers: { "anthropic-version": "My-Custom-Value" } }
);
```

## Advanced usage

### Accessing raw Response data (for example, headers)

Most methods return a promise (an `APIPromise`). To get the raw `Response` from `fetch()`, call one of these methods on it:

* **`.asResponse()`:** Returns as soon as the headers of a successful response arrive. It doesn’t read the body, so you can write custom parsing or streaming logic.
* **`.withResponse()`:** Returns the raw `Response` along with the parsed data. Before it returns, it reads and parses the body, except for `stream: true` or a file download, where `data` is the unread stream or `Response`.

```typescript
const client = new Anthropic();

const response = await client.messages
  .create({
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    model: "claude-opus-5-6"
  })
  .asResponse();
console.log(response.headers.get("X-My-Header"));
console.log(response.statusText); // access the underlying Response object

const { data: message, response: raw } = await client.messages
  .create({
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    model: "claude-opus-5-6"
  })
  .withResponse();
console.log(raw.headers.get("X-My-Header"));
console.log(message.content);
```

For an error status, both methods throw an `APIError`.

Helpers such as `client.messages.stream()` and `client.beta.messages.toolRunner()` don’t return an `APIPromise`, so you can’t call `.asResponse()` on them. To read the response headers of `client.messages.stream()`, call `.withResponse()` on the stream. For `client.beta.messages.toolRunner()`, use [SDK middleware](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware).

### Logging

<Warning>
  All log messages are intended for debugging only. The format and content of log messages may change between releases.
</Warning>

#### Log levels

You can configure the log level in two ways:

1. Through the `ANTHROPIC_LOG` environment variable
2. Through the `logLevel` client option (overrides the environment variable if set)

```typescript
const client = new Anthropic({
  logLevel: "debug" // Show all log messages
});
```

Available log levels, from most to least verbose:

* `'debug'` - Show debug messages, info, warnings, and errors
* `'info'` - Show info messages, warnings, and errors
* `'warn'` - Show warnings and errors (default)
* `'error'` - Show only errors
* `'off'` - Show no log messages

At the `'debug'` level, the SDK logs HTTP requests and responses, including headers and most bodies. It doesn’t log these bodies:

* File uploads and downloads
* Streamed responses, except an event that the SDK can’t parse
* Error responses that the SDK retries

The SDK redacts some authentication-related headers, such as `authorization` and `x-api-key`, but sensitive data in request and response bodies might still be visible.

Deprecation warnings can appear at any level, including `'off'`. The SDK uses `console.warn` for its warnings about a deprecated model or `thinking` setting, even if you set a custom logger.

#### Custom logger

By default, this library logs to `globalThis.console`. You can also provide a custom logger. Most logging libraries are supported, including [pino](https://www.npmjs.com/package/pino), [winston](https://www.npmjs.com/package/winston), [bunyan](https://www.npmjs.com/package/bunyan), [consola](https://www.npmjs.com/package/consola), [signale](https://www.npmjs.com/package/signale), and [@std/log](https://jsr.io/@std/log). If your logger doesn’t work, open an issue.

The `logLevel` option still filters the messages that the SDK sends to your logger, and the logger’s own level can hide more.

Whether you see headers and bodies depends on the logger:

* **Some loggers, such as pino:** They print only the message text.
* **The default logger:** It prints headers and bodies, but Node.js and Bun shorten nested values. For example, `messages` shows as `[Array]`.

```typescript
import pino from "pino";

const logger = pino({ level: "debug" }); // The default level, "info", hides debug messages

const client = new Anthropic({
  logger: logger.child({ name: "Anthropic" }),
  logLevel: "debug" // Send all messages to pino
});
```

### OpenTelemetry tracing

When your application registers an OpenTelemetry tracer provider, the SDK emits a span for each request that it sends. To send the spans to your observability platform, see [Set up OpenTelemetry with the Anthropic SDK](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk).

### Making custom/undocumented requests

This library is typed for convenient access to the documented API. If you need to access undocumented endpoints, parameters, or response properties, the library can still be used.

#### Undocumented endpoints

To make requests to undocumented endpoints, you can use `client.get`, `client.post`, and other HTTP verbs. Options on the client, such as retries, are respected when making these requests.

```typescript
await client.post("/some/path", {
  body: { some_prop: "foo" },
  query: { some_query_arg: "bar" }
});
```

#### Undocumented request parameters

To make requests using undocumented parameters, you can use `// @ts-expect-error` on the undocumented parameter. This library doesn’t validate at runtime that the request matches the type.

```typescript
client.messages.create({
  // ...
  // @ts-expect-error baz is not yet public
  baz: "undocumented option"
});
```

Extra parameters usually go in the query of a `GET` request or in the body of a `POST` request. The SDK silently drops them on `DELETE` requests and on calls with no query or body parameters of their own, such as `client.messages.batches.retrieve()`.

For those calls, pass the `query` or `body` request option as the last argument, as in `client.messages.batches.retrieve(id, {}, { query: { baz: "value" } })`. `query` replaces any query parameters that the method sends, so include them too. `body` replaces the whole body, so on `client.messages.create()` it drops `model` and `messages`. To add headers, use the `headers` option.

#### Undocumented response properties

To access undocumented response properties, use `// @ts-expect-error` on the response object or cast it to the required type. The SDK doesn’t validate or strip extra properties from the API’s response.

### Customizing the fetch client

By default, this library requires a global `fetch` function to be defined.

If you want to use a different `fetch` function, you can either polyfill the global:

```typescript
import fetch from "my-fetch";

globalThis.fetch = fetch;
```

Or pass it to the client:

```typescript
import fetch from "my-fetch";

const client = new Anthropic({ fetch });
```

### Fetch options

If you want to set custom `fetch` options without overriding the `fetch` function, you can provide a `fetchOptions` object when creating the client or making a request. (Request-specific options override client options.)

```typescript
const client = new Anthropic({
  fetchOptions: {
    // `RequestInit` options
  }
});
```

### Configuring proxies

To modify proxy behavior, you can provide custom `fetchOptions` that add runtime-specific proxy options to requests:

<Tabs>
  <Tab title="Node.js">
    Install `undici` 7, which provides `ProxyAgent`:

    ```bash
    npm install undici@7
    ```

    ```typescript
    import * as undici from "undici";

    const proxyAgent = new undici.ProxyAgent("http://localhost:8888");
    const client = new Anthropic({
      fetchOptions: {
        dispatcher: proxyAgent
      }
    });
    ```

    On Node.js 22 and 24, `ProxyAgent` from `undici` 8 doesn’t work with the built-in `fetch`, which the SDK uses.
  </Tab>

  <Tab title="Bun">
    ```typescript
    const client = new Anthropic({
      fetchOptions: {
        proxy: "http://localhost:8888"
      }
    });
    ```
  </Tab>

  <Tab title="Deno">
    ```typescript
    import Anthropic from "npm:@anthropic-ai/sdk";

    const httpClient = Deno.createHttpClient({ proxy: { url: "http://localhost:8888" } });
    const client = new Anthropic({
      fetchOptions: {
        client: httpClient
      }
    });
    ```
  </Tab>
</Tabs>

## Beta features

Beta features are available before general release to get early feedback and test new functionality. You can check the availability of all of Claude’s capabilities and tools in the [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview).

You can access most beta API features through the `beta` property of the client. To enable a particular beta feature, you need to add the appropriate [beta header](https://platform.claude.com/docs/en/api/beta-headers) to the `betas` field when creating a message.

For example, to enable [context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing):

```typescript
const client = new Anthropic();
const response = await client.beta.messages.create({
  model: "claude-opus-5-6",
  max_tokens: 1024,
  messages: [{ role: "user", content: "Hello, Claude" }],
  betas: ["context-management-2025-06-27"]
});
```

## Browser usage

Call the Claude API from your own back end, not from code that runs in a browser, even for an internal tool. Anyone who can open your webpage can copy a credential from its code, then use it for anything that credential allows (see [API key best practices](https://support.claude.com/en/articles/9767949-api-key-best-practices-keeping-your-keys-safe-and-secure)).

To develop or debug in a browser on your own computer, use a Developer API key [scoped to one workspace](https://platform.claude.com/docs/en/manage-claude/api-keys#scope) that holds no production data, and set a short [key expiration](https://platform.claude.com/docs/en/manage-claude/api-keys#key-expiration) when you create the key.

To enable browser support, set the `dangerouslyAllowBrowser` client option to `true`. Some organization and workspace settings, such as zero data retention (ZDR), still block browser requests with a 401 error. See [Browser-based applications](https://platform.claude.com/docs/en/manage-claude/authentication#browser-based-applications) on the Authentication page.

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

The TypeScript SDK supports the following platforms:

* **Claude Models on Google Cloud (Google managed):** `npm install @anthropic-ai/vertex-sdk`: Provides `AnthropicVertex` client
* **Bedrock:** `npm install @anthropic-ai/bedrock-sdk`: Provides `AnthropicBedrockMantle` client, and `AnthropicBedrock` for the `bedrock-runtime` path
* **Claude Platform on AWS:** `npm install @anthropic-ai/aws-sdk`: Provides `AnthropicAws` client. Pass `workspaceId` to the constructor or set the `ANTHROPIC_AWS_WORKSPACE_ID` environment variable. Available in beta.
* **Foundry:** `npm install @anthropic-ai/foundry-sdk`: Provides `AnthropicFoundry` client

Use `AnthropicBedrockMantle` with the `bedrock-mantle` endpoint, and `AnthropicBedrock` with the `InvokeModel` API on the `bedrock-runtime` endpoint.

The TypeScript SDK also supports Claude Models on Google Cloud (Anthropic managed) through the `AnthropicGoogleCloud` client. This client is in beta. To install it, run `npm install @anthropic-ai/google-cloud-sdk`. Pass `workspaceId` to the constructor or set the `ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID` environment variable. See [Project, location, and workspace resolution](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#project-location-and-workspace-resolution) for how the client resolves the workspace ID.

## Semantic versioning

This package generally follows [SemVer](https://semver.org/spec/v2.0.0.html) conventions, though certain backward-incompatible changes may be released as minor versions:

1. Changes that only affect static types, without breaking runtime behavior.
2. Changes to library internals that are technically public but not intended or documented for external use.
3. Changes that aren’t expected to impact the vast majority of users in practice.

Backward compatibility is taken seriously to ensure you can rely on a smooth upgrade experience.

Every request to the Claude API uses an API version. With this SDK, your requests use the API version that was current when your SDK’s major version was released, so you move to a new API version by upgrading to a new major version. Version 1.0.0 is the first to use `2026-10-21`. See [Migrating to API version 2026-10-21](https://platform.claude.com/docs/en/api/migration-2026-10-21#upgrade) for how to upgrade.

## Frequently asked questions

See the [GitHub repository](https://github.com/anthropics/anthropic-sdk-typescript) for FAQs, issues, and community support.

## Additional resources

* [GitHub repository](https://github.com/anthropics/anthropic-sdk-typescript)
* [TypeScript API Reference](https://platform.claude.com/docs/en/api/typescript)
* [Streaming Messages](https://platform.claude.com/docs/en/build-with-claude/streaming)
* [Tool use with Claude](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview)
