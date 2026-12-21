---
title: Develop an Inference hooks integration
url: https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint
description: Build the AI security server that receives signed Inference hooks requests, verifies them, and returns allow or deny verdicts.
---

<Note>
  Inference hooks are available only to Claude Enterprise organizations.
</Note>

An Inference hooks integration is an AI security server: an HTTPS service that Anthropic calls. For each governed request, your server receives a signed `POST` carrying the conversation transcript and responds with an allow or deny verdict. With [file checks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks) on, it receives a file frame in the same way. This page documents the protocol for building that server: the request and verdict schemas, signature verification, and the operational contract.

To turn Inference hooks on and point them at your endpoint, see [Configure Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration). To learn what Inference hooks are and when to use them, see the [Inference hooks overview](https://platform.claude.com/docs/en/manage-claude/inference-hooks).

## Get a first verdict round trip

The smallest working integration is a server that reads each request and allows it. Run one of the following servers and expose it at a public `https://` URL. For example, put it behind a TLS-terminating reverse proxy on a host you control, not a reverse-tunnel service (see [Receive a request](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#receive-a-request)). Then have your administrator [set it as the endpoint and test the connection](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration). The **Test connection** result reports the allow verdict your server returned.

<CodeGroup exclude="shell">
  ```python Python
  # Run with: python server.py
  from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


  class VerdictHandler(BaseHTTPRequestHandler):
      protocol_version = "HTTP/1.1"  # keep the connection open between verdicts

      def do_POST(self):
          # Drain the body; transcripts can be megabytes.
          self.rfile.read(int(self.headers.get("Content-Length", 0)))
          verdict = b'{"action": "allow"}'
          self.send_response(200)
          self.send_header("Content-Type", "application/json")
          self.send_header("Content-Length", str(len(verdict)))
          self.end_headers()
          self.wfile.write(verdict)


  ThreadingHTTPServer(("", 8000), VerdictHandler).serve_forever()
  ```

  ```typescript TypeScript
  // Run with: node server.ts
  import { createServer } from "node:http";

  createServer((request, response) => {
    // Drain the body before answering; transcripts can be megabytes.
    request.resume();
    request.on("end", () => {
      response.writeHead(200, { "Content-Type": "application/json" });
      response.end('{"action": "allow"}');
    });
  }).listen(8000);
  ```

  ```csharp C#
  #:sdk Microsoft.NET.Sdk.Web
  #:property PublishAot=false
  // Run with: dotnet run server.cs

  var app = WebApplication.Create();

  app.MapPost("/{**path}", async (HttpRequest request) =>
  {
      // Drain the body; transcripts can be megabytes.
      await request.Body.CopyToAsync(Stream.Null);
      return Results.Text("""{"action": "allow"}""", "application/json");
  });

  app.Run("http://0.0.0.0:8000");
  ```

  ```go Go
  // Run with: go run server.go
  package main

  import (
  	"io"
  	"log"
  	"net/http"
  )

  func main() {
  	http.HandleFunc("POST /", func(writer http.ResponseWriter, request *http.Request) {
  		// Drain the body so the connection can be reused; transcripts can be megabytes.
  		io.Copy(io.Discard, request.Body)
  		writer.Header().Set("Content-Type", "application/json")
  		writer.Write([]byte(`{"action": "allow"}`))
  	})
  	log.Fatal(http.ListenAndServe(":8000", nil))
  }
  ```

  ```java Java
  // Run with: java VerdictServer.java
  import com.sun.net.httpserver.HttpServer;

  void main() throws IOException {
      HttpServer server = HttpServer.create(new InetSocketAddress(8000), 0);
      server.createContext("/", exchange -> {
          // Drain the body without buffering it; transcripts can be megabytes.
          exchange.getRequestBody().transferTo(OutputStream.nullOutputStream());
          byte[] verdict = "{\"action\": \"allow\"}".getBytes(StandardCharsets.UTF_8);
          exchange.getResponseHeaders().set("Content-Type", "application/json");
          exchange.sendResponseHeaders(200, verdict.length);
          try (OutputStream responseBody = exchange.getResponseBody()) {
              responseBody.write(verdict);
          }
      });
      server.setExecutor(Executors.newVirtualThreadPerTaskExecutor());
      server.start();
  }
  ```

  ```php PHP
  <?php
  // Run with: php -S 0.0.0.0:8000 server.php

  // Drain the body; transcripts can be megabytes.
  file_get_contents('php://input');

  http_response_code(200);
  header('Content-Type: application/json');
  echo '{"action": "allow"}';
  ```

  ```ruby Ruby
  # webrick is a regular gem in Ruby 3.4: gem install webrick, or add gem "webrick".
  # Run with: ruby server.rb
  require "webrick"

  server = WEBrick::HTTPServer.new(Port: 8000)
  server.mount_proc("/") do |request, response|
    request.body # Drain the body; transcripts can be megabytes.
    response.status = 200
    response["Content-Type"] = "application/json"
    response.body = '{"action": "allow"}'
  end
  server.start
  ```

  ```rust Rust
  // Run with: cargo run
  // Drain the body; transcripts can be megabytes.
  async fn verdict(_body: Bytes) -> Json<Value> {
      Json(json!({ "action": "allow" }))
  }

  #[tokio::main]
  async fn main() -> std::io::Result<()> {
      let app = Router::new()
          .fallback(post(verdict))
          .layer(DefaultBodyLimit::max(64 * 1024 * 1024));
      let listener = TcpListener::bind("0.0.0.0:8000").await?;
      axum::serve(listener, app).await
  }
  ```
</CodeGroup>

<Note>
  These servers accept every request, including unsigned ones. Add [signature verification](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#verify-the-signature) before you enforce.
</Note>

## Receive a request

Anthropic sends an HTTPS `POST` to the URL your administrator configures. The whole configured URL is the endpoint: there is no fixed path suffix, so choose any path that suits your server.

Host your AI security server where Anthropic can reach it: an `https://` URL on port 443, on a publicly routable host. Private, loopback, and carrier-grade NAT ranges are refused at connect time. The server must have a certificate that validates against the public CA trust store, and it must respond without redirects. The host must have an IPv4 address, which Anthropic uses even when the host also has IPv6 addresses; a URL whose host is `localhost` or an IPv6 address is refused. The configured URL must be the final destination. Reverse-tunnel hosts (ngrok and similar tunnel services) are not supported: Anthropic’s network policy blocks them. Host your server on a domain you control. [Configure Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration) covers how your administrator sets and tests the URL.

Every request carries these fixed headers, along with any [custom request headers](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration) your administrator configured and, once your organization has a signing secret, the `webhook-*` signature headers described in [Verify the signature](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#verify-the-signature):

| Header | Value |
| ----- | ----- |
| `Content-Type` | `application/json` |
| `User-Agent` | `anthropic-dlp/1` |
| `Accept-Encoding` | `identity` |

There are three hook events, told apart by the top-level `type` field. The prompt frame is sent once for each governed inference request, before inference starts. The tool call frame is sent when a model response contains tool calls, before any of them runs, in organizations that have **Validate tool calls** on. The [file frame](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#the-file-frame) is sent for a file that a file check covers, before the file is stored, in organizations that have **Check files** on. In each case, Anthropic waits until your AI security server responds or the verdict timeout elapses. An organization can receive some frames and not others, so don’t assume that you get every kind.

## The prompt frame

The request body is a JSON object with these fields:

| Field | Type | Description |
| ----- | ----- | ----- |
| `type` | string | The hook event: `"prompt"`, `"tool_call"` (see [The tool call frame](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#the-tool-call-frame)), or `"file"` (see [The file frame](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#the-file-frame)). Handle an unrecognized value gracefully (see [Forward compatibility](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#forward-compatibility)). |
| `request_id` | string | Opaque per-frame identifier for correlation. Equals the `webhook-id` header. |
| `tenant_id` | string or null | Opaque identifier for the organization the request belongs to. |
| `actor` | object | The principal the request is attributed to, discriminated on `type` (`"user"`; for new values, see [Forward compatibility](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#forward-compatibility)). It holds the user’s `id`, `email_address`, and `groups` (see [User groups](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#user-groups)), each of which can be null. The `id` is a tagged identifier, such as `user_01AbCd...`, that is stable across requests for the same account. |
| `source` | object | Where the request came from: the Claude product (`application`) and the kind of app (`client`). See [Source values](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#source-values). |
| `messages` | array | The conversation transcript up to the current model call. See [Content blocks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#content-blocks). |
| `session_id` | string or null | Opaque conversation identifier, when one exists. Don’t parse it. For Claude Code it is a best-effort, client-asserted session identifier. |
| `model` | string or null | Public model identifier for this request, when available. |
| `metadata` | object | Reserved extension map of string keys to string values, sent empty today. Require nothing from it, and tolerate its absence, its presence, and any keys that appear. |

An example request body:

```json
{
  "type": "prompt",
  "request_id": "req_abc123",
  "tenant_id": "11111111-1111-1111-1111-111111111111",
  "actor": {
    "type": "user",
    "id": "user_01AbCdEfGhIjKlMnOpQrStUv",
    "email_address": "alice@example.com",
    "groups": [{ "name": "Finance" }]
  },
  "source": {
    "application": "claude-ai",
    "client": "web"
  },
  "session_id": "22222222-2222-2222-2222-222222222222",
  "model": "claude-sonnet-4-5",
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "Summarize the attached report."
        },
        {
          "type": "attachment",
          "file_name": "q2-report.txt",
          "media_type": "text/plain",
          "size_bytes": null,
          "text": "Q2 revenue grew 14% quarter over quarter..."
        }
      ]
    }
  ],
  "metadata": {}
}
```

### User groups

`actor.groups` names the [groups](https://platform.claude.com/docs/en/manage-claude/user-management#groups-and-roles) that the user is in, whether they were created in claude.ai or provisioned by your identity provider. Handle each of these cases:

* **A list of objects:** Each object gives the `name` of one group.
* **An empty list:** The user is in no groups.
* **Null or absent:** The groups aren’t known. Expect this on every request whose `actor.id` is null, such as a connection test and many requests from Claude Tag. It also happens when Anthropic can’t look up the groups. Don’t read it as an empty list, and give your server a default policy for it.

Two groups can have the same name, and a name can change. A rule that matches a name applies to every group with that name, and stops applying to a group that is renamed.

### Content blocks

Each entry in `messages` has a `role` of `user` or `assistant` (tool results appear under the `user` role, matching the public Messages API content model) and a `content` array of blocks discriminated by `type`:

| Block `type` | Fields |
| ----- | ----- |
| `text` | `text`: the text content. |
| `tool_use` | `id`: the identifier the matching tool result references. `tool_name`: the tool’s name. `input`: the arguments the model passed to the tool. `tool_info`: on a tool call frame only (left out elsewhere, never `null`), an object that says who runs or provides the tool; see [The tool call frame](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#the-tool-call-frame). |
| `tool_result` | `content`: the tool’s output as text, with parts joined by newlines; binary parts such as images are replaced by placeholder markers, and raw bytes are never sent. `is_error`: whether the tool call failed. `tool_name`: the tool’s name, so a policy can condition on tool identity without cross-referencing an earlier block. `tool_use_id`: the `id` of the matching `tool_use` block. |
| `attachment` | `file_name`: the original file name or path. `media_type`: the attachment’s media type. `size_bytes`: the size of the original file. `text`: the text content of the attachment when available, such as extracted document text, an audio transcript, or link metadata. A prompt frame never holds raw attachment bytes. |

Apart from `type`, a `text` block’s `text`, and a `tool_result` block’s `content` and `is_error`, any of these fields can be `null` when the value isn’t known; for example, an image arrives as an `attachment` block with `file_name` and `text` set to `null`.

A block whose `type` you don’t recognize is a forward-compatible addition. The only field it guarantees is `type`; your policy may inspect whatever other fields are present, but must not reject the request because of an unrecognized type.

### What the transcript contains

The transcript is the conversation up to the current model call: message text, tool calls and their results, extracted attachment text, and prior turns. It never includes system prompts, tool definitions, Claude’s hidden reasoning, or raw file bytes. Only a [file frame](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#the-file-frame) can hold a file’s bytes. If Claude gets only an attachment’s file path, the transcript holds only the text that tools return from the file.

Document text can arrive in an `attachment`, `text`, or `tool_result` block, so check all three. For content that isn’t sent, see [Current limitations of Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks#current-limitations).

A turn whose every block is excluded is omitted entirely, so don’t assume strict user and assistant alternation.

With [async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools), an application can answer a tool call right away and send the tool’s output after the conversation has moved on from the call. Each of these arrives as a `tool_result` block, so several blocks can have the same `tool_use_id`. The API can add short text for Claude to the transcript (see [Text that the API adds](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#text-that-the-api-adds)). Examples are a header in a result and a prefix on each line of late output. A rule that depends on the start of a line or that spans lines can miss that output. Match inside a line where you can.

Transcripts are sent untruncated, so a long conversation with large attachments produces a large request body. In practice the model’s context window keeps bodies under about 10 MB, but the protocol allows up to 64 MiB. Several common defaults are much smaller, including nginx `client_max_body_size` at 1 MB and Express `express.json()` at 100 kB, and a rejected body counts as a webhook failure, so under **Allow the request** failure handling an oversized prompt would reach the model uninspected.

### Source values

`source.application` names the Claude product, and `source.client` names the kind of app it’s used in. For example, Claude Code can be used in a command-line tool or a desktop app.

`source.application` is an open string, not a closed enum. Common values are `claude-ai`, `claude-code`, and `cowork`; [connection tests](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration) and automatic circuit-breaker [recovery checks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#circuit-breaker) use `config-test`. New values may appear, and your server must not reject a request because of one it doesn’t recognize.

In prompt frames and tool call frames, `source.client` normally describes the app that sent the user’s latest message in the conversation. In a file frame, it describes the app that uploaded the file. It has one of these values:

| `source.client` | Meaning |
| ----- | ----- |
| `"mobile"` | An app on a phone or tablet. |
| `"desktop"` | A desktop app. |
| `"web"` | A page in a browser, including a phone’s. |
| `"cli"` | A command-line tool. |
| `"ide"` | A code editor extension. |
| `null` or absent | The app isn’t known or is none of these. |

When you write a rule on `source.client`, plan for these cases:

* **The value can be `null` or absent for any app, including a mobile app.** It can also be `null` or absent for connection tests, scripts, and scheduled runs. Give your server a default policy for a `null` or absent value.
* **New values might appear.** Treat one you don’t recognize as `null`.
* **A user can control a session on their computer from a phone.** The value can then be the computer’s, such as `"cli"`.

Treat `source.application` and `source.client` as advisory routing metadata, not a trust boundary. Both can depend on what the app reports about itself, which Anthropic doesn’t verify. Don’t rest a security-critical policy decision on them alone.

## The tool call frame

When Claude produces tool calls, Anthropic sends one tool call frame that lists them. One verdict covers the whole frame: you can’t allow some tool calls and deny others. The frame goes to the same endpoint as the prompt frame, with the same headers, signature, and top-level fields. Code that Claude runs in the code execution tool can make tool calls too. Anthropic sends those in separate tool call frames before they run.

Some tool calls might be left out, and a response with only such calls produces no tool call frame. See [Availability in the Inference hooks overview](https://platform.claude.com/docs/en/manage-claude/inference-hooks#availability).

The frame differs from the prompt frame in three ways:

* `type` is `"tool_call"`.
* `messages` holds only the latest message, the `assistant` message Claude just produced: any `text` blocks and one `tool_use` block for each tool call the frame lists, in the order the model produced them. Earlier conversation is left out, because the prompt frame sent before that model call carried it. Read the last entry of `messages`, because the protocol may later add earlier messages before it.
* Each `tool_use` block carries a `tool_info` object that says who runs or provides the tool.

Where `session_id` is set, it is the same on both frames. The tool call frame has its own `request_id`, which is opaque like the prompt frame’s.

The frame holds each call’s arguments, not its result. A result reaches your server only when it is sent back to Claude in a later prompt frame, normally in a `tool_result` block. In Claude Code and Cowork, a result that arrives while Claude works on something else can come in a `text` block of a `user` message instead. Some results are replaced by a placeholder or left out.

### What `tool_info` tells you

`tool_info` says who runs or provides the tool, not what the tool can reach. Only `type` is on every tool. A field that doesn’t apply or isn’t known is left out, never `null`, so a `tool_info` can be just `{"type": "client"}`.

| Field | Present on | Description |
| ----- | ----- | ----- |
| `type` | Every tool | One of the values in the next table. New values might appear. Return a verdict, not an error, for one you don’t recognize. Don’t expect any other field with it. |
| `tool_type` | Every platform tool and some client tools | The versioned type of a tool that Anthropic defines, such as `web_search_20250305`. Match it exactly; don’t parse a name or a date out of it. |
| `toolset_name` | Some tools | A name for the server or group of tools that the tool belongs to. It isn’t a stable identifier. |
| `origin` | Some third-party tools | The scheme, host, and non-default port of the server’s URL. It can be a private or local address, `localhost` included. An absent `origin` means unknown, not safe. |
| `verified_origin` | Every tool that has `origin` | `true` only when Anthropic connects to the server itself. `false` means only that Anthropic hasn’t confirmed the origin. |

`type` has one of these values:

| Value | Meaning |
| ----- | ----- |
| `"platform"` | The Claude API runs the tool while it serves the request. |
| `"application"` | Anthropic runs the tool as part of the application that made the request. |
| `"third_party"` | The tool is on a server that Anthropic knows of, such as a connector or an MCP server. This doesn’t mean Anthropic has vetted the server. |
| `"client"` | Any other tool, usually one that the application calling Claude runs. |

An example `tool_use` block for a tool on an MCP server:

```json
{
  "type": "tool_use",
  "id": "toolu_01GhIjKlMnOpQrStUvWxYzAb",
  "tool_name": "crm_search",
  "input": {
    "query": "accounts renewing in Q4"
  },
  "tool_info": {
    "type": "third_party",
    "toolset_name": "crm",
    "origin": "https://mcp.crm.example.com",
    "verified_origin": true
  }
}
```

### Write rules that keep working

The protocol defines the fields on this page. It doesn’t define which values a given tool arrives with. A tool’s `tool_name`, `input` fields, and `tool_info` values can differ between Claude products and between conversations, and they can change over time. These practices keep your rules working:

* **Scan all of `input` for sensitive content.** This works however the tool is labeled.
* **Deny when any one value matches.** A rule that needs several values to match lets the call through when one of them differs or is missing.
* **Don’t allow on a name or `tool_info.type` alone.** Another tool can have the same values. Only an `origin` with `verified_origin` set to `true` confirms the server’s address.
* **Choose a verdict for calls that match no rule.** Expect names you haven’t seen.
* **Check your rules against your own traffic.** Log the `tool_name` and `tool_info` values you receive and review them regularly.

## The file frame

When a member uploads a file that a [file check](https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks) covers, Anthropic sends a file frame before the file is stored or reaches Claude. The frame goes to the same endpoint as the other frames, with the same headers and signature, and one verdict decides that upload. File checks are in beta, and only organizations with **Check files** on receive file frames. **Test connection** doesn’t send one.

It differs from the prompt frame in these ways:

* `type` is `"file"`.
* It has a `file` object, and no `messages` or `model`.
* `session_id` is the conversation identifier that the app sent or `null` where there is no session. It isn’t proof that the conversation exists or belongs to that member, so don’t base a rule on it.

The `file` object has these fields:

| Field | Type | Description |
| ----- | ----- | ----- |
| `file_name` | string | The name that the caller gave, or one that the upload route set in its place. A long name can be cut, usually keeping the extension, so don’t rely on the last characters before the extension. |
| `media_type` | string | Best effort: read from the file’s bytes where possible, otherwise the type that the caller claimed. `application/octet-stream` when neither gives a type. |
| `size_bytes` | integer or null | The file’s size. It can be a value that the caller reported, and it’s `null` when Anthropic doesn’t know the size as it sends the frame. |
| `sensitivity_labels` | object | What Anthropic found when it looked for labels. Always present. See [Sensitivity labels](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#file-frame-sensitivity-labels). |
| `content` | object | The file itself, or why it isn’t sent. Always present. See [File content](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#file-frame-content). |

An example request body, with **Send file content** off:

```json
{
  "type": "file",
  "request_id": "req_def456",
  "tenant_id": "11111111-1111-1111-1111-111111111111",
  "session_id": "22222222-2222-2222-2222-222222222222",
  "actor": {
    "type": "user",
    "id": "user_01AbCdEfGhIjKlMnOpQrStUv",
    "email_address": "alice@example.com",
    "groups": [{ "name": "Finance" }]
  },
  "source": {
    "application": "claude-ai",
    "client": "web"
  },
  "metadata": {},
  "file": {
    "file_name": "q2-report.docx",
    "media_type": "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
    "size_bytes": 48213,
    "sensitivity_labels": {
      "type": "found",
      "labels": [
        {
          "type": "mip",
          "label_id": "33333333-3333-3333-3333-333333333333",
          "entra_tenant_id": "44444444-4444-4444-4444-444444444444"
        }
      ]
    },
    "content": {
      "type": "not_sent",
      "reason": "not_enabled"
    }
  }
}
```

### Microsoft Purview sensitivity labels (MIP labels)

`sensitivity_labels` has a `type` of `found`, `unreadable`, `not_applicable`, or `not_checked`. `found` adds `labels`, a list of 0 to 16 labels. `unreadable` and `not_checked` add `reason`.

| `type` | What it means | `reason` values |
| ----- | ----- | ----- |
| `found` | `labels` lists up to 16 labels, in no set order. An empty list means that Anthropic found no label. | No `reason` field |
| `unreadable` | The file can hold a label, but Anthropic couldn’t read one, for a reason that lies in the file. | `encrypted`, `legacy_binary`, `damaged`, `too_large`, or `null` |
| `not_applicable` | Anthropic doesn’t read labels from this kind of file, such as an image or a text file. | No `reason` field |
| `not_checked` | Anthropic didn’t read the labels, or the read didn’t finish. | `time_limit`, `failed`, `not_supported`, or `null` |

Each `reason` means the following:

| Reason | What it means |
| ----- | ----- |
| `encrypted` | The file is encrypted or rights-protected. Not every such file gives this reason. |
| `legacy_binary` | The file is in an older binary Office format and no label could be read. An old file with a readable label gives `found`. |
| `damaged` | The file is damaged. |
| `too_large` | The file’s label data, or the structure that holds it, takes more than the read allows. This has nothing to do with your file size limit. |
| `time_limit` | The read ran out of time. Anthropic waits 1 second for labels. |
| `failed` | The read failed, Anthropic skipped it, or Anthropic couldn’t rely on the answer. |
| `not_supported` | The upload route doesn’t read labels. |
| `null` | No other reason fits. |

[Check Microsoft Purview sensitivity labels (MIP labels) without file content](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#check-labels-only) says what to consider in a rule.

A label of `type` `mip` has these fields:

| Field | Type | Description |
| ----- | ----- | ----- |
| `type` | string | `"mip"`, a Microsoft Purview Information Protection label. |
| `label_id` | string | The label’s GUID, in lowercase, without braces. |
| `entra_tenant_id` | string or null | The GUID of the tenant that the label names, in the same form. `null` when it doesn’t name exactly one as a GUID. |

### File content

`content` is one of these:

| `type` | Fields |
| ----- | ----- |
| `base64` | `data`: the whole file as the upload route received it, in base64 (RFC 4648 section 4, padded). |
| `not_sent` | `reason`: `not_supported` if the upload route doesn’t send content, `not_enabled` if your organization hasn’t turned content on, or `null` if neither fits. |

`sensitivity_labels` doesn’t depend on whether `content` holds the file. With `not_sent`, decide from the rest of the frame, by your own policy. To decide from labels alone, see [Check Microsoft Purview sensitivity labels (MIP labels) without file content](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#check-labels-only).

### Request size

A frame of any kind never exceeds 64 MiB. Before an Owner turns on **Send file content**, your server must accept request bodies up to that limit. Otherwise, an Owner must lower **Largest file size (MB)** so that file frames stay under what your server accepts. A frame with content is about a third larger than the file, so with the default size limit of 30 MiB it can reach about 40 MiB. Lowering the limit doesn’t make prompt frames smaller. Requests aren’t compressed. A file frame without content is small.

Many servers’ default limits are far lower, as [What the transcript contains](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#what-the-transcript-contains) describes. A rejected file frame is a [webhook failure](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#webhook-failures), so under **Allow the request** that file proceeds uninspected, and an HTTP `413` from your server is a failure like any other. Outside shadow mode, these failures count toward the [circuit breaker](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#circuit-breaker), and a trip stops prompt checks too.

### Treat a file frame as untrusted

* The caller can choose `file_name` and can influence `media_type` and `size_bytes`. None of them need match the file. Anthropic can also clean or shorten `file_name`.
* The file in `data` is what the caller sent, unchecked. It can be malformed or built to harm a parser.
* `sensitivity_labels` reports what the file says. A label is only text in the file, so anyone who can edit the file can change or remove one.
* `actor`, `file_name`, and `content` can hold personal data. Keep them out of general-purpose logs.

### Frames and files

Don’t count frames as files. One file can reach your server more than once, in separate frames, each with its own `request_id` and its own verdict. For example, a document that a member attaches in a chat or a project can produce two frames, and nothing links them. A new upload of the same file is a new frame too. Base each verdict only on what the frame holds, so that the same file gets the same answer.

When an upload replaces a stored file, `file_name` is the stored file’s name, and the rest of `file` describes the new file. Nothing in the frame tells a replacement from a new upload.

Not every file reaches your server. Anthropic can refuse a file without sending a frame, for example a file over your size limit, and it can let a file proceed with no frame, for example a file that a file check doesn’t cover. If Anthropic has to send content and can’t read the file, it sends no frame, and your **Failure handling** setting decides the file.

## Return a verdict

Respond with HTTP 200 and a JSON verdict body for both outcomes; the `action` field discriminates. To allow the request:

```json
{
  "action": "allow"
}
```

To deny it:

```json
{
  "action": "deny",
  "deny_reason": "This prompt appears to contain customer payment card data, which your organization's policy does not allow.",
  "reference_id": "scan_01HXPT4R9V"
}
```

| Field | Constraints | Semantics |
| ----- | ----- | ----- |
| `action` | `"allow"` or `"deny"`; required | `allow` lets inference or the file proceed; `deny` rejects inference or the file. |
| `deny_reason` | string or null; at most 500 characters, longer values truncated | Shown to the end user when `action` is `deny`, though on a file frame it might not reach them; ignored on `allow`. |
| `reference_id` | string or null; at most 50 characters from `[A-Za-z0-9._:/-]` | Your own identifier for this evaluation. It’s recorded on the denial’s `inference_hooks_request_denied` [compliance activity](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) and never shown to the end user. Keep it opaque: no request content and no personal data. |

A deny is never discarded over a formatting problem: an oversize `deny_reason` is truncated, a malformed `reference_id` is silently dropped, and the `action` is still honored.

The reverse doesn’t hold. Anything other than HTTP 200 with a parseable verdict is a webhook failure, and your organization’s [failure handling](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration) applies instead of a verdict. In particular:

* Don’t signal a deny with an error status. A non-200 response is a failure, not a deny.
* Any `action` value other than `allow` or `deny` is treated as a webhook failure.

Anthropic reads at most 64 KiB of the response body, and the body must be uncompressed. Redirects are not followed, and cookies are ignored. Unknown fields in the verdict body are ignored, so you can return a richer object alongside the fields documented here.

A tool call frame takes the same verdict body, and every rule in this section applies to it unchanged. `allow` lets the tool calls run and the response continues; `deny` stops all of them and ends the response with the same error as a denied prompt, including your `deny_reason`. Text delivered before the first tool call is not taken back.

A file frame takes the same verdict body too. `allow` lets the file proceed. `deny` refuses that upload: Anthropic doesn’t store the file or pass that copy to Claude. A deny might not stop text that the app reads itself and sends with the message; see [What a file check doesn’t cover](https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks#what-a-file-check-doesnt-cover). Unlike on other frames, `deny_reason` might not reach the member; see [How a file check works](https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks#how-a-file-check-works).

## Verify the signature

Requests are signed according to the [Standard Webhooks](https://www.standardwebhooks.com/) specification, using three headers. Anthropic sends the header names in lowercase, and proxies are free to re-case them, so look them up case-insensitively.

| Header | Contents |
| ----- | ----- |
| `webhook-id` | Unique identifier for this delivery. Equals the body’s `request_id`. Use it as an idempotency key and as the first component of the signed payload. |
| `webhook-timestamp` | Unix time in seconds, as a decimal string, when the request was signed. Reject a timestamp more than 5 minutes from your server’s clock, in either direction. |
| `webhook-signature` | One or more space-separated `v1,<base64>` values, each an HMAC-SHA256 over `{webhook-id}.{webhook-timestamp}.{raw body bytes}`. Accept the request if any value matches yours, using a constant-time comparison. |

Two details cause most verification bugs:

* **Verify raw bytes.** Compute the HMAC over the body exactly as received, before any JSON parsing or re-encoding.
* **Decode the secret with a standard base64 decoder.** The signing secret is the value after the `whsec_` prefix, encoded with the standard base64 alphabet (`+` and `/`), as is the signature in the header. A URL-safe decoder derives the wrong key bytes whenever the secret contains `+` or `/`, which is most of the time.

Once your organization has a signing secret, every request Anthropic sends is signed, including the connection test, because the setup flow generates the secret before the first test. [Enabling Inference hooks requires a secret](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration), so reject any request that arrives unsigned. One exception: an organization that enabled Inference hooks before the secret was required keeps sending unsigned requests until its administrator generates one. Accept unsigned requests only until your administrator confirms the secret exists, then reject them.

[Rotating the secret](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#rotate-your-signing-secret) is an immediate cutover, but requests signed with the previous secret can still arrive for about a minute afterward, plus anything already in flight. Have your AI security server accept signatures from both secrets during the switchover so those stragglers aren’t rejected.

The following samples are server implementations: an AI security server is a long-running HTTPS service rather than a one-shot request. Where a language’s standard library has HMAC, the sample uses no other library. The [Standard Webhooks](https://www.standardwebhooks.com/) project also publishes verification libraries for most languages.

<CodeGroup exclude="shell">
  ```python Python
  import base64
  import hashlib
  import hmac
  import time

  TOLERANCE_SECONDS = 300


  def verify(secret: str, headers: dict[str, str], body: bytes) -> bool:
      """Return True if the body was signed by Anthropic for this organization.

      Anthropic sends header names in lowercase, but proxies are free to
      re-case them, so normalize the lookup to lowercase.
      """
      lowercased = {name.lower(): value for name, value in headers.items()}
      try:
          message_id = lowercased["webhook-id"]
          timestamp = lowercased["webhook-timestamp"]
          signatures = lowercased["webhook-signature"]
      except KeyError:
          return False  # unsigned request: not from Anthropic

      try:
          signed_at = int(timestamp)
      except ValueError:
          return False
      if abs(time.time() - signed_at) > TOLERANCE_SECONDS:
          return False  # replayed, or the clocks disagree

      try:
          key = base64.b64decode(secret.removeprefix("whsec_"), validate=True)
      except ValueError:
          return False  # misconfigured secret: reject rather than crash
      if not key:
          return False  # empty key: anyone could forge a signature

      payload = f"{message_id}.{timestamp}.".encode() + body
      expected = b"v1," + base64.b64encode(
          hmac.new(key, payload, hashlib.sha256).digest()
      )

      # Compare bytes: compare_digest on str raises on non-ASCII input.
      return any(
          hmac.compare_digest(expected, candidate.encode())
          for candidate in signatures.split()
      )
  ```

  ```typescript TypeScript
  import { createHmac, timingSafeEqual } from "node:crypto";
  import type { IncomingHttpHeaders } from "node:http";

  const TOLERANCE_SECONDS = 300;

  /**
   * Returns true if the body was signed by Anthropic for this organization.
   *
   * Node lowercases incoming header names, matching how Anthropic sends
   * them, so look them up in lowercase.
   */
  export function verify(secret: string, headers: IncomingHttpHeaders, body: Buffer): boolean {
    const messageId = headers["webhook-id"];
    const timestamp = headers["webhook-timestamp"];
    const signatures = headers["webhook-signature"];
    if (
      typeof messageId !== "string" ||
      typeof timestamp !== "string" ||
      typeof signatures !== "string"
    ) {
      return false; // unsigned request: not from Anthropic
    }

    const signedAt = Number(timestamp);
    if (
      !Number.isFinite(signedAt) ||
      Math.abs(Date.now() / 1000 - signedAt) > TOLERANCE_SECONDS
    ) {
      return false; // replayed, or the clocks disagree
    }

    const key = Buffer.from(secret.replace(/^whsec_/, ""), "base64");
    if (key.length === 0) {
      return false; // empty key: anyone could forge a signature
    }

    const payload = Buffer.concat([Buffer.from(`${messageId}.${timestamp}.`), body]);
    const expected = Buffer.from(
      "v1," + createHmac("sha256", key).update(payload).digest("base64")
    );

    return signatures.split(" ").some((candidate) => {
      const candidateBytes = Buffer.from(candidate);
      return (
        candidateBytes.length === expected.length && timingSafeEqual(candidateBytes, expected)
      );
    });
  }
  ```

  ```csharp C#
  using System.Security.Cryptography;
  using System.Text;

  static class InferenceHooks
  {
      private const int ToleranceSeconds = 300;

      /// <summary>
      /// Returns true if the body was signed by Anthropic for this organization.
      /// Anthropic sends header names in lowercase, but proxies are free to
      /// re-case them, so match them case-insensitively.
      /// </summary>
      public static bool Verify(string secret, IReadOnlyDictionary<string, string> headers, byte[] body)
      {
          // TryAdd keeps the first value if a proxy delivered case-duplicate
          // names; the copying constructor would throw on them instead.
          var lookup = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
          foreach (var (name, value) in headers)
          {
              lookup.TryAdd(name, value);
          }

          if (!lookup.TryGetValue("webhook-id", out var messageId) ||
              !lookup.TryGetValue("webhook-timestamp", out var timestamp) ||
              !lookup.TryGetValue("webhook-signature", out var signatures))
          {
              return false; // unsigned request: not from Anthropic
          }

          if (!long.TryParse(timestamp, out var signedAt) ||
              Math.Abs(DateTimeOffset.UtcNow.ToUnixTimeSeconds() - signedAt) > ToleranceSeconds)
          {
              return false; // replayed, or the clocks disagree
          }

          // Standard base64 alphabet: a URL-safe decoder derives the wrong key bytes.
          var encodedKey = secret.StartsWith("whsec_") ? secret["whsec_".Length..] : secret;
          byte[] key;
          try
          {
              key = Convert.FromBase64String(encodedKey);
          }
          catch (FormatException)
          {
              return false; // misconfigured secret: reject rather than crash
          }
          if (key.Length == 0)
          {
              return false; // empty key: anyone could forge a signature
          }

          byte[] payload = [.. Encoding.UTF8.GetBytes($"{messageId}.{timestamp}."), .. body];
          var expected = Encoding.UTF8.GetBytes(
              "v1," + Convert.ToBase64String(HMACSHA256.HashData(key, payload)));

          // FixedTimeEquals is constant-time and returns false on a length mismatch.
          return signatures.Split(' ', StringSplitOptions.RemoveEmptyEntries).Any(candidate =>
              CryptographicOperations.FixedTimeEquals(Encoding.UTF8.GetBytes(candidate), expected));
      }
  }
  ```

  ```go Go
  package hooks

  import (
  	"crypto/hmac"
  	"crypto/sha256"
  	"encoding/base64"
  	"net/http"
  	"strconv"
  	"strings"
  	"time"
  )

  const toleranceSeconds = 300

  // verify reports whether body was signed by Anthropic for this organization.
  // net/http canonicalizes header names on lookup, so re-cased names still match.
  func verify(secret string, header http.Header, body []byte) bool {
  	messageID := header.Get("webhook-id")
  	timestamp := header.Get("webhook-timestamp")
  	signatures := header.Get("webhook-signature")
  	if messageID == "" || timestamp == "" || signatures == "" {
  		return false // unsigned request: not from Anthropic
  	}

  	signedAt, err := strconv.ParseInt(timestamp, 10, 64)
  	if err != nil {
  		return false
  	}
  	age := time.Now().Unix() - signedAt
  	if age > toleranceSeconds || age < -toleranceSeconds {
  		return false // replayed, or the clocks disagree
  	}

  	// Standard base64 alphabet: a URL-safe decoder derives the wrong key bytes.
  	key, err := base64.StdEncoding.DecodeString(strings.TrimPrefix(secret, "whsec_"))
  	if err != nil {
  		return false
  	}
  	if len(key) == 0 {
  		return false // empty key: anyone could forge a signature
  	}

  	mac := hmac.New(sha256.New, key)
  	mac.Write([]byte(messageID + "." + timestamp + "."))
  	mac.Write(body)
  	expected := "v1," + base64.StdEncoding.EncodeToString(mac.Sum(nil))

  	for _, candidate := range strings.Fields(signatures) {
  		if hmac.Equal([]byte(candidate), []byte(expected)) { // constant-time
  			return true
  		}
  	}
  	return false
  }
  ```

  ```java Java
  import java.nio.charset.StandardCharsets;
  import java.security.GeneralSecurityException;
  import java.security.MessageDigest;
  import java.time.Instant;
  import java.util.Base64;
  import java.util.HashMap;
  import java.util.Locale;
  import java.util.Map;
  import javax.crypto.Mac;
  import javax.crypto.spec.SecretKeySpec;

  public final class InferenceHookVerifier {
      private static final long TOLERANCE_SECONDS = 300;

      /**
       * Returns true if the body was signed by Anthropic for this organization.
       *
       * <p>Anthropic sends header names in lowercase, but proxies are free to
       * re-case them, so normalize the lookup to lowercase.
       */
      public static boolean verify(String secret, Map<String, String> headers, byte[] body) {
          Map<String, String> lowercased = new HashMap<>();
          headers.forEach((name, value) -> lowercased.put(name.toLowerCase(Locale.ROOT), value));

          String messageId = lowercased.get("webhook-id");
          String timestamp = lowercased.get("webhook-timestamp");
          String signatures = lowercased.get("webhook-signature");
          if (messageId == null || timestamp == null || signatures == null) {
              return false; // unsigned request: not from Anthropic
          }

          long signedAt;
          try {
              signedAt = Long.parseLong(timestamp);
          } catch (NumberFormatException _) {
              return false;
          }
          if (Math.abs(Instant.now().getEpochSecond() - signedAt) > TOLERANCE_SECONDS) {
              return false; // replayed, or the clocks disagree
          }

          // Standard base64 alphabet: a URL-safe decoder derives the wrong key bytes.
          byte[] key;
          try {
              key = Base64.getDecoder().decode(
                  secret.startsWith("whsec_") ? secret.substring("whsec_".length()) : secret);
          } catch (IllegalArgumentException _) {
              return false; // misconfigured secret: reject rather than crash
          }

          byte[] expected;
          try {
              Mac mac = Mac.getInstance("HmacSHA256");
              mac.init(new SecretKeySpec(key, "HmacSHA256"));
              mac.update((messageId + "." + timestamp + ".").getBytes(StandardCharsets.UTF_8));
              expected = ("v1," + Base64.getEncoder().encodeToString(mac.doFinal(body)))
                  .getBytes(StandardCharsets.UTF_8);
          } catch (GeneralSecurityException impossible) {
              // Every JVM ships HmacSHA256, so this never fires at runtime.
              throw new IllegalStateException(impossible);
          }

          for (String candidate : signatures.split(" ")) {
              if (MessageDigest.isEqual(candidate.getBytes(StandardCharsets.UTF_8), expected)) {
                  return true; // MessageDigest.isEqual is constant-time
              }
          }
          return false;
      }
  }
  ```

  ```php PHP
  const TOLERANCE_SECONDS = 300;

  /**
   * Returns true if the body was signed by Anthropic for this organization.
   *
   * Anthropic sends header names in lowercase, but proxies are free to
   * re-case them, so normalize the lookup to lowercase.
   */
  function verify(string $secret, array $headers, string $body): bool
  {
      $lowercased = array_change_key_case($headers, CASE_LOWER);
      $messageId = $lowercased['webhook-id'] ?? null;
      $timestamp = $lowercased['webhook-timestamp'] ?? null;
      $signatures = $lowercased['webhook-signature'] ?? null;
      if ($messageId === null || $timestamp === null || $signatures === null) {
          return false; // unsigned request: not from Anthropic
      }

      $signedAt = filter_var($timestamp, FILTER_VALIDATE_INT);
      if ($signedAt === false || abs(time() - $signedAt) > TOLERANCE_SECONDS) {
          return false; // replayed, or the clocks disagree
      }

      // Standard base64 alphabet: a URL-safe decoder derives the wrong key bytes.
      $encodedKey = str_starts_with($secret, 'whsec_') ? substr($secret, strlen('whsec_')) : $secret;
      $key = base64_decode($encodedKey, strict: true);
      if ($key === false) {
          return false;
      }
      if ($key === '') {
          return false; // empty key: anyone could forge a signature
      }

      $payload = "{$messageId}.{$timestamp}." . $body;
      $expected = 'v1,' . base64_encode(hash_hmac('sha256', $payload, $key, binary: true));

      foreach (explode(' ', $signatures) as $candidate) {
          if (hash_equals($expected, $candidate)) { // constant-time
              return true;
          }
      }
      return false;
  }
  ```

  ```ruby Ruby
  # base64 is a bundled gem in Ruby 3.4: Bundler-managed apps add gem "base64".
  require "base64"
  require "openssl"

  TOLERANCE_SECONDS = 300

  # Returns true if the body was signed by Anthropic for this organization.
  #
  # Anthropic sends header names in lowercase, but proxies are free to
  # re-case them, so normalize the lookup to lowercase.
  def verify(secret, headers, body)
    lowercased = headers.transform_keys(&:downcase)
    message_id = lowercased["webhook-id"]
    timestamp = lowercased["webhook-timestamp"]
    signatures = lowercased["webhook-signature"]
    if message_id.nil? || timestamp.nil? || signatures.nil?
      return false # unsigned request: not from Anthropic
    end

    signed_at = Integer(timestamp, exception: false)
    if signed_at.nil? || (Time.now.to_i - signed_at).abs > TOLERANCE_SECONDS
      return false # replayed, or the clocks disagree
    end

    # Standard base64 alphabet: a URL-safe decoder derives the wrong key bytes.
    begin
      key = Base64.strict_decode64(secret.delete_prefix("whsec_"))
    rescue ArgumentError
      return false # misconfigured secret: reject rather than crash
    end
    return false if key.empty? # empty key: anyone could forge a signature

    # Feed the body separately so its encoding never has to match the prefix's.
    hmac = OpenSSL::HMAC.new(key, "SHA256")
    hmac.update("#{message_id}.#{timestamp}.")
    hmac.update(body)
    expected = "v1," + Base64.strict_encode64(hmac.digest)

    signatures.split(" ").any? do |candidate|
      # fixed_length_secure_compare raises on a length mismatch, so screen lengths first.
      candidate.bytesize == expected.bytesize &&
        OpenSSL.fixed_length_secure_compare(candidate, expected)
    end
  end
  ```

  ```rust Rust
  use std::time::{SystemTime, UNIX_EPOCH};

  use base64::prelude::*;
  use hmac::{Hmac, KeyInit, Mac};
  use http::HeaderMap;
  use sha2::Sha256;

  const TOLERANCE_SECONDS: u64 = 300;

  /// Returns true if the body was signed by Anthropic for this organization.
  fn verify(secret: &str, headers: &HeaderMap, body: &[u8]) -> bool {
      // HeaderMap looks names up case-insensitively.
      let header = |name| headers.get(name)?.to_str().ok();
      let (Some(message_id), Some(timestamp), Some(signatures)) = (
          header("webhook-id"),
          header("webhook-timestamp"),
          header("webhook-signature"),
      ) else {
          return false; // unsigned request: not from Anthropic
      };

      let now = SystemTime::now().duration_since(UNIX_EPOCH);
      let (Ok(now), Ok(signed_at)) = (now, timestamp.parse()) else {
          return false;
      };
      if now.as_secs().abs_diff(signed_at) > TOLERANCE_SECONDS {
          return false; // replayed, or the clocks disagree
      }

      let key = match BASE64_STANDARD.decode(secret.trim_prefix("whsec_")) {
          Ok(key) if !key.is_empty() => key,
          _ => return false, // misconfigured secret: reject rather than crash
      };

      let mac = Hmac::<Sha256>::new_from_slice(&key)
          .expect("HMAC takes a key of any length")
          .chain_update(format!("{message_id}.{timestamp}."))
          .chain_update(body);

      // verify_slice() compares in constant time.
      signatures
          .split_whitespace()
          .filter_map(|candidate| BASE64_STANDARD.decode(candidate.strip_prefix("v1,")?).ok())
          .any(|signature| mac.clone().verify_slice(&signature).is_ok())
  }
  ```
</CodeGroup>

## Operational semantics

### Timeout and retry

Your administrator sets a verdict timeout between 1 and 10,000ms (5,000ms by default). The budget covers the entire exchange: connection, TLS handshake, request, and response. The same timeout applies to tool call frames. File frames have a timeout of their own, **File verdict timeout (ms)**: also 1 to 10,000ms, with a default of 10,000ms. It covers sending the frame too, so a large frame on a slow link can time out.

Anthropic retries exactly once, after a 100ms delay, and only when the connection attempt fails. The retry shares the same timeout budget and carries the same `webhook-id` and the same signature. Once your AI security server has responded, the exchange is never retried.

### Webhook failures

Timeouts, non-200 statuses (redirects included), unparseable or oversized response bodies, and unreachable endpoints are all webhook failures. A webhook failure never becomes a deny; instead, your organization’s [failure handling](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration) setting determines whether the affected request or file is blocked or proceeds without inspection.

### Circuit breaker

Sustained webhook failures attributable to your AI security server trip a circuit breaker that stops enforcement: Anthropic stops contacting your server, and failure handling applies to every request.

Starting 3 minutes after the trip, Anthropic checks whether your server has recovered. At most about once per minute, it sends your server the same synthetic test prompt that **Test connection** sends (`source.application` is `config-test`). The prompt is signed like any other request and carries no user content. Respond to it normally. A valid verdict, allow or deny, resets the breaker and enforcement resumes; a webhook failure leaves the breaker tripped, and the checks continue. Answer that prompt even if your server handles only files. An Owner can turn **Enforce verdicts** back on at any time. Configuration changes by an Owner stop the automatic checks; see [Circuit breaker in Configure Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#circuit-breaker).

Prompt, tool call, and file frames share one circuit breaker, and failures on any of them count toward it. So, failed file frames can stop all checks, including the checks on prompts and tool calls. The test prompt from **Test connection** doesn’t count.

Each trip is recorded as an `inference_hooks_circuit_breaker_tripped` activity in the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed), one activity for each trip. While the breaker is tripped, no per-request Inference hooks activities are recorded, so the trip activity is the feed’s only record of the tripped window.

### Latency

Enforcement adds your AI security server’s round trip to the latency of every governed request in your organization. With **Validate tool calls** on, a response that produces a tool call frame also waits for its verdict, in shadow mode as well. With file checks on, each checked upload waits for its verdict too, in shadow mode as well. Keep the verdict fast, and load-test your server before rolling it out to a large organization.

### Source IP addresses

Requests to your AI security server originate from `160.79.104.0/21` or `153.61.216.0/21`, part of Anthropic’s published [outbound IP ranges](https://platform.claude.com/docs/en/api/ip-addresses#outbound-ip-addresses). Allowlist those blocks, not the inbound ranges on the same page, which don’t cover all of them. Allowlisting narrows your server’s exposure, but it is not a substitute for signature verification: the blocks carry Anthropic egress traffic beyond Inference hooks.

## Forward compatibility

The protocol grows without breaking correctly written servers. Your server must ignore:

* Unknown fields anywhere in a frame. A tool’s arguments in `input` aren’t protocol fields, so don’t skip them when you scan.
* Unknown keys in `metadata`.
* New `source.application` values.
* New `source.client` values. Treat them as `null`.
* New `actor.type` values. `actor` is a union discriminated on `type`, and `"user"` is the only kind sent today; a future kind guarantees only that `type` is present.
* Content blocks with an unrecognized `type`.
* A `sensitivity_labels` or `content` object with an unrecognized `type`. Treat the first as `not_checked` and the second as `not_sent`.
* A label with an unrecognized `type`. Only `type` is sure to be there.
* A `reason` value that you don’t recognize. Treat it as `null`.
* Messages with a `role` other than `user` or `assistant`, which a later revision may add.

Never reject a request because of an unrecognized block type or field; read the fields you know and skip the rest.

A frame of a new event type is an addition your server can’t handle by skipping a field: the request still needs a verdict. When the top-level `type` is a value you don’t recognize, return an allow verdict rather than an error status; an error response is a [webhook failure](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#webhook-failures), and sustained failures trip the [circuit breaker](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#circuit-breaker).

A server that allows unknown frames allows every file until you add rules for the file frame, so update it before an Owner turns on **Check files**.

## Design your integration

A production AI security server makes a few design choices beyond the wire protocol.

**Deduplicate on `webhook-id`.** The `webhook-id` header is unique for each delivery and equals the body’s `request_id`, and a connection-failure retry reuses it, so it works as an idempotency key. If you record verdicts, key the records on it.

**Record verdicts and join denials.** Store each verdict you return along with its `reference_id`. Every denial is recorded as an `inference_hooks_request_denied` compliance activity carrying the `reference_id` your server returned, so you can join denials in the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) to the matching records in your own system.

**Archive with an always-allow server.** To capture transcripts in real time without policing them, return `{"action": "allow"}` unconditionally and persist the frame after responding. This is a push-based alternative to polling the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api), and answering before you persist keeps your round trip out of the user’s critical path.

**Write `deny_reason` for the end user.** The text you return is what the user sees when their request is blocked, truncated at 500 characters. Tell them what to change, such as which kind of content to remove, rather than emitting a scanner code that only your team can interpret.

## Next steps

<CardGroup cols={2}>
  <Card title="Configure Inference hooks" href="https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration">
    Enable Inference hooks, connect and test your endpoint, and control enforcement, failure handling, and rollout.
  </Card>

  <Card title="Inference hooks overview" href="https://platform.claude.com/docs/en/manage-claude/inference-hooks">
    What Inference hooks are, how the verdict round trip works, and when to use them.
  </Card>
</CardGroup>
