---
title: Create a Message
url: https://platform.claude.com/docs/en/api/java/messages/create
---

# Create a Message

`Message messages().create(params, requestOptions = RequestOptions.none())`

**POST** `/v1/messages`

Send a structured list of input messages with text and/or image content, and the model will generate the next message in the conversation.

The Messages API can be used for either single queries or stateless multi-turn conversations.

Learn more about the Messages API in our [user guide](https://platform.claude.com/docs/en/get-started?sdk_languages=java)

## Parameters

- `MessageCreateParams params`

  - `Optional<String> userProfileId` (header parameter)

    The user profile ID to attribute this request to. Use when acting on behalf of a party other than your organization.

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

  - `long maxTokens`

    The maximum number of tokens to generate before stopping.

    Note that our models may stop _before_ reaching this maximum. The limit applies to each call to the requested model. A request that uses server tools can call the model more than once, so `usage.output_tokens` can exceed `max_tokens`.

    Set to `0` to populate the [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java#pre-warming-the-cache) without generating a response.

    Different models have different maximum values for this parameter.  See [models](https://platform.claude.com/docs/en/about-claude/models/overview?sdk_languages=java) for details.

    minimum: 0

  - `List<MessageParam> messages`

    Input messages.

    Our models are trained to operate on alternating `user` and `assistant` conversational turns. When creating a new `Message`, you specify the prior conversational turns with the `messages` parameter, and the model then generates the next `Message` in the conversation. Consecutive `user` or `assistant` turns in your request will be combined into a single turn.

    Each input message must be an object with a `role` and `content`. You can specify a single `user`-role message, or you can include multiple `user` and `assistant` messages.

    If the final message uses the `assistant` role, the response content will continue immediately from the content in that message. This can be used to constrain part of the model's response. This is called prefill. On models that don't support prefill, creating a message that ends with a partial `assistant` response returns a 400 error. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors?sdk_languages=java#prefill-not-supported).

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

    See [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages?sdk_languages=java).

    Note that if you want to include a [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=java#give-claude-a-role), you can use the top-level `system` parameter.

    There is a limit of 100,000 messages in a single request.

    - `class UserMessageParam`

      - `MessageContentParam content`

        - `String`

        - `List<ContentBlockParam>`

          - `class TextBlockParam`

            - `JsonValue type = "text"`

            - `String text`

              minLength: 1

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

              - `JsonValue type = "ephemeral"`

              - `Optional<Ttl> ttl`

                The time-to-live for the cache control breakpoint.

                This may be one the following values:

                - `5m`: 5 minutes
                - `1h`: 1 hour

                Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=java) for details.

                - `TTL_5M("5m")`

                - `TTL_1H("1h")`

            - `Optional<List<TextCitationParam>> citations`

              - `class CitationCharLocationParam`

                - `JsonValue type = "char_location"`

                - `String citedText`

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                  minLength: 1, maxLength: 500

                - `long endCharIndex`

                - `long startCharIndex`

                  minimum: 0

              - `class CitationPageLocationParam`

                - `JsonValue type = "page_location"`

                - `String citedText`

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                  minLength: 1, maxLength: 500

                - `long endPageNumber`

                - `long startPageNumber`

                  minimum: 1

              - `class CitationContentBlockLocationParam`

                - `JsonValue type = "content_block_location"`

                - `String citedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `long documentIndex`

                  minimum: 0

                - `Optional<String> documentTitle`

                  minLength: 1, maxLength: 500

                - `long endBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `long startBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

              - `class CitationWebSearchResultLocationParam`

                - `JsonValue type = "web_search_result_location"`

                - `String citedText`

                - `String encryptedIndex`

                - `Optional<String> title`

                  minLength: 1, maxLength: 512

                - `String url`

                  minLength: 1

              - `class CitationSearchResultLocationParam`

                - `JsonValue type = "search_result_location"`

                - `String citedText`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `long endBlockIndex`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `long searchResultIndex`

                  0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                  Counted separately from `document_index`; server-side web search results are not included in this count.

                  minimum: 0

                - `String source`

                - `long startBlockIndex`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

                - `Optional<String> title`

          - `class ImageBlockParam`

            - `JsonValue type = "image"`

            - `Source source`

              - `class Base64ImageSource`

                - `JsonValue type = "base64"`

                - `String data`

                  format: byte

                - `MediaType mediaType`

                  - `IMAGE_JPEG("image/jpeg")`

                  - `IMAGE_PNG("image/png")`

                  - `IMAGE_GIF("image/gif")`

                  - `IMAGE_WEBP("image/webp")`

              - `class UrlImageSource`

                - `JsonValue type = "url"`

                - `String url`

              - `class FileImageSource`

                - `JsonValue type = "file"`

                - `String fileId`

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<ImageTransformationsParam> transformations`

              Configures the transformations the server applies to this image before the model observes it. Each key names a condition the server transforms images for; its value selects the transformation applied. Omitted keys keep their default behavior, and an empty object is equivalent to omitting the field.

              - `Optional<OversizedImage> oversizedImage`

                What the server does when this image exceeds the model's maximum image size. `"downsize"` (the default) scales the image down to fit, which changes the dimensions the model observes without telling you. `"error"` instead rejects the request with a 400 error naming the image's dimensions and the largest dimensions that fit, so you can scale the image deliberately — your image is never silently scaled down.

                - `DOWNSIZE("downsize")`

                - `ERROR("error")`

          - `class DocumentBlockParam`

            - `JsonValue type = "document"`

            - `Source source`

              - `class Base64PdfSource`

                - `JsonValue type = "base64"`

                - `String data`

                  format: byte

                - `JsonValue mediaType = "application/pdf"`

              - `class PlainTextSource`

                - `JsonValue type = "text"`

                - `String data`

                - `JsonValue mediaType = "text/plain"`

              - `class ContentBlockSource`

                - `JsonValue type = "content"`

                - `Content content`

                  - `String`

                  - `List<ContentBlockSourceContent>`

                    - `class TextBlockParam`

                    - `class ImageBlockParam`

              - `class UrlPdfSource`

                - `JsonValue type = "url"`

                - `String url`

              - `class FileDocumentSource`

                - `JsonValue type = "file"`

                - `String fileId`

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<CitationsConfigParam> citations`

              - `Optional<Boolean> enabled`

            - `Optional<String> context`

              minLength: 1

            - `Optional<String> title`

              minLength: 1, maxLength: 500

          - `class SearchResultBlockParam`

            - `JsonValue type = "search_result"`

            - `List<TextBlockParam> content`

              - `JsonValue type = "text"`

              - `String text`

                minLength: 1

              - `Optional<CacheControlEphemeral> cacheControl`

                Create a cache control breakpoint at this content block.

              - `Optional<List<TextCitationParam>> citations`

            - `String source`

            - `String title`

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<CitationsConfigParam> citations`

          - `class ThinkingBlockParam`

            - `JsonValue type = "thinking"`

            - `String signature`

              The `signature` value of this thinking block, exactly as returned by the API in a previous response. Used to verify that the block was generated by Claude.

              Thinking blocks must be passed back unmodified and in their original order; a modified block results in a 400 `invalid_request_error`.

            - `String thinking`

              The `thinking` text of this block as returned by the API.

          - `class RedactedThinkingBlockParam`

            - `JsonValue type = "redacted_thinking"`

            - `String data`

              The `data` value of this redacted thinking block, exactly as returned by the API in a previous response. Opaque and encrypted; pass it back unchanged.

          - `class ToolUseBlockParam`

            - `JsonValue type = "tool_use"`

            - `String id`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input input`

            - `String name`

              minLength: 1, maxLength: 200

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<Caller> caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

                - `JsonValue type = "direct"`

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

                - `JsonValue type = "code_execution_20250825"`

                - `String toolId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

              - `class ServerToolCaller20260120`

                - `JsonValue type = "code_execution_20260120"`

                - `String toolId`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<String> toolsetName`

              For a toolset member tool_use, the toolset family this member belongs to.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `class ToolResultBlockParam`

            - `JsonValue type = "tool_result"`

            - `String toolUseId`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<Content> content`

              - `String`

              - `List<Block>`

                - `class TextBlockParam`

                - `class ImageBlockParam`

                - `class SearchResultBlockParam`

                - `class DocumentBlockParam`

                - `class ToolReferenceBlockParam`

                  Tool reference block that can be included in tool_result content.

                  - `JsonValue type = "tool_reference"`

                  - `String toolName`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                  - `Optional<CacheControlEphemeral> cacheControl`

                    Create a cache control breakpoint at this content block.

                - `class BrowserStateBlockParam`

                  The caller's browser state after a browser toolset member call —
                  the full inventory of open tabs, which tab is active, and any side
                  effects (tabs opened, download state changes) the call produced.

                  At most one per `tool_result`, only on a non-error result answering a
                  browser toolset member `tool_use`. The server renders the
                  model-visible text from it; the model never sees the raw fields.

                  - `JsonValue type = "browser_state"`

                  - `List<BrowserStateTabEntry> tabs`

                    All tabs open in the browser after this call — the full inventory, not a delta. May be empty. Whenever non-empty, exactly one entry carries `active: true`.

                    maxItems: 100

                    - `String tabId`

                      The caller-assigned identifier for this tab, unique within the inventory.

                      minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `String title`

                      The title of the page the tab is showing. May be empty.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `String url`

                      The URL of the page the tab is showing. May be empty.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `Optional<Boolean> active`

                      Whether this tab is the active tab after this call. Whenever `tabs` is non-empty, exactly one entry is marked `active: true`.

                  - `Optional<CacheControlEphemeral> cacheControl`

                    Create a cache control breakpoint at this content block.

                  - `Optional<List<BrowserStateChange>> stateChanges`

                    Tabs opened and download state changes during this call. "Nothing to report" is expressed by omitting the field, never by an empty list.

                    minItems: 1, maxItems: 200

                    - `class BrowserStateChangeTabOpened`

                      A tab this call's execution opened that remains open at its end —
                      the creation delta of the `tabs` inventory, not an event log.

                      Carries only the `tab_id`; the tab's `title` and `url` live on its
                      `tabs` entry, which must include the same `tab_id`. A tab opened
                      during a failed call gets no deferred `tab_opened`; it simply appears
                      in the next result's `tabs` inventory.

                      - `JsonValue type = "tab_opened"`

                      - `String tabId`

                        The `tab_id` of the opened tab, present in `tabs`.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `class BrowserStateChangeDownloadStarted`

                      A file download that started during this call.

                      - `JsonValue type = "download_started"`

                      - `String downloadId`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `String url`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `class BrowserStateChangeDownloadCompleted`

                      A file download that finished during this call, reported with the
                      same `download_id` as its `download_started` — or without a prior
                      `download_started`, when the download finished during the call that
                      started it (at most one state change per `download_id` per result).

                      - `JsonValue type = "download_completed"`

                      - `String downloadId`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `String url`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `Optional<String> path`

                        Where the executor saved the file, on the executor's filesystem. Only included when another tool in the same environment can read the file at that path.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `Optional<Long> sizeBytes`

                        The completed download's size.

                        minimum: 0

                    - `class BrowserStateChangeDownloadFailed`

                      A file download that failed — or was cancelled — during this call.

                      - `JsonValue type = "download_failed"`

                      - `String downloadId`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `String url`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `Optional<String> error`

                        The failure or cancellation detail, when known.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

            - `Optional<Boolean> isError`

            - `Optional<Status> status`

              The state of the tool call after this result. `running` keeps the call open, so that later `user` messages can send more results for it. `running` works only for a call to a custom tool that the request defines, and only when the model made that call directly, not from code execution. The request must then declare the `wait_20261101` tool. `completed` and `failed` end the call, and `failed` means the same as `is_error: true`. `status` and `is_error` cannot be sent together. Without `status`, the call ends as `failed` if `is_error` is true, and as `completed` otherwise.

              - `RUNNING("running")`

              - `COMPLETED("completed")`

              - `FAILED("failed")`

            - `Optional<String> toolsetName`

              For a toolset member tool_result, the toolset family of the paired tool_use.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `class ServerToolUseBlockParam`

            - `JsonValue type = "server_tool_use"`

            - `String id`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Input input`

            - `Name name`

              - `WEB_SEARCH("web_search")`

              - `WEB_FETCH("web_fetch")`

              - `CODE_EXECUTION("code_execution")`

              - `BASH_CODE_EXECUTION("bash_code_execution")`

              - `TEXT_EDITOR_CODE_EXECUTION("text_editor_code_execution")`

              - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

              - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<Caller> caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

          - `class WebSearchToolResultBlockParam`

            - `JsonValue type = "web_search_tool_result"`

            - `WebSearchToolResultBlockParamContent content`

              - `List<WebSearchResultBlockParam>`

                - `JsonValue type = "web_search_result"`

                - `String encryptedContent`

                - `String title`

                - `String url`

                - `Optional<String> pageAge`

              - `class WebSearchToolRequestError`

                - `JsonValue type = "web_search_tool_result_error"`

                - `WebSearchToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `QUERY_TOO_LONG("query_too_long")`

                  - `REQUEST_TOO_LARGE("request_too_large")`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<Caller> caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

          - `class WebFetchToolResultBlockParam`

            - `JsonValue type = "web_fetch_tool_result"`

            - `Content content`

              - `class WebFetchToolResultErrorBlockParam`

                - `JsonValue type = "web_fetch_tool_result_error"`

                - `WebFetchToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `URL_TOO_LONG("url_too_long")`

                  - `URL_NOT_ALLOWED("url_not_allowed")`

                  - `URL_NOT_IN_PRIOR_CONTEXT("url_not_in_prior_context")`

                  - `URL_NOT_ACCESSIBLE("url_not_accessible")`

                  - `UNSUPPORTED_CONTENT_TYPE("unsupported_content_type")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `MAX_USES_EXCEEDED("max_uses_exceeded")`

                  - `UNAVAILABLE("unavailable")`

                  - `CONTENT_TOO_LARGE("content_too_large")`

              - `class WebFetchBlockParam`

                - `JsonValue type = "web_fetch_result"`

                - `DocumentBlockParam content`

                - `String url`

                  Fetched content URL

                - `Optional<String> retrievedAt`

                  ISO 8601 timestamp when the content was retrieved

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

            - `Optional<Caller> caller`

              - `class DirectCaller`

                Tool invocation directly from the model.

              - `class ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `class ServerToolCaller20260120`

          - `class CodeExecutionToolResultBlockParam`

            - `JsonValue type = "code_execution_tool_result"`

            - `CodeExecutionToolResultBlockParamContent content`

              - `class CodeExecutionToolResultErrorParam`

                - `JsonValue type = "code_execution_tool_result_error"`

                - `CodeExecutionToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

              - `class CodeExecutionResultBlockParam`

                - `JsonValue type = "code_execution_result"`

                - `List<CodeExecutionOutputBlockParam> content`

                  - `JsonValue type = "code_execution_output"`

                  - `String fileId`

                - `long returnCode`

                - `String stderr`

                - `String stdout`

              - `class EncryptedCodeExecutionResultBlockParam`

                The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form, sent back in a later request.

                - `JsonValue type = "encrypted_code_execution_result"`

                - `List<CodeExecutionOutputBlockParam> content`

                  - `JsonValue type = "code_execution_output"`

                  - `String fileId`

                - `String encryptedStdout`

                - `long returnCode`

                - `String stderr`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

          - `class BashCodeExecutionToolResultBlockParam`

            - `JsonValue type = "bash_code_execution_tool_result"`

            - `Content content`

              - `class BashCodeExecutionToolResultErrorParam`

                - `JsonValue type = "bash_code_execution_tool_result_error"`

                - `BashCodeExecutionToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `OUTPUT_FILE_TOO_LARGE("output_file_too_large")`

              - `class BashCodeExecutionResultBlockParam`

                - `JsonValue type = "bash_code_execution_result"`

                - `List<BashCodeExecutionOutputBlockParam> content`

                  - `JsonValue type = "bash_code_execution_output"`

                  - `String fileId`

                - `long returnCode`

                - `String stderr`

                - `String stdout`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

          - `class TextEditorCodeExecutionToolResultBlockParam`

            - `JsonValue type = "text_editor_code_execution_tool_result"`

            - `Content content`

              - `class TextEditorCodeExecutionToolResultErrorParam`

                - `JsonValue type = "text_editor_code_execution_tool_result_error"`

                - `TextEditorCodeExecutionToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                  - `FILE_NOT_FOUND("file_not_found")`

                - `Optional<String> errorMessage`

              - `class TextEditorCodeExecutionViewResultBlockParam`

                - `JsonValue type = "text_editor_code_execution_view_result"`

                - `String content`

                - `FileType fileType`

                  - `TEXT("text")`

                  - `IMAGE("image")`

                  - `PDF("pdf")`

                - `Optional<Long> numLines`

                - `Optional<Long> startLine`

                - `Optional<Long> totalLines`

              - `class TextEditorCodeExecutionCreateResultBlockParam`

                - `JsonValue type = "text_editor_code_execution_create_result"`

                - `boolean isFileUpdate`

              - `class TextEditorCodeExecutionStrReplaceResultBlockParam`

                - `JsonValue type = "text_editor_code_execution_str_replace_result"`

                - `Optional<List<String>> lines`

                - `Optional<Long> newLines`

                - `Optional<Long> newStart`

                - `Optional<Long> oldLines`

                - `Optional<Long> oldStart`

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

          - `class ToolSearchToolResultBlockParam`

            - `JsonValue type = "tool_search_tool_result"`

            - `Content content`

              - `class ToolSearchToolResultErrorParam`

                - `JsonValue type = "tool_search_tool_result_error"`

                - `ToolSearchToolResultErrorCode errorCode`

                  - `INVALID_TOOL_INPUT("invalid_tool_input")`

                  - `UNAVAILABLE("unavailable")`

                  - `TOO_MANY_REQUESTS("too_many_requests")`

                  - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

                - `Optional<String> errorMessage`

              - `class ToolSearchToolSearchResultBlockParam`

                - `JsonValue type = "tool_search_tool_search_result"`

                - `List<ToolReferenceBlockParam> toolReferences`

                  - `JsonValue type = "tool_reference"`

                  - `String toolName`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                  - `Optional<CacheControlEphemeral> cacheControl`

                    Create a cache control breakpoint at this content block.

            - `String toolUseId`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

          - `class ContainerUploadBlockParam`

            A content block that represents a file to be uploaded to the container
            Files uploaded via this block will be available in the container's input directory.

            - `JsonValue type = "container_upload"`

            - `String fileId`

            - `Optional<CacheControlEphemeral> cacheControl`

              Create a cache control breakpoint at this content block.

      - `JsonValue role = "user"`

    - `class AssistantMessageParam`

      - `MessageContentParam content`

      - `JsonValue role = "assistant"`

    - `class SystemMessageParam`

      - `Content content`

        - `String`

        - `List<TextBlockParam>`

          - `JsonValue type = "text"`

          - `String text`

            minLength: 1

          - `Optional<CacheControlEphemeral> cacheControl`

            Create a cache control breakpoint at this content block.

          - `Optional<List<TextCitationParam>> citations`

      - `JsonValue role = "system"`

  - `Model model`

    The model that will complete your prompt.

    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

  - `Optional<CacheControlEphemeral> cacheControl`

    Top-level cache control automatically applies a cache_control marker to the last cacheable block in the request.

  - `Optional<MessageCreateParamsContainer> container`

    Container identifier for reuse across requests.

  - `Optional<DiagnosticsParam> diagnostics`

    Request-level diagnostics. Supply `previous_message_id` to have the response include `diagnostics.cache_miss_reason` explaining any prompt-cache divergence from that prior request.

  - `Optional<String> inferenceGeo`

    Specifies the geographic region for inference processing. If not specified, the workspace's `default_inference_geo` is used.

  - `Optional<Metadata> metadata`

    An object describing metadata about the request.

  - `Optional<OutputConfig> outputConfig`

    Configuration options for the model's output, such as the output format.

  - `Optional<ServiceTier> serviceTier`

    Determines whether to use priority capacity (if available) or standard capacity for this request.

    Anthropic offers different levels of service for your API requests. See [service-tiers](https://platform.claude.com/docs/en/api/service-tiers?sdk_languages=java) for details.

    - `AUTO("auto")`

    - `STANDARD_ONLY("standard_only")`

  - `Optional<Speed> speed`

    The inference speed mode for this request. `"fast"` enables high output-tokens-per-second inference.

    Some models require the `fast-mode-2026-02-01` beta header when `speed` is `"fast"`. See [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode?sdk_languages=java) for which models.

    - `STANDARD("standard")`

    - `FAST("fast")`

  - `Optional<List<String>> stopSequences`

    Custom text sequences that will cause the model to stop generating.

    Our models will normally stop when they have naturally completed their turn, which will result in a response `stop_reason` of `"end_turn"`.

    If you want the model to stop generating when it encounters custom strings of text, you can use the `stop_sequences` parameter. If the model encounters one of the custom sequences, the response `stop_reason` value will be `"stop_sequence"` and the response `stop_sequence` value will contain the matched stop sequence.

  - `Optional<System> system`

    System prompt.

    A system prompt is a way of providing context and instructions to Claude, such as specifying a particular goal or role. See our [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=java#give-claude-a-role).

    - `String`

    - `List<TextBlockParam>`

      - `JsonValue type = "text"`

      - `String text`

        minLength: 1

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<List<TextCitationParam>> citations`

  - `Optional<ThinkingConfigParam> thinking`

    Configuration for Claude's thinking.

    With `{"type": "adaptive"}`, Claude decides when and how much to think. With `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of at least 1,024. Thinking tokens count toward your `max_tokens` limit.

    Which `type` values are accepted, and what happens when you omit `thinking`, depend on the model. See [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=java#configuring-thinking) for each model's behavior.

  - `Optional<ToolChoice> toolChoice`

    How the model should use the provided tools. The model can use a specific tool, any available tool, decide by itself, or not use tools at all.

  - `Optional<List<ToolUnion>> tools`

    Definitions of tools that the model may use.

    If you include `tools` in your API request, the model may return `tool_use` content blocks that represent the model's use of those tools. You can then run those tools using the tool input generated by the model and then optionally return results back to the model using `tool_result` content blocks.

    There are two types of tools: **client tools** and **server tools**. The behavior described below applies to client tools. For [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools?sdk_languages=java), see their individual documentation as each has its own behavior (e.g., the [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool?sdk_languages=java)).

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

    See our [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview?sdk_languages=java) for more details.

    - `class Tool`

      - `Optional<Type> type`

      - `InputSchema inputSchema`

        [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

        This defines the shape of the `input` that your tool accepts and that the model will produce.

        - `JsonValue type = "object"`

        - `Optional<Properties> properties`

        - `Optional<List<String>> required`

      - `String name`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

        minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<String> description`

        Description of what this tool does.

        Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

      - `Optional<Boolean> eagerInputStreaming`

        Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

      - `Optional<List<InputExample>> inputExamples`

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class ToolBash20250124`

      - `JsonValue type = "bash_20250124"`

      - `JsonValue name = "bash"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<List<InputExample>> inputExamples`

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class CodeExecutionTool20250522`

      - `JsonValue type = "code_execution_20250522"`

      - `JsonValue name = "code_execution"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class CodeExecutionTool20250825`

      - `JsonValue type = "code_execution_20250825"`

      - `JsonValue name = "code_execution"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class CodeExecutionTool20260120`

      A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

      REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

      See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=java#tool-versions) to learn what each tool version adds.

      - `JsonValue type = "code_execution_20260120"`

      - `JsonValue name = "code_execution"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class CodeExecutionTool20260521`

      Code execution tool with REPL state persistence.

      - `JsonValue type = "code_execution_20260521"`

      - `JsonValue name = "code_execution"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class BrowserToolset20260801`

      The browser toolset: a single `tools[]` entry (carrying no
      `name`) that declares the browser tool family. The model is served
      the family's tool with any members disabled via `configs` removed
      from its schema.

      - `JsonValue type = "browser_toolset_20260801"`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<BrowserToolsetConfigs> configs`

        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

        - `Optional<BrowserTypeConfig> type`

          `type`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserCloseTabConfig> closeTab`

          `close_tab`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserDoubleClickConfig> doubleClick`

          `double_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserFileUploadConfig> fileUpload`

          `file_upload`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserFindConfig> find`

          `find`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserFormInputConfig> formInput`

          `form_input`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserGetPageTextConfig> getPageText`

          `get_page_text`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserHoldKeyConfig> holdKey`

          `hold_key`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserHoverConfig> hover`

          `hover`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserJavascriptExecConfig> javascriptExec`

          `javascript_exec`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserKeyConfig> key`

          `key`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserLeftClickConfig> leftClick`

          `left_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserLeftClickDragConfig> leftClickDrag`

          `left_click_drag`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserLeftMouseDownConfig> leftMouseDown`

          `left_mouse_down`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserLeftMouseUpConfig> leftMouseUp`

          `left_mouse_up`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserListTabsConfig> listTabs`

          `list_tabs`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserMiddleClickConfig> middleClick`

          `middle_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserMouseMoveConfig> mouseMove`

          `mouse_move`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserNavigateConfig> navigate`

          `navigate`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserNewTabConfig> newTab`

          `new_tab`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserReadConsoleConfig> readConsole`

          `read_console`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserReadNetworkConfig> readNetwork`

          `read_network`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserReadPageConfig> readPage`

          `read_page`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserRightClickConfig> rightClick`

          `right_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserScreenshotConfig> screenshot`

          `screenshot`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserScrollConfig> scroll`

          `scroll`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserScrollToConfig> scrollTo`

          `scroll_to`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserSwitchTabConfig> switchTab`

          `switch_tab`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserTripleClickConfig> tripleClick`

          `triple_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserWaitConfig> wait`

          `wait`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<BrowserZoomConfig> zoom`

          `zoom`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

    - `class MemoryTool20250818`

      - `JsonValue type = "memory_20250818"`

      - `JsonValue name = "memory"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<List<InputExample>> inputExamples`

      - `Optional<Boolean> strict`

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

      - `JsonValue type = "computer_toolset_20260801"`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<ComputerToolsetConfigs> configs`

        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

        - `Optional<ComputerTypeConfig> type`

          `type`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerCursorPositionConfig> cursorPosition`

          `cursor_position`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerDoubleClickConfig> doubleClick`

          `double_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerHoldKeyConfig> holdKey`

          `hold_key`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerKeyConfig> key`

          `key`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerLeftClickConfig> leftClick`

          `left_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerLeftClickDragConfig> leftClickDrag`

          `left_click_drag`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerLeftMouseDownConfig> leftMouseDown`

          `left_mouse_down`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerLeftMouseUpConfig> leftMouseUp`

          `left_mouse_up`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerMiddleClickConfig> middleClick`

          `middle_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerMouseMoveConfig> mouseMove`

          `mouse_move`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerRightClickConfig> rightClick`

          `right_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerScreenshotConfig> screenshot`

          `screenshot`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerScrollConfig> scroll`

          `scroll`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerTripleClickConfig> tripleClick`

          `triple_click`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerWaitConfig> wait`

          `wait`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Optional<ComputerZoomConfig> zoom`

          `zoom`'s config overrides.

          - `Optional<Boolean> deferLoading`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Optional<Boolean> enabled`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

    - `class ToolTextEditor20250124`

      - `JsonValue type = "text_editor_20250124"`

      - `JsonValue name = "str_replace_editor"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<List<InputExample>> inputExamples`

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class ToolTextEditor20250429`

      - `JsonValue type = "text_editor_20250429"`

      - `JsonValue name = "str_replace_based_edit_tool"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<List<InputExample>> inputExamples`

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class ToolTextEditor20250728`

      - `JsonValue type = "text_editor_20250728"`

      - `JsonValue name = "str_replace_based_edit_tool"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<List<InputExample>> inputExamples`

      - `Optional<Long> maxCharacters`

        Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

        minimum: 1

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class WebSearchTool20250305`

      - `JsonValue type = "web_search_20250305"`

      - `JsonValue name = "web_search"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<List<String>> allowedDomains`

        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

      - `Optional<List<String>> blockedDomains`

        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Long> maxUses`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

      - `Optional<UserLocation> userLocation`

        Parameters for the user's location. Used to provide more relevant search results.

        - `JsonValue type = "approximate"`

        - `Optional<String> city`

          The city of the user.

          minLength: 1, maxLength: 255

        - `Optional<String> country`

          The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

          minLength: 2, maxLength: 2

        - `Optional<String> region`

          The region of the user.

          minLength: 1, maxLength: 255

        - `Optional<String> timezone`

          The [IANA timezone](https://nodatime.org/TimeZones) of the user.

          minLength: 1, maxLength: 255

    - `class WebFetchTool20250910`

      - `JsonValue type = "web_fetch_20250910"`

      - `JsonValue name = "web_fetch"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<List<String>> allowedDomains`

        List of domains to allow fetching from

      - `Optional<List<String>> blockedDomains`

        List of domains to block fetching from

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<CitationsConfigParam> citations`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Long> maxContentTokens`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `Optional<Long> maxUses`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

      - `Optional<WebFetchUrlSources> urlSources`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

        - `Optional<ClientToolResults> clientToolResults`

          Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

          - `class WebFetchUrlSourceAll`

            The `url_sources` variant under which a source contributes in
            full: every result of the tool filter's source, or all user input.

            - `JsonValue type = "all"`

          - `class WebFetchUrlSourceNone`

            The `url_sources` variant under which a source contributes nothing:
            no result of the tool filter's source, or no user input.

            - `JsonValue type = "none"`

          - `class WebFetchUrlSourceOnly`

            The tool filter variant under which only the named tools' results
            contribute.

            - `JsonValue type = "only"`

            - `List<WebFetchUrlSourceToolReference> tools`

              - `JsonValue type = "tool_reference"`

              - `String name`

          - `class WebFetchUrlSourceExcept`

            The tool filter variant under which every result but the named
            tools' contributes.

            - `JsonValue type = "except"`

            - `List<WebFetchUrlSourceToolReference> tools`

              - `JsonValue type = "tool_reference"`

              - `String name`

        - `Optional<ServerToolResults> serverToolResults`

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

        - `Optional<UserInput> userInput`

          Whether URLs in user messages are fetchable: "all" or "none".

          - `class WebFetchUrlSourceAll`

            The `url_sources` variant under which a source contributes in
            full: every result of the tool filter's source, or all user input.

          - `class WebFetchUrlSourceNone`

            The `url_sources` variant under which a source contributes nothing:
            no result of the tool filter's source, or no user input.

    - `class WebSearchTool20260209`

      - `JsonValue type = "web_search_20260209"`

      - `JsonValue name = "web_search"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<List<String>> allowedDomains`

        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

      - `Optional<List<String>> blockedDomains`

        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Long> maxUses`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

      - `Optional<UserLocation> userLocation`

        Parameters for the user's location. Used to provide more relevant search results.

    - `class WebFetchTool20260209`

      - `JsonValue type = "web_fetch_20260209"`

      - `JsonValue name = "web_fetch"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<List<String>> allowedDomains`

        List of domains to allow fetching from

      - `Optional<List<String>> blockedDomains`

        List of domains to block fetching from

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<CitationsConfigParam> citations`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Long> maxContentTokens`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `Optional<Long> maxUses`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

      - `Optional<WebFetchUrlSources> urlSources`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

    - `class WebFetchTool20260309`

      Web fetch tool with use_cache parameter for bypassing cached content.

      - `JsonValue type = "web_fetch_20260309"`

      - `JsonValue name = "web_fetch"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<List<String>> allowedDomains`

        List of domains to allow fetching from

      - `Optional<List<String>> blockedDomains`

        List of domains to block fetching from

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<CitationsConfigParam> citations`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Long> maxContentTokens`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `Optional<Long> maxUses`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

      - `Optional<WebFetchUrlSources> urlSources`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

      - `Optional<Boolean> useCache`

        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

    - `class WebSearchTool20260318`

      - `JsonValue type = "web_search_20260318"`

      - `JsonValue name = "web_search"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<List<String>> allowedDomains`

        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

      - `Optional<List<String>> blockedDomains`

        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Long> maxUses`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Optional<ResponseInclusion> responseInclusion`

        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

        - `FULL("full")`

        - `EXCLUDED("excluded")`

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

      - `Optional<UserLocation> userLocation`

        Parameters for the user's location. Used to provide more relevant search results.

    - `class WebFetchTool20260318`

      - `JsonValue type = "web_fetch_20260318"`

      - `JsonValue name = "web_fetch"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<List<String>> allowedDomains`

        List of domains to allow fetching from

      - `Optional<List<String>> blockedDomains`

        List of domains to block fetching from

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<CitationsConfigParam> citations`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Long> maxContentTokens`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `Optional<Long> maxUses`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Optional<ResponseInclusion> responseInclusion`

        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

        - `FULL("full")`

        - `EXCLUDED("excluded")`

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

      - `Optional<WebFetchUrlSources> urlSources`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

      - `Optional<Boolean> useCache`

        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

    - `class ToolSearchToolBm25_20251119`

      - `Type type`

        - `TOOL_SEARCH_TOOL_BM25_20251119("tool_search_tool_bm25_20251119")`

        - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

      - `JsonValue name = "tool_search_tool_bm25"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Boolean> strict`

        When true, guarantees schema validation on tool names and inputs

    - `class ToolSearchToolRegex20251119`

      - `Type type`

        - `TOOL_SEARCH_TOOL_REGEX_20251119("tool_search_tool_regex_20251119")`

        - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

      - `JsonValue name = "tool_search_tool_regex"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<List<AllowedCaller>> allowedCallers`

        - `DIRECT("direct")`

        - `CODE_EXECUTION_20250825("code_execution_20250825")`

        - `CODE_EXECUTION_20260120("code_execution_20260120")`

        - `CODE_EXECUTION_20260521("code_execution_20260521")`

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Boolean> deferLoading`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Optional<Boolean> strict`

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

      - `JsonValue type = "wait_20261101"`

      - `JsonValue name = "wait"`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `Optional<CacheControlEphemeral> cacheControl`

        Create a cache control breakpoint at this content block.

      - `Optional<Long> maxWaitSeconds`

        The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

        minimum: 1, maximum: 86400

## Returns

- `class Message`

  - `JsonValue type = "message"`

    Object type.

    For Messages, this is always `"message"`.

  - `String id`

    Unique object identifier.

    The format and length of IDs may change over time.

  - `Optional<Container> container`

    Information about the container used in this request.

    This will be non-null if a container tool (e.g. code execution) was used.

    - `String id`

      Identifier for the container used in this request

    - `OffsetDateTime expiresAt`

      The time at which the container will expire.

      format: date-time

    - `Optional<List<ContainerSkill>> skills`

      Skills loaded in the container

      - `Type type`

        Type of skill - either 'anthropic' (built-in) or 'custom' (user-defined)

        - `ANTHROPIC("anthropic")`

        - `CUSTOM("custom")`

      - `String skillId`

        Skill ID

        minLength: 1, maxLength: 64

      - `String version`

        The resolved version: a skill version ID for custom skills.

        minLength: 1, maxLength: 64

  - `List<ContentBlock> content`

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

      - `JsonValue type = "text"`

      - `Optional<List<TextCitation>> citations`

        Citations supporting the text block.

        The type of citation returned will depend on the type of document being cited. Citing a PDF results in `page_location`, plain text results in `char_location`, and content document results in `content_block_location`.

        - `class CitationCharLocation`

          - `JsonValue type = "char_location"`

          - `String citedText`

          - `long documentIndex`

            minimum: 0

          - `Optional<String> documentTitle`

          - `long endCharIndex`

          - `Optional<String> fileId`

          - `long startCharIndex`

            minimum: 0

        - `class CitationPageLocation`

          - `JsonValue type = "page_location"`

          - `String citedText`

          - `long documentIndex`

            minimum: 0

          - `Optional<String> documentTitle`

          - `long endPageNumber`

          - `Optional<String> fileId`

          - `long startPageNumber`

            minimum: 1

        - `class CitationContentBlockLocation`

          - `JsonValue type = "content_block_location"`

          - `String citedText`

            The full text of the cited block range, concatenated.

            Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

          - `long documentIndex`

            minimum: 0

          - `Optional<String> documentTitle`

          - `long endBlockIndex`

            Exclusive 0-based end index of the cited block range in the source's `content` array.

            Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

          - `Optional<String> fileId`

          - `long startBlockIndex`

            0-based index of the first cited block in the source's `content` array.

            minimum: 0

        - `class CitationsWebSearchResultLocation`

          - `JsonValue type = "web_search_result_location"`

          - `String citedText`

          - `String encryptedIndex`

          - `Optional<String> title`

            maxLength: 512

          - `String url`

        - `class CitationsSearchResultLocation`

          - `JsonValue type = "search_result_location"`

          - `String citedText`

            The full text of the cited block range, concatenated.

            Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

          - `long endBlockIndex`

            Exclusive 0-based end index of the cited block range in the source's `content` array.

            Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

          - `long searchResultIndex`

            0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

            Counted separately from `document_index`; server-side web search results are not included in this count.

            minimum: 0

          - `String source`

          - `long startBlockIndex`

            0-based index of the first cited block in the source's `content` array.

            minimum: 0

          - `Optional<String> title`

      - `String text`

    - `class ThinkingBlock`

      - `JsonValue type = "thinking"`

      - `String signature`

        A value used to verify that this thinking block was generated by Claude when it is passed back to the API.

        This is an opaque field and should not be interpreted or parsed. When passing thinking blocks back to the API (required when using tools with extended thinking), pass them back exactly as received, with this field intact.

        See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java) for details.

      - `String thinking`

        The text of Claude's thinking process for this block.

    - `class RedactedThinkingBlock`

      - `JsonValue type = "redacted_thinking"`

      - `String data`

        The contents of this redacted thinking block, returned when portions of the model's thinking were safety-redacted. This field is opaque and encrypted, with no readable content.

        Pass `redacted_thinking` blocks back to the API unchanged when continuing a multi-turn conversation.

        See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=java#redacted-thinking-blocks) for details.

    - `class ToolUseBlock`

      - `JsonValue type = "tool_use"`

      - `String id`

        pattern: ^[a-zA-Z0-9_-]+$

      - `Caller caller`

        - `class DirectCaller`

          Tool invocation directly from the model.

          - `JsonValue type = "direct"`

        - `class ServerToolCaller`

          Tool invocation generated by a server-side tool.

          - `JsonValue type = "code_execution_20250825"`

          - `String toolId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

        - `class ServerToolCaller20260120`

          - `JsonValue type = "code_execution_20260120"`

          - `String toolId`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `Input input`

      - `String name`

        minLength: 1

      - `Optional<String> toolsetName`

        For a toolset member tool_use, the toolset family.

        minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

    - `class ServerToolUseBlock`

      - `JsonValue type = "server_tool_use"`

      - `String id`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

      - `Caller caller`

        - `class DirectCaller`

          Tool invocation directly from the model.

        - `class ServerToolCaller`

          Tool invocation generated by a server-side tool.

        - `class ServerToolCaller20260120`

      - `Input input`

      - `Name name`

        - `WEB_SEARCH("web_search")`

        - `WEB_FETCH("web_fetch")`

        - `CODE_EXECUTION("code_execution")`

        - `BASH_CODE_EXECUTION("bash_code_execution")`

        - `TEXT_EDITOR_CODE_EXECUTION("text_editor_code_execution")`

        - `TOOL_SEARCH_TOOL_REGEX("tool_search_tool_regex")`

        - `TOOL_SEARCH_TOOL_BM25("tool_search_tool_bm25")`

    - `class WebSearchToolResultBlock`

      - `JsonValue type = "web_search_tool_result"`

      - `Caller caller`

        - `class DirectCaller`

          Tool invocation directly from the model.

        - `class ServerToolCaller`

          Tool invocation generated by a server-side tool.

        - `class ServerToolCaller20260120`

      - `WebSearchToolResultBlockContent content`

        - `class WebSearchToolResultError`

          - `JsonValue type = "web_search_tool_result_error"`

          - `WebSearchToolResultErrorCode errorCode`

            - `INVALID_TOOL_INPUT("invalid_tool_input")`

            - `UNAVAILABLE("unavailable")`

            - `MAX_USES_EXCEEDED("max_uses_exceeded")`

            - `TOO_MANY_REQUESTS("too_many_requests")`

            - `QUERY_TOO_LONG("query_too_long")`

            - `REQUEST_TOO_LARGE("request_too_large")`

        - `List<WebSearchResultBlock>`

          - `JsonValue type = "web_search_result"`

          - `String encryptedContent`

          - `Optional<String> pageAge`

          - `String title`

          - `String url`

      - `String toolUseId`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `class WebFetchToolResultBlock`

      - `JsonValue type = "web_fetch_tool_result"`

      - `Caller caller`

        - `class DirectCaller`

          Tool invocation directly from the model.

        - `class ServerToolCaller`

          Tool invocation generated by a server-side tool.

        - `class ServerToolCaller20260120`

      - `Content content`

        - `class WebFetchToolResultErrorBlock`

          - `JsonValue type = "web_fetch_tool_result_error"`

          - `WebFetchToolResultErrorCode errorCode`

            - `INVALID_TOOL_INPUT("invalid_tool_input")`

            - `URL_TOO_LONG("url_too_long")`

            - `URL_NOT_ALLOWED("url_not_allowed")`

            - `URL_NOT_IN_PRIOR_CONTEXT("url_not_in_prior_context")`

            - `URL_NOT_ACCESSIBLE("url_not_accessible")`

            - `UNSUPPORTED_CONTENT_TYPE("unsupported_content_type")`

            - `TOO_MANY_REQUESTS("too_many_requests")`

            - `MAX_USES_EXCEEDED("max_uses_exceeded")`

            - `UNAVAILABLE("unavailable")`

            - `CONTENT_TOO_LARGE("content_too_large")`

        - `class WebFetchBlock`

          - `JsonValue type = "web_fetch_result"`

          - `DocumentBlock content`

            - `JsonValue type = "document"`

            - `Optional<CitationsConfig> citations`

              Citation configuration for the document

              - `boolean enabled`

            - `Source source`

              - `class Base64PdfSource`

                - `JsonValue type = "base64"`

                - `String data`

                  format: byte

                - `JsonValue mediaType = "application/pdf"`

              - `class PlainTextSource`

                - `JsonValue type = "text"`

                - `String data`

                - `JsonValue mediaType = "text/plain"`

            - `Optional<String> title`

              The title of the document

          - `Optional<String> retrievedAt`

            ISO 8601 timestamp when the content was retrieved

          - `String url`

            Fetched content URL

      - `String toolUseId`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `class CodeExecutionToolResultBlock`

      - `JsonValue type = "code_execution_tool_result"`

      - `CodeExecutionToolResultBlockContent content`

        - `class CodeExecutionToolResultError`

          - `JsonValue type = "code_execution_tool_result_error"`

          - `CodeExecutionToolResultErrorCode errorCode`

            - `INVALID_TOOL_INPUT("invalid_tool_input")`

            - `UNAVAILABLE("unavailable")`

            - `TOO_MANY_REQUESTS("too_many_requests")`

            - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

        - `class CodeExecutionResultBlock`

          - `JsonValue type = "code_execution_result"`

          - `List<CodeExecutionOutputBlock> content`

            - `JsonValue type = "code_execution_output"`

            - `String fileId`

          - `long returnCode`

          - `String stderr`

          - `String stdout`

        - `class EncryptedCodeExecutionResultBlock`

          The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form.

          The API returns this block in place of `code_execution_result` when the code called the web search tool.

          See the [programmatic tool calling guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling?sdk_languages=java) to learn more about programmatic tool calling.

          - `JsonValue type = "encrypted_code_execution_result"`

          - `List<CodeExecutionOutputBlock> content`

            - `JsonValue type = "code_execution_output"`

            - `String fileId`

          - `String encryptedStdout`

          - `long returnCode`

          - `String stderr`

      - `String toolUseId`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `class BashCodeExecutionToolResultBlock`

      - `JsonValue type = "bash_code_execution_tool_result"`

      - `Content content`

        - `class BashCodeExecutionToolResultError`

          - `JsonValue type = "bash_code_execution_tool_result_error"`

          - `BashCodeExecutionToolResultErrorCode errorCode`

            - `INVALID_TOOL_INPUT("invalid_tool_input")`

            - `UNAVAILABLE("unavailable")`

            - `TOO_MANY_REQUESTS("too_many_requests")`

            - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

            - `OUTPUT_FILE_TOO_LARGE("output_file_too_large")`

        - `class BashCodeExecutionResultBlock`

          - `JsonValue type = "bash_code_execution_result"`

          - `List<BashCodeExecutionOutputBlock> content`

            - `JsonValue type = "bash_code_execution_output"`

            - `String fileId`

          - `long returnCode`

          - `String stderr`

          - `String stdout`

      - `String toolUseId`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `class TextEditorCodeExecutionToolResultBlock`

      - `JsonValue type = "text_editor_code_execution_tool_result"`

      - `Content content`

        - `class TextEditorCodeExecutionToolResultError`

          - `JsonValue type = "text_editor_code_execution_tool_result_error"`

          - `TextEditorCodeExecutionToolResultErrorCode errorCode`

            - `INVALID_TOOL_INPUT("invalid_tool_input")`

            - `UNAVAILABLE("unavailable")`

            - `TOO_MANY_REQUESTS("too_many_requests")`

            - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

            - `FILE_NOT_FOUND("file_not_found")`

          - `Optional<String> errorMessage`

        - `class TextEditorCodeExecutionViewResultBlock`

          - `JsonValue type = "text_editor_code_execution_view_result"`

          - `String content`

          - `FileType fileType`

            - `TEXT("text")`

            - `IMAGE("image")`

            - `PDF("pdf")`

          - `Optional<Long> numLines`

          - `Optional<Long> startLine`

          - `Optional<Long> totalLines`

        - `class TextEditorCodeExecutionCreateResultBlock`

          - `JsonValue type = "text_editor_code_execution_create_result"`

          - `boolean isFileUpdate`

        - `class TextEditorCodeExecutionStrReplaceResultBlock`

          - `JsonValue type = "text_editor_code_execution_str_replace_result"`

          - `Optional<List<String>> lines`

          - `Optional<Long> newLines`

          - `Optional<Long> newStart`

          - `Optional<Long> oldLines`

          - `Optional<Long> oldStart`

      - `String toolUseId`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `class ToolSearchToolResultBlock`

      - `JsonValue type = "tool_search_tool_result"`

      - `Content content`

        - `class ToolSearchToolResultError`

          - `JsonValue type = "tool_search_tool_result_error"`

          - `ToolSearchToolResultErrorCode errorCode`

            - `INVALID_TOOL_INPUT("invalid_tool_input")`

            - `UNAVAILABLE("unavailable")`

            - `TOO_MANY_REQUESTS("too_many_requests")`

            - `EXECUTION_TIME_EXCEEDED("execution_time_exceeded")`

          - `Optional<String> errorMessage`

        - `class ToolSearchToolSearchResultBlock`

          - `JsonValue type = "tool_search_tool_search_result"`

          - `List<ToolReferenceBlock> toolReferences`

            - `JsonValue type = "tool_reference"`

            - `String toolName`

              minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

      - `String toolUseId`

        pattern: ^srvtoolu_[a-zA-Z0-9_]+$

    - `class ContainerUploadBlock`

      Response model for a file uploaded to the container.

      - `JsonValue type = "container_upload"`

      - `String fileId`

  - `Optional<Diagnostics> diagnostics`

    Request-level diagnostics. `null` when the request did not supply `diagnostics`, or when it did and no prompt-cache divergence was detected.

    - `Optional<CacheMissReason> cacheMissReason`

      Explains why the prompt cache could not fully reuse the prefix from the request identified by `diagnostics.previous_message_id`. `null` means diagnosis is still pending — the response was serialized before the background comparison completed.

      - `class CacheMissModelChanged`

        A `cache_miss_reason` for a request whose `model` or `speed` differs from the previous request's.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

        - `JsonValue type = "model_changed"`

        - `long cacheMissedInputTokens`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `class CacheMissSystemChanged`

        A `cache_miss_reason` for a request whose `system` differs from the previous request's.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

        - `JsonValue type = "system_changed"`

        - `long cacheMissedInputTokens`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `class CacheMissToolsChanged`

        A `cache_miss_reason` for a request whose `tools` differ from the previous request's, for example because tools were added, removed, or reordered.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

        - `JsonValue type = "tools_changed"`

        - `long cacheMissedInputTokens`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `class CacheMissMessagesChanged`

        A `cache_miss_reason` for a request whose `messages` differ from the previous request's in an earlier entry, instead of only having entries appended. The `model`, `system`, and `tools` match.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

        - `JsonValue type = "messages_changed"`

        - `long cacheMissedInputTokens`

          Approximate number of input tokens that would have been read from cache had the prefix matched the previous request.

      - `class CacheMissPreviousMessageNotFound`

        A `cache_miss_reason` for when the API doesn't have a stored record of the request that `diagnostics.previous_message_id` references.

        This doesn't mean that this request changed.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

        - `JsonValue type = "previous_message_not_found"`

      - `class CacheMissUnavailable`

        A `cache_miss_reason` for when the API can't give a diagnosis. The request itself was processed normally.

        This includes a request whose `model`, `system`, and `tools` match the previous request's but whose other prompt-affecting parameters, such as `thinking` or `tool_choice`, differ.

        See the [cache diagnostics guide](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics?sdk_languages=java#cache-miss-reason-types) to learn what to change for each reason.

        - `JsonValue type = "unavailable"`

  - `Model model`

    The model that will complete your prompt.

    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

    - `CLAUDE_OPUS_5_6("claude-opus-5-6")`

      Powerful intelligence for coding, knowledge work, and long-running agents

    - `CLAUDE_SONNET_5_6("claude-sonnet-5-6")`

      Efficient model for coding and agents

    - `CLAUDE_FABLE_5_2("claude-fable-5-2")`

      Built for the most ambitious work in coding, enterprise workflows, and the sciences

    - `CLAUDE_MYTHOS_5_2("claude-mythos-5-2")`

      Built for the most demanding cybersecurity and life sciences research, available through verification programs

    - `CLAUDE_HAIKU_5_5("claude-haiku-5-5")`

      Fastest model for high-volume, real-time tasks

    - `CLAUDE_SONNET_5_5("claude-sonnet-5-5")`

      Efficient model for coding and agents

    - `CLAUDE_FABLE_5_1("claude-fable-5-1")`

      Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

    - `CLAUDE_OPUS_5_5("claude-opus-5-5")`

      Powerful intelligence for coding, knowledge work, and long-running agents

    - `CLAUDE_MYTHOS_5_1("claude-mythos-5-1")`

      Our most capable model for cybersecurity and biology research, available through trusted access programs

    - `CLAUDE_SONNET_5("claude-sonnet-5")`

      Efficient model for coding and agents

    - `CLAUDE_FABLE_5("claude-fable-5")`

      Next generation of intelligence for the hardest knowledge work and coding problems

    - `CLAUDE_MYTHOS_5("claude-mythos-5")`

      Most capable model for cybersecurity and biology research

    - `CLAUDE_OPUS_5("claude-opus-5")`

      Powerful intelligence for long-running agents and coding

    - `CLAUDE_OPUS_4_8("claude-opus-4-8")`

      Powerful intelligence for long-running agents and coding

    - `CLAUDE_OPUS_4_7("claude-opus-4-7")`

      Powerful intelligence for long-running agents and coding

    - `CLAUDE_OPUS_4_6("claude-opus-4-6")`

      Powerful intelligence for long-running agents and coding

    - `CLAUDE_SONNET_4_6("claude-sonnet-4-6")`

      Best combination of speed and intelligence

    - `CLAUDE_HAIKU_4_5("claude-haiku-4-5")`

    - `CLAUDE_HAIKU_4_5_20251001("claude-haiku-4-5-20251001")`

    - `CLAUDE_OPUS_4_5("claude-opus-4-5")`

      **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

      Powerful intelligence for long-running agents and coding

    - `CLAUDE_OPUS_4_5_20251101("claude-opus-4-5-20251101")`

      **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

      Powerful intelligence for long-running agents and coding

  - `JsonValue role = "assistant"`

    Conversational role of the generated message.

    This will always be `"assistant"`.

  - `Optional<RefusalStopDetails> stopDetails`

    Structured information about why model output stopped.

    This is `null` when the `stop_reason` has no additional detail to report.

    - `JsonValue type = "refusal"`

    - `Optional<Category> category`

      The policy category that triggered the refusal.

      `null` when the refusal doesn't map to a named category.

      - `CYBER("cyber")`

        The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.

      - `BIO("bio")`

        The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.

      - `FRONTIER_LLM("frontier_llm")`

        The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.

      - `REASONING_EXTRACTION("reasoning_extraction")`

        The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking?sdk_languages=java).

      - `GENERAL_HARMS("general_harms")`

        The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.

      - `CRYPTANALYSIS("cryptanalysis")`

        The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.

    - `Optional<String> explanation`

      Human-readable explanation of the refusal.

      This text is not guaranteed to be stable. `null` when no explanation is available for the category.

  - `Optional<StopReason> stopReason`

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

    - `END_TURN("end_turn")`

    - `MAX_TOKENS("max_tokens")`

    - `STOP_SEQUENCE("stop_sequence")`

    - `TOOL_USE("tool_use")`

    - `PAUSE_TURN("pause_turn")`

    - `REFUSAL("refusal")`

    - `MODEL_CONTEXT_WINDOW_EXCEEDED("model_context_window_exceeded")`

    - `SCHEMA_ENFORCEMENT_FAILED("schema_enforcement_failed")`

  - `Optional<String> stopSequence`

    Which custom stop sequence was generated, if any.

    This value will be a non-null string if one of your custom stop sequences was generated.

  - `Usage usage`

    Billing and rate-limit usage.

    Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

    Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

    For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

    Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

    - `Optional<CacheCreation> cacheCreation`

      Breakdown of cached tokens by TTL

      - `long ephemeral1hInputTokens`

        The number of input tokens used to create the 1 hour cache entry.

        minimum: 0

      - `long ephemeral5mInputTokens`

        The number of input tokens used to create the 5 minute cache entry.

        minimum: 0

    - `Optional<Long> cacheCreationInputTokens`

      The number of input tokens used to create the cache entry.

      minimum: 0

    - `Optional<Long> cacheReadInputTokens`

      The number of input tokens read from the cache.

      minimum: 0

    - `Optional<String> inferenceGeo`

      The geographic region where inference was performed for this request.

    - `long inputTokens`

      The number of input tokens which were used.

      minimum: 0

    - `long outputTokens`

      The number of output tokens which were used.

      minimum: 0

    - `Optional<OutputTokensDetails> outputTokensDetails`

      Breakdown of output tokens by category.

      `output_tokens` remains the inclusive, authoritative total used for billing.
      This object provides a read-only decomposition for observability — for example,
      how many of the billed output tokens were spent on internal reasoning that may
      have been summarized before being returned to you.

      - `long thinkingTokens`

        Number of output tokens the model generated as internal reasoning, including
        the thinking-block delimiter tokens.

        Reflects the raw reasoning the model produced, not the (possibly shorter)
        summarized thinking text returned in the response body. It may differ from the model's exact
        generation count by a small number of tokens. Always ≤ `output_tokens`;
        `output_tokens - thinking_tokens` approximates the non-reasoning output.

        minimum: 0

    - `Optional<ServerToolUsage> serverToolUse`

      The number of server tool requests.

      - `long webFetchRequests`

        The number of web fetch tool requests.

        minimum: 0

      - `long webSearchRequests`

        The number of web search tool requests.

        minimum: 0

    - `Optional<ServiceTier> serviceTier`

      If the request used the priority, standard, or batch tier.

      - `STANDARD("standard")`

      - `PRIORITY("priority")`

      - `BATCH("batch")`

    - `Optional<Speed> speed`

      The inference speed mode used for this request.

      - `STANDARD("standard")`

      - `FAST("fast")`

- `class RawMessageStreamEvent: union`

  - `class RawMessageStartEvent`

    - `JsonValue type = "message_start"`

    - `Message message`

  - `class RawMessageDeltaEvent`

    - `JsonValue type = "message_delta"`

    - `Delta delta`

      - `Optional<Container> container`

        Information about the container used in this request.

        This will be non-null if a container tool (e.g. code execution) was used.

      - `Optional<RefusalStopDetails> stopDetails`

        Structured information about why model output stopped.

        This is `null` when the `stop_reason` has no additional detail to report.

      - `Optional<StopReason> stopReason`

      - `Optional<String> stopSequence`

    - `MessageDeltaUsage usage`

      Billing and rate-limit usage.

      Anthropic's API bills and rate-limits by token counts, as tokens represent the underlying cost to our systems.

      Under the hood, the API transforms requests into a format suitable for the model. The model's output then goes through a parsing stage before becoming an API response. As a result, the token counts in `usage` will not match one-to-one with the exact visible content of an API request or response.

      For example, `output_tokens` will be non-zero, even for an empty string response from Claude.

      Total input tokens in a request is the summation of `input_tokens`, `cache_creation_input_tokens`, and `cache_read_input_tokens`.

      - `Optional<Long> cacheCreationInputTokens`

        The cumulative number of input tokens used to create the cache entry.

        minimum: 0

      - `Optional<Long> cacheReadInputTokens`

        The cumulative number of input tokens read from the cache.

        minimum: 0

      - `Optional<Long> inputTokens`

        The cumulative number of input tokens which were used.

        minimum: 0

      - `long outputTokens`

        The cumulative number of output tokens which were used.

      - `Optional<OutputTokensDetails> outputTokensDetails`

        Breakdown of output tokens by category.

        `output_tokens` remains the inclusive, authoritative total used for billing.
        This object provides a read-only decomposition for observability — for example,
        how many of the billed output tokens were spent on internal reasoning that may
        have been summarized before being returned to you.

      - `Optional<ServerToolUsage> serverToolUse`

        The number of server tool requests.

  - `class RawMessageStopEvent`

    - `JsonValue type = "message_stop"`

  - `class RawContentBlockStartEvent`

    - `JsonValue type = "content_block_start"`

    - `ContentBlock contentBlock`

      - `class TextBlock`

      - `class ThinkingBlock`

      - `class RedactedThinkingBlock`

      - `class ToolUseBlock`

      - `class ServerToolUseBlock`

      - `class WebSearchToolResultBlock`

      - `class WebFetchToolResultBlock`

      - `class CodeExecutionToolResultBlock`

      - `class BashCodeExecutionToolResultBlock`

      - `class TextEditorCodeExecutionToolResultBlock`

      - `class ToolSearchToolResultBlock`

      - `class ContainerUploadBlock`

        Response model for a file uploaded to the container.

    - `long index`

  - `class RawContentBlockDeltaEvent`

    - `JsonValue type = "content_block_delta"`

    - `RawContentBlockDelta delta`

      - `class TextDelta`

        - `JsonValue type = "text_delta"`

        - `String text`

      - `class InputJsonDelta`

        - `JsonValue type = "input_json_delta"`

        - `String partialJson`

      - `class CitationsDelta`

        - `JsonValue type = "citations_delta"`

        - `Citation citation`

          - `class CitationCharLocation`

          - `class CitationPageLocation`

          - `class CitationContentBlockLocation`

          - `class CitationsWebSearchResultLocation`

          - `class CitationsSearchResultLocation`

      - `class ThinkingDelta`

        - `JsonValue type = "thinking_delta"`

        - `String thinking`

          The incremental `thinking` text for this content block. Concatenate the `thinking` values of successive `thinking_delta` events to assemble the block's full `thinking` value.

      - `class SignatureDelta`

        - `JsonValue type = "signature_delta"`

        - `String signature`

          The `signature` for this thinking block: an opaque value used to verify that the block was generated by Claude when it is passed back to the API. Delivered in a `signature_delta` event just before the block's `content_block_stop` event.

    - `long index`

  - `class RawContentBlockStopEvent`

    - `JsonValue type = "content_block_stop"`

    - `long index`

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

On a streaming call, the errors listed below apply when the API rejects the request before the stream starts. An error partway through the stream can arrive as a more general error type. To identify it, use its error code, if it has one, not its type.

- `AccessTransparencyNotApprovedException` (HTTP status 400, error code `access_transparency_not_approved`)

  Access Transparency applies to this request, and Anthropic has not approved Access Transparency for the request's user profile or, if there is none, for the organization. Use an approved user profile, use a workspace without Access Transparency if your organization has one, or contact Anthropic support.

- `AvailableToolsLimitExceededException` (HTTP status 400, error code `available_tools_limit_exceeded`)

  The tools available after a message exceed a limit on their number or their size.

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `ClaudeCodeVersionTooOldException` (HTTP status 400, error code `claude_code_version_too_old`)

  The request comes from a Claude Code version older than the minimum that the requested model or the organization requires. Update Claude Code, then retry.

- `CmekKeyDisabledException` (HTTP status 400, error code `cmek_key_disabled`)

  The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.

- `CmekKeyNetworkBlockedException` (HTTP status 400, error code `cmek_key_network_blocked`)

  The key management service's network access controls blocked the request to the workspace's customer-managed encryption key. The key itself may be healthy.

- `CmekNotApprovedException` (HTTP status 400, error code `cmek_not_approved`)

  Anthropic has not approved customer-managed encryption keys for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.

- `CompactionBlockAmbiguousException` (HTTP status 400, error code `compaction_block_ambiguous`)

  `messages` holds more than one `compaction` block with content. Send only the block the conversation returned last.

- `CompactionBlockMisplacedException` (HTTP status 400, error code `compaction_block_misplaced`)

  The `compaction` block is not the first block of the conversation, or is in a `system` message.

- `CompactionContentMismatchException` (HTTP status 400, error code `compaction_content_mismatch`)

  The `compaction` block's `content` differs from the text its `signature` recorded.

- `CompactionIncompleteTurnException` (HTTP status 400, error code `compaction_incomplete_turn`)

  The compaction request ends on an `assistant` turn that is not finished.

- `CompactionNothingToSummarizeException` (HTTP status 400, error code `compaction_nothing_to_summarize`)

  `messages` holds no `user` or `assistant` content to summarize or adopt.

- `CompactionSignatureInvalidException` (HTTP status 400, error code `compaction_signature_invalid`)

  The `compaction` block's `signature` does not verify.

- `CompactionTooManyToolReferencesException` (HTTP status 400, error code `compaction_too_many_tool_references`)

  The conversation references more distinct tools than a `compaction` block can record.

- `CompactionToolChangesMismatchException` (HTTP status 400, error code `compaction_tool_changes_mismatch`)

  The `compaction` block's `tool_changes` differs from what was returned with the block.

- `HumanReviewExemptionNotApprovedException` (HTTP status 400, error code `human_review_exemption_not_approved`)

  Human review is off for this request, and Anthropic has not approved that for the user profile the request names or, if none is named or attached to the workspace, for the organization. Name an approved user profile, use a workspace with human review on, or contact Anthropic support.

- `ImageDimensionsTooLargeException` (HTTP status 400, error code `image_dimensions_too_large`)

  The longest side of one or more images in the request exceeds the image size limit. Scale each image in `paths` so that neither side exceeds `max_side_length_pixels`, or remove it, then retry.

- `InferenceGeoRequiredException` (HTTP status 400, error code `inference_geo_required`)

  The request sets no `inference_geo`, and its workspace has no default inference geo that the request can use. Set `inference_geo` on the request, or set the workspace's default.

- `MediaDownloadFailedException` (HTTP status 400, error code `media_download_failed`)

  One or more images or documents in the request could not be downloaded from their URLs, and trying again is not expected to help. Fix the URL of each block in `paths`, send its content another way, or remove it, then retry.

- `MediaProcessingFailedException` (HTTP status 400, error code `media_processing_failed`)

  The content of one or more images or documents in the request is corrupt, is not the kind of file that the block takes, or cannot be rendered. Replace or remove each block in `paths`, then retry. Token counting stops at the first PDF that fails, and then lists only that block.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

- `OrganizationUrlFetchDisabledException` (HTTP status 400, error code `organization_url_fetch_disabled`)

  Anthropic has turned off URL image and document sources, the `web_fetch` tool and `mcp_servers` for the organization, so the request cannot use them.

- `RequestBodyEncodingInvalidException` (HTTP status 400, error code `request_body_encoding_invalid`)

  The request body is not valid for its `Content-Encoding`.

- `RequestBodyEncodingUnsupportedException` (HTTP status 400, error code `request_body_encoding_unsupported`)

  The request's `Content-Encoding` is not supported.

- `RequestJsonValuesLimitExceededException` (HTTP status 400, error code `request_json_values_limit_exceeded`)

  The request body holds more JSON values than the limit. Each string, number, boolean, null, array and object counts, at any depth; object keys do not. Send a request with fewer values.

- `StorageNotApprovedException` (HTTP status 400, error code `storage_not_approved`)

  Anthropic has not approved keeping data in a customer-owned storage bucket for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.

- `ThreadAlreadyContinuedException` (HTTP status 400, error code `thread_already_continued`)

  The response that `previous_message_id` names has already been continued, and each response can be continued only once. Continue from the Thread's most recent response `id`.

- `ThreadContinueInFlightException` (HTTP status 400, error code `thread_continue_in_flight`)

  Another request is still continuing from the same `previous_message_id`. Wait for it to complete and continue from its response `id`, or replay the full conversation with `thread: {"type": "create"}`.

- `ThreadFingerprintMismatchException` (HTTP status 400, error code `thread_fingerprint_mismatch`)

  A field that must stay the same across a Thread's turns differs from the value stored with the Thread; the message names each such field. Send the stored values, or replay the full conversation with `thread: {"type": "create"}` to change them.

- `ThreadUnsupportedRequestException` (HTTP status 400, error code `thread_unsupported_request`)

  The request combines `thread` with a request field or an organization setting that Threads do not support; `unsupported`, when present, names it. Send the full conversation without `thread`, or change that field.

- `ToolNameConflictException` (HTTP status 400, error code `tool_name_conflict`)

  A tool made available in `messages` takes a name that an available tool of another kind, or of another MCP server, already holds.

- `ToolReferenceUnresolvedException` (HTTP status 400, error code `tool_reference_unresolved`)

  A tool change or MCP tool listing references a tool or MCP server that is not defined at that position in the conversation.

- `UserProfileRequiredException` (HTTP status 400, error code `user_profile_required`)

  The request sets `billing_policy.bill_to` to `"user_profile"` but names no user profile. Name the profile to bill in the `anthropic-user-profile-id` header.

- `LinkedOrganizationBillingUnavailableException` (HTTP status 402, error code `linked_organization_billing_unavailable`)

  Anthropic cannot currently bill the organization linked to the request's user profile, for a reason that lies with that organization's own account. The response does not say what the reason is.

- `LinkedOrganizationSpendLimitReachedException` (HTTP status 402, error code `linked_organization_spend_limit_reached`)

  The organization linked to the request's user profile has reached a spend limit that it set, or lacks credit for the request. The response does not say which applies.

- `LinkedBillingRequiredException` (HTTP status 403, error code `linked_billing_required`)

  The organization can only send requests that are billed to a customer through Linked billing. This request doesn't bill a user profile, or it bills one that's linked to the organization itself. Set `billing_policy.bill_to` to `"user_profile"` and name the customer's user profile in the `anthropic-user-profile-id` header.

- `OrganizationMediaUrlsDisabledException` (HTTP status 403, error code `organization_media_urls_disabled`)

  An admin of the organization has turned off URL sources in the Console, so the request cannot give an image or document by URL.

- `UserProfileBillingNotAuthorizedException` (HTTP status 403, error code `user_profile_billing_not_authorized`)

  The customer that the request's user profile represents has not authorized the caller to bill them, or the authorization that the request's credential uses has ended. The response does not say which applies.

- `UserProfileNotBillableException` (HTTP status 403, error code `user_profile_not_billable`)

  The request's user profile cannot be billed. The response gives no more specific error code and does not say what the reason is.

- `ThreadNotFoundException` (HTTP status 404, error code `thread_not_found`)

  No usable Thread state was found for `previous_message_id`. Replay the full conversation with `thread: {"type": "create"}` to start a new Thread.

- `SkillReadBlockedUndecryptableException` (HTTP status 409, error code `skill_read_blocked_undecryptable`)

  A custom skill the request names is stored under an encryption key state the workspace cannot currently decrypt.

- `RequestBodyTooLargeAfterDecodingException` (HTTP status 413, error code `request_body_too_large_after_decoding`)

  The compressed request body exceeds the request size limit once decoded.

- `ContractSpendLimitReachedException` (HTTP status 429, error code `contract_spend_limit_reached`)

  The organization has reached the spend limit of its contract.

- `EnforcedSpendLimitReachedException` (HTTP status 429, error code `enforced_spend_limit_reached`)

  The organization has crossed the monthly API usage threshold of its API tier.

- `RampLimitExceededException` (HTTP status 429, error code `ramp_limit_exceeded`)

  The request would exceed a ramp limit, which caps how fast usage can grow. Retry after the time in the `retry-after` header.

- `SchemaCompilationRateLimitExceededException` (HTTP status 429, error code `schema_compilation_rate_limit_exceeded`)

  The request's JSON schemas can't be compiled now, usually because the organization reached its schema compilation limit. Retry after the time in the `retry-after` header.

- `AuthorizationCheckInconclusiveException` (HTTP status 503, error code `authorization_check_inconclusive`)

  A required authorization check could not be completed for this request, and retrying will not help. Contact Anthropic support.

- `AuthorizationCheckUnavailableException` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

- `CmekKeyUnreachableException` (HTTP status 503, error code `cmek_key_unreachable`)

  The workspace's customer-managed encryption key could not be reached. Retry the request; if this continues, check that the key is available in your key management service, or contact Anthropic support.

- `StorageNotReadyException` (HTTP status 503, error code `storage_not_ready`)

  This workspace's storage isn't ready. Try again in a minute. If it still isn't ready after 10 minutes, check its status under Storage destinations in the Claude Console, then contact your Anthropic account team.

- `CompactionUnavailableException` (HTTP status 529, error code `compaction_unavailable`)

  The compaction could not be completed for a transient server reason. Retry the request.

## Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        MessageCreateParams params = MessageCreateParams.builder()
            .maxTokens(1024L)
            .addUserMessage("Hello, world")
            .model(Model.CLAUDE_OPUS_5_5)
            .build();
        Message message = client.messages().create(params);
    }
}
```

### Response (200)

```json
{
  "id": "msg_013Zva2CMHLNnXjNJJKqJ2EF",
  "container": {
    "id": "container_011CpZohnwH4vuy7gazohgSP",
    "expires_at": "2019-12-27T18:11:19.117Z",
    "skills": [
      {
        "skill_id": "pdf",
        "type": "anthropic",
        "version": "latest"
      }
    ]
  },
  "content": [
    {
      "citations": null,
      "text": "Hi! My name is Claude.",
      "type": "text"
    }
  ],
  "diagnostics": null,
  "model": "claude-opus-5-5",
  "role": "assistant",
  "stop_details": null,
  "stop_reason": "end_turn",
  "stop_sequence": null,
  "type": "message",
  "usage": {
    "cache_creation": {
      "ephemeral_1h_input_tokens": 0,
      "ephemeral_5m_input_tokens": 0
    },
    "cache_creation_input_tokens": 2051,
    "cache_read_input_tokens": 2051,
    "inference_geo": "global",
    "input_tokens": 2095,
    "output_tokens": 503,
    "output_tokens_details": {
      "thinking_tokens": 0
    },
    "server_tool_use": {
      "web_fetch_requests": 2,
      "web_search_requests": 0
    },
    "service_tier": "standard",
    "speed": "standard"
  }
}
```

## Example (Amazon Bedrock)

```java
package com.anthropic.example;

import com.anthropic.bedrock.backends.BedrockMantleBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(BedrockMantleBackend.fromEnv())
            .build();

        MessageCreateParams params = MessageCreateParams.builder()
            .maxTokens(1024L)
            .addUserMessage("Hello, world")
            .model(Model.of("anthropic.claude-opus-5-5"))
            .build();
        Message message = client.messages().create(params);
    }
}
```

## Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        MessageCreateParams params = MessageCreateParams.builder()
            .maxTokens(1024L)
            .addUserMessage("Hello, world")
            .model(Model.CLAUDE_OPUS_5_5)
            .build();
        Message message = client.messages().create(params);
    }
}
```

## Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        MessageCreateParams params = MessageCreateParams.builder()
            .maxTokens(1024L)
            .addUserMessage("Hello, world")
            .model(Model.CLAUDE_OPUS_5_5)
            .build();
        Message message = client.messages().create(params);
    }
}
```

## Example (Microsoft Foundry)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.foundry.backends.FoundryBackend;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(FoundryBackend.fromEnv())
            .build();

        MessageCreateParams params = MessageCreateParams.builder()
            .maxTokens(1024L)
            .addUserMessage("Hello, world")
            .model(Model.CLAUDE_OPUS_5_5)
            .build();
        Message message = client.messages().create(params);
    }
}
```

## Example (Google Cloud, Google managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.messages.Message;
import com.anthropic.models.messages.MessageCreateParams;
import com.anthropic.models.messages.Model;
import com.anthropic.vertex.backends.VertexBackend;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(VertexBackend.fromEnv())
            .build();

        MessageCreateParams params = MessageCreateParams.builder()
            .maxTokens(1024L)
            .addUserMessage("Hello, world")
            .model(Model.CLAUDE_OPUS_5_5)
            .build();
        Message message = client.messages().create(params);
    }
}
```
