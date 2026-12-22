---
title: Batches
url: https://platform.claude.com/docs/en/api/csharp/messages/batches
---

# Batches

## Create a Message Batch

`MessageBatch Messages.Batches.Create(parameters, cancellationToken = default)`

**POST** `/v1/messages/batches`

Send a batch of Message creation requests.

The Message Batches API can be used to process multiple Messages API requests at once. Once a Message Batch is created, it begins processing immediately. Batches can take up to 24 hours to complete.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=csharp)

### Parameters

- `BatchCreateParams parameters`

  - `required IReadOnlyList<Request> requests`

    List of requests for prompt completion. Each is an individual request to create a Message.

    minItems: 1, maxItems: 100000

    - `required string CustomID`

      Developer-provided ID created for each request in a Message Batch. Useful for matching results to requests, as results may be given out of request order.

      Must be unique for each request within the Message Batch.

      minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]{1,64}$

    - `required Params Params`

      Messages API creation parameters for the individual request.

      See the [Messages API reference](https://platform.claude.com/docs/en/api/messages?sdk_languages=csharp) for full documentation on available parameters.

      - `required long MaxTokens`

        The maximum number of tokens to generate before stopping.

        Note that our models may stop _before_ reaching this maximum. The limit applies to each call to the requested model. A request that uses server tools can call the model more than once, so `usage.output_tokens` can exceed `max_tokens`.

        Set to `0` to populate the [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=csharp#pre-warming-the-cache) without generating a response.

        Different models have different maximum values for this parameter.  See [models](https://platform.claude.com/docs/en/about-claude/models/overview?sdk_languages=csharp) for details.

        minimum: 0

      - `required IReadOnlyList<MessageParam> Messages`

        Input messages.

        Our models are trained to operate on alternating `user` and `assistant` conversational turns. When creating a new `Message`, you specify the prior conversational turns with the `messages` parameter, and the model then generates the next `Message` in the conversation. Consecutive `user` or `assistant` turns in your request will be combined into a single turn.

        Each input message must be an object with a `role` and `content`. You can specify a single `user`-role message, or you can include multiple `user` and `assistant` messages.

        If the final message uses the `assistant` role, the response content will continue immediately from the content in that message. This can be used to constrain part of the model's response. This is called prefill. On models that don't support prefill, creating a message that ends with a partial `assistant` response returns a 400 error. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp#prefill-not-supported).

        Example with a single `user` message:

        ```json
        [{"role": "user", "content": "Hello, Claude"}]
        ```

        Example with multiple conversational turns:

        ```json
        [
          {"role": "user", "content": "Hello there."},
          {"role": "assistant", "content": "Hi, I'm Claude. How can I help you?"},
          {"role": "user", "content": "Can you explain LLMs in plain English?"},
        ]
        ```

        Example with a partially-filled response from Claude, for models that support prefill:

        ```json
        [
          {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
          {"role": "assistant", "content": "The best answer is ("},
        ]
        ```

        Each input message `content` may be either a single `string` or an array of content blocks, where each block has a specific `type`. Using a `string` for `content` is shorthand for an array of one content block of type `"text"`. The following input messages are equivalent:

        ```json
        {"role": "user", "content": "Hello, Claude"}
        ```

        ```json
        {"role": "user", "content": [{"type": "text", "text": "Hello, Claude"}]}
        ```

        See [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages?sdk_languages=csharp).

        Note that if you want to include a [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=csharp#give-claude-a-role), you can use the top-level `system` parameter.

        There is a limit of 100,000 messages in a single request.

        - `class UserMessageParam`

          - `required MessageContentParam Content`

            - `string`

            - `IReadOnlyList<ContentBlockParam>`

              - `class TextBlockParam`

                - `JsonElement Type = "text"`

                - `required string Text`

                  minLength: 1

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                  - `JsonElement Type = "ephemeral"`

                  - `Ttl Ttl`

                    The time-to-live for the cache control breakpoint.

                    This may be one the following values:

                    - `5m`: 5 minutes
                    - `1h`: 1 hour

                    Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=csharp) for details.

                    - `Ttl5m("5m")`

                    - `Ttl1h("1h")`

                - `IReadOnlyList<TextCitationParam>? Citations`

                  - `class CitationCharLocationParam`

                    - `JsonElement Type = "char_location"`

                    - `required string CitedText`

                    - `required long DocumentIndex`

                      minimum: 0

                    - `required string? DocumentTitle`

                      minLength: 1, maxLength: 500

                    - `required long EndCharIndex`

                    - `required long StartCharIndex`

                      minimum: 0

                  - `class CitationPageLocationParam`

                    - `JsonElement Type = "page_location"`

                    - `required string CitedText`

                    - `required long DocumentIndex`

                      minimum: 0

                    - `required string? DocumentTitle`

                      minLength: 1, maxLength: 500

                    - `required long EndPageNumber`

                    - `required long StartPageNumber`

                      minimum: 1

                  - `class CitationContentBlockLocationParam`

                    - `JsonElement Type = "content_block_location"`

                    - `required string CitedText`

                      The full text of the cited block range, concatenated.

                      Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                    - `required long DocumentIndex`

                      minimum: 0

                    - `required string? DocumentTitle`

                      minLength: 1, maxLength: 500

                    - `required long EndBlockIndex`

                      Exclusive 0-based end index of the cited block range in the source's `content` array.

                      Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                    - `required long StartBlockIndex`

                      0-based index of the first cited block in the source's `content` array.

                      minimum: 0

                  - `class CitationWebSearchResultLocationParam`

                    - `JsonElement Type = "web_search_result_location"`

                    - `required string CitedText`

                    - `required string EncryptedIndex`

                    - `required string? Title`

                      minLength: 1, maxLength: 512

                    - `required string Url`

                      minLength: 1

                  - `class CitationSearchResultLocationParam`

                    - `JsonElement Type = "search_result_location"`

                    - `required string CitedText`

                      The full text of the cited block range, concatenated.

                      Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                    - `required long EndBlockIndex`

                      Exclusive 0-based end index of the cited block range in the source's `content` array.

                      Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                    - `required long SearchResultIndex`

                      0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                      Counted separately from `document_index`; server-side web search results are not included in this count.

                      minimum: 0

                    - `required string Source`

                    - `required long StartBlockIndex`

                      0-based index of the first cited block in the source's `content` array.

                      minimum: 0

                    - `required string? Title`

              - `class ImageBlockParam`

                - `JsonElement Type = "image"`

                - `required ImageBlockParamSource Source`

                  - `class Base64ImageSource`

                    - `JsonElement Type = "base64"`

                    - `required string Data`

                      format: byte

                    - `required MediaType MediaType`

                      - `ImageJpeg("image/jpeg")`

                      - `ImagePng("image/png")`

                      - `ImageGif("image/gif")`

                      - `ImageWebP("image/webp")`

                  - `class UrlImageSource`

                    - `JsonElement Type = "url"`

                    - `required string Url`

                  - `class FileImageSource`

                    - `JsonElement Type = "file"`

                    - `required string FileID`

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `ImageTransformationsParam? Transformations`

                  Configures the transformations the server applies to this image before the model observes it. Each key names a condition the server transforms images for; its value selects the transformation applied. Omitted keys keep their default behavior, and an empty object is equivalent to omitting the field.

                  - `OversizedImage OversizedImage`

                    What the server does when this image exceeds the model's maximum image size. `"downsize"` (the default) scales the image down to fit, which changes the dimensions the model observes without telling you. `"error"` instead rejects the request with a 400 error naming the image's dimensions and the largest dimensions that fit, so you can scale the image deliberately — your image is never silently scaled down.

                    - `Downsize("downsize")`

                    - `Error("error")`

              - `class DocumentBlockParam`

                - `JsonElement Type = "document"`

                - `required DocumentBlockParamSource Source`

                  - `class Base64PdfSource`

                    - `JsonElement Type = "base64"`

                    - `required string Data`

                      format: byte

                    - `JsonElement MediaType = "application/pdf"`

                  - `class PlainTextSource`

                    - `JsonElement Type = "text"`

                    - `required string Data`

                    - `JsonElement MediaType = "text/plain"`

                  - `class ContentBlockSource`

                    - `JsonElement Type = "content"`

                    - `required ContentBlockSourceContent Content`

                      - `string`

                      - `IReadOnlyList<MessageContentBlockSourceContent>`

                        - `class TextBlockParam`

                        - `class ImageBlockParam`

                  - `class UrlPdfSource`

                    - `JsonElement Type = "url"`

                    - `required string Url`

                  - `class FileDocumentSource`

                    - `JsonElement Type = "file"`

                    - `required string FileID`

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `CitationsConfigParam? Citations`

                  - `bool Enabled`

                - `string? Context`

                  minLength: 1

                - `string? Title`

                  minLength: 1, maxLength: 500

              - `class SearchResultBlockParam`

                - `JsonElement Type = "search_result"`

                - `required IReadOnlyList<TextBlockParam> Content`

                  - `JsonElement Type = "text"`

                  - `required string Text`

                    minLength: 1

                  - `CacheControlEphemeral? CacheControl`

                    Create a cache control breakpoint at this content block.

                  - `IReadOnlyList<TextCitationParam>? Citations`

                - `required string Source`

                - `required string Title`

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `CitationsConfigParam Citations`

              - `class ThinkingBlockParam`

                - `JsonElement Type = "thinking"`

                - `required string Signature`

                  The `signature` value of this thinking block, exactly as returned by the API in a previous response. Used to verify that the block was generated by Claude.

                  Thinking blocks must be passed back unmodified and in their original order; a modified block results in a 400 `invalid_request_error`.

                - `required string Thinking`

                  The `thinking` text of this block as returned by the API.

              - `class RedactedThinkingBlockParam`

                - `JsonElement Type = "redacted_thinking"`

                - `required string Data`

                  The `data` value of this redacted thinking block, exactly as returned by the API in a previous response. Opaque and encrypted; pass it back unchanged.

              - `class ToolUseBlockParam`

                - `JsonElement Type = "tool_use"`

                - `required string ID`

                  pattern: ^[a-zA-Z0-9_-]+$

                - `required IReadOnlyDictionary<string, JsonElement> Input`

                - `required string Name`

                  minLength: 1, maxLength: 200

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `ToolUseBlockParamCaller Caller`

                  - `class DirectCaller`

                    Tool invocation directly from the model.

                    - `JsonElement Type = "direct"`

                  - `class ServerToolCaller`

                    Tool invocation generated by a server-side tool.

                    - `JsonElement Type = "code_execution_20250825"`

                    - `required string ToolID`

                      pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                  - `class ServerToolCaller20260120`

                    - `JsonElement Type = "code_execution_20260120"`

                    - `required string ToolID`

                      pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `string? ToolsetName`

                  For a toolset member tool_use, the toolset family this member belongs to.

                  minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

              - `class ToolResultBlockParam`

                - `JsonElement Type = "tool_result"`

                - `required string ToolUseID`

                  pattern: ^[a-zA-Z0-9_-]+$

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `ToolResultBlockParamContent Content`

                  - `string`

                  - `IReadOnlyList<Block>`

                    - `class TextBlockParam`

                    - `class ImageBlockParam`

                    - `class SearchResultBlockParam`

                    - `class DocumentBlockParam`

                    - `class ToolReferenceBlockParam`

                      Tool reference block that can be included in tool_result content.

                      - `JsonElement Type = "tool_reference"`

                      - `required string ToolName`

                        minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                      - `CacheControlEphemeral? CacheControl`

                        Create a cache control breakpoint at this content block.

                    - `class BrowserStateBlockParam`

                      The caller's browser state after a browser toolset member call —
                      the full inventory of open tabs, which tab is active, and any side
                      effects (tabs opened, download state changes) the call produced.

                      At most one per `tool_result`, only on a non-error result answering a
                      browser toolset member `tool_use`. The server renders the
                      model-visible text from it; the model never sees the raw fields.

                      - `JsonElement Type = "browser_state"`

                      - `required IReadOnlyList<BrowserStateTabEntry> Tabs`

                        All tabs open in the browser after this call — the full inventory, not a delta. May be empty. Whenever non-empty, exactly one entry carries `active: true`.

                        maxItems: 100

                        - `required string TabID`

                          The caller-assigned identifier for this tab, unique within the inventory.

                          minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `required string Title`

                          The title of the page the tab is showing. May be empty.

                          maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `required string Url`

                          The URL of the page the tab is showing. May be empty.

                          maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `bool Active`

                          Whether this tab is the active tab after this call. Whenever `tabs` is non-empty, exactly one entry is marked `active: true`.

                      - `CacheControlEphemeral? CacheControl`

                        Create a cache control breakpoint at this content block.

                      - `IReadOnlyList<BrowserStateChange>? StateChanges`

                        Tabs opened and download state changes during this call. "Nothing to report" is expressed by omitting the field, never by an empty list.

                        minItems: 1, maxItems: 200

                        - `class BrowserStateChangeTabOpened`

                          A tab this call's execution opened that remains open at its end —
                          the creation delta of the `tabs` inventory, not an event log.

                          Carries only the `tab_id`; the tab's `title` and `url` live on its
                          `tabs` entry, which must include the same `tab_id`. A tab opened
                          during a failed call gets no deferred `tab_opened`; it simply appears
                          in the next result's `tabs` inventory.

                          - `JsonElement Type = "tab_opened"`

                          - `required string TabID`

                            The `tab_id` of the opened tab, present in `tabs`.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `class BrowserStateChangeDownloadStarted`

                          A file download that started during this call.

                          - `JsonElement Type = "download_started"`

                          - `required string DownloadID`

                            The caller-assigned identifier for this download, stable across the state changes reporting it.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `required string Url`

                            The final post-redirect URL the download was served from.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                        - `class BrowserStateChangeDownloadCompleted`

                          A file download that finished during this call, reported with the
                          same `download_id` as its `download_started` — or without a prior
                          `download_started`, when the download finished during the call that
                          started it (at most one state change per `download_id` per result).

                          - `JsonElement Type = "download_completed"`

                          - `required string DownloadID`

                            The caller-assigned identifier for this download, stable across the state changes reporting it.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `required string Url`

                            The final post-redirect URL the download was served from.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `string? Path`

                            Where the executor saved the file, on the executor's filesystem. Only included when another tool in the same environment can read the file at that path.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `long? SizeBytes`

                            The completed download's size.

                            minimum: 0

                        - `class BrowserStateChangeDownloadFailed`

                          A file download that failed — or was cancelled — during this call.

                          - `JsonElement Type = "download_failed"`

                          - `required string DownloadID`

                            The caller-assigned identifier for this download, stable across the state changes reporting it.

                            minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `required string Url`

                            The final post-redirect URL the download was served from.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                          - `string? Error`

                            The failure or cancellation detail, when known.

                            maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                - `bool IsError`

                - `ToolResultBlockParamStatus Status`

                  The state of the tool call after this result. `running` keeps the call open, so that later `user` messages can send more results for it. `running` works only for a call to a custom tool that the request defines, and only when the model made that call directly, not from code execution. The request must then declare the `wait_20261101` tool. `completed` and `failed` end the call, and `failed` means the same as `is_error: true`. `status` and `is_error` cannot be sent together. Without `status`, the call ends as `failed` if `is_error` is true, and as `completed` otherwise.

                  - `Running("running")`

                  - `Completed("completed")`

                  - `Failed("failed")`

                - `string? ToolsetName`

                  For a toolset member tool_result, the toolset family of the paired tool_use.

                  minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

              - `class ServerToolUseBlockParam`

                - `JsonElement Type = "server_tool_use"`

                - `required string ID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `required IReadOnlyDictionary<string, JsonElement> Input`

                - `required ServerToolUseBlockParamName Name`

                  - `WebSearch("web_search")`

                  - `WebFetch("web_fetch")`

                  - `CodeExecution("code_execution")`

                  - `BashCodeExecution("bash_code_execution")`

                  - `TextEditorCodeExecution("text_editor_code_execution")`

                  - `ToolSearchToolRegex("tool_search_tool_regex")`

                  - `ToolSearchToolBm25("tool_search_tool_bm25")`

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `ServerToolUseBlockParamCaller Caller`

                  - `class DirectCaller`

                    Tool invocation directly from the model.

                  - `class ServerToolCaller`

                    Tool invocation generated by a server-side tool.

                  - `class ServerToolCaller20260120`

              - `class WebSearchToolResultBlockParam`

                - `JsonElement Type = "web_search_tool_result"`

                - `required WebSearchToolResultBlockParamContent Content`

                  - `IReadOnlyList<WebSearchResultBlockParam>`

                    - `JsonElement Type = "web_search_result"`

                    - `required string EncryptedContent`

                    - `required string Title`

                    - `required string Url`

                    - `string? PageAge`

                  - `class WebSearchToolRequestError`

                    - `JsonElement Type = "web_search_tool_result_error"`

                    - `required WebSearchToolResultErrorCode ErrorCode`

                      - `InvalidToolInput("invalid_tool_input")`

                      - `Unavailable("unavailable")`

                      - `MaxUsesExceeded("max_uses_exceeded")`

                      - `TooManyRequests("too_many_requests")`

                      - `QueryTooLong("query_too_long")`

                      - `RequestTooLarge("request_too_large")`

                - `required string ToolUseID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `WebSearchToolResultBlockParamCaller Caller`

                  - `class DirectCaller`

                    Tool invocation directly from the model.

                  - `class ServerToolCaller`

                    Tool invocation generated by a server-side tool.

                  - `class ServerToolCaller20260120`

              - `class WebFetchToolResultBlockParam`

                - `JsonElement Type = "web_fetch_tool_result"`

                - `required WebFetchToolResultBlockParamContent Content`

                  - `class WebFetchToolResultErrorBlockParam`

                    - `JsonElement Type = "web_fetch_tool_result_error"`

                    - `required WebFetchToolResultErrorCode ErrorCode`

                      - `InvalidToolInput("invalid_tool_input")`

                      - `UrlTooLong("url_too_long")`

                      - `UrlNotAllowed("url_not_allowed")`

                      - `UrlNotInPriorContext("url_not_in_prior_context")`

                      - `UrlNotAccessible("url_not_accessible")`

                      - `UnsupportedContentType("unsupported_content_type")`

                      - `TooManyRequests("too_many_requests")`

                      - `MaxUsesExceeded("max_uses_exceeded")`

                      - `Unavailable("unavailable")`

                      - `ContentTooLarge("content_too_large")`

                  - `class WebFetchBlockParam`

                    - `JsonElement Type = "web_fetch_result"`

                    - `required DocumentBlockParam Content`

                    - `required string Url`

                      Fetched content URL

                    - `string? RetrievedAt`

                      ISO 8601 timestamp when the content was retrieved

                - `required string ToolUseID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

                - `WebFetchToolResultBlockParamCaller Caller`

                  - `class DirectCaller`

                    Tool invocation directly from the model.

                  - `class ServerToolCaller`

                    Tool invocation generated by a server-side tool.

                  - `class ServerToolCaller20260120`

              - `class CodeExecutionToolResultBlockParam`

                - `JsonElement Type = "code_execution_tool_result"`

                - `required CodeExecutionToolResultBlockParamContent Content`

                  - `class CodeExecutionToolResultErrorParam`

                    - `JsonElement Type = "code_execution_tool_result_error"`

                    - `required CodeExecutionToolResultErrorCode ErrorCode`

                      - `InvalidToolInput("invalid_tool_input")`

                      - `Unavailable("unavailable")`

                      - `TooManyRequests("too_many_requests")`

                      - `ExecutionTimeExceeded("execution_time_exceeded")`

                  - `class CodeExecutionResultBlockParam`

                    - `JsonElement Type = "code_execution_result"`

                    - `required IReadOnlyList<CodeExecutionOutputBlockParam> Content`

                      - `JsonElement Type = "code_execution_output"`

                      - `required string FileID`

                    - `required long ReturnCode`

                    - `required string Stderr`

                    - `required string Stdout`

                  - `class EncryptedCodeExecutionResultBlockParam`

                    The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form, sent back in a later request.

                    - `JsonElement Type = "encrypted_code_execution_result"`

                    - `required IReadOnlyList<CodeExecutionOutputBlockParam> Content`

                      - `JsonElement Type = "code_execution_output"`

                      - `required string FileID`

                    - `required string EncryptedStdout`

                    - `required long ReturnCode`

                    - `required string Stderr`

                - `required string ToolUseID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

              - `class BashCodeExecutionToolResultBlockParam`

                - `JsonElement Type = "bash_code_execution_tool_result"`

                - `required BashCodeExecutionToolResultBlockParamContent Content`

                  - `class BashCodeExecutionToolResultErrorParam`

                    - `JsonElement Type = "bash_code_execution_tool_result_error"`

                    - `required BashCodeExecutionToolResultErrorCode ErrorCode`

                      - `InvalidToolInput("invalid_tool_input")`

                      - `Unavailable("unavailable")`

                      - `TooManyRequests("too_many_requests")`

                      - `ExecutionTimeExceeded("execution_time_exceeded")`

                      - `OutputFileTooLarge("output_file_too_large")`

                  - `class BashCodeExecutionResultBlockParam`

                    - `JsonElement Type = "bash_code_execution_result"`

                    - `required IReadOnlyList<BashCodeExecutionOutputBlockParam> Content`

                      - `JsonElement Type = "bash_code_execution_output"`

                      - `required string FileID`

                    - `required long ReturnCode`

                    - `required string Stderr`

                    - `required string Stdout`

                - `required string ToolUseID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

              - `class TextEditorCodeExecutionToolResultBlockParam`

                - `JsonElement Type = "text_editor_code_execution_tool_result"`

                - `required TextEditorCodeExecutionToolResultBlockParamContent Content`

                  - `class TextEditorCodeExecutionToolResultErrorParam`

                    - `JsonElement Type = "text_editor_code_execution_tool_result_error"`

                    - `required TextEditorCodeExecutionToolResultErrorCode ErrorCode`

                      - `InvalidToolInput("invalid_tool_input")`

                      - `Unavailable("unavailable")`

                      - `TooManyRequests("too_many_requests")`

                      - `ExecutionTimeExceeded("execution_time_exceeded")`

                      - `FileNotFound("file_not_found")`

                    - `string? ErrorMessage`

                  - `class TextEditorCodeExecutionViewResultBlockParam`

                    - `JsonElement Type = "text_editor_code_execution_view_result"`

                    - `required string Content`

                    - `required TextEditorCodeExecutionViewResultBlockParamFileType FileType`

                      - `Text("text")`

                      - `Image("image")`

                      - `Pdf("pdf")`

                    - `long? NumLines`

                    - `long? StartLine`

                    - `long? TotalLines`

                  - `class TextEditorCodeExecutionCreateResultBlockParam`

                    - `JsonElement Type = "text_editor_code_execution_create_result"`

                    - `required bool IsFileUpdate`

                  - `class TextEditorCodeExecutionStrReplaceResultBlockParam`

                    - `JsonElement Type = "text_editor_code_execution_str_replace_result"`

                    - `IReadOnlyList<string>? Lines`

                    - `long? NewLines`

                    - `long? NewStart`

                    - `long? OldLines`

                    - `long? OldStart`

                - `required string ToolUseID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

              - `class ToolSearchToolResultBlockParam`

                - `JsonElement Type = "tool_search_tool_result"`

                - `required ToolSearchToolResultBlockParamContent Content`

                  - `class ToolSearchToolResultErrorParam`

                    - `JsonElement Type = "tool_search_tool_result_error"`

                    - `required ToolSearchToolResultErrorCode ErrorCode`

                      - `InvalidToolInput("invalid_tool_input")`

                      - `Unavailable("unavailable")`

                      - `TooManyRequests("too_many_requests")`

                      - `ExecutionTimeExceeded("execution_time_exceeded")`

                    - `string? ErrorMessage`

                  - `class ToolSearchToolSearchResultBlockParam`

                    - `JsonElement Type = "tool_search_tool_search_result"`

                    - `required IReadOnlyList<ToolReferenceBlockParam> ToolReferences`

                      - `JsonElement Type = "tool_reference"`

                      - `required string ToolName`

                        minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                      - `CacheControlEphemeral? CacheControl`

                        Create a cache control breakpoint at this content block.

                - `required string ToolUseID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

              - `class ContainerUploadBlockParam`

                A content block that represents a file to be uploaded to the container
                Files uploaded via this block will be available in the container's input directory.

                - `JsonElement Type = "container_upload"`

                - `required string FileID`

                - `CacheControlEphemeral? CacheControl`

                  Create a cache control breakpoint at this content block.

          - `JsonElement Role = "user"`

        - `class AssistantMessageParam`

          - `required MessageContentParam Content`

          - `JsonElement Role = "assistant"`

        - `class SystemMessageParam`

          - `required SystemMessageParamContent Content`

            - `string`

            - `IReadOnlyList<TextBlockParam>`

              - `JsonElement Type = "text"`

              - `required string Text`

                minLength: 1

              - `CacheControlEphemeral? CacheControl`

                Create a cache control breakpoint at this content block.

              - `IReadOnlyList<TextCitationParam>? Citations`

          - `JsonElement Role = "system"`

      - `required Model Model`

        The model that will complete your prompt.

        See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `ClaudeOpus5_6("claude-opus-5-6")`

          Powerful intelligence for coding, knowledge work, and long-running agents

        - `ClaudeSonnet5_6("claude-sonnet-5-6")`

          Efficient model for coding and agents

        - `ClaudeFable5_2("claude-fable-5-2")`

          Built for the most ambitious work in coding, enterprise workflows, and the sciences

        - `ClaudeMythos5_2("claude-mythos-5-2")`

          Built for the most demanding cybersecurity and life sciences research, available through verification programs

        - `ClaudeHaiku5_5("claude-haiku-5-5")`

          Fastest model for high-volume, real-time tasks

        - `ClaudeSonnet5_5("claude-sonnet-5-5")`

          Efficient model for coding and agents

        - `ClaudeFable5_1("claude-fable-5-1")`

          Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

        - `ClaudeOpus5_5("claude-opus-5-5")`

          Powerful intelligence for coding, knowledge work, and long-running agents

        - `ClaudeMythos5_1("claude-mythos-5-1")`

          Our most capable model for cybersecurity and biology research, available through trusted access programs

        - `ClaudeSonnet5("claude-sonnet-5")`

          Efficient model for coding and agents

        - `ClaudeFable5("claude-fable-5")`

          Next generation of intelligence for the hardest knowledge work and coding problems

        - `ClaudeMythos5("claude-mythos-5")`

          Most capable model for cybersecurity and biology research

        - `ClaudeOpus5("claude-opus-5")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_8("claude-opus-4-8")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_7("claude-opus-4-7")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_6("claude-opus-4-6")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeSonnet4_6("claude-sonnet-4-6")`

          Best combination of speed and intelligence

        - `ClaudeHaiku4_5("claude-haiku-4-5")`

        - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

        - `ClaudeOpus4_5("claude-opus-4-5")`

          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

          Powerful intelligence for long-running agents and coding

      - `CacheControlEphemeral? CacheControl`

        Top-level cache control automatically applies a cache_control marker to the last cacheable block in the request.

      - `MessageCreateParamsContainer? Container`

        Container identifier for reuse across requests.

        - `class ContainerParams`

          Container parameters with skills to be loaded.

          - `string? ID`

            Container id

          - `IReadOnlyList<SkillParams>? Skills`

            List of skills to load in the container

            maxItems: 20

            - `required SkillParamsType Type`

              Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

              - `Anthropic("anthropic")`

              - `Custom("custom")`

            - `required string SkillID`

              Skill ID

              minLength: 1, maxLength: 64

            - `string Version`

              Skill version or 'latest' for most recent version

              minLength: 1, maxLength: 64

        - `string`

      - `DiagnosticsParam? Diagnostics`

        Request-level diagnostics. Supply `previous_message_id` to have the response include `diagnostics.cache_miss_reason` explaining any prompt-cache divergence from that prior request.

        - `string? PreviousMessageID`

          The `id` (`msg_...`) from this client's previous /v1/messages response. The server compares that request's prompt fingerprint against this one and returns `diagnostics.cache_miss_reason` when the prompt-cache prefix could not be reused. Pass `null` on the first turn to opt in without a prior message to compare.

          maxLength: 256

      - `string? InferenceGeo`

        Specifies the geographic region for inference processing. If not specified, the workspace's `default_inference_geo` is used.

      - `Metadata Metadata`

        An object describing metadata about the request.

        - `string? UserID`

          An external identifier for the user who is associated with the request.

          This should be a uuid, hash value, or other opaque identifier. Anthropic may use this id to help detect abuse. Do not include any identifying information such as name, email address, or phone number.

          maxLength: 512

      - `OutputConfig OutputConfig`

        Configuration options for the model's output, such as the output format.

        - `Effort? Effort`

          How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer.

          Valid values are `low`, `medium`, `high`, `xhigh`, or `max`.

          - `Low("low")`

          - `Medium("medium")`

          - `High("high")`

          - `Xhigh("xhigh")`

          - `Max("max")`

        - `JsonOutputFormat? Format`

          A schema to specify Claude's output format in responses. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=csharp)

          - `JsonElement Type = "json_schema"`

          - `required IReadOnlyDictionary<string, JsonElement> Schema`

            The JSON schema of the format

      - `ServiceTier ServiceTier`

        Determines whether to use priority capacity (if available) or standard capacity for this request.

        Anthropic offers different levels of service for your API requests. See [service-tiers](https://platform.claude.com/docs/en/api/service-tiers?sdk_languages=csharp) for details.

        - `Auto("auto")`

        - `StandardOnly("standard_only")`

      - `Speed? Speed`

        The inference speed mode for this request. `"fast"` enables high output-tokens-per-second inference.

        Some models require the `fast-mode-2026-02-01` beta header when `speed` is `"fast"`. See [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode?sdk_languages=csharp) for which models.

        - `Standard("standard")`

        - `Fast("fast")`

      - `IReadOnlyList<string> StopSequences`

        Custom text sequences that will cause the model to stop generating.

        Our models will normally stop when they have naturally completed their turn, which will result in a response `stop_reason` of `"end_turn"`.

        If you want the model to stop generating when it encounters custom strings of text, you can use the `stop_sequences` parameter. If the model encounters one of the custom sequences, the response `stop_reason` value will be `"stop_sequence"` and the response `stop_sequence` value will contain the matched stop sequence.

      - `bool Stream`

        Whether to incrementally stream the response using server-sent events. When `true`, SDKs return a raw event stream.

        In the TypeScript, Python and Ruby SDKs, the recommended way to stream is `messages.stream()`. It sets `stream` for you and accumulates the events into the final message. See [Streaming with SDKs](https://platform.claude.com/docs/en/build-with-claude/streaming?sdk_languages=csharp#streaming-with-sdks) for an example in each language.

      - `ParamsSystem System`

        System prompt.

        A system prompt is a way of providing context and instructions to Claude, such as specifying a particular goal or role. See our [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=csharp#give-claude-a-role).

        - `string`

        - `IReadOnlyList<TextBlockParam>`

          - `JsonElement Type = "text"`

          - `required string Text`

            minLength: 1

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `IReadOnlyList<TextCitationParam>? Citations`

      - `ThinkingConfigParam Thinking`

        Configuration for Claude's thinking.

        With `{"type": "adaptive"}`, Claude decides when and how much to think. With `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of at least 1,024. Thinking tokens count toward your `max_tokens` limit.

        Which `type` values are accepted, and what happens when you omit `thinking`, depend on the model. See [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=csharp#configuring-thinking) for each model's behavior.

        - `class ThinkingConfigEnabled`

          - `JsonElement Type = "enabled"`

          - `required long BudgetTokens`

            Determines how many tokens Claude can use for its internal reasoning process. Larger budgets can enable more thorough analysis for complex problems, improving response quality.

            Must be ≥1024 and less than `max_tokens`.

            See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp) for details.

            minimum: 1024

          - `ThinkingConfigEnabledDisplay? Display`

            Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=csharp#controlling-thinking-display).

            - `Summarized("summarized")`

            - `Omitted("omitted")`

        - `class ThinkingConfigDisabled`

          - `JsonElement Type = "disabled"`

        - `class ThinkingConfigBetweenTools`

          - `JsonElement Type = "between_tools"`

        - `class ThinkingConfigAdaptive`

          - `JsonElement Type = "adaptive"`

          - `Display? Display`

            Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=csharp#controlling-thinking-display).

            - `Summarized("summarized")`

            - `Omitted("omitted")`

      - `ToolChoice ToolChoice`

        How the model should use the provided tools. The model can use a specific tool, any available tool, decide by itself, or not use tools at all.

        - `class ToolChoiceAuto`

          The model will automatically decide whether to use tools.

          - `JsonElement Type = "auto"`

          - `bool DisableParallelToolUse`

            Whether to disable parallel tool use.

            Defaults to `false`. If set to `true`, the model will output at most one tool use.

        - `class ToolChoiceAny`

          The model will use any available tools.

          - `JsonElement Type = "any"`

          - `bool DisableParallelToolUse`

            Whether to disable parallel tool use.

            Defaults to `false`. If set to `true`, the model will output exactly one tool use.

        - `class ToolChoiceTool`

          The model will use the specified tool with `tool_choice.name`.

          - `JsonElement Type = "tool"`

          - `required string Name`

            The name of the tool to use.

          - `bool DisableParallelToolUse`

            Whether to disable parallel tool use.

            Defaults to `false`. If set to `true`, the model will output exactly one tool use.

        - `class ToolChoiceNone`

          The model will not be allowed to use tools.

          - `JsonElement Type = "none"`

      - `IReadOnlyList<ToolUnion> Tools`

        Definitions of tools that the model may use.

        If you include `tools` in your API request, the model may return `tool_use` content blocks that represent the model's use of those tools. You can then run those tools using the tool input generated by the model and then optionally return results back to the model using `tool_result` content blocks.

        There are two types of tools: **client tools** and **server tools**. The behavior described below applies to client tools. For [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools?sdk_languages=csharp), see their individual documentation as each has its own behavior (e.g., the [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool?sdk_languages=csharp)).

        Each tool definition includes:

        * `name`: Name of the tool.
        * `description`: Optional, but strongly-recommended description of the tool.
        * `input_schema`: [JSON schema](https://json-schema.org/draft/2020-12) for the tool `input` shape that the model will produce in `tool_use` output content blocks.

        For example, if you defined `tools` as:

        ```json
        [
          {
            "name": "get_stock_price",
            "description": "Get the current stock price for a given ticker symbol.",
            "input_schema": {
              "type": "object",
              "properties": {
                "ticker": {
                  "type": "string",
                  "description": "The stock ticker symbol, e.g. AAPL for Apple Inc."
                }
              },
              "required": ["ticker"]
            }
          }
        ]
        ```

        And then asked the model "What's the S&P 500 at today?", the model might produce `tool_use` content blocks in the response like this:

        ```json
        [
          {
            "type": "tool_use",
            "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
            "name": "get_stock_price",
            "input": { "ticker": "^GSPC" }
          }
        ]
        ```

        You might then run your `get_stock_price` tool with `{"ticker": "^GSPC"}` as an input, and return the following back to the model in a subsequent `user` message:

        ```json
        [
          {
            "type": "tool_result",
            "tool_use_id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
            "content": "259.75 USD"
          }
        ]
        ```

        Tools can be used for workflows that include running client-side tools and functions, or more generally whenever you want the model to produce a particular JSON structure of output.

        See our [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview?sdk_languages=csharp) for more details.

        - `class Tool`

          - `Type? Type`

          - `required InputSchema InputSchema`

            [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

            This defines the shape of the `input` that your tool accepts and that the model will produce.

            - `JsonElement Type = "object"`

            - `IReadOnlyDictionary<string, JsonElement>? Properties`

            - `IReadOnlyList<string>? Required`

          - `required string Name`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

            minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

          - `IReadOnlyList<ToolAllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `string Description`

            Description of what this tool does.

            Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

          - `bool? EagerInputStreaming`

            Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

          - `IReadOnlyList<IReadOnlyDictionary<string, JsonElement>> InputExamples`

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class ToolBash20250124`

          - `JsonElement Type = "bash_20250124"`

          - `JsonElement Name = "bash"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<ToolBash20250124AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `IReadOnlyList<IReadOnlyDictionary<string, JsonElement>> InputExamples`

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class CodeExecutionTool20250522`

          - `JsonElement Type = "code_execution_20250522"`

          - `JsonElement Name = "code_execution"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class CodeExecutionTool20250825`

          - `JsonElement Type = "code_execution_20250825"`

          - `JsonElement Name = "code_execution"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<CodeExecutionTool20250825AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class CodeExecutionTool20260120`

          A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

          REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

          See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=csharp#tool-versions) to learn what each tool version adds.

          - `JsonElement Type = "code_execution_20260120"`

          - `JsonElement Name = "code_execution"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<CodeExecutionTool20260120AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class CodeExecutionTool20260521`

          Code execution tool with REPL state persistence.

          - `JsonElement Type = "code_execution_20260521"`

          - `JsonElement Name = "code_execution"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<CodeExecutionTool20260521AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class BrowserToolset20260801`

          The browser toolset: a single `tools[]` entry (carrying no
          `name`) that declares the browser tool family. The model is served
          the family's tool with any members disabled via `configs` removed
          from its schema.

          - `JsonElement Type = "browser_toolset_20260801"`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `BrowserToolsetConfigs? Configs`

            Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

            - `BrowserTypeConfig? Type`

              `type`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserCloseTabConfig? CloseTab`

              `close_tab`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserDoubleClickConfig? DoubleClick`

              `double_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserFileUploadConfig? FileUpload`

              `file_upload`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserFindConfig? Find`

              `find`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserFormInputConfig? FormInput`

              `form_input`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserGetPageTextConfig? GetPageText`

              `get_page_text`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserHoldKeyConfig? HoldKey`

              `hold_key`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserHoverConfig? Hover`

              `hover`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserJavascriptExecConfig? JavascriptExec`

              `javascript_exec`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserKeyConfig? Key`

              `key`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserLeftClickConfig? LeftClick`

              `left_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserLeftClickDragConfig? LeftClickDrag`

              `left_click_drag`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserLeftMouseDownConfig? LeftMouseDown`

              `left_mouse_down`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserLeftMouseUpConfig? LeftMouseUp`

              `left_mouse_up`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserListTabsConfig? ListTabs`

              `list_tabs`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserMiddleClickConfig? MiddleClick`

              `middle_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserMouseMoveConfig? MouseMove`

              `mouse_move`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserNavigateConfig? Navigate`

              `navigate`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserNewTabConfig? NewTab`

              `new_tab`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserReadConsoleConfig? ReadConsole`

              `read_console`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserReadNetworkConfig? ReadNetwork`

              `read_network`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserReadPageConfig? ReadPage`

              `read_page`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserRightClickConfig? RightClick`

              `right_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserScreenshotConfig? Screenshot`

              `screenshot`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserScrollConfig? Scroll`

              `scroll`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserScrollToConfig? ScrollTo`

              `scroll_to`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserSwitchTabConfig? SwitchTab`

              `switch_tab`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserTripleClickConfig? TripleClick`

              `triple_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserWaitConfig? Wait`

              `wait`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `BrowserZoomConfig? Zoom`

              `zoom`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `class MemoryTool20250818`

          - `JsonElement Type = "memory_20250818"`

          - `JsonElement Name = "memory"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<MemoryTool20250818AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `IReadOnlyList<IReadOnlyDictionary<string, JsonElement>> InputExamples`

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class ComputerToolset20260801`

          The computer toolset: a single `tools[]` entry (carrying no
          `name`) that declares the computer tool family. The model is
          served the family's tool with any members disabled via `configs`
          removed from its schema. Every member is enabled by default, zoom
          included. The single-tool options `display_number` and
          `enable_zoom` are not fields of a toolset entry — it carries only
          `type`, `configs`, and `cache_control`; zoom is controlled
          via `configs.zoom.enabled`.

          - `JsonElement Type = "computer_toolset_20260801"`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `ComputerToolsetConfigs? Configs`

            Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

            - `ComputerTypeConfig? Type`

              `type`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerCursorPositionConfig? CursorPosition`

              `cursor_position`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerDoubleClickConfig? DoubleClick`

              `double_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerHoldKeyConfig? HoldKey`

              `hold_key`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerKeyConfig? Key`

              `key`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerLeftClickConfig? LeftClick`

              `left_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerLeftClickDragConfig? LeftClickDrag`

              `left_click_drag`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerLeftMouseDownConfig? LeftMouseDown`

              `left_mouse_down`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerLeftMouseUpConfig? LeftMouseUp`

              `left_mouse_up`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerMiddleClickConfig? MiddleClick`

              `middle_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerMouseMoveConfig? MouseMove`

              `mouse_move`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerRightClickConfig? RightClick`

              `right_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerScreenshotConfig? Screenshot`

              `screenshot`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerScrollConfig? Scroll`

              `scroll`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerTripleClickConfig? TripleClick`

              `triple_click`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerWaitConfig? Wait`

              `wait`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

            - `ComputerZoomConfig? Zoom`

              `zoom`'s config overrides.

              - `bool? DeferLoading`

                Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

              - `bool? Enabled`

                Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `class ToolTextEditor20250124`

          - `JsonElement Type = "text_editor_20250124"`

          - `JsonElement Name = "str_replace_editor"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<ToolTextEditor20250124AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `IReadOnlyList<IReadOnlyDictionary<string, JsonElement>> InputExamples`

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class ToolTextEditor20250429`

          - `JsonElement Type = "text_editor_20250429"`

          - `JsonElement Name = "str_replace_based_edit_tool"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<ToolTextEditor20250429AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `IReadOnlyList<IReadOnlyDictionary<string, JsonElement>> InputExamples`

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class ToolTextEditor20250728`

          - `JsonElement Type = "text_editor_20250728"`

          - `JsonElement Name = "str_replace_based_edit_tool"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<ToolTextEditor20250728AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `IReadOnlyList<IReadOnlyDictionary<string, JsonElement>> InputExamples`

          - `long? MaxCharacters`

            Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

            minimum: 1

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class WebSearchTool20250305`

          - `JsonElement Type = "web_search_20250305"`

          - `JsonElement Name = "web_search"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<WebSearchTool20250305AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `IReadOnlyList<string>? AllowedDomains`

            If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

          - `IReadOnlyList<string>? BlockedDomains`

            If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `long? MaxUses`

            Maximum number of times the tool can be used in the API request.

            minimum: 1

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

          - `UserLocation? UserLocation`

            Parameters for the user's location. Used to provide more relevant search results.

            - `JsonElement Type = "approximate"`

            - `string? City`

              The city of the user.

              minLength: 1, maxLength: 255

            - `string? Country`

              The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

              minLength: 2, maxLength: 2

            - `string? Region`

              The region of the user.

              minLength: 1, maxLength: 255

            - `string? Timezone`

              The [IANA timezone](https://nodatime.org/TimeZones) of the user.

              minLength: 1, maxLength: 255

        - `class WebFetchTool20250910`

          - `JsonElement Type = "web_fetch_20250910"`

          - `JsonElement Name = "web_fetch"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<WebFetchTool20250910AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `IReadOnlyList<string>? AllowedDomains`

            List of domains to allow fetching from

          - `IReadOnlyList<string>? BlockedDomains`

            List of domains to block fetching from

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `CitationsConfigParam? Citations`

            Citations configuration for fetched documents. Citations are disabled by default.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `long? MaxContentTokens`

            Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

            minimum: 1

          - `long? MaxUses`

            Maximum number of times the tool can be used in the API request.

            minimum: 1

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

          - `WebFetchUrlSources? UrlSources`

            Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

            - `ClientToolResults ClientToolResults`

              Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

              - `class WebFetchUrlSourceAll`

                The `url_sources` variant under which a source contributes in
                full: every result of the tool filter's source, or all user input.

                - `JsonElement Type = "all"`

              - `class WebFetchUrlSourceNone`

                The `url_sources` variant under which a source contributes nothing:
                no result of the tool filter's source, or no user input.

                - `JsonElement Type = "none"`

              - `class WebFetchUrlSourceOnly`

                The tool filter variant under which only the named tools' results
                contribute.

                - `JsonElement Type = "only"`

                - `required IReadOnlyList<WebFetchUrlSourceToolReference> Tools`

                  - `JsonElement Type = "tool_reference"`

                  - `required string Name`

              - `class WebFetchUrlSourceExcept`

                The tool filter variant under which every result but the named
                tools' contributes.

                - `JsonElement Type = "except"`

                - `required IReadOnlyList<WebFetchUrlSourceToolReference> Tools`

                  - `JsonElement Type = "tool_reference"`

                  - `required string Name`

            - `ServerToolResults ServerToolResults`

              Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

              - `class WebFetchUrlSourceAll`

                The `url_sources` variant under which a source contributes in
                full: every result of the tool filter's source, or all user input.

              - `class WebFetchUrlSourceNone`

                The `url_sources` variant under which a source contributes nothing:
                no result of the tool filter's source, or no user input.

              - `class WebFetchUrlSourceOnly`

                The tool filter variant under which only the named tools' results
                contribute.

              - `class WebFetchUrlSourceExcept`

                The tool filter variant under which every result but the named
                tools' contributes.

            - `UserInput UserInput`

              Whether URLs in user messages are fetchable: "all" or "none".

              - `class WebFetchUrlSourceAll`

                The `url_sources` variant under which a source contributes in
                full: every result of the tool filter's source, or all user input.

              - `class WebFetchUrlSourceNone`

                The `url_sources` variant under which a source contributes nothing:
                no result of the tool filter's source, or no user input.

        - `class WebSearchTool20260209`

          - `JsonElement Type = "web_search_20260209"`

          - `JsonElement Name = "web_search"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<WebSearchTool20260209AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `IReadOnlyList<string>? AllowedDomains`

            If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

          - `IReadOnlyList<string>? BlockedDomains`

            If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `long? MaxUses`

            Maximum number of times the tool can be used in the API request.

            minimum: 1

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

          - `UserLocation? UserLocation`

            Parameters for the user's location. Used to provide more relevant search results.

        - `class WebFetchTool20260209`

          - `JsonElement Type = "web_fetch_20260209"`

          - `JsonElement Name = "web_fetch"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<WebFetchTool20260209AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `IReadOnlyList<string>? AllowedDomains`

            List of domains to allow fetching from

          - `IReadOnlyList<string>? BlockedDomains`

            List of domains to block fetching from

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `CitationsConfigParam? Citations`

            Citations configuration for fetched documents. Citations are disabled by default.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `long? MaxContentTokens`

            Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

            minimum: 1

          - `long? MaxUses`

            Maximum number of times the tool can be used in the API request.

            minimum: 1

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

          - `WebFetchUrlSources? UrlSources`

            Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

        - `class WebFetchTool20260309`

          Web fetch tool with use_cache parameter for bypassing cached content.

          - `JsonElement Type = "web_fetch_20260309"`

          - `JsonElement Name = "web_fetch"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<WebFetchTool20260309AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `IReadOnlyList<string>? AllowedDomains`

            List of domains to allow fetching from

          - `IReadOnlyList<string>? BlockedDomains`

            List of domains to block fetching from

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `CitationsConfigParam? Citations`

            Citations configuration for fetched documents. Citations are disabled by default.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `long? MaxContentTokens`

            Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

            minimum: 1

          - `long? MaxUses`

            Maximum number of times the tool can be used in the API request.

            minimum: 1

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

          - `WebFetchUrlSources? UrlSources`

            Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

          - `bool UseCache`

            Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

        - `class WebSearchTool20260318`

          - `JsonElement Type = "web_search_20260318"`

          - `JsonElement Name = "web_search"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<WebSearchTool20260318AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `IReadOnlyList<string>? AllowedDomains`

            If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

          - `IReadOnlyList<string>? BlockedDomains`

            If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `long? MaxUses`

            Maximum number of times the tool can be used in the API request.

            minimum: 1

          - `WebSearchTool20260318ResponseInclusion ResponseInclusion`

            How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

            - `Full("full")`

            - `Excluded("excluded")`

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

          - `UserLocation? UserLocation`

            Parameters for the user's location. Used to provide more relevant search results.

        - `class WebFetchTool20260318`

          - `JsonElement Type = "web_fetch_20260318"`

          - `JsonElement Name = "web_fetch"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<WebFetchTool20260318AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `IReadOnlyList<string>? AllowedDomains`

            List of domains to allow fetching from

          - `IReadOnlyList<string>? BlockedDomains`

            List of domains to block fetching from

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `CitationsConfigParam? Citations`

            Citations configuration for fetched documents. Citations are disabled by default.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `long? MaxContentTokens`

            Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

            minimum: 1

          - `long? MaxUses`

            Maximum number of times the tool can be used in the API request.

            minimum: 1

          - `ResponseInclusion ResponseInclusion`

            How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

            - `Full("full")`

            - `Excluded("excluded")`

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

          - `WebFetchUrlSources? UrlSources`

            Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

          - `bool UseCache`

            Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

        - `class ToolSearchToolBm25_20251119`

          - `required ToolSearchToolBm25_20251119Type Type`

            - `ToolSearchToolBm25_20251119("tool_search_tool_bm25_20251119")`

            - `ToolSearchToolBm25("tool_search_tool_bm25")`

          - `JsonElement Name = "tool_search_tool_bm25"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<ToolSearchToolBm25_20251119AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class ToolSearchToolRegex20251119`

          - `required ToolSearchToolRegex20251119Type Type`

            - `ToolSearchToolRegex20251119("tool_search_tool_regex_20251119")`

            - `ToolSearchToolRegex("tool_search_tool_regex")`

          - `JsonElement Name = "tool_search_tool_regex"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `IReadOnlyList<ToolSearchToolRegex20251119AllowedCaller> AllowedCallers`

            - `Direct("direct")`

            - `CodeExecution20250825("code_execution_20250825")`

            - `CodeExecution20260120("code_execution_20260120")`

            - `CodeExecution20260521("code_execution_20260521")`

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `bool DeferLoading`

            If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

          - `bool Strict`

            When true, guarantees schema validation on tool names and inputs

        - `class WaitTool20261101`

          The tool that the model calls when it has nothing to do until a running
          tool call has a result.

          Declare it from the first request of a conversation, so that `tools` does not
          change midway. A request must declare it once `messages` holds a `tool_result`
          whose `status` is `running`, or a later result for the same call.

          The API does not wait. After a `wait` call, send your next request when a
          result is ready, or when any `timeout_seconds` in the `wait` call's input or
          your `max_wait_seconds` has passed. In that request, answer the `wait` call
          with a `tool_result` of its own, and send each ready result as a `tool_result`
          with the `tool_use_id` of the call that it belongs to.

          - `JsonElement Type = "wait_20261101"`

          - `JsonElement Name = "wait"`

            Name of the tool.

            This is how the tool will be called by the model and in `tool_use` blocks.

          - `CacheControlEphemeral? CacheControl`

            Create a cache control breakpoint at this content block.

          - `long MaxWaitSeconds`

            The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

            minimum: 1, maximum: 86400

  - `string userProfileID` (header parameter)

    The user profile ID to attribute the requests in this batch to. Use when acting on behalf of a party other than your organization. Applies to every request in the batch; an individual request whose `user_profile_id` body field conflicts with this header is errored.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class MessageBatch`

  - `JsonElement Type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `required string ID`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `required DateTimeOffset? ArchivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `required DateTimeOffset? CancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `required DateTimeOffset CreatedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `required DateTimeOffset? EndedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `required DateTimeOffset ExpiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `required ProcessingStatus ProcessingStatus`

    Processing status of the Message Batch.

    - `InProgress("in_progress")`

    - `Canceling("canceling")`

    - `Ended("ended")`

  - `required MessageBatchRequestCounts RequestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `required long Canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Processing`

      Number of requests in the Message Batch that are processing.

    - `required long Succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `required string? ResultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `AnthropicCmekKeyDisabledException` (HTTP status 400, error code `cmek_key_disabled`)

  The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.

- `AnthropicOrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

- `AnthropicWorkspaceHumanReviewDisabledException` (HTTP status 400, error code `workspace_human_review_disabled`)

  The request's Workspace has Human Review turned off, and this operation is not available there. Use a Workspace with Human Review on.

- `AnthropicLinkedBillingRequiredException` (HTTP status 403, error code `linked_billing_required`)

  The organization can only send requests that are billed to a customer through Linked billing. This request doesn't bill a user profile, or it bills one that's linked to the organization itself. Set `billing_policy.bill_to` to `"user_profile"` and name the customer's user profile in the `anthropic-user-profile-id` header.

- `AnthropicEnforcedSpendLimitReachedException` (HTTP status 429, error code `enforced_spend_limit_reached`)

  The organization has crossed the monthly API usage threshold of its API tier.

### Example

```csharp
using System;
using System.Collections.Generic;
using System.Text.Json;
using Anthropic.Models.Messages.Batches;
using Messages = Anthropic.Models.Messages;

BatchCreateParams parameters = new()
{
    Requests =
    [
        new()
        {
            CustomID = "my-custom-id-1",
            Params = new()
            {
                MaxTokens = 1024,
                Messages = [new Messages::UserMessageParam("Hello, world")],
                Model = Messages::Model.ClaudeOpus5_5,
                CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                Container = new Messages::ContainerParams()
                {
                    ID = "id",
                    Skills =
                    [
                        new()
                        {
                            SkillID = "pdf",
                            Type = Messages::SkillParamsType.Anthropic,
                            Version = "latest",
                        },
                    ],
                },
                Diagnostics = new() { PreviousMessageID = "previous_message_id" },
                InferenceGeo = "inference_geo",
                Metadata = new() { UserID = "13803d75-b4b5-4c3e-b2a2-6f21399b021b" },
                OutputConfig = new()
                {
                    Effort = Messages::Effort.Low,
                    Format = new()
                    {
                        Schema = new Dictionary<string, JsonElement>()
                        {
                            { "foo", JsonSerializer.SerializeToElement("bar") },
                        },
                    },
                },
                ServiceTier = ServiceTier.Auto,
                Speed = Speed.Standard,
                StopSequences = ["string"],
                Stream = false,
                System = new(
                    [
                        new Messages::TextBlockParam()
                        {
                            Text = "Today's date is 2024-06-01.",
                            CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                            Citations =
                            [
                                new Messages::CitationCharLocationParam()
                                {
                                    CitedText = "The grass is green. The sky is blue.",
                                    DocumentIndex = 0,
                                    DocumentTitle = "x",
                                    EndCharIndex = 0,
                                    StartCharIndex = 0,
                                },
                            ],
                        },
                    ]
                ),
                Thinking = new Messages::ThinkingConfigAdaptive()
                {
                    Display = Messages::Display.Summarized,
                },
                ToolChoice = new Messages::ToolChoiceAuto() { DisableParallelToolUse = true },
                Tools =
                [
                    new Messages::Tool()
                    {
                        InputSchema = new()
                        {
                            Properties = new Dictionary<string, JsonElement>()
                            {
                                {
                                    "location",
                                    JsonSerializer.Deserialize<JsonElement>(
                                        """
                                        {
                                          "description": "The city and state, e.g. San Francisco, CA",
                                          "type": "string"
                                        }
                                        """
                                    )
                                },
                                {
                                    "unit",
                                    JsonSerializer.Deserialize<JsonElement>(
                                        """
                                        {
                                          "description": "Unit for the output - one of (celsius, fahrenheit)",
                                          "type": "string"
                                        }
                                        """
                                    )
                                },
                            },
                            Required = ["location"],
                        },
                        Name = "name",
                        AllowedCallers = [Messages::ToolAllowedCaller.Direct],
                        CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                        DeferLoading = true,
                        Description = "Get the current weather in a given location",
                        EagerInputStreaming = true,
                        InputExamples =
                        [
                            new Dictionary<string, JsonElement>()
                            {
                                { "foo", JsonSerializer.SerializeToElement("bar") },
                            },
                        ],
                        Strict = true,
                        Type = Messages::Type.Custom,
                    },
                ],
            },
        },
    ],
};

var messageBatch = await client.Messages.Batches.Create(parameters);

Console.WriteLine(messageBatch);
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "archived_at": "2024-08-20T18:37:24.100435Z",
  "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
  "created_at": "2024-08-20T18:37:24.100435Z",
  "ended_at": "2024-08-20T18:37:24.100435Z",
  "expires_at": "2024-08-20T18:37:24.100435Z",
  "processing_status": "in_progress",
  "request_counts": {
    "canceled": 10,
    "errored": 30,
    "expired": 10,
    "processing": 100,
    "succeeded": 50
  },
  "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
  "type": "message_batch"
}
```

### Example (Claude Platform on AWS)

```csharp
using System;
using System.Collections.Generic;
using System.Text.Json;
using Anthropic.Models.Messages.Batches;
using Messages = Anthropic.Models.Messages;

using Anthropic.Aws;

var client = new AnthropicAwsClient();

BatchCreateParams parameters = new()
{
    Requests =
    [
        new()
        {
            CustomID = "my-custom-id-1",
            Params = new()
            {
                MaxTokens = 1024,
                Messages = [new Messages::UserMessageParam("Hello, world")],
                Model = Messages::Model.ClaudeOpus5_5,
                CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                Container = new Messages::ContainerParams()
                {
                    ID = "id",
                    Skills =
                    [
                        new()
                        {
                            SkillID = "pdf",
                            Type = Messages::SkillParamsType.Anthropic,
                            Version = "latest",
                        },
                    ],
                },
                Diagnostics = new() { PreviousMessageID = "previous_message_id" },
                InferenceGeo = "inference_geo",
                Metadata = new() { UserID = "13803d75-b4b5-4c3e-b2a2-6f21399b021b" },
                OutputConfig = new()
                {
                    Effort = Messages::Effort.Low,
                    Format = new()
                    {
                        Schema = new Dictionary<string, JsonElement>()
                        {
                            { "foo", JsonSerializer.SerializeToElement("bar") },
                        },
                    },
                },
                ServiceTier = ServiceTier.Auto,
                Speed = Speed.Standard,
                StopSequences = ["string"],
                Stream = false,
                System = new(
                    [
                        new Messages::TextBlockParam()
                        {
                            Text = "Today's date is 2024-06-01.",
                            CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                            Citations =
                            [
                                new Messages::CitationCharLocationParam()
                                {
                                    CitedText = "The grass is green. The sky is blue.",
                                    DocumentIndex = 0,
                                    DocumentTitle = "x",
                                    EndCharIndex = 0,
                                    StartCharIndex = 0,
                                },
                            ],
                        },
                    ]
                ),
                Thinking = new Messages::ThinkingConfigAdaptive()
                {
                    Display = Messages::Display.Summarized,
                },
                ToolChoice = new Messages::ToolChoiceAuto() { DisableParallelToolUse = true },
                Tools =
                [
                    new Messages::Tool()
                    {
                        InputSchema = new()
                        {
                            Properties = new Dictionary<string, JsonElement>()
                            {
                                {
                                    "location",
                                    JsonSerializer.Deserialize<JsonElement>(
                                        """
                                        {
                                          "description": "The city and state, e.g. San Francisco, CA",
                                          "type": "string"
                                        }
                                        """
                                    )
                                },
                                {
                                    "unit",
                                    JsonSerializer.Deserialize<JsonElement>(
                                        """
                                        {
                                          "description": "Unit for the output - one of (celsius, fahrenheit)",
                                          "type": "string"
                                        }
                                        """
                                    )
                                },
                            },
                            Required = ["location"],
                        },
                        Name = "name",
                        AllowedCallers = [Messages::ToolAllowedCaller.Direct],
                        CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                        DeferLoading = true,
                        Description = "Get the current weather in a given location",
                        EagerInputStreaming = true,
                        InputExamples =
                        [
                            new Dictionary<string, JsonElement>()
                            {
                                { "foo", JsonSerializer.SerializeToElement("bar") },
                            },
                        ],
                        Strict = true,
                        Type = Messages::Type.Custom,
                    },
                ],
            },
        },
    ],
};

var messageBatch = await client.Messages.Batches.Create(parameters);

Console.WriteLine(messageBatch);
```

### Example (Google Cloud, Anthropic managed)

```csharp
using System;
using System.Collections.Generic;
using System.Text.Json;
using Anthropic.Models.Messages.Batches;
using Messages = Anthropic.Models.Messages;

using Anthropic.GoogleCloud;

var client = new AnthropicGoogleCloudClient();

BatchCreateParams parameters = new()
{
    Requests =
    [
        new()
        {
            CustomID = "my-custom-id-1",
            Params = new()
            {
                MaxTokens = 1024,
                Messages = [new Messages::UserMessageParam("Hello, world")],
                Model = Messages::Model.ClaudeOpus5_5,
                CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                Container = new Messages::ContainerParams()
                {
                    ID = "id",
                    Skills =
                    [
                        new()
                        {
                            SkillID = "pdf",
                            Type = Messages::SkillParamsType.Anthropic,
                            Version = "latest",
                        },
                    ],
                },
                Diagnostics = new() { PreviousMessageID = "previous_message_id" },
                InferenceGeo = "inference_geo",
                Metadata = new() { UserID = "13803d75-b4b5-4c3e-b2a2-6f21399b021b" },
                OutputConfig = new()
                {
                    Effort = Messages::Effort.Low,
                    Format = new()
                    {
                        Schema = new Dictionary<string, JsonElement>()
                        {
                            { "foo", JsonSerializer.SerializeToElement("bar") },
                        },
                    },
                },
                ServiceTier = ServiceTier.Auto,
                Speed = Speed.Standard,
                StopSequences = ["string"],
                Stream = false,
                System = new(
                    [
                        new Messages::TextBlockParam()
                        {
                            Text = "Today's date is 2024-06-01.",
                            CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                            Citations =
                            [
                                new Messages::CitationCharLocationParam()
                                {
                                    CitedText = "The grass is green. The sky is blue.",
                                    DocumentIndex = 0,
                                    DocumentTitle = "x",
                                    EndCharIndex = 0,
                                    StartCharIndex = 0,
                                },
                            ],
                        },
                    ]
                ),
                Thinking = new Messages::ThinkingConfigAdaptive()
                {
                    Display = Messages::Display.Summarized,
                },
                ToolChoice = new Messages::ToolChoiceAuto() { DisableParallelToolUse = true },
                Tools =
                [
                    new Messages::Tool()
                    {
                        InputSchema = new()
                        {
                            Properties = new Dictionary<string, JsonElement>()
                            {
                                {
                                    "location",
                                    JsonSerializer.Deserialize<JsonElement>(
                                        """
                                        {
                                          "description": "The city and state, e.g. San Francisco, CA",
                                          "type": "string"
                                        }
                                        """
                                    )
                                },
                                {
                                    "unit",
                                    JsonSerializer.Deserialize<JsonElement>(
                                        """
                                        {
                                          "description": "Unit for the output - one of (celsius, fahrenheit)",
                                          "type": "string"
                                        }
                                        """
                                    )
                                },
                            },
                            Required = ["location"],
                        },
                        Name = "name",
                        AllowedCallers = [Messages::ToolAllowedCaller.Direct],
                        CacheControl = new() { Ttl = Messages::Ttl.Ttl5m },
                        DeferLoading = true,
                        Description = "Get the current weather in a given location",
                        EagerInputStreaming = true,
                        InputExamples =
                        [
                            new Dictionary<string, JsonElement>()
                            {
                                { "foo", JsonSerializer.SerializeToElement("bar") },
                            },
                        ],
                        Strict = true,
                        Type = Messages::Type.Custom,
                    },
                ],
            },
        },
    ],
};

var messageBatch = await client.Messages.Batches.Create(parameters);

Console.WriteLine(messageBatch);
```

## Retrieve a Message Batch

`MessageBatch Messages.Batches.Retrieve(parameters, cancellationToken = default)`

**GET** `/v1/messages/batches/{message_batch_id}`

This endpoint is idempotent and can be used to poll for Message Batch completion. To access the results of a Message Batch, make a request to the `results_url` field in the response.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=csharp)

### Parameters

- `BatchRetrieveParams parameters`

  - `required string messageBatchID` (path parameter)

    ID of the Message Batch.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class MessageBatch`

  - `JsonElement Type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `required string ID`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `required DateTimeOffset? ArchivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `required DateTimeOffset? CancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `required DateTimeOffset CreatedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `required DateTimeOffset? EndedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `required DateTimeOffset ExpiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `required ProcessingStatus ProcessingStatus`

    Processing status of the Message Batch.

    - `InProgress("in_progress")`

    - `Canceling("canceling")`

    - `Ended("ended")`

  - `required MessageBatchRequestCounts RequestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `required long Canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Processing`

      Number of requests in the Message Batch that are processing.

    - `required long Succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `required string? ResultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `AnthropicOrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```csharp
using System;
using Anthropic.Models.Messages.Batches;

BatchRetrieveParams parameters = new() { MessageBatchID = "message_batch_id" };

var messageBatch = await client.Messages.Batches.Retrieve(parameters);

Console.WriteLine(messageBatch);
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "archived_at": "2024-08-20T18:37:24.100435Z",
  "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
  "created_at": "2024-08-20T18:37:24.100435Z",
  "ended_at": "2024-08-20T18:37:24.100435Z",
  "expires_at": "2024-08-20T18:37:24.100435Z",
  "processing_status": "in_progress",
  "request_counts": {
    "canceled": 10,
    "errored": 30,
    "expired": 10,
    "processing": 100,
    "succeeded": 50
  },
  "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
  "type": "message_batch"
}
```

### Example (Claude Platform on AWS)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.Aws;

var client = new AnthropicAwsClient();

BatchRetrieveParams parameters = new() { MessageBatchID = "message_batch_id" };

var messageBatch = await client.Messages.Batches.Retrieve(parameters);

Console.WriteLine(messageBatch);
```

### Example (Google Cloud, Anthropic managed)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.GoogleCloud;

var client = new AnthropicGoogleCloudClient();

BatchRetrieveParams parameters = new() { MessageBatchID = "message_batch_id" };

var messageBatch = await client.Messages.Batches.Retrieve(parameters);

Console.WriteLine(messageBatch);
```

## List Message Batches

`BatchListPage Messages.Batches.List(parameters, cancellationToken = default)`

**GET** `/v1/messages/batches`

List all Message Batches within a Workspace. Most recently created batches are returned first.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=csharp)

### Parameters

- `BatchListParams parameters`

  - `string afterID` (query parameter)

    ID of the object to use as a cursor for pagination. When provided, returns the page of results immediately after this object.

  - `string beforeID` (query parameter)

    ID of the object to use as a cursor for pagination. When provided, returns the page of results immediately before this object.

  - `long limit` (query parameter)

    Number of items to return per page.

    Defaults to `20`. Ranges from `1` to `1000`.

    minimum: 1, maximum: 1000

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class MessageBatch`

  - `JsonElement Type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `required string ID`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `required DateTimeOffset? ArchivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `required DateTimeOffset? CancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `required DateTimeOffset CreatedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `required DateTimeOffset? EndedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `required DateTimeOffset ExpiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `required ProcessingStatus ProcessingStatus`

    Processing status of the Message Batch.

    - `InProgress("in_progress")`

    - `Canceling("canceling")`

    - `Ended("ended")`

  - `required MessageBatchRequestCounts RequestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `required long Canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Processing`

      Number of requests in the Message Batch that are processing.

    - `required long Succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `required string? ResultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `AnthropicOrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```csharp
using System;
using Anthropic.Models.Messages.Batches;

BatchListParams parameters = new();

var page = await client.Messages.Batches.List(parameters);
await foreach (var item in page.Paginate())
{
    Console.WriteLine(item);
}
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
      "archived_at": "2024-08-20T18:37:24.100435Z",
      "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
      "created_at": "2024-08-20T18:37:24.100435Z",
      "ended_at": "2024-08-20T18:37:24.100435Z",
      "expires_at": "2024-08-20T18:37:24.100435Z",
      "processing_status": "in_progress",
      "request_counts": {
        "canceled": 10,
        "errored": 30,
        "expired": 10,
        "processing": 100,
        "succeeded": 50
      },
      "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
      "type": "message_batch"
    }
  ],
  "first_id": "first_id",
  "has_more": true,
  "last_id": "last_id"
}
```

### Example (Claude Platform on AWS)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.Aws;

var client = new AnthropicAwsClient();

BatchListParams parameters = new();

var page = await client.Messages.Batches.List(parameters);
await foreach (var item in page.Paginate())
{
    Console.WriteLine(item);
}
```

### Example (Google Cloud, Anthropic managed)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.GoogleCloud;

var client = new AnthropicGoogleCloudClient();

BatchListParams parameters = new();

var page = await client.Messages.Batches.List(parameters);
await foreach (var item in page.Paginate())
{
    Console.WriteLine(item);
}
```

## Cancel a Message Batch

`MessageBatch Messages.Batches.Cancel(parameters, cancellationToken = default)`

**POST** `/v1/messages/batches/{message_batch_id}/cancel`

Batches may be canceled any time before processing ends. Once cancellation is initiated, the batch enters a `canceling` state, at which time the system may complete any in-progress, non-interruptible requests before finalizing cancellation.

The number of canceled requests is specified in `request_counts`. To determine which requests were canceled, check the individual results within the batch. Note that cancellation may not result in any canceled requests if they were non-interruptible.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=csharp)

### Parameters

- `BatchCancelParams parameters`

  - `required string messageBatchID` (path parameter)

    ID of the Message Batch.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class MessageBatch`

  - `JsonElement Type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `required string ID`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `required DateTimeOffset? ArchivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `required DateTimeOffset? CancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `required DateTimeOffset CreatedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `required DateTimeOffset? EndedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `required DateTimeOffset ExpiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `required ProcessingStatus ProcessingStatus`

    Processing status of the Message Batch.

    - `InProgress("in_progress")`

    - `Canceling("canceling")`

    - `Ended("ended")`

  - `required MessageBatchRequestCounts RequestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `required long Canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Processing`

      Number of requests in the Message Batch that are processing.

    - `required long Succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `required string? ResultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `AnthropicOrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```csharp
using System;
using Anthropic.Models.Messages.Batches;

BatchCancelParams parameters = new() { MessageBatchID = "message_batch_id" };

var messageBatch = await client.Messages.Batches.Cancel(parameters);

Console.WriteLine(messageBatch);
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "archived_at": "2024-08-20T18:37:24.100435Z",
  "cancel_initiated_at": "2024-08-20T18:37:24.100435Z",
  "created_at": "2024-08-20T18:37:24.100435Z",
  "ended_at": "2024-08-20T18:37:24.100435Z",
  "expires_at": "2024-08-20T18:37:24.100435Z",
  "processing_status": "in_progress",
  "request_counts": {
    "canceled": 10,
    "errored": 30,
    "expired": 10,
    "processing": 100,
    "succeeded": 50
  },
  "results_url": "https://api.anthropic.com/v1/messages/batches/msgbatch_013Zva2CMHLNnXjNJJKqJ2EF/results",
  "type": "message_batch"
}
```

### Example (Claude Platform on AWS)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.Aws;

var client = new AnthropicAwsClient();

BatchCancelParams parameters = new() { MessageBatchID = "message_batch_id" };

var messageBatch = await client.Messages.Batches.Cancel(parameters);

Console.WriteLine(messageBatch);
```

### Example (Google Cloud, Anthropic managed)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.GoogleCloud;

var client = new AnthropicGoogleCloudClient();

BatchCancelParams parameters = new() { MessageBatchID = "message_batch_id" };

var messageBatch = await client.Messages.Batches.Cancel(parameters);

Console.WriteLine(messageBatch);
```

## Delete a Message Batch

`DeletedMessageBatch Messages.Batches.Delete(parameters, cancellationToken = default)`

**DELETE** `/v1/messages/batches/{message_batch_id}`

Delete a Message Batch.

Message Batches can only be deleted once they've finished processing. If you'd like to delete an in-progress batch, you must first cancel it.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=csharp)

### Parameters

- `BatchDeleteParams parameters`

  - `required string messageBatchID` (path parameter)

    ID of the Message Batch.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class DeletedMessageBatch`

  - `JsonElement Type = "message_batch_deleted"`

    Deleted object type.

    For Message Batches, this is always `"message_batch_deleted"`.

  - `required string MessageBatchID`

    ID of the Message Batch.

  - `required string ID`

    **Deprecated**: Use `message_batch_id` instead; `id` always has the same value.

    ID of the Message Batch.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `AnthropicOrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```csharp
using System;
using Anthropic.Models.Messages.Batches;

BatchDeleteParams parameters = new() { MessageBatchID = "message_batch_id" };

var deletedMessageBatch = await client.Messages.Batches.Delete(parameters);

Console.WriteLine(deletedMessageBatch);
```

#### Response (200)

```json
{
  "id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "message_batch_id": "msgbatch_013Zva2CMHLNnXjNJJKqJ2EF",
  "type": "message_batch_deleted"
}
```

### Example (Claude Platform on AWS)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.Aws;

var client = new AnthropicAwsClient();

BatchDeleteParams parameters = new() { MessageBatchID = "message_batch_id" };

var deletedMessageBatch = await client.Messages.Batches.Delete(parameters);

Console.WriteLine(deletedMessageBatch);
```

### Example (Google Cloud, Anthropic managed)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.GoogleCloud;

var client = new AnthropicGoogleCloudClient();

BatchDeleteParams parameters = new() { MessageBatchID = "message_batch_id" };

var deletedMessageBatch = await client.Messages.Batches.Delete(parameters);

Console.WriteLine(deletedMessageBatch);
```

## Retrieve Message Batch results

`IAsyncEnumerable<MessageBatchIndividualResponse> Messages.Batches.ResultsStreaming(parameters, cancellationToken = default)`

**GET** `/v1/messages/batches/{message_batch_id}/results`

Streams the results of a Message Batch as a `.jsonl` file.

Each line in the file is a JSON object containing the result of a single request in the Message Batch. Results are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

Learn more about the Message Batches API in our [user guide](https://platform.claude.com/docs/en/build-with-claude/batch-processing?sdk_languages=csharp)

### Parameters

- `BatchResultsParams parameters`

  - `required string messageBatchID` (path parameter)

    ID of the Message Batch.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class MessageBatchIndividualResponse`

  This is a single line in the response `.jsonl` file and does not represent the response as a whole.

  - `required string CustomID`

    Developer-provided ID created for each request in a Message Batch. Useful for matching results to requests, as results may be given out of request order.

    Must be unique for each request within the Message Batch.

  - `required MessageBatchResult Result`

    Processing result for this request.

    Contains a Message output if processing was successful, an error response if processing failed, or the reason why processing was not attempted, such as cancellation or expiration.

    - `class MessageBatchSucceededResult`

      - `JsonElement Type = "succeeded"`

      - `required Message Message`

        - `JsonElement Type = "message"`

          Object type.

          For Messages, this is always `"message"`.

        - `required string ID`

          Unique object identifier.

          The format and length of IDs may change over time.

        - `required Container? Container`

          Information about the container used in this request.

          This will be non-null if a container tool (e.g. code execution) was used.

          - `required string ID`

            Identifier for the container used in this request

          - `required DateTimeOffset ExpiresAt`

            The time at which the container will expire.

            format: date-time

          - `required IReadOnlyList<ContainerSkill>? Skills`

            Skills loaded in the container

            - `required ContainerSkillType Type`

              Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

              - `Anthropic("anthropic")`

              - `Custom("custom")`

            - `required string SkillID`

              Skill ID

              minLength: 1, maxLength: 64

            - `required string Version`

              The resolved version: a skill version ID for custom skills.

              minLength: 1, maxLength: 64

        - `required IReadOnlyList<ContentBlock> Content`

          Content generated by the model.

          This is an array of content blocks, each of which has a `type` that determines its shape.

          Example:

          ```json
          [{"type": "text", "text": "Hi, I'm Claude."}]
          ```

          If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

          For example, if the input `messages` were:

          ```json
          [
            {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
            {"role": "assistant", "content": "The best answer is ("}
          ]
          ```

          Then the response `content` might be:

          ```json
          [{"type": "text", "text": "B)"}]
          ```

          - `class TextBlock`

            - `JsonElement Type = "text"`

            - `required IReadOnlyList<TextCitation>? Citations`

              Citations supporting the text block.

              The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

              - `class CitationCharLocation`

                - `JsonElement Type = "char_location"`

                - `required string CitedText`

                - `required long DocumentIndex`

                  minimum: 0

                - `required string? DocumentTitle`

                - `required long EndCharIndex`

                - `required string? FileID`

                - `required long StartCharIndex`

                  minimum: 0

              - `class CitationPageLocation`

                - `JsonElement Type = "page_location"`

                - `required string CitedText`

                - `required long DocumentIndex`

                  minimum: 0

                - `required string? DocumentTitle`

                - `required long EndPageNumber`

                - `required string? FileID`

                - `required long StartPageNumber`

                  minimum: 1

              - `class CitationContentBlockLocation`

                - `JsonElement Type = "content_block_location"`

                - `required string CitedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `required long DocumentIndex`

                  minimum: 0

                - `required string? DocumentTitle`

                - `required long EndBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `required string? FileID`

                - `required long StartBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

              - `class CitationsWebSearchResultLocation`

                - `JsonElement Type = "web_search_result_location"`

                - `required string CitedText`

                - `required string EncryptedIndex`

                - `required string? Title`

                  maxLength: 512

                - `required string Url`

              - `class CitationsSearchResultLocation`

                - `JsonElement Type = "search_result_location"`

                - `required string CitedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `required long EndBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `required long SearchResultIndex`

                  0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                  Counted separately from `document_index`; server-side web search results are not included in this count.

                  minimum: 0

                - `required string Source`

                - `required long StartBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

                - `required string? Title`

            - `required string Text`

          - `class ThinkingBlock`

            - `JsonElement Type = "thinking"`

            - `required string Signature`

              A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

              This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp) for details.

            - `required string Thinking`

              The text of Claude's thinking process for this block.

          - `class RedactedThinkingBlock`

            - `JsonElement Type = "redacted_thinking"`

            - `required string Data`

              The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

              Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp#redacted-thinking-blocks) for details.

          - `class ToolUseBlock`

            - `JsonElement Type = "tool_use"`

            - `required string ID`

              pattern: ^[a-zA-Z0-9_-]+$

            - `required ToolUseBlockCaller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

                - `JsonElement Type = "direct"`

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

                - `JsonElement Type = "code_execution_20250825"`

                - `required string ToolID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

              - `class ServerToolCaller20260120`

                - `JsonElement Type = "code_execution_20260120"`

                - `required string ToolID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `required IReadOnlyDictionary<string, JsonElement> Input`

            - `required string Name`

              minLength: 1

            - `string? ToolsetName`

              For a toolset member tool_use, the toolset family.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `class ServerToolUseBlock`

            - `JsonElement Type = "server_tool_use"`

            - `required string ID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `required Caller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

            - `required IReadOnlyDictionary<string, JsonElement> Input`

            - `required Name Name`

              - `WebSearch("web_search")`

              - `WebFetch("web_fetch")`

              - `CodeExecution("code_execution")`

              - `BashCodeExecution("bash_code_execution")`

              - `TextEditorCodeExecution("text_editor_code_execution")`

              - `ToolSearchToolRegex("tool_search_tool_regex")`

              - `ToolSearchToolBm25("tool_search_tool_bm25")`

          - `class WebSearchToolResultBlock`

            - `JsonElement Type = "web_search_tool_result"`

            - `required WebSearchToolResultBlockCaller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

            - `required WebSearchToolResultBlockContent Content`

              - `class WebSearchToolResultError`

                - `JsonElement Type = "web_search_tool_result_error"`

                - `required WebSearchToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `MaxUsesExceeded("max_uses_exceeded")`

                  - `TooManyRequests("too_many_requests")`

                  - `QueryTooLong("query_too_long")`

                  - `RequestTooLarge("request_too_large")`

              - `IReadOnlyList<WebSearchResultBlock>`

                - `JsonElement Type = "web_search_result"`

                - `required string EncryptedContent`

                - `required string? PageAge`

                - `required string Title`

                - `required string Url`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class WebFetchToolResultBlock`

            - `JsonElement Type = "web_fetch_tool_result"`

            - `required WebFetchToolResultBlockCaller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

            - `required WebFetchToolResultBlockContent Content`

              - `class WebFetchToolResultErrorBlock`

                - `JsonElement Type = "web_fetch_tool_result_error"`

                - `required WebFetchToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `UrlTooLong("url_too_long")`

                  - `UrlNotAllowed("url_not_allowed")`

                  - `UrlNotInPriorContext("url_not_in_prior_context")`

                  - `UrlNotAccessible("url_not_accessible")`

                  - `UnsupportedContentType("unsupported_content_type")`

                  - `TooManyRequests("too_many_requests")`

                  - `MaxUsesExceeded("max_uses_exceeded")`

                  - `Unavailable("unavailable")`

                  - `ContentTooLarge("content_too_large")`

              - `class WebFetchBlock`

                - `JsonElement Type = "web_fetch_result"`

                - `required DocumentBlock Content`

                  - `JsonElement Type = "document"`

                  - `required CitationsConfig? Citations`

                    Citation configuration for the document

                    - `required bool Enabled`

                  - `required Source Source`

                    - `class Base64PdfSource`

                      - `JsonElement Type = "base64"`

                      - `required string Data`

                        format: byte

                      - `JsonElement MediaType = "application/pdf"`

                    - `class PlainTextSource`

                      - `JsonElement Type = "text"`

                      - `required string Data`

                      - `JsonElement MediaType = "text/plain"`

                  - `required string? Title`

                    The title of the document

                - `required string? RetrievedAt`

                  ISO 8601 timestamp when the content was retrieved

                - `required string Url`

                  Fetched content URL

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class CodeExecutionToolResultBlock`

            - `JsonElement Type = "code_execution_tool_result"`

            - `required CodeExecutionToolResultBlockContent Content`

              - `class CodeExecutionToolResultError`

                - `JsonElement Type = "code_execution_tool_result_error"`

                - `required CodeExecutionToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

              - `class CodeExecutionResultBlock`

                - `JsonElement Type = "code_execution_result"`

                - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

                  - `JsonElement Type = "code_execution_output"`

                  - `required string FileID`

                - `required long ReturnCode`

                - `required string Stderr`

                - `required string Stdout`

              - `class EncryptedCodeExecutionResultBlock`

                The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

                The API returns this block in place of `code_execution_result` when the code called the web search tool.

                See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=csharp) to learn more about programmatic tool calling.

                - `JsonElement Type = "encrypted_code_execution_result"`

                - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

                  - `JsonElement Type = "code_execution_output"`

                  - `required string FileID`

                - `required string EncryptedStdout`

                - `required long ReturnCode`

                - `required string Stderr`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BashCodeExecutionToolResultBlock`

            - `JsonElement Type = "bash_code_execution_tool_result"`

            - `required Content Content`

              - `class BashCodeExecutionToolResultError`

                - `JsonElement Type = "bash_code_execution_tool_result_error"`

                - `required BashCodeExecutionToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

                  - `OutputFileTooLarge("output_file_too_large")`

              - `class BashCodeExecutionResultBlock`

                - `JsonElement Type = "bash_code_execution_result"`

                - `required IReadOnlyList<BashCodeExecutionOutputBlock> Content`

                  - `JsonElement Type = "bash_code_execution_output"`

                  - `required string FileID`

                - `required long ReturnCode`

                - `required string Stderr`

                - `required string Stdout`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class TextEditorCodeExecutionToolResultBlock`

            - `JsonElement Type = "text_editor_code_execution_tool_result"`

            - `required TextEditorCodeExecutionToolResultBlockContent Content`

              - `class TextEditorCodeExecutionToolResultError`

                - `JsonElement Type = "text_editor_code_execution_tool_result_error"`

                - `required TextEditorCodeExecutionToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

                  - `FileNotFound("file_not_found")`

                - `required string? ErrorMessage`

              - `class TextEditorCodeExecutionViewResultBlock`

                - `JsonElement Type = "text_editor_code_execution_view_result"`

                - `required string Content`

                - `required FileType FileType`

                  - `Text("text")`

                  - `Image("image")`

                  - `Pdf("pdf")`

                - `required long? NumLines`

                - `required long? StartLine`

                - `required long? TotalLines`

              - `class TextEditorCodeExecutionCreateResultBlock`

                - `JsonElement Type = "text_editor_code_execution_create_result"`

                - `required bool IsFileUpdate`

              - `class TextEditorCodeExecutionStrReplaceResultBlock`

                - `JsonElement Type = "text_editor_code_execution_str_replace_result"`

                - `required IReadOnlyList<string>? Lines`

                - `required long? NewLines`

                - `required long? NewStart`

                - `required long? OldLines`

                - `required long? OldStart`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class ToolSearchToolResultBlock`

            - `JsonElement Type = "tool_search_tool_result"`

            - `required ToolSearchToolResultBlockContent Content`

              - `class ToolSearchToolResultError`

                - `JsonElement Type = "tool_search_tool_result_error"`

                - `required ToolSearchToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

                - `required string? ErrorMessage`

              - `class ToolSearchToolSearchResultBlock`

                - `JsonElement Type = "tool_search_tool_search_result"`

                - `required IReadOnlyList<ToolReferenceBlock> ToolReferences`

                  - `JsonElement Type = "tool_reference"`

                  - `required string ToolName`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class ContainerUploadBlock`

            Response model for a file uploaded to the container.

            - `JsonElement Type = "container_upload"`

            - `required string FileID`

        - `required Diagnostics? Diagnostics`

          Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

          - `required CacheMissReason? CacheMissReason`

            Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

            - `class CacheMissModelChanged`

              A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "model_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissSystemChanged`

              A `cache_miss_reason` for a request whose `system` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "system_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissToolsChanged`

              A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "tools_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissMessagesChanged`

              A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "messages_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissPreviousMessageNotFound`

              A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

              This doesn't mean that this request changed.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "previous_message_not_found"`

            - `class CacheMissUnavailable`

              A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

              This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "unavailable"`

        - `required Model Model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `ClaudeOpus5_6("claude-opus-5-6")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `ClaudeSonnet5_6("claude-sonnet-5-6")`

            Efficient model for coding and agents

          - `ClaudeFable5_2("claude-fable-5-2")`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `ClaudeMythos5_2("claude-mythos-5-2")`

            Built for the most demanding cybersecurity and life sciences research, available through verification programs

          - `ClaudeHaiku5_5("claude-haiku-5-5")`

            Fastest model for high-volume, real-time tasks

          - `ClaudeSonnet5_5("claude-sonnet-5-5")`

            Efficient model for coding and agents

          - `ClaudeFable5_1("claude-fable-5-1")`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `ClaudeOpus5_5("claude-opus-5-5")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `ClaudeMythos5_1("claude-mythos-5-1")`

            Our most capable model for cybersecurity and biology research, available through trusted access programs

          - `ClaudeSonnet5("claude-sonnet-5")`

            Efficient model for coding and agents

          - `ClaudeFable5("claude-fable-5")`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `ClaudeMythos5("claude-mythos-5")`

            Most capable model for cybersecurity and biology research

          - `ClaudeOpus5("claude-opus-5")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_8("claude-opus-4-8")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_7("claude-opus-4-7")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_6("claude-opus-4-6")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeSonnet4_6("claude-sonnet-4-6")`

            Best combination of speed and intelligence

          - `ClaudeHaiku4_5("claude-haiku-4-5")`

          - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

          - `ClaudeOpus4_5("claude-opus-4-5")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `JsonElement Role = "assistant"`

          Conversational role of the generated message.

          This will always be `"assistant"`.

        - `required RefusalStopDetails? StopDetails`

          Structured information about why model output stopped.

          This is `null` when the `stop_reason` has no additional detail to report.

          - `JsonElement Type = "refusal"`

          - `required Category? Category`

            The policy category that triggered the refusal.

            `null` when the refusal doesn't map to a named category.

            - `Cyber("cyber")`

              The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

            - `Bio("bio")`

              The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

            - `FrontierLlm("frontier_llm")`

              The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

            - `ReasoningExtraction("reasoning_extraction")`

              The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=csharp).

            - `GeneralHarms("general_harms")`

              The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

            - `Cryptanalysis("cryptanalysis")`

              The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

          - `required string? Explanation`

            Human-readable explanation of the refusal.

            This text is not guaranteed to be stable. `null` when no explanation is available for the category.

        - `required StopReason? StopReason`

          The reason the response stopped.

          Possible values:

          * `"end_turn"`: The model reached a natural stopping point.
          * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
          * `"stop_sequence"`: The model generated one of your `stop_sequences`.
          * `"tool_use"`: The model called one or more tools.
          * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
          * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
          * `"model_context_window_exceeded"`: The model reached its context window limit.
          * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

          This value is null only in the `message_start` event of a streaming response.

          - `EndTurn("end_turn")`

          - `MaxTokens("max_tokens")`

          - `StopSequence("stop_sequence")`

          - `ToolUse("tool_use")`

          - `PauseTurn("pause_turn")`

          - `Refusal("refusal")`

          - `ModelContextWindowExceeded("model_context_window_exceeded")`

          - `SchemaEnforcementFailed("schema_enforcement_failed")`

        - `required string? StopSequence`

          Which custom stop sequence was generated, if any.

          This value will be a non-null string if one of your custom stop sequences was generated.

        - `required Usage Usage`

          Billing and rate-limit usage.

          Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

          Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

          For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

          Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

          - `required CacheCreation? CacheCreation`

            Breakdown of cached tokens by TTL

            - `required long Ephemeral1hInputTokens`

              The number of input tokens used to create the 1 hour cache entry.

              minimum: 0

            - `required long Ephemeral5mInputTokens`

              The number of input tokens used to create the 5 minute cache entry.

              minimum: 0

          - `required long? CacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `required long? CacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `required string? InferenceGeo`

            The geographic region where inference was performed for this request.

          - `required long InputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `required long OutputTokens`

            The number of output tokens which were used.

            minimum: 0

          - `required OutputTokensDetails? OutputTokensDetails`

            Breakdown of output tokens by category.

            `output_tokens` remains the inclusive, authoritative total used for billing.
            This object provides a read-only decomposition for observability — for example,
            how many of the billed output tokens were spent on internal reasoning that may
            have been summarized before being returned to you.

            - `required long ThinkingTokens`

              Number of output tokens the model generated as internal reasoning, including
              the thinking-block delimiter tokens.

              Reflects the raw reasoning the model produced, not the (possibly shorter)
              summarized thinking text returned in the response body. It may differ from the model's exact
              generation count by a small number of tokens. Always ≤ `output_tokens`;
              `output_tokens - thinking_tokens` approximates the non-reasoning output.

              minimum: 0

          - `required ServerToolUsage? ServerToolUse`

            The number of server tool requests.

            - `required long WebFetchRequests`

              The number of web fetch tool requests.

              minimum: 0

            - `required long WebSearchRequests`

              The number of web search tool requests.

              minimum: 0

          - `required UsageServiceTier? ServiceTier`

            If the request used the priority, standard, or batch tier.

            - `Standard("standard")`

            - `Priority("priority")`

            - `Batch("batch")`

          - `required UsageSpeed? Speed`

            The inference speed mode used for this request.

            - `Standard("standard")`

            - `Fast("fast")`

    - `class MessageBatchErroredResult`

      - `JsonElement Type = "errored"`

      - `required ErrorResponse Error`

        - `JsonElement Type = "error"`

        - `required ErrorObject Error`

          - `class InvalidRequestError`

            - `JsonElement Type = "invalid_request_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class AuthenticationError`

            - `JsonElement Type = "authentication_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BillingError`

            - `JsonElement Type = "billing_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class PermissionError`

            - `JsonElement Type = "permission_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class NotFoundError`

            - `JsonElement Type = "not_found_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class RateLimitError`

            - `JsonElement Type = "rate_limit_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class GatewayTimeoutError`

            - `JsonElement Type = "timeout_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class ApiErrorObject`

            - `JsonElement Type = "api_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class OverloadedError`

            - `JsonElement Type = "overloaded_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `required string? RequestID`

    - `class MessageBatchCanceledResult`

      - `JsonElement Type = "canceled"`

    - `class MessageBatchExpiredResult`

      - `JsonElement Type = "expired"`

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `AnthropicCmekKeyDisabledException` (HTTP status 400, error code `cmek_key_disabled`)

  The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.

- `AnthropicOrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```csharp
using System;
using Anthropic.Models.Messages.Batches;

BatchResultsParams parameters = new() { MessageBatchID = "message_batch_id" };

await foreach (
    var messageBatchIndividualResponse in client.Messages.Batches.ResultsStreaming(parameters)
)
{
    Console.WriteLine(messageBatchIndividualResponse);
}
```

### Example (Claude Platform on AWS)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.Aws;

var client = new AnthropicAwsClient();

BatchResultsParams parameters = new() { MessageBatchID = "message_batch_id" };

await foreach (
    var messageBatchIndividualResponse in client.Messages.Batches.ResultsStreaming(parameters)
)
{
    Console.WriteLine(messageBatchIndividualResponse);
}
```

### Example (Google Cloud, Anthropic managed)

```csharp
using System;
using Anthropic.Models.Messages.Batches;

using Anthropic.GoogleCloud;

var client = new AnthropicGoogleCloudClient();

BatchResultsParams parameters = new() { MessageBatchID = "message_batch_id" };

await foreach (
    var messageBatchIndividualResponse in client.Messages.Batches.ResultsStreaming(parameters)
)
{
    Console.WriteLine(messageBatchIndividualResponse);
}
```

## Domain types

### Deleted Message Batch

- `class DeletedMessageBatch`

  - `JsonElement Type = "message_batch_deleted"`

    Deleted object type.

    For Message Batches, this is always `"message_batch_deleted"`.

  - `required string MessageBatchID`

    ID of the Message Batch.

  - `required string ID`

    **Deprecated**: Use `message_batch_id` instead; `id` always has the same value.

    ID of the Message Batch.

### Message Batch

- `class MessageBatch`

  - `JsonElement Type = "message_batch"`

    Object type.

    For Message Batches, this is always `"message_batch"`.

  - `required string ID`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `required DateTimeOffset? ArchivedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was archived and its results became unavailable.

    format: date-time

  - `required DateTimeOffset? CancelInitiatedAt`

    RFC 3339 datetime string representing the time at which cancellation was initiated for the Message Batch. Specified only if cancellation was initiated.

    format: date-time

  - `required DateTimeOffset CreatedAt`

    RFC 3339 datetime string representing the time at which the Message Batch was created.

    format: date-time

  - `required DateTimeOffset? EndedAt`

    RFC 3339 datetime string representing the time at which processing for the Message Batch ended. Specified only once processing ends.

    Processing ends when every request in a Message Batch has either succeeded, errored, canceled, or expired.

    format: date-time

  - `required DateTimeOffset ExpiresAt`

    RFC 3339 datetime string representing the time at which the Message Batch will expire and end processing, which is 24 hours after creation.

    format: date-time

  - `required ProcessingStatus ProcessingStatus`

    Processing status of the Message Batch.

    - `InProgress("in_progress")`

    - `Canceling("canceling")`

    - `Ended("ended")`

  - `required MessageBatchRequestCounts RequestCounts`

    Tallies requests within the Message Batch, categorized by their status.

    Requests start as `processing` and move to one of the other statuses only once processing of the entire batch ends. The sum of all values always matches the total number of requests in the batch.

    - `required long Canceled`

      Number of requests in the Message Batch that have been canceled.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Errored`

      Number of requests in the Message Batch that encountered an error.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Expired`

      Number of requests in the Message Batch that have expired.

      This is zero until processing of the entire Message Batch has ended.

    - `required long Processing`

      Number of requests in the Message Batch that are processing.

    - `required long Succeeded`

      Number of requests in the Message Batch that have completed successfully.

      This is zero until processing of the entire Message Batch has ended.

  - `required string? ResultsUrl`

    URL to a `.jsonl` file containing the results of the Message Batch requests. Specified only once processing ends.

    Results in the file are not guaranteed to be in the same order as requests. Use the `custom_id` field to match results to requests.

### Message Batch Canceled Result

- `class MessageBatchCanceledResult`

  - `JsonElement Type = "canceled"`

### Message Batch Errored Result

- `class MessageBatchErroredResult`

  - `JsonElement Type = "errored"`

  - `required ErrorResponse Error`

    - `JsonElement Type = "error"`

    - `required ErrorObject Error`

      - `class InvalidRequestError`

        - `JsonElement Type = "invalid_request_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class AuthenticationError`

        - `JsonElement Type = "authentication_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class BillingError`

        - `JsonElement Type = "billing_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class PermissionError`

        - `JsonElement Type = "permission_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class NotFoundError`

        - `JsonElement Type = "not_found_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class RateLimitError`

        - `JsonElement Type = "rate_limit_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class GatewayTimeoutError`

        - `JsonElement Type = "timeout_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class ApiErrorObject`

        - `JsonElement Type = "api_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `class OverloadedError`

        - `JsonElement Type = "overloaded_error"`

          The broad category of the error.

        - `required string Message`

          A human-readable explanation of the error. Its wording can change, so don't match on it.

    - `required string? RequestID`

### Message Batch Expired Result

- `class MessageBatchExpiredResult`

  - `JsonElement Type = "expired"`

### Message Batch Individual Response

- `class MessageBatchIndividualResponse`

  This is a single line in the response `.jsonl` file and does not represent the response as a whole.

  - `required string CustomID`

    Developer-provided ID created for each request in a Message Batch. Useful for matching results to requests, as results may be given out of request order.

    Must be unique for each request within the Message Batch.

  - `required MessageBatchResult Result`

    Processing result for this request.

    Contains a Message output if processing was successful, an error response if processing failed, or the reason why processing was not attempted, such as cancellation or expiration.

    - `class MessageBatchSucceededResult`

      - `JsonElement Type = "succeeded"`

      - `required Message Message`

        - `JsonElement Type = "message"`

          Object type.

          For Messages, this is always `"message"`.

        - `required string ID`

          Unique object identifier.

          The format and length of IDs may change over time.

        - `required Container? Container`

          Information about the container used in this request.

          This will be non-null if a container tool (e.g. code execution) was used.

          - `required string ID`

            Identifier for the container used in this request

          - `required DateTimeOffset ExpiresAt`

            The time at which the container will expire.

            format: date-time

          - `required IReadOnlyList<ContainerSkill>? Skills`

            Skills loaded in the container

            - `required ContainerSkillType Type`

              Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

              - `Anthropic("anthropic")`

              - `Custom("custom")`

            - `required string SkillID`

              Skill ID

              minLength: 1, maxLength: 64

            - `required string Version`

              The resolved version: a skill version ID for custom skills.

              minLength: 1, maxLength: 64

        - `required IReadOnlyList<ContentBlock> Content`

          Content generated by the model.

          This is an array of content blocks, each of which has a `type` that determines its shape.

          Example:

          ```json
          [{"type": "text", "text": "Hi, I'm Claude."}]
          ```

          If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

          For example, if the input `messages` were:

          ```json
          [
            {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
            {"role": "assistant", "content": "The best answer is ("}
          ]
          ```

          Then the response `content` might be:

          ```json
          [{"type": "text", "text": "B)"}]
          ```

          - `class TextBlock`

            - `JsonElement Type = "text"`

            - `required IReadOnlyList<TextCitation>? Citations`

              Citations supporting the text block.

              The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

              - `class CitationCharLocation`

                - `JsonElement Type = "char_location"`

                - `required string CitedText`

                - `required long DocumentIndex`

                  minimum: 0

                - `required string? DocumentTitle`

                - `required long EndCharIndex`

                - `required string? FileID`

                - `required long StartCharIndex`

                  minimum: 0

              - `class CitationPageLocation`

                - `JsonElement Type = "page_location"`

                - `required string CitedText`

                - `required long DocumentIndex`

                  minimum: 0

                - `required string? DocumentTitle`

                - `required long EndPageNumber`

                - `required string? FileID`

                - `required long StartPageNumber`

                  minimum: 1

              - `class CitationContentBlockLocation`

                - `JsonElement Type = "content_block_location"`

                - `required string CitedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `required long DocumentIndex`

                  minimum: 0

                - `required string? DocumentTitle`

                - `required long EndBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `required string? FileID`

                - `required long StartBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

              - `class CitationsWebSearchResultLocation`

                - `JsonElement Type = "web_search_result_location"`

                - `required string CitedText`

                - `required string EncryptedIndex`

                - `required string? Title`

                  maxLength: 512

                - `required string Url`

              - `class CitationsSearchResultLocation`

                - `JsonElement Type = "search_result_location"`

                - `required string CitedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `required long EndBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `required long SearchResultIndex`

                  0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                  Counted separately from `document_index`; server-side web search results are not included in this count.

                  minimum: 0

                - `required string Source`

                - `required long StartBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

                - `required string? Title`

            - `required string Text`

          - `class ThinkingBlock`

            - `JsonElement Type = "thinking"`

            - `required string Signature`

              A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

              This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp) for details.

            - `required string Thinking`

              The text of Claude's thinking process for this block.

          - `class RedactedThinkingBlock`

            - `JsonElement Type = "redacted_thinking"`

            - `required string Data`

              The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

              Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

              See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp#redacted-thinking-blocks) for details.

          - `class ToolUseBlock`

            - `JsonElement Type = "tool_use"`

            - `required string ID`

              pattern: ^[a-zA-Z0-9_-]+$

            - `required ToolUseBlockCaller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

                - `JsonElement Type = "direct"`

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

                - `JsonElement Type = "code_execution_20250825"`

                - `required string ToolID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

              - `class ServerToolCaller20260120`

                - `JsonElement Type = "code_execution_20260120"`

                - `required string ToolID`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `required IReadOnlyDictionary<string, JsonElement> Input`

            - `required string Name`

              minLength: 1

            - `string? ToolsetName`

              For a toolset member tool_use, the toolset family.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `class ServerToolUseBlock`

            - `JsonElement Type = "server_tool_use"`

            - `required string ID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `required Caller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

            - `required IReadOnlyDictionary<string, JsonElement> Input`

            - `required Name Name`

              - `WebSearch("web_search")`

              - `WebFetch("web_fetch")`

              - `CodeExecution("code_execution")`

              - `BashCodeExecution("bash_code_execution")`

              - `TextEditorCodeExecution("text_editor_code_execution")`

              - `ToolSearchToolRegex("tool_search_tool_regex")`

              - `ToolSearchToolBm25("tool_search_tool_bm25")`

          - `class WebSearchToolResultBlock`

            - `JsonElement Type = "web_search_tool_result"`

            - `required WebSearchToolResultBlockCaller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

            - `required WebSearchToolResultBlockContent Content`

              - `class WebSearchToolResultError`

                - `JsonElement Type = "web_search_tool_result_error"`

                - `required WebSearchToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `MaxUsesExceeded("max_uses_exceeded")`

                  - `TooManyRequests("too_many_requests")`

                  - `QueryTooLong("query_too_long")`

                  - `RequestTooLarge("request_too_large")`

              - `IReadOnlyList<WebSearchResultBlock>`

                - `JsonElement Type = "web_search_result"`

                - `required string EncryptedContent`

                - `required string? PageAge`

                - `required string Title`

                - `required string Url`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class WebFetchToolResultBlock`

            - `JsonElement Type = "web_fetch_tool_result"`

            - `required WebFetchToolResultBlockCaller Caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

            - `required WebFetchToolResultBlockContent Content`

              - `class WebFetchToolResultErrorBlock`

                - `JsonElement Type = "web_fetch_tool_result_error"`

                - `required WebFetchToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `UrlTooLong("url_too_long")`

                  - `UrlNotAllowed("url_not_allowed")`

                  - `UrlNotInPriorContext("url_not_in_prior_context")`

                  - `UrlNotAccessible("url_not_accessible")`

                  - `UnsupportedContentType("unsupported_content_type")`

                  - `TooManyRequests("too_many_requests")`

                  - `MaxUsesExceeded("max_uses_exceeded")`

                  - `Unavailable("unavailable")`

                  - `ContentTooLarge("content_too_large")`

              - `class WebFetchBlock`

                - `JsonElement Type = "web_fetch_result"`

                - `required DocumentBlock Content`

                  - `JsonElement Type = "document"`

                  - `required CitationsConfig? Citations`

                    Citation configuration for the document

                    - `required bool Enabled`

                  - `required Source Source`

                    - `class Base64PdfSource`

                      - `JsonElement Type = "base64"`

                      - `required string Data`

                        format: byte

                      - `JsonElement MediaType = "application/pdf"`

                    - `class PlainTextSource`

                      - `JsonElement Type = "text"`

                      - `required string Data`

                      - `JsonElement MediaType = "text/plain"`

                  - `required string? Title`

                    The title of the document

                - `required string? RetrievedAt`

                  ISO 8601 timestamp when the content was retrieved

                - `required string Url`

                  Fetched content URL

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class CodeExecutionToolResultBlock`

            - `JsonElement Type = "code_execution_tool_result"`

            - `required CodeExecutionToolResultBlockContent Content`

              - `class CodeExecutionToolResultError`

                - `JsonElement Type = "code_execution_tool_result_error"`

                - `required CodeExecutionToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

              - `class CodeExecutionResultBlock`

                - `JsonElement Type = "code_execution_result"`

                - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

                  - `JsonElement Type = "code_execution_output"`

                  - `required string FileID`

                - `required long ReturnCode`

                - `required string Stderr`

                - `required string Stdout`

              - `class EncryptedCodeExecutionResultBlock`

                The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

                The API returns this block in place of `code_execution_result` when the code called the web search tool.

                See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=csharp) to learn more about programmatic tool calling.

                - `JsonElement Type = "encrypted_code_execution_result"`

                - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

                  - `JsonElement Type = "code_execution_output"`

                  - `required string FileID`

                - `required string EncryptedStdout`

                - `required long ReturnCode`

                - `required string Stderr`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class BashCodeExecutionToolResultBlock`

            - `JsonElement Type = "bash_code_execution_tool_result"`

            - `required Content Content`

              - `class BashCodeExecutionToolResultError`

                - `JsonElement Type = "bash_code_execution_tool_result_error"`

                - `required BashCodeExecutionToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

                  - `OutputFileTooLarge("output_file_too_large")`

              - `class BashCodeExecutionResultBlock`

                - `JsonElement Type = "bash_code_execution_result"`

                - `required IReadOnlyList<BashCodeExecutionOutputBlock> Content`

                  - `JsonElement Type = "bash_code_execution_output"`

                  - `required string FileID`

                - `required long ReturnCode`

                - `required string Stderr`

                - `required string Stdout`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class TextEditorCodeExecutionToolResultBlock`

            - `JsonElement Type = "text_editor_code_execution_tool_result"`

            - `required TextEditorCodeExecutionToolResultBlockContent Content`

              - `class TextEditorCodeExecutionToolResultError`

                - `JsonElement Type = "text_editor_code_execution_tool_result_error"`

                - `required TextEditorCodeExecutionToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

                  - `FileNotFound("file_not_found")`

                - `required string? ErrorMessage`

              - `class TextEditorCodeExecutionViewResultBlock`

                - `JsonElement Type = "text_editor_code_execution_view_result"`

                - `required string Content`

                - `required FileType FileType`

                  - `Text("text")`

                  - `Image("image")`

                  - `Pdf("pdf")`

                - `required long? NumLines`

                - `required long? StartLine`

                - `required long? TotalLines`

              - `class TextEditorCodeExecutionCreateResultBlock`

                - `JsonElement Type = "text_editor_code_execution_create_result"`

                - `required bool IsFileUpdate`

              - `class TextEditorCodeExecutionStrReplaceResultBlock`

                - `JsonElement Type = "text_editor_code_execution_str_replace_result"`

                - `required IReadOnlyList<string>? Lines`

                - `required long? NewLines`

                - `required long? NewStart`

                - `required long? OldLines`

                - `required long? OldStart`

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class ToolSearchToolResultBlock`

            - `JsonElement Type = "tool_search_tool_result"`

            - `required ToolSearchToolResultBlockContent Content`

              - `class ToolSearchToolResultError`

                - `JsonElement Type = "tool_search_tool_result_error"`

                - `required ToolSearchToolResultErrorCode ErrorCode`

                  - `InvalidToolInput("invalid_tool_input")`

                  - `Unavailable("unavailable")`

                  - `TooManyRequests("too_many_requests")`

                  - `ExecutionTimeExceeded("execution_time_exceeded")`

                - `required string? ErrorMessage`

              - `class ToolSearchToolSearchResultBlock`

                - `JsonElement Type = "tool_search_tool_search_result"`

                - `required IReadOnlyList<ToolReferenceBlock> ToolReferences`

                  - `JsonElement Type = "tool_reference"`

                  - `required string ToolName`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

            - `required string ToolUseID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class ContainerUploadBlock`

            Response model for a file uploaded to the container.

            - `JsonElement Type = "container_upload"`

            - `required string FileID`

        - `required Diagnostics? Diagnostics`

          Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

          - `required CacheMissReason? CacheMissReason`

            Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

            - `class CacheMissModelChanged`

              A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "model_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissSystemChanged`

              A `cache_miss_reason` for a request whose `system` differs from the previous request's.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "system_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissToolsChanged`

              A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "tools_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissMessagesChanged`

              A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "messages_changed"`

              - `required long CacheMissedInputTokens`

                Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

            - `class CacheMissPreviousMessageNotFound`

              A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

              This doesn't mean that this request changed.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "previous_message_not_found"`

            - `class CacheMissUnavailable`

              A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

              This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

              See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

              - `JsonElement Type = "unavailable"`

        - `required Model Model`

          The model that will complete your prompt.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `ClaudeOpus5_6("claude-opus-5-6")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `ClaudeSonnet5_6("claude-sonnet-5-6")`

            Efficient model for coding and agents

          - `ClaudeFable5_2("claude-fable-5-2")`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `ClaudeMythos5_2("claude-mythos-5-2")`

            Built for the most demanding cybersecurity and life sciences research, available through verification programs

          - `ClaudeHaiku5_5("claude-haiku-5-5")`

            Fastest model for high-volume, real-time tasks

          - `ClaudeSonnet5_5("claude-sonnet-5-5")`

            Efficient model for coding and agents

          - `ClaudeFable5_1("claude-fable-5-1")`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `ClaudeOpus5_5("claude-opus-5-5")`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `ClaudeMythos5_1("claude-mythos-5-1")`

            Our most capable model for cybersecurity and biology research, available through trusted access programs

          - `ClaudeSonnet5("claude-sonnet-5")`

            Efficient model for coding and agents

          - `ClaudeFable5("claude-fable-5")`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `ClaudeMythos5("claude-mythos-5")`

            Most capable model for cybersecurity and biology research

          - `ClaudeOpus5("claude-opus-5")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_8("claude-opus-4-8")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_7("claude-opus-4-7")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_6("claude-opus-4-6")`

            Powerful intelligence for long-running agents and coding

          - `ClaudeSonnet4_6("claude-sonnet-4-6")`

            Best combination of speed and intelligence

          - `ClaudeHaiku4_5("claude-haiku-4-5")`

          - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

          - `ClaudeOpus4_5("claude-opus-4-5")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `JsonElement Role = "assistant"`

          Conversational role of the generated message.

          This will always be `"assistant"`.

        - `required RefusalStopDetails? StopDetails`

          Structured information about why model output stopped.

          This is `null` when the `stop_reason` has no additional detail to report.

          - `JsonElement Type = "refusal"`

          - `required Category? Category`

            The policy category that triggered the refusal.

            `null` when the refusal doesn't map to a named category.

            - `Cyber("cyber")`

              The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

            - `Bio("bio")`

              The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

            - `FrontierLlm("frontier_llm")`

              The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

            - `ReasoningExtraction("reasoning_extraction")`

              The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=csharp).

            - `GeneralHarms("general_harms")`

              The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

            - `Cryptanalysis("cryptanalysis")`

              The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

          - `required string? Explanation`

            Human-readable explanation of the refusal.

            This text is not guaranteed to be stable. `null` when no explanation is available for the category.

        - `required StopReason? StopReason`

          The reason the response stopped.

          Possible values:

          * `"end_turn"`: The model reached a natural stopping point.
          * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
          * `"stop_sequence"`: The model generated one of your `stop_sequences`.
          * `"tool_use"`: The model called one or more tools.
          * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
          * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
          * `"model_context_window_exceeded"`: The model reached its context window limit.
          * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

          This value is null only in the `message_start` event of a streaming response.

          - `EndTurn("end_turn")`

          - `MaxTokens("max_tokens")`

          - `StopSequence("stop_sequence")`

          - `ToolUse("tool_use")`

          - `PauseTurn("pause_turn")`

          - `Refusal("refusal")`

          - `ModelContextWindowExceeded("model_context_window_exceeded")`

          - `SchemaEnforcementFailed("schema_enforcement_failed")`

        - `required string? StopSequence`

          Which custom stop sequence was generated, if any.

          This value will be a non-null string if one of your custom stop sequences was generated.

        - `required Usage Usage`

          Billing and rate-limit usage.

          Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

          Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

          For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

          Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

          - `required CacheCreation? CacheCreation`

            Breakdown of cached tokens by TTL

            - `required long Ephemeral1hInputTokens`

              The number of input tokens used to create the 1 hour cache entry.

              minimum: 0

            - `required long Ephemeral5mInputTokens`

              The number of input tokens used to create the 5 minute cache entry.

              minimum: 0

          - `required long? CacheCreationInputTokens`

            The number of input tokens used to create the cache entry.

            minimum: 0

          - `required long? CacheReadInputTokens`

            The number of input tokens read from the cache.

            minimum: 0

          - `required string? InferenceGeo`

            The geographic region where inference was performed for this request.

          - `required long InputTokens`

            The number of input tokens which were used.

            minimum: 0

          - `required long OutputTokens`

            The number of output tokens which were used.

            minimum: 0

          - `required OutputTokensDetails? OutputTokensDetails`

            Breakdown of output tokens by category.

            `output_tokens` remains the inclusive, authoritative total used for billing.
            This object provides a read-only decomposition for observability — for example,
            how many of the billed output tokens were spent on internal reasoning that may
            have been summarized before being returned to you.

            - `required long ThinkingTokens`

              Number of output tokens the model generated as internal reasoning, including
              the thinking-block delimiter tokens.

              Reflects the raw reasoning the model produced, not the (possibly shorter)
              summarized thinking text returned in the response body. It may differ from the model's exact
              generation count by a small number of tokens. Always ≤ `output_tokens`;
              `output_tokens - thinking_tokens` approximates the non-reasoning output.

              minimum: 0

          - `required ServerToolUsage? ServerToolUse`

            The number of server tool requests.

            - `required long WebFetchRequests`

              The number of web fetch tool requests.

              minimum: 0

            - `required long WebSearchRequests`

              The number of web search tool requests.

              minimum: 0

          - `required UsageServiceTier? ServiceTier`

            If the request used the priority, standard, or batch tier.

            - `Standard("standard")`

            - `Priority("priority")`

            - `Batch("batch")`

          - `required UsageSpeed? Speed`

            The inference speed mode used for this request.

            - `Standard("standard")`

            - `Fast("fast")`

    - `class MessageBatchErroredResult`

      - `JsonElement Type = "errored"`

      - `required ErrorResponse Error`

        - `JsonElement Type = "error"`

        - `required ErrorObject Error`

          - `class InvalidRequestError`

            - `JsonElement Type = "invalid_request_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class AuthenticationError`

            - `JsonElement Type = "authentication_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class BillingError`

            - `JsonElement Type = "billing_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class PermissionError`

            - `JsonElement Type = "permission_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class NotFoundError`

            - `JsonElement Type = "not_found_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class RateLimitError`

            - `JsonElement Type = "rate_limit_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class GatewayTimeoutError`

            - `JsonElement Type = "timeout_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class ApiErrorObject`

            - `JsonElement Type = "api_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

          - `class OverloadedError`

            - `JsonElement Type = "overloaded_error"`

              The broad category of the error.

            - `required string Message`

              A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `required string? RequestID`

    - `class MessageBatchCanceledResult`

      - `JsonElement Type = "canceled"`

    - `class MessageBatchExpiredResult`

      - `JsonElement Type = "expired"`

### Message Batch Request Counts

- `class MessageBatchRequestCounts`

  - `required long Canceled`

    Number of requests in the Message Batch that have been canceled.

    This is zero until processing of the entire Message Batch has ended.

  - `required long Errored`

    Number of requests in the Message Batch that encountered an error.

    This is zero until processing of the entire Message Batch has ended.

  - `required long Expired`

    Number of requests in the Message Batch that have expired.

    This is zero until processing of the entire Message Batch has ended.

  - `required long Processing`

    Number of requests in the Message Batch that are processing.

  - `required long Succeeded`

    Number of requests in the Message Batch that have completed successfully.

    This is zero until processing of the entire Message Batch has ended.

### Message Batch Result

- `class MessageBatchResult: union`

  Processing result for this request.

  Contains a Message output if processing was successful, an error response if processing failed, or the reason why processing was not attempted, such as cancellation or expiration.

  - `class MessageBatchSucceededResult`

    - `JsonElement Type = "succeeded"`

    - `required Message Message`

      - `JsonElement Type = "message"`

        Object type.

        For Messages, this is always `"message"`.

      - `required string ID`

        Unique object identifier.

        The format and length of IDs may change over time.

      - `required Container? Container`

        Information about the container used in this request.

        This will be non-null if a container tool (e.g. code execution) was used.

        - `required string ID`

          Identifier for the container used in this request

        - `required DateTimeOffset ExpiresAt`

          The time at which the container will expire.

          format: date-time

        - `required IReadOnlyList<ContainerSkill>? Skills`

          Skills loaded in the container

          - `required ContainerSkillType Type`

            Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

            - `Anthropic("anthropic")`

            - `Custom("custom")`

          - `required string SkillID`

            Skill ID

            minLength: 1, maxLength: 64

          - `required string Version`

            The resolved version: a skill version ID for custom skills.

            minLength: 1, maxLength: 64

      - `required IReadOnlyList<ContentBlock> Content`

        Content generated by the model.

        This is an array of content blocks, each of which has a `type` that determines its shape.

        Example:

        ```json
        [{"type": "text", "text": "Hi, I'm Claude."}]
        ```

        If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

        For example, if the input `messages` were:

        ```json
        [
          {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
          {"role": "assistant", "content": "The best answer is ("}
        ]
        ```

        Then the response `content` might be:

        ```json
        [{"type": "text", "text": "B)"}]
        ```

        - `class TextBlock`

          - `JsonElement Type = "text"`

          - `required IReadOnlyList<TextCitation>? Citations`

            Citations supporting the text block.

            The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

            - `class CitationCharLocation`

              - `JsonElement Type = "char_location"`

              - `required string CitedText`

              - `required long DocumentIndex`

                minimum: 0

              - `required string? DocumentTitle`

              - `required long EndCharIndex`

              - `required string? FileID`

              - `required long StartCharIndex`

                minimum: 0

            - `class CitationPageLocation`

              - `JsonElement Type = "page_location"`

              - `required string CitedText`

              - `required long DocumentIndex`

                minimum: 0

              - `required string? DocumentTitle`

              - `required long EndPageNumber`

              - `required string? FileID`

              - `required long StartPageNumber`

                minimum: 1

            - `class CitationContentBlockLocation`

              - `JsonElement Type = "content_block_location"`

              - `required string CitedText`

                The full text of the cited block range, concatenated.

                Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

              - `required long DocumentIndex`

                minimum: 0

              - `required string? DocumentTitle`

              - `required long EndBlockIndex`

                Exclusive 0-based end index of the cited block range in the source's `content` array.

                Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

              - `required string? FileID`

              - `required long StartBlockIndex`

                0-based index of the first cited block in the source's `content` array.

                minimum: 0

            - `class CitationsWebSearchResultLocation`

              - `JsonElement Type = "web_search_result_location"`

              - `required string CitedText`

              - `required string EncryptedIndex`

              - `required string? Title`

                maxLength: 512

              - `required string Url`

            - `class CitationsSearchResultLocation`

              - `JsonElement Type = "search_result_location"`

              - `required string CitedText`

                The full text of the cited block range, concatenated.

                Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

              - `required long EndBlockIndex`

                Exclusive 0-based end index of the cited block range in the source's `content` array.

                Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

              - `required long SearchResultIndex`

                0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                Counted separately from `document_index`; server-side web search results are not included in this count.

                minimum: 0

              - `required string Source`

              - `required long StartBlockIndex`

                0-based index of the first cited block in the source's `content` array.

                minimum: 0

              - `required string? Title`

          - `required string Text`

        - `class ThinkingBlock`

          - `JsonElement Type = "thinking"`

          - `required string Signature`

            A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

            This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

            See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp) for details.

          - `required string Thinking`

            The text of Claude's thinking process for this block.

        - `class RedactedThinkingBlock`

          - `JsonElement Type = "redacted_thinking"`

          - `required string Data`

            The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

            Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

            See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp#redacted-thinking-blocks) for details.

        - `class ToolUseBlock`

          - `JsonElement Type = "tool_use"`

          - `required string ID`

            pattern: ^[a-zA-Z0-9_-]+$

          - `required ToolUseBlockCaller Caller`

            - `class DirectCaller`

              Tool invocation directly from the model.

              - `JsonElement Type = "direct"`

            - `class ServerToolCaller`

              Tool invocation generated by a server-side tool.

              - `JsonElement Type = "code_execution_20250825"`

              - `required string ToolID`

                pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `class ServerToolCaller20260120`

              - `JsonElement Type = "code_execution_20260120"`

              - `required string ToolID`

                pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `required IReadOnlyDictionary<string, JsonElement> Input`

          - `required string Name`

            minLength: 1

          - `string? ToolsetName`

            For a toolset member tool_use, the toolset family.

            minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

        - `class ServerToolUseBlock`

          - `JsonElement Type = "server_tool_use"`

          - `required string ID`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `required Caller Caller`

            - `class DirectCaller`

              Tool invocation directly from the model.

            - `class ServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class ServerToolCaller20260120`

          - `required IReadOnlyDictionary<string, JsonElement> Input`

          - `required Name Name`

            - `WebSearch("web_search")`

            - `WebFetch("web_fetch")`

            - `CodeExecution("code_execution")`

            - `BashCodeExecution("bash_code_execution")`

            - `TextEditorCodeExecution("text_editor_code_execution")`

            - `ToolSearchToolRegex("tool_search_tool_regex")`

            - `ToolSearchToolBm25("tool_search_tool_bm25")`

        - `class WebSearchToolResultBlock`

          - `JsonElement Type = "web_search_tool_result"`

          - `required WebSearchToolResultBlockCaller Caller`

            - `class DirectCaller`

              Tool invocation directly from the model.

            - `class ServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class ServerToolCaller20260120`

          - `required WebSearchToolResultBlockContent Content`

            - `class WebSearchToolResultError`

              - `JsonElement Type = "web_search_tool_result_error"`

              - `required WebSearchToolResultErrorCode ErrorCode`

                - `InvalidToolInput("invalid_tool_input")`

                - `Unavailable("unavailable")`

                - `MaxUsesExceeded("max_uses_exceeded")`

                - `TooManyRequests("too_many_requests")`

                - `QueryTooLong("query_too_long")`

                - `RequestTooLarge("request_too_large")`

            - `IReadOnlyList<WebSearchResultBlock>`

              - `JsonElement Type = "web_search_result"`

              - `required string EncryptedContent`

              - `required string? PageAge`

              - `required string Title`

              - `required string Url`

          - `required string ToolUseID`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class WebFetchToolResultBlock`

          - `JsonElement Type = "web_fetch_tool_result"`

          - `required WebFetchToolResultBlockCaller Caller`

            - `class DirectCaller`

              Tool invocation directly from the model.

            - `class ServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class ServerToolCaller20260120`

          - `required WebFetchToolResultBlockContent Content`

            - `class WebFetchToolResultErrorBlock`

              - `JsonElement Type = "web_fetch_tool_result_error"`

              - `required WebFetchToolResultErrorCode ErrorCode`

                - `InvalidToolInput("invalid_tool_input")`

                - `UrlTooLong("url_too_long")`

                - `UrlNotAllowed("url_not_allowed")`

                - `UrlNotInPriorContext("url_not_in_prior_context")`

                - `UrlNotAccessible("url_not_accessible")`

                - `UnsupportedContentType("unsupported_content_type")`

                - `TooManyRequests("too_many_requests")`

                - `MaxUsesExceeded("max_uses_exceeded")`

                - `Unavailable("unavailable")`

                - `ContentTooLarge("content_too_large")`

            - `class WebFetchBlock`

              - `JsonElement Type = "web_fetch_result"`

              - `required DocumentBlock Content`

                - `JsonElement Type = "document"`

                - `required CitationsConfig? Citations`

                  Citation configuration for the document

                  - `required bool Enabled`

                - `required Source Source`

                  - `class Base64PdfSource`

                    - `JsonElement Type = "base64"`

                    - `required string Data`

                      format: byte

                    - `JsonElement MediaType = "application/pdf"`

                  - `class PlainTextSource`

                    - `JsonElement Type = "text"`

                    - `required string Data`

                    - `JsonElement MediaType = "text/plain"`

                - `required string? Title`

                  The title of the document

              - `required string? RetrievedAt`

                ISO 8601 timestamp when the content was retrieved

              - `required string Url`

                Fetched content URL

          - `required string ToolUseID`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class CodeExecutionToolResultBlock`

          - `JsonElement Type = "code_execution_tool_result"`

          - `required CodeExecutionToolResultBlockContent Content`

            - `class CodeExecutionToolResultError`

              - `JsonElement Type = "code_execution_tool_result_error"`

              - `required CodeExecutionToolResultErrorCode ErrorCode`

                - `InvalidToolInput("invalid_tool_input")`

                - `Unavailable("unavailable")`

                - `TooManyRequests("too_many_requests")`

                - `ExecutionTimeExceeded("execution_time_exceeded")`

            - `class CodeExecutionResultBlock`

              - `JsonElement Type = "code_execution_result"`

              - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

                - `JsonElement Type = "code_execution_output"`

                - `required string FileID`

              - `required long ReturnCode`

              - `required string Stderr`

              - `required string Stdout`

            - `class EncryptedCodeExecutionResultBlock`

              The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

              The API returns this block in place of `code_execution_result` when the code called the web search tool.

              See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=csharp) to learn more about programmatic tool calling.

              - `JsonElement Type = "encrypted_code_execution_result"`

              - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

                - `JsonElement Type = "code_execution_output"`

                - `required string FileID`

              - `required string EncryptedStdout`

              - `required long ReturnCode`

              - `required string Stderr`

          - `required string ToolUseID`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class BashCodeExecutionToolResultBlock`

          - `JsonElement Type = "bash_code_execution_tool_result"`

          - `required Content Content`

            - `class BashCodeExecutionToolResultError`

              - `JsonElement Type = "bash_code_execution_tool_result_error"`

              - `required BashCodeExecutionToolResultErrorCode ErrorCode`

                - `InvalidToolInput("invalid_tool_input")`

                - `Unavailable("unavailable")`

                - `TooManyRequests("too_many_requests")`

                - `ExecutionTimeExceeded("execution_time_exceeded")`

                - `OutputFileTooLarge("output_file_too_large")`

            - `class BashCodeExecutionResultBlock`

              - `JsonElement Type = "bash_code_execution_result"`

              - `required IReadOnlyList<BashCodeExecutionOutputBlock> Content`

                - `JsonElement Type = "bash_code_execution_output"`

                - `required string FileID`

              - `required long ReturnCode`

              - `required string Stderr`

              - `required string Stdout`

          - `required string ToolUseID`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class TextEditorCodeExecutionToolResultBlock`

          - `JsonElement Type = "text_editor_code_execution_tool_result"`

          - `required TextEditorCodeExecutionToolResultBlockContent Content`

            - `class TextEditorCodeExecutionToolResultError`

              - `JsonElement Type = "text_editor_code_execution_tool_result_error"`

              - `required TextEditorCodeExecutionToolResultErrorCode ErrorCode`

                - `InvalidToolInput("invalid_tool_input")`

                - `Unavailable("unavailable")`

                - `TooManyRequests("too_many_requests")`

                - `ExecutionTimeExceeded("execution_time_exceeded")`

                - `FileNotFound("file_not_found")`

              - `required string? ErrorMessage`

            - `class TextEditorCodeExecutionViewResultBlock`

              - `JsonElement Type = "text_editor_code_execution_view_result"`

              - `required string Content`

              - `required FileType FileType`

                - `Text("text")`

                - `Image("image")`

                - `Pdf("pdf")`

              - `required long? NumLines`

              - `required long? StartLine`

              - `required long? TotalLines`

            - `class TextEditorCodeExecutionCreateResultBlock`

              - `JsonElement Type = "text_editor_code_execution_create_result"`

              - `required bool IsFileUpdate`

            - `class TextEditorCodeExecutionStrReplaceResultBlock`

              - `JsonElement Type = "text_editor_code_execution_str_replace_result"`

              - `required IReadOnlyList<string>? Lines`

              - `required long? NewLines`

              - `required long? NewStart`

              - `required long? OldLines`

              - `required long? OldStart`

          - `required string ToolUseID`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class ToolSearchToolResultBlock`

          - `JsonElement Type = "tool_search_tool_result"`

          - `required ToolSearchToolResultBlockContent Content`

            - `class ToolSearchToolResultError`

              - `JsonElement Type = "tool_search_tool_result_error"`

              - `required ToolSearchToolResultErrorCode ErrorCode`

                - `InvalidToolInput("invalid_tool_input")`

                - `Unavailable("unavailable")`

                - `TooManyRequests("too_many_requests")`

                - `ExecutionTimeExceeded("execution_time_exceeded")`

              - `required string? ErrorMessage`

            - `class ToolSearchToolSearchResultBlock`

              - `JsonElement Type = "tool_search_tool_search_result"`

              - `required IReadOnlyList<ToolReferenceBlock> ToolReferences`

                - `JsonElement Type = "tool_reference"`

                - `required string ToolName`

                  minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

          - `required string ToolUseID`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class ContainerUploadBlock`

          Response model for a file uploaded to the container.

          - `JsonElement Type = "container_upload"`

          - `required string FileID`

      - `required Diagnostics? Diagnostics`

        Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

        - `required CacheMissReason? CacheMissReason`

          Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

          - `class CacheMissModelChanged`

            A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonElement Type = "model_changed"`

            - `required long CacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class CacheMissSystemChanged`

            A `cache_miss_reason` for a request whose `system` differs from the previous request's.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonElement Type = "system_changed"`

            - `required long CacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class CacheMissToolsChanged`

            A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonElement Type = "tools_changed"`

            - `required long CacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class CacheMissMessagesChanged`

            A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonElement Type = "messages_changed"`

            - `required long CacheMissedInputTokens`

              Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

          - `class CacheMissPreviousMessageNotFound`

            A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

            This doesn't mean that this request changed.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonElement Type = "previous_message_not_found"`

          - `class CacheMissUnavailable`

            A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

            This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

            See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

            - `JsonElement Type = "unavailable"`

      - `required Model Model`

        The model that will complete your prompt.

        See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

        - `ClaudeOpus5_6("claude-opus-5-6")`

          Powerful intelligence for coding, knowledge work, and long-running agents

        - `ClaudeSonnet5_6("claude-sonnet-5-6")`

          Efficient model for coding and agents

        - `ClaudeFable5_2("claude-fable-5-2")`

          Built for the most ambitious work in coding, enterprise workflows, and the sciences

        - `ClaudeMythos5_2("claude-mythos-5-2")`

          Built for the most demanding cybersecurity and life sciences research, available through verification programs

        - `ClaudeHaiku5_5("claude-haiku-5-5")`

          Fastest model for high-volume, real-time tasks

        - `ClaudeSonnet5_5("claude-sonnet-5-5")`

          Efficient model for coding and agents

        - `ClaudeFable5_1("claude-fable-5-1")`

          Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

        - `ClaudeOpus5_5("claude-opus-5-5")`

          Powerful intelligence for coding, knowledge work, and long-running agents

        - `ClaudeMythos5_1("claude-mythos-5-1")`

          Our most capable model for cybersecurity and biology research, available through trusted access programs

        - `ClaudeSonnet5("claude-sonnet-5")`

          Efficient model for coding and agents

        - `ClaudeFable5("claude-fable-5")`

          Next generation of intelligence for the hardest knowledge work and coding problems

        - `ClaudeMythos5("claude-mythos-5")`

          Most capable model for cybersecurity and biology research

        - `ClaudeOpus5("claude-opus-5")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_8("claude-opus-4-8")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_7("claude-opus-4-7")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_6("claude-opus-4-6")`

          Powerful intelligence for long-running agents and coding

        - `ClaudeSonnet4_6("claude-sonnet-4-6")`

          Best combination of speed and intelligence

        - `ClaudeHaiku4_5("claude-haiku-4-5")`

        - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

        - `ClaudeOpus4_5("claude-opus-4-5")`

          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

          Powerful intelligence for long-running agents and coding

        - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

          Powerful intelligence for long-running agents and coding

      - `JsonElement Role = "assistant"`

        Conversational role of the generated message.

        This will always be `"assistant"`.

      - `required RefusalStopDetails? StopDetails`

        Structured information about why model output stopped.

        This is `null` when the `stop_reason` has no additional detail to report.

        - `JsonElement Type = "refusal"`

        - `required Category? Category`

          The policy category that triggered the refusal.

          `null` when the refusal doesn't map to a named category.

          - `Cyber("cyber")`

            The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

          - `Bio("bio")`

            The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

          - `FrontierLlm("frontier_llm")`

            The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

          - `ReasoningExtraction("reasoning_extraction")`

            The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=csharp).

          - `GeneralHarms("general_harms")`

            The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

          - `Cryptanalysis("cryptanalysis")`

            The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

        - `required string? Explanation`

          Human-readable explanation of the refusal.

          This text is not guaranteed to be stable. `null` when no explanation is available for the category.

      - `required StopReason? StopReason`

        The reason the response stopped.

        Possible values:

        * `"end_turn"`: The model reached a natural stopping point.
        * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
        * `"stop_sequence"`: The model generated one of your `stop_sequences`.
        * `"tool_use"`: The model called one or more tools.
        * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
        * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
        * `"model_context_window_exceeded"`: The model reached its context window limit.
        * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

        This value is null only in the `message_start` event of a streaming response.

        - `EndTurn("end_turn")`

        - `MaxTokens("max_tokens")`

        - `StopSequence("stop_sequence")`

        - `ToolUse("tool_use")`

        - `PauseTurn("pause_turn")`

        - `Refusal("refusal")`

        - `ModelContextWindowExceeded("model_context_window_exceeded")`

        - `SchemaEnforcementFailed("schema_enforcement_failed")`

      - `required string? StopSequence`

        Which custom stop sequence was generated, if any.

        This value will be a non-null string if one of your custom stop sequences was generated.

      - `required Usage Usage`

        Billing and rate-limit usage.

        Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

        Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

        For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

        Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

        - `required CacheCreation? CacheCreation`

          Breakdown of cached tokens by TTL

          - `required long Ephemeral1hInputTokens`

            The number of input tokens used to create the 1 hour cache entry.

            minimum: 0

          - `required long Ephemeral5mInputTokens`

            The number of input tokens used to create the 5 minute cache entry.

            minimum: 0

        - `required long? CacheCreationInputTokens`

          The number of input tokens used to create the cache entry.

          minimum: 0

        - `required long? CacheReadInputTokens`

          The number of input tokens read from the cache.

          minimum: 0

        - `required string? InferenceGeo`

          The geographic region where inference was performed for this request.

        - `required long InputTokens`

          The number of input tokens which were used.

          minimum: 0

        - `required long OutputTokens`

          The number of output tokens which were used.

          minimum: 0

        - `required OutputTokensDetails? OutputTokensDetails`

          Breakdown of output tokens by category.

          `output_tokens` remains the inclusive, authoritative total used for billing.
          This object provides a read-only decomposition for observability — for example,
          how many of the billed output tokens were spent on internal reasoning that may
          have been summarized before being returned to you.

          - `required long ThinkingTokens`

            Number of output tokens the model generated as internal reasoning, including
            the thinking-block delimiter tokens.

            Reflects the raw reasoning the model produced, not the (possibly shorter)
            summarized thinking text returned in the response body. It may differ from the model's exact
            generation count by a small number of tokens. Always ≤ `output_tokens`;
            `output_tokens - thinking_tokens` approximates the non-reasoning output.

            minimum: 0

        - `required ServerToolUsage? ServerToolUse`

          The number of server tool requests.

          - `required long WebFetchRequests`

            The number of web fetch tool requests.

            minimum: 0

          - `required long WebSearchRequests`

            The number of web search tool requests.

            minimum: 0

        - `required UsageServiceTier? ServiceTier`

          If the request used the priority, standard, or batch tier.

          - `Standard("standard")`

          - `Priority("priority")`

          - `Batch("batch")`

        - `required UsageSpeed? Speed`

          The inference speed mode used for this request.

          - `Standard("standard")`

          - `Fast("fast")`

  - `class MessageBatchErroredResult`

    - `JsonElement Type = "errored"`

    - `required ErrorResponse Error`

      - `JsonElement Type = "error"`

      - `required ErrorObject Error`

        - `class InvalidRequestError`

          - `JsonElement Type = "invalid_request_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class AuthenticationError`

          - `JsonElement Type = "authentication_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class BillingError`

          - `JsonElement Type = "billing_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class PermissionError`

          - `JsonElement Type = "permission_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class NotFoundError`

          - `JsonElement Type = "not_found_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class RateLimitError`

          - `JsonElement Type = "rate_limit_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class GatewayTimeoutError`

          - `JsonElement Type = "timeout_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class ApiErrorObject`

          - `JsonElement Type = "api_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

        - `class OverloadedError`

          - `JsonElement Type = "overloaded_error"`

            The broad category of the error.

          - `required string Message`

            A human-readable explanation of the error. Its wording can change, so don't match on it.

      - `required string? RequestID`

  - `class MessageBatchCanceledResult`

    - `JsonElement Type = "canceled"`

  - `class MessageBatchExpiredResult`

    - `JsonElement Type = "expired"`

### Message Batch Succeeded Result

- `class MessageBatchSucceededResult`

  - `JsonElement Type = "succeeded"`

  - `required Message Message`

    - `JsonElement Type = "message"`

      Object type.

      For Messages, this is always `"message"`.

    - `required string ID`

      Unique object identifier.

      The format and length of IDs may change over time.

    - `required Container? Container`

      Information about the container used in this request.

      This will be non-null if a container tool (e.g. code execution) was used.

      - `required string ID`

        Identifier for the container used in this request

      - `required DateTimeOffset ExpiresAt`

        The time at which the container will expire.

        format: date-time

      - `required IReadOnlyList<ContainerSkill>? Skills`

        Skills loaded in the container

        - `required ContainerSkillType Type`

          Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

          - `Anthropic("anthropic")`

          - `Custom("custom")`

        - `required string SkillID`

          Skill ID

          minLength: 1, maxLength: 64

        - `required string Version`

          The resolved version: a skill version ID for custom skills.

          minLength: 1, maxLength: 64

    - `required IReadOnlyList<ContentBlock> Content`

      Content generated by the model.

      This is an array of content blocks, each of which has a `type` that determines its shape.

      Example:

      ```json
      [{"type": "text", "text": "Hi, I'm Claude."}]
      ```

      If the request input `messages` ended with an `assistant` turn, then the response `content` will continue directly from that last turn. You can use this to constrain the model's output.

      For example, if the input `messages` were:

      ```json
      [
        {"role": "user", "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"},
        {"role": "assistant", "content": "The best answer is ("}
      ]
      ```

      Then the response `content` might be:

      ```json
      [{"type": "text", "text": "B)"}]
      ```

      - `class TextBlock`

        - `JsonElement Type = "text"`

        - `required IReadOnlyList<TextCitation>? Citations`

          Citations supporting the text block.

          The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

          - `class CitationCharLocation`

            - `JsonElement Type = "char_location"`

            - `required string CitedText`

            - `required long DocumentIndex`

              minimum: 0

            - `required string? DocumentTitle`

            - `required long EndCharIndex`

            - `required string? FileID`

            - `required long StartCharIndex`

              minimum: 0

          - `class CitationPageLocation`

            - `JsonElement Type = "page_location"`

            - `required string CitedText`

            - `required long DocumentIndex`

              minimum: 0

            - `required string? DocumentTitle`

            - `required long EndPageNumber`

            - `required string? FileID`

            - `required long StartPageNumber`

              minimum: 1

          - `class CitationContentBlockLocation`

            - `JsonElement Type = "content_block_location"`

            - `required string CitedText`

              The full text of the cited block range, concatenated.

              Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

            - `required long DocumentIndex`

              minimum: 0

            - `required string? DocumentTitle`

            - `required long EndBlockIndex`

              Exclusive 0-based end index of the cited block range in the source's `content` array.

              Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

            - `required string? FileID`

            - `required long StartBlockIndex`

              0-based index of the first cited block in the source's `content` array.

              minimum: 0

          - `class CitationsWebSearchResultLocation`

            - `JsonElement Type = "web_search_result_location"`

            - `required string CitedText`

            - `required string EncryptedIndex`

            - `required string? Title`

              maxLength: 512

            - `required string Url`

          - `class CitationsSearchResultLocation`

            - `JsonElement Type = "search_result_location"`

            - `required string CitedText`

              The full text of the cited block range, concatenated.

              Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

            - `required long EndBlockIndex`

              Exclusive 0-based end index of the cited block range in the source's `content` array.

              Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

            - `required long SearchResultIndex`

              0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

              Counted separately from `document_index`; server-side web search results are not included in this count.

              minimum: 0

            - `required string Source`

            - `required long StartBlockIndex`

              0-based index of the first cited block in the source's `content` array.

              minimum: 0

            - `required string? Title`

        - `required string Text`

      - `class ThinkingBlock`

        - `JsonElement Type = "thinking"`

        - `required string Signature`

          A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

          This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

          See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp) for details.

        - `required string Thinking`

          The text of Claude's thinking process for this block.

      - `class RedactedThinkingBlock`

        - `JsonElement Type = "redacted_thinking"`

        - `required string Data`

          The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

          Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

          See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=csharp#redacted-thinking-blocks) for details.

      - `class ToolUseBlock`

        - `JsonElement Type = "tool_use"`

        - `required string ID`

          pattern: ^[a-zA-Z0-9_-]+$

        - `required ToolUseBlockCaller Caller`

          - `class DirectCaller`

            Tool invocation directly from the model.

            - `JsonElement Type = "direct"`

          - `class ServerToolCaller`

            Tool invocation generated by a server-side tool.

            - `JsonElement Type = "code_execution_20250825"`

            - `required string ToolID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `class ServerToolCaller20260120`

            - `JsonElement Type = "code_execution_20260120"`

            - `required string ToolID`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `required IReadOnlyDictionary<string, JsonElement> Input`

        - `required string Name`

          minLength: 1

        - `string? ToolsetName`

          For a toolset member tool_use, the toolset family.

          minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

      - `class ServerToolUseBlock`

        - `JsonElement Type = "server_tool_use"`

        - `required string ID`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `required Caller Caller`

          - `class DirectCaller`

            Tool invocation directly from the model.

          - `class ServerToolCaller`

            Tool invocation generated by a server-side tool.

          - `class ServerToolCaller20260120`

        - `required IReadOnlyDictionary<string, JsonElement> Input`

        - `required Name Name`

          - `WebSearch("web_search")`

          - `WebFetch("web_fetch")`

          - `CodeExecution("code_execution")`

          - `BashCodeExecution("bash_code_execution")`

          - `TextEditorCodeExecution("text_editor_code_execution")`

          - `ToolSearchToolRegex("tool_search_tool_regex")`

          - `ToolSearchToolBm25("tool_search_tool_bm25")`

      - `class WebSearchToolResultBlock`

        - `JsonElement Type = "web_search_tool_result"`

        - `required WebSearchToolResultBlockCaller Caller`

          - `class DirectCaller`

            Tool invocation directly from the model.

          - `class ServerToolCaller`

            Tool invocation generated by a server-side tool.

          - `class ServerToolCaller20260120`

        - `required WebSearchToolResultBlockContent Content`

          - `class WebSearchToolResultError`

            - `JsonElement Type = "web_search_tool_result_error"`

            - `required WebSearchToolResultErrorCode ErrorCode`

              - `InvalidToolInput("invalid_tool_input")`

              - `Unavailable("unavailable")`

              - `MaxUsesExceeded("max_uses_exceeded")`

              - `TooManyRequests("too_many_requests")`

              - `QueryTooLong("query_too_long")`

              - `RequestTooLarge("request_too_large")`

          - `IReadOnlyList<WebSearchResultBlock>`

            - `JsonElement Type = "web_search_result"`

            - `required string EncryptedContent`

            - `required string? PageAge`

            - `required string Title`

            - `required string Url`

        - `required string ToolUseID`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class WebFetchToolResultBlock`

        - `JsonElement Type = "web_fetch_tool_result"`

        - `required WebFetchToolResultBlockCaller Caller`

          - `class DirectCaller`

            Tool invocation directly from the model.

          - `class ServerToolCaller`

            Tool invocation generated by a server-side tool.

          - `class ServerToolCaller20260120`

        - `required WebFetchToolResultBlockContent Content`

          - `class WebFetchToolResultErrorBlock`

            - `JsonElement Type = "web_fetch_tool_result_error"`

            - `required WebFetchToolResultErrorCode ErrorCode`

              - `InvalidToolInput("invalid_tool_input")`

              - `UrlTooLong("url_too_long")`

              - `UrlNotAllowed("url_not_allowed")`

              - `UrlNotInPriorContext("url_not_in_prior_context")`

              - `UrlNotAccessible("url_not_accessible")`

              - `UnsupportedContentType("unsupported_content_type")`

              - `TooManyRequests("too_many_requests")`

              - `MaxUsesExceeded("max_uses_exceeded")`

              - `Unavailable("unavailable")`

              - `ContentTooLarge("content_too_large")`

          - `class WebFetchBlock`

            - `JsonElement Type = "web_fetch_result"`

            - `required DocumentBlock Content`

              - `JsonElement Type = "document"`

              - `required CitationsConfig? Citations`

                Citation configuration for the document

                - `required bool Enabled`

              - `required Source Source`

                - `class Base64PdfSource`

                  - `JsonElement Type = "base64"`

                  - `required string Data`

                    format: byte

                  - `JsonElement MediaType = "application/pdf"`

                - `class PlainTextSource`

                  - `JsonElement Type = "text"`

                  - `required string Data`

                  - `JsonElement MediaType = "text/plain"`

              - `required string? Title`

                The title of the document

            - `required string? RetrievedAt`

              ISO 8601 timestamp when the content was retrieved

            - `required string Url`

              Fetched content URL

        - `required string ToolUseID`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class CodeExecutionToolResultBlock`

        - `JsonElement Type = "code_execution_tool_result"`

        - `required CodeExecutionToolResultBlockContent Content`

          - `class CodeExecutionToolResultError`

            - `JsonElement Type = "code_execution_tool_result_error"`

            - `required CodeExecutionToolResultErrorCode ErrorCode`

              - `InvalidToolInput("invalid_tool_input")`

              - `Unavailable("unavailable")`

              - `TooManyRequests("too_many_requests")`

              - `ExecutionTimeExceeded("execution_time_exceeded")`

          - `class CodeExecutionResultBlock`

            - `JsonElement Type = "code_execution_result"`

            - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

              - `JsonElement Type = "code_execution_output"`

              - `required string FileID`

            - `required long ReturnCode`

            - `required string Stderr`

            - `required string Stdout`

          - `class EncryptedCodeExecutionResultBlock`

            The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

            The API returns this block in place of `code_execution_result` when the code called the web search tool.

            See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=csharp) to learn more about programmatic tool calling.

            - `JsonElement Type = "encrypted_code_execution_result"`

            - `required IReadOnlyList<CodeExecutionOutputBlock> Content`

              - `JsonElement Type = "code_execution_output"`

              - `required string FileID`

            - `required string EncryptedStdout`

            - `required long ReturnCode`

            - `required string Stderr`

        - `required string ToolUseID`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class BashCodeExecutionToolResultBlock`

        - `JsonElement Type = "bash_code_execution_tool_result"`

        - `required Content Content`

          - `class BashCodeExecutionToolResultError`

            - `JsonElement Type = "bash_code_execution_tool_result_error"`

            - `required BashCodeExecutionToolResultErrorCode ErrorCode`

              - `InvalidToolInput("invalid_tool_input")`

              - `Unavailable("unavailable")`

              - `TooManyRequests("too_many_requests")`

              - `ExecutionTimeExceeded("execution_time_exceeded")`

              - `OutputFileTooLarge("output_file_too_large")`

          - `class BashCodeExecutionResultBlock`

            - `JsonElement Type = "bash_code_execution_result"`

            - `required IReadOnlyList<BashCodeExecutionOutputBlock> Content`

              - `JsonElement Type = "bash_code_execution_output"`

              - `required string FileID`

            - `required long ReturnCode`

            - `required string Stderr`

            - `required string Stdout`

        - `required string ToolUseID`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class TextEditorCodeExecutionToolResultBlock`

        - `JsonElement Type = "text_editor_code_execution_tool_result"`

        - `required TextEditorCodeExecutionToolResultBlockContent Content`

          - `class TextEditorCodeExecutionToolResultError`

            - `JsonElement Type = "text_editor_code_execution_tool_result_error"`

            - `required TextEditorCodeExecutionToolResultErrorCode ErrorCode`

              - `InvalidToolInput("invalid_tool_input")`

              - `Unavailable("unavailable")`

              - `TooManyRequests("too_many_requests")`

              - `ExecutionTimeExceeded("execution_time_exceeded")`

              - `FileNotFound("file_not_found")`

            - `required string? ErrorMessage`

          - `class TextEditorCodeExecutionViewResultBlock`

            - `JsonElement Type = "text_editor_code_execution_view_result"`

            - `required string Content`

            - `required FileType FileType`

              - `Text("text")`

              - `Image("image")`

              - `Pdf("pdf")`

            - `required long? NumLines`

            - `required long? StartLine`

            - `required long? TotalLines`

          - `class TextEditorCodeExecutionCreateResultBlock`

            - `JsonElement Type = "text_editor_code_execution_create_result"`

            - `required bool IsFileUpdate`

          - `class TextEditorCodeExecutionStrReplaceResultBlock`

            - `JsonElement Type = "text_editor_code_execution_str_replace_result"`

            - `required IReadOnlyList<string>? Lines`

            - `required long? NewLines`

            - `required long? NewStart`

            - `required long? OldLines`

            - `required long? OldStart`

        - `required string ToolUseID`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class ToolSearchToolResultBlock`

        - `JsonElement Type = "tool_search_tool_result"`

        - `required ToolSearchToolResultBlockContent Content`

          - `class ToolSearchToolResultError`

            - `JsonElement Type = "tool_search_tool_result_error"`

            - `required ToolSearchToolResultErrorCode ErrorCode`

              - `InvalidToolInput("invalid_tool_input")`

              - `Unavailable("unavailable")`

              - `TooManyRequests("too_many_requests")`

              - `ExecutionTimeExceeded("execution_time_exceeded")`

            - `required string? ErrorMessage`

          - `class ToolSearchToolSearchResultBlock`

            - `JsonElement Type = "tool_search_tool_search_result"`

            - `required IReadOnlyList<ToolReferenceBlock> ToolReferences`

              - `JsonElement Type = "tool_reference"`

              - `required string ToolName`

                minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

        - `required string ToolUseID`

          pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `class ContainerUploadBlock`

        Response model for a file uploaded to the container.

        - `JsonElement Type = "container_upload"`

        - `required string FileID`

    - `required Diagnostics? Diagnostics`

      Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

      - `required CacheMissReason? CacheMissReason`

        Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

        - `class CacheMissModelChanged`

          A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonElement Type = "model_changed"`

          - `required long CacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class CacheMissSystemChanged`

          A `cache_miss_reason` for a request whose `system` differs from the previous request's.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonElement Type = "system_changed"`

          - `required long CacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class CacheMissToolsChanged`

          A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonElement Type = "tools_changed"`

          - `required long CacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class CacheMissMessagesChanged`

          A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonElement Type = "messages_changed"`

          - `required long CacheMissedInputTokens`

            Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

        - `class CacheMissPreviousMessageNotFound`

          A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

          This doesn't mean that this request changed.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonElement Type = "previous_message_not_found"`

        - `class CacheMissUnavailable`

          A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

          This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

          See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=csharp#cache-miss-reason-types) to learn what to change for each reason.

          - `JsonElement Type = "unavailable"`

    - `required Model Model`

      The model that will complete your prompt.

      See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

      - `ClaudeOpus5_6("claude-opus-5-6")`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `ClaudeSonnet5_6("claude-sonnet-5-6")`

        Efficient model for coding and agents

      - `ClaudeFable5_2("claude-fable-5-2")`

        Built for the most ambitious work in coding, enterprise workflows, and the sciences

      - `ClaudeMythos5_2("claude-mythos-5-2")`

        Built for the most demanding cybersecurity and life sciences research, available through verification programs

      - `ClaudeHaiku5_5("claude-haiku-5-5")`

        Fastest model for high-volume, real-time tasks

      - `ClaudeSonnet5_5("claude-sonnet-5-5")`

        Efficient model for coding and agents

      - `ClaudeFable5_1("claude-fable-5-1")`

        Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

      - `ClaudeOpus5_5("claude-opus-5-5")`

        Powerful intelligence for coding, knowledge work, and long-running agents

      - `ClaudeMythos5_1("claude-mythos-5-1")`

        Our most capable model for cybersecurity and biology research, available through trusted access programs

      - `ClaudeSonnet5("claude-sonnet-5")`

        Efficient model for coding and agents

      - `ClaudeFable5("claude-fable-5")`

        Next generation of intelligence for the hardest knowledge work and coding problems

      - `ClaudeMythos5("claude-mythos-5")`

        Most capable model for cybersecurity and biology research

      - `ClaudeOpus5("claude-opus-5")`

        Powerful intelligence for long-running agents and coding

      - `ClaudeOpus4_8("claude-opus-4-8")`

        Powerful intelligence for long-running agents and coding

      - `ClaudeOpus4_7("claude-opus-4-7")`

        Powerful intelligence for long-running agents and coding

      - `ClaudeOpus4_6("claude-opus-4-6")`

        Powerful intelligence for long-running agents and coding

      - `ClaudeSonnet4_6("claude-sonnet-4-6")`

        Best combination of speed and intelligence

      - `ClaudeHaiku4_5("claude-haiku-4-5")`

      - `ClaudeHaiku4_5_20251001("claude-haiku-4-5-20251001")`

      - `ClaudeOpus4_5("claude-opus-4-5")`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

      - `ClaudeOpus4_5_20251101("claude-opus-4-5-20251101")`

        **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

        Powerful intelligence for long-running agents and coding

    - `JsonElement Role = "assistant"`

      Conversational role of the generated message.

      This will always be `"assistant"`.

    - `required RefusalStopDetails? StopDetails`

      Structured information about why model output stopped.

      This is `null` when the `stop_reason` has no additional detail to report.

      - `JsonElement Type = "refusal"`

      - `required Category? Category`

        The policy category that triggered the refusal.

        `null` when the refusal doesn't map to a named category.

        - `Cyber("cyber")`

          The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

        - `Bio("bio")`

          The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

        - `FrontierLlm("frontier_llm")`

          The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

        - `ReasoningExtraction("reasoning_extraction")`

          The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=csharp).

        - `GeneralHarms("general_harms")`

          The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

        - `Cryptanalysis("cryptanalysis")`

          The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

      - `required string? Explanation`

        Human-readable explanation of the refusal.

        This text is not guaranteed to be stable. `null` when no explanation is available for the category.

    - `required StopReason? StopReason`

      The reason the response stopped.

      Possible values:

      * `"end_turn"`: The model reached a natural stopping point.
      * `"max_tokens"`: The response reached your `max_tokens` limit or the model's maximum.
      * `"stop_sequence"`: The model generated one of your `stop_sequences`.
      * `"tool_use"`: The model called one or more tools.
      * `"pause_turn"`: The API paused a long-running turn. To continue, send the response back as-is in another request.
      * `"refusal"`: Streaming classifiers intervened to handle a possible policy violation.
      * `"model_context_window_exceeded"`: The model reached its context window limit.
      * `"schema_enforcement_failed"`: The model's output didn't match the schema of your output format or strict tool. Discard the response, and don't run its tool calls.

      This value is null only in the `message_start` event of a streaming response.

      - `EndTurn("end_turn")`

      - `MaxTokens("max_tokens")`

      - `StopSequence("stop_sequence")`

      - `ToolUse("tool_use")`

      - `PauseTurn("pause_turn")`

      - `Refusal("refusal")`

      - `ModelContextWindowExceeded("model_context_window_exceeded")`

      - `SchemaEnforcementFailed("schema_enforcement_failed")`

    - `required string? StopSequence`

      Which custom stop sequence was generated, if any.

      This value will be a non-null string if one of your custom stop sequences was generated.

    - `required Usage Usage`

      Billing and rate-limit usage.

      Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

      Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

      For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

      Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

      - `required CacheCreation? CacheCreation`

        Breakdown of cached tokens by TTL

        - `required long Ephemeral1hInputTokens`

          The number of input tokens used to create the 1 hour cache entry.

          minimum: 0

        - `required long Ephemeral5mInputTokens`

          The number of input tokens used to create the 5 minute cache entry.

          minimum: 0

      - `required long? CacheCreationInputTokens`

        The number of input tokens used to create the cache entry.

        minimum: 0

      - `required long? CacheReadInputTokens`

        The number of input tokens read from the cache.

        minimum: 0

      - `required string? InferenceGeo`

        The geographic region where inference was performed for this request.

      - `required long InputTokens`

        The number of input tokens which were used.

        minimum: 0

      - `required long OutputTokens`

        The number of output tokens which were used.

        minimum: 0

      - `required OutputTokensDetails? OutputTokensDetails`

        Breakdown of output tokens by category.

        `output_tokens` remains the inclusive, authoritative total used for billing.
        This object provides a read-only decomposition for observability — for example,
        how many of the billed output tokens were spent on internal reasoning that may
        have been summarized before being returned to you.

        - `required long ThinkingTokens`

          Number of output tokens the model generated as internal reasoning, including
          the thinking-block delimiter tokens.

          Reflects the raw reasoning the model produced, not the (possibly shorter)
          summarized thinking text returned in the response body. It may differ from the model's exact
          generation count by a small number of tokens. Always ≤ `output_tokens`;
          `output_tokens - thinking_tokens` approximates the non-reasoning output.

          minimum: 0

      - `required ServerToolUsage? ServerToolUse`

        The number of server tool requests.

        - `required long WebFetchRequests`

          The number of web fetch tool requests.

          minimum: 0

        - `required long WebSearchRequests`

          The number of web search tool requests.

          minimum: 0

      - `required UsageServiceTier? ServiceTier`

        If the request used the priority, standard, or batch tier.

        - `Standard("standard")`

        - `Priority("priority")`

        - `Batch("batch")`

      - `required UsageSpeed? Speed`

        The inference speed mode used for this request.

        - `Standard("standard")`

        - `Fast("fast")`
