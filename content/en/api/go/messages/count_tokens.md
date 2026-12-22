---
title: Count tokens in a Message
url: https://platform.claude.com/docs/en/api/go/messages/count_tokens
---

# Count tokens in a Message

`client.Messages.CountTokens(ctx, params) (*MessageTokensCount, error)`

**POST** `/v1/messages/count_tokens`

Count the number of tokens in a Message.

The Token Count API can be used to count the number of tokens in a Message, including tools, images, and documents, without creating it.

Learn more about token counting in our [user guide](https://platform.claude.com/docs/en/build-with-claude/token-counting?sdk_languages=go)

## Parameters

- `params MessageCountTokensParams`

  - `Messages []MessageParam`

    Input messages.

    Our models are trained to operate on alternating `user` and `assistant` conversational turns. When creating a new `Message`, you specify the prior conversational turns with the `messages` parameter, and the model then generates the next `Message` in the conversation. Consecutive `user` or `assistant` turns in your request will be combined into a single turn.

    Each input message must be an object with a `role` and `content`. You can specify a single `user`-role message, or you can include multiple `user` and `assistant` messages.

    If the final message uses the `assistant` role, the response content will continue immediately from the content in that message. This can be used to constrain part of the model's response. This is called prefill. On models that don't support prefill, creating a message that ends with a partial `assistant` response returns a 400 error. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors?sdk_languages=go#prefill-not-supported).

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

    See [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages?sdk_languages=go).

    Note that if you want to include a [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=go#give-claude-a-role), you can use the top-level `system` parameter.

    There is a limit of 100,000 messages in a single request.

    - `type UserMessageParam`

      - `Content []ContentBlockParamUnion`

        - `[]ContentBlockParamUnion`

          - `type TextBlockParam`

            - `Type Text`

            - `Text string`

              minLength: 1

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

              - `Type Ephemeral`

              - `TTL CacheControlEphemeralTTL Optional`

                The time-to-live for the cache control breakpoint.

                This may be one the following values:

                - `5m`: 5 minutes
                - `1h`: 1 hour

                Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=go) for details.

                - `const CacheControlEphemeralTTLTTL5m CacheControlEphemeralTTL = "5m"`

                - `const CacheControlEphemeralTTLTTL1h CacheControlEphemeralTTL = "1h"`

            - `Citations []TextCitationParamUnion Optional`

              - `type CitationCharLocationParam`

                - `Type CharLocation`

                - `CitedText string`

                - `DocumentIndex int64`

                  minimum: 0

                - `DocumentTitle string`

                  minLength: 1, maxLength: 500

                - `EndCharIndex int64`

                - `StartCharIndex int64`

                  minimum: 0

              - `type CitationPageLocationParam`

                - `Type PageLocation`

                - `CitedText string`

                - `DocumentIndex int64`

                  minimum: 0

                - `DocumentTitle string`

                  minLength: 1, maxLength: 500

                - `EndPageNumber int64`

                - `StartPageNumber int64`

                  minimum: 1

              - `type CitationContentBlockLocationParam`

                - `Type ContentBlockLocation`

                - `CitedText string`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `DocumentIndex int64`

                  minimum: 0

                - `DocumentTitle string`

                  minLength: 1, maxLength: 500

                - `EndBlockIndex int64`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `StartBlockIndex int64`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

              - `type CitationWebSearchResultLocationParam`

                - `Type WebSearchResultLocation`

                - `CitedText string`

                - `EncryptedIndex string`

                - `Title string`

                  minLength: 1, maxLength: 512

                - `URL string`

                  minLength: 1

              - `type CitationSearchResultLocationParam`

                - `Type SearchResultLocation`

                - `CitedText string`

                  The full text of the cited block range, concatenated.

                  Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

                - `EndBlockIndex int64`

                  Exclusive 0-based end index of the cited block range in the source's `content` array.

                  Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

                - `SearchResultIndex int64`

                  0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                  Counted separately from `document_index`; server-side web search results are not included in this count.

                  minimum: 0

                - `Source string`

                - `StartBlockIndex int64`

                  0-based index of the first cited block in the source's `content` array.

                  minimum: 0

                - `Title string`

          - `type ImageBlockParam`

            - `Type Image`

            - `Source ImageBlockParamSourceUnion`

              - `type Base64ImageSourceParam`

                - `Type Base64`

                - `Data string`

                  format: byte

                - `MediaType Base64ImageSourceMediaType`

                  - `const Base64ImageSourceMediaTypeImageJPEG Base64ImageSourceMediaType = "image/jpeg"`

                  - `const Base64ImageSourceMediaTypeImagePNG Base64ImageSourceMediaType = "image/png"`

                  - `const Base64ImageSourceMediaTypeImageGIF Base64ImageSourceMediaType = "image/gif"`

                  - `const Base64ImageSourceMediaTypeImageWebP Base64ImageSourceMediaType = "image/webp"`

              - `type URLImageSourceParam`

                - `Type URL`

                - `URL string`

              - `type FileImageSourceParam`

                - `Type File`

                - `FileID string`

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Transformations ImageTransformationsParam Optional`

              Configures the transformations the server applies to this image before the model observes it. Each key names a condition the server transforms images for; its value selects the transformation applied. Omitted keys keep their default behavior, and an empty object is equivalent to omitting the field.

              - `OversizedImage ImageTransformationsParamOversizedImage Optional`

                What the server does when this image exceeds the model's maximum image size. `"downsize"` (the default) scales the image down to fit, which changes the dimensions the model observes without telling you. `"error"` instead rejects the request with a 400 error naming the image's dimensions and the largest dimensions that fit, so you can scale the image deliberately — your image is never silently scaled down.

                - `const ImageTransformationsParamOversizedImageDownsize ImageTransformationsParamOversizedImage = "downsize"`

                - `const ImageTransformationsParamOversizedImageError ImageTransformationsParamOversizedImage = "error"`

          - `type DocumentBlockParam`

            - `Type Document`

            - `Source DocumentBlockParamSourceUnion`

              - `type Base64PDFSource`

                - `Type Base64`

                - `Data string`

                  format: byte

                - `MediaType ApplicationPDF`

              - `type PlainTextSource`

                - `Type Text`

                - `Data string`

                - `MediaType TextPlain`

              - `type ContentBlockSourceParam`

                - `Type Content`

                - `Content ContentBlockSourceContentUnionParam`

                  - `string`

                  - `[]ContentBlockSourceContentItemUnionParam`

                    - `type TextBlockParam`

                    - `type ImageBlockParam`

              - `type URLPDFSourceParam`

                - `Type URL`

                - `URL string`

              - `type FileDocumentSourceParam`

                - `Type File`

                - `FileID string`

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Citations CitationsConfigParam Optional`

              - `Enabled bool Optional`

            - `Context string Optional`

              minLength: 1

            - `Title string Optional`

              minLength: 1, maxLength: 500

          - `type SearchResultBlockParam`

            - `Type SearchResult`

            - `Content []TextBlockParam`

              - `Type Text`

              - `Text string`

                minLength: 1

              - `CacheControl CacheControlEphemeralParam Optional`

                Create a cache control breakpoint at this content block.

              - `Citations []TextCitationParamUnion Optional`

            - `Source string`

            - `Title string`

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Citations CitationsConfigParam Optional`

          - `type ThinkingBlockParam`

            - `Type Thinking`

            - `Signature string`

              The `signature` value of this thinking block, exactly as returned by the API in a previous response. Used to verify that the block was generated by Claude.

              Thinking blocks must be passed back unmodified and in their original order; a modified block results in a 400 `invalid_request_error`.

            - `Thinking string`

              The `thinking` text of this block as returned by the API.

          - `type RedactedThinkingBlockParam`

            - `Type RedactedThinking`

            - `Data string`

              The `data` value of this redacted thinking block, exactly as returned by the API in a previous response. Opaque and encrypted; pass it back unchanged.

          - `type ToolUseBlockParam`

            - `Type ToolUse`

            - `ID string`

              pattern: ^[a-zA-Z0-9_-]+$

            - `Input map[string]any`

            - `Name string`

              minLength: 1, maxLength: 200

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller ToolUseBlockParamCallerUnion Optional`

              - `type DirectCaller`

                Tool invocation directly from the model.

                - `Type Direct`

              - `type ServerToolCaller`

                Tool invocation generated by a server-side tool.

                - `Type CodeExecution20250825`

                - `ToolID string`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

              - `type ServerToolCaller20260120`

                - `Type CodeExecution20260120`

                - `ToolID string`

                  pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `ToolsetName string Optional`

              For a toolset member tool_use, the toolset family this member belongs to.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `type ToolResultBlockParam`

            - `Type ToolResult`

            - `ToolUseID string`

              pattern: ^[a-zA-Z0-9_-]+$

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Content []ToolResultBlockParamContentUnion Optional`

              - `[]ToolResultBlockParamContentUnion`

                - `type TextBlockParam`

                - `type ImageBlockParam`

                - `type SearchResultBlockParam`

                - `type DocumentBlockParam`

                - `type ToolReferenceBlockParam`

                  Tool reference block that can be included in tool_result content.

                  - `Type ToolReference`

                  - `ToolName string`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                  - `CacheControl CacheControlEphemeralParam Optional`

                    Create a cache control breakpoint at this content block.

                - `type BrowserStateBlockParam`

                  The caller's browser state after a browser toolset member call —
                  the full inventory of open tabs, which tab is active, and any side
                  effects (tabs opened, download state changes) the call produced.

                  At most one per `tool_result`, only on a non-error result answering a
                  browser toolset member `tool_use`. The server renders the
                  model-visible text from it; the model never sees the raw fields.

                  - `Type BrowserState`

                  - `Tabs []BrowserStateTabEntryParam`

                    All tabs open in the browser after this call — the full inventory, not a delta. May be empty. Whenever non-empty, exactly one entry carries `active: true`.

                    maxItems: 100

                    - `TabID string`

                      The caller-assigned identifier for this tab, unique within the inventory.

                      minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `Title string`

                      The title of the page the tab is showing. May be empty.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `URL string`

                      The URL of the page the tab is showing. May be empty.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `Active bool Optional`

                      Whether this tab is the active tab after this call. Whenever `tabs` is non-empty, exactly one entry is marked `active: true`.

                  - `CacheControl CacheControlEphemeralParam Optional`

                    Create a cache control breakpoint at this content block.

                  - `StateChanges []BrowserStateChangeUnionParam Optional`

                    Tabs opened and download state changes during this call. "Nothing to report" is expressed by omitting the field, never by an empty list.

                    minItems: 1, maxItems: 200

                    - `type BrowserStateChangeTabOpenedParam`

                      A tab this call's execution opened that remains open at its end —
                      the creation delta of the `tabs` inventory, not an event log.

                      Carries only the `tab_id`; the tab's `title` and `url` live on its
                      `tabs` entry, which must include the same `tab_id`. A tab opened
                      during a failed call gets no deferred `tab_opened`; it simply appears
                      in the next result's `tabs` inventory.

                      - `Type TabOpened`

                      - `TabID string`

                        The `tab_id` of the opened tab, present in `tabs`.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `type BrowserStateChangeDownloadStartedParam`

                      A file download that started during this call.

                      - `Type DownloadStarted`

                      - `DownloadID string`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `URL string`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `type BrowserStateChangeDownloadCompletedParam`

                      A file download that finished during this call, reported with the
                      same `download_id` as its `download_started` — or without a prior
                      `download_started`, when the download finished during the call that
                      started it (at most one state change per `download_id` per result).

                      - `Type DownloadCompleted`

                      - `DownloadID string`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `URL string`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `Path string Optional`

                        Where the executor saved the file, on the executor's filesystem. Only included when another tool in the same environment can read the file at that path.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `SizeBytes int64 Optional`

                        The completed download's size.

                        minimum: 0

                    - `type BrowserStateChangeDownloadFailedParam`

                      A file download that failed — or was cancelled — during this call.

                      - `Type DownloadFailed`

                      - `DownloadID string`

                        The caller-assigned identifier for this download, stable across the state changes reporting it.

                        minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `URL string`

                        The final post-redirect URL the download was served from.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                      - `Error string Optional`

                        The failure or cancellation detail, when known.

                        maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

            - `IsError bool Optional`

            - `Status ToolResultBlockParamStatus Optional`

              The state of the tool call after this result. `running` keeps the call open, so that later `user` messages can send more results for it. `running` works only for a call to a custom tool that the request defines, and only when the model made that call directly, not from code execution. The request must then declare the `wait_20261101` tool. `completed` and `failed` end the call, and `failed` means the same as `is_error: true`. `status` and `is_error` cannot be sent together. Without `status`, the call ends as `failed` if `is_error` is true, and as `completed` otherwise.

              - `const ToolResultBlockParamStatusRunning ToolResultBlockParamStatus = "running"`

              - `const ToolResultBlockParamStatusCompleted ToolResultBlockParamStatus = "completed"`

              - `const ToolResultBlockParamStatusFailed ToolResultBlockParamStatus = "failed"`

            - `ToolsetName string Optional`

              For a toolset member tool_result, the toolset family of the paired tool_use.

              minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

          - `type ServerToolUseBlockParam`

            - `Type ServerToolUse`

            - `ID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `Input map[string]any`

            - `Name ServerToolUseBlockParamName`

              - `const ServerToolUseBlockParamNameWebSearch ServerToolUseBlockParamName = "web_search"`

              - `const ServerToolUseBlockParamNameWebFetch ServerToolUseBlockParamName = "web_fetch"`

              - `const ServerToolUseBlockParamNameCodeExecution ServerToolUseBlockParamName = "code_execution"`

              - `const ServerToolUseBlockParamNameBashCodeExecution ServerToolUseBlockParamName = "bash_code_execution"`

              - `const ServerToolUseBlockParamNameTextEditorCodeExecution ServerToolUseBlockParamName = "text_editor_code_execution"`

              - `const ServerToolUseBlockParamNameToolSearchToolRegex ServerToolUseBlockParamName = "tool_search_tool_regex"`

              - `const ServerToolUseBlockParamNameToolSearchToolBm25 ServerToolUseBlockParamName = "tool_search_tool_bm25"`

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller ServerToolUseBlockParamCallerUnion Optional`

              - `type DirectCaller`

                Tool invocation directly from the model.

              - `type ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `type ServerToolCaller20260120`

          - `type WebSearchToolResultBlockParam`

            - `Type WebSearchToolResult`

            - `Content WebSearchToolResultBlockParamContentUnion`

              - `[]WebSearchResultBlockParam`

                - `Type WebSearchResult`

                - `EncryptedContent string`

                - `Title string`

                - `URL string`

                - `PageAge string Optional`

              - `type WebSearchToolRequestErrorObjectParam`

                - `Type WebSearchToolResultError`

                - `ErrorCode WebSearchToolResultErrorCode`

                  - `const WebSearchToolResultErrorCodeInvalidToolInput WebSearchToolResultErrorCode = "invalid_tool_input"`

                  - `const WebSearchToolResultErrorCodeUnavailable WebSearchToolResultErrorCode = "unavailable"`

                  - `const WebSearchToolResultErrorCodeMaxUsesExceeded WebSearchToolResultErrorCode = "max_uses_exceeded"`

                  - `const WebSearchToolResultErrorCodeTooManyRequests WebSearchToolResultErrorCode = "too_many_requests"`

                  - `const WebSearchToolResultErrorCodeQueryTooLong WebSearchToolResultErrorCode = "query_too_long"`

                  - `const WebSearchToolResultErrorCodeRequestTooLarge WebSearchToolResultErrorCode = "request_too_large"`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller WebSearchToolResultBlockParamCallerUnion Optional`

              - `type DirectCaller`

                Tool invocation directly from the model.

              - `type ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `type ServerToolCaller20260120`

          - `type WebFetchToolResultBlockParam`

            - `Type WebFetchToolResult`

            - `Content WebFetchToolResultBlockParamContentUnion`

              - `type WebFetchToolResultErrorBlockParam`

                - `Type WebFetchToolResultError`

                - `ErrorCode WebFetchToolResultErrorCode`

                  - `const WebFetchToolResultErrorCodeInvalidToolInput WebFetchToolResultErrorCode = "invalid_tool_input"`

                  - `const WebFetchToolResultErrorCodeURLTooLong WebFetchToolResultErrorCode = "url_too_long"`

                  - `const WebFetchToolResultErrorCodeURLNotAllowed WebFetchToolResultErrorCode = "url_not_allowed"`

                  - `const WebFetchToolResultErrorCodeURLNotInPriorContext WebFetchToolResultErrorCode = "url_not_in_prior_context"`

                  - `const WebFetchToolResultErrorCodeURLNotAccessible WebFetchToolResultErrorCode = "url_not_accessible"`

                  - `const WebFetchToolResultErrorCodeUnsupportedContentType WebFetchToolResultErrorCode = "unsupported_content_type"`

                  - `const WebFetchToolResultErrorCodeTooManyRequests WebFetchToolResultErrorCode = "too_many_requests"`

                  - `const WebFetchToolResultErrorCodeMaxUsesExceeded WebFetchToolResultErrorCode = "max_uses_exceeded"`

                  - `const WebFetchToolResultErrorCodeUnavailable WebFetchToolResultErrorCode = "unavailable"`

                  - `const WebFetchToolResultErrorCodeContentTooLarge WebFetchToolResultErrorCode = "content_too_large"`

              - `type WebFetchBlockParam`

                - `Type WebFetchResult`

                - `Content DocumentBlockParam`

                - `URL string`

                  Fetched content URL

                - `RetrievedAt string Optional`

                  ISO 8601 timestamp when the content was retrieved

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

            - `Caller WebFetchToolResultBlockParamCallerUnion Optional`

              - `type DirectCaller`

                Tool invocation directly from the model.

              - `type ServerToolCaller`

                Tool invocation generated by a server-side tool.

              - `type ServerToolCaller20260120`

          - `type CodeExecutionToolResultBlockParam`

            - `Type CodeExecutionToolResult`

            - `Content CodeExecutionToolResultBlockParamContentUnion`

              - `type CodeExecutionToolResultErrorParam`

                - `Type CodeExecutionToolResultError`

                - `ErrorCode CodeExecutionToolResultErrorCode`

                  - `const CodeExecutionToolResultErrorCodeInvalidToolInput CodeExecutionToolResultErrorCode = "invalid_tool_input"`

                  - `const CodeExecutionToolResultErrorCodeUnavailable CodeExecutionToolResultErrorCode = "unavailable"`

                  - `const CodeExecutionToolResultErrorCodeTooManyRequests CodeExecutionToolResultErrorCode = "too_many_requests"`

                  - `const CodeExecutionToolResultErrorCodeExecutionTimeExceeded CodeExecutionToolResultErrorCode = "execution_time_exceeded"`

              - `type CodeExecutionResultBlockParam`

                - `Type CodeExecutionResult`

                - `Content []CodeExecutionOutputBlockParam`

                  - `Type CodeExecutionOutput`

                  - `FileID string`

                - `ReturnCode int64`

                - `Stderr string`

                - `Stdout string`

              - `type EncryptedCodeExecutionResultBlockParam`

                The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form, sent back in a later request.

                - `Type EncryptedCodeExecutionResult`

                - `Content []CodeExecutionOutputBlockParam`

                  - `Type CodeExecutionOutput`

                  - `FileID string`

                - `EncryptedStdout string`

                - `ReturnCode int64`

                - `Stderr string`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type BashCodeExecutionToolResultBlockParam`

            - `Type BashCodeExecutionToolResult`

            - `Content BashCodeExecutionToolResultBlockParamContentUnion`

              - `type BashCodeExecutionToolResultErrorParam`

                - `Type BashCodeExecutionToolResultError`

                - `ErrorCode BashCodeExecutionToolResultErrorCode`

                  - `const BashCodeExecutionToolResultErrorCodeInvalidToolInput BashCodeExecutionToolResultErrorCode = "invalid_tool_input"`

                  - `const BashCodeExecutionToolResultErrorCodeUnavailable BashCodeExecutionToolResultErrorCode = "unavailable"`

                  - `const BashCodeExecutionToolResultErrorCodeTooManyRequests BashCodeExecutionToolResultErrorCode = "too_many_requests"`

                  - `const BashCodeExecutionToolResultErrorCodeExecutionTimeExceeded BashCodeExecutionToolResultErrorCode = "execution_time_exceeded"`

                  - `const BashCodeExecutionToolResultErrorCodeOutputFileTooLarge BashCodeExecutionToolResultErrorCode = "output_file_too_large"`

              - `type BashCodeExecutionResultBlockParam`

                - `Type BashCodeExecutionResult`

                - `Content []BashCodeExecutionOutputBlockParam`

                  - `Type BashCodeExecutionOutput`

                  - `FileID string`

                - `ReturnCode int64`

                - `Stderr string`

                - `Stdout string`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type TextEditorCodeExecutionToolResultBlockParam`

            - `Type TextEditorCodeExecutionToolResult`

            - `Content TextEditorCodeExecutionToolResultBlockParamContentUnion`

              - `type TextEditorCodeExecutionToolResultErrorParam`

                - `Type TextEditorCodeExecutionToolResultError`

                - `ErrorCode TextEditorCodeExecutionToolResultErrorCode`

                  - `const TextEditorCodeExecutionToolResultErrorCodeInvalidToolInput TextEditorCodeExecutionToolResultErrorCode = "invalid_tool_input"`

                  - `const TextEditorCodeExecutionToolResultErrorCodeUnavailable TextEditorCodeExecutionToolResultErrorCode = "unavailable"`

                  - `const TextEditorCodeExecutionToolResultErrorCodeTooManyRequests TextEditorCodeExecutionToolResultErrorCode = "too_many_requests"`

                  - `const TextEditorCodeExecutionToolResultErrorCodeExecutionTimeExceeded TextEditorCodeExecutionToolResultErrorCode = "execution_time_exceeded"`

                  - `const TextEditorCodeExecutionToolResultErrorCodeFileNotFound TextEditorCodeExecutionToolResultErrorCode = "file_not_found"`

                - `ErrorMessage string Optional`

              - `type TextEditorCodeExecutionViewResultBlockParam`

                - `Type TextEditorCodeExecutionViewResult`

                - `Content string`

                - `FileType TextEditorCodeExecutionViewResultBlockParamFileType`

                  - `const TextEditorCodeExecutionViewResultBlockParamFileTypeText TextEditorCodeExecutionViewResultBlockParamFileType = "text"`

                  - `const TextEditorCodeExecutionViewResultBlockParamFileTypeImage TextEditorCodeExecutionViewResultBlockParamFileType = "image"`

                  - `const TextEditorCodeExecutionViewResultBlockParamFileTypePDF TextEditorCodeExecutionViewResultBlockParamFileType = "pdf"`

                - `NumLines int64 Optional`

                - `StartLine int64 Optional`

                - `TotalLines int64 Optional`

              - `type TextEditorCodeExecutionCreateResultBlockParam`

                - `Type TextEditorCodeExecutionCreateResult`

                - `IsFileUpdate bool`

              - `type TextEditorCodeExecutionStrReplaceResultBlockParam`

                - `Type TextEditorCodeExecutionStrReplaceResult`

                - `Lines []string Optional`

                - `NewLines int64 Optional`

                - `NewStart int64 Optional`

                - `OldLines int64 Optional`

                - `OldStart int64 Optional`

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type ToolSearchToolResultBlockParam`

            - `Type ToolSearchToolResult`

            - `Content ToolSearchToolResultBlockParamContentUnion`

              - `type ToolSearchToolResultErrorParam`

                - `Type ToolSearchToolResultError`

                - `ErrorCode ToolSearchToolResultErrorCode`

                  - `const ToolSearchToolResultErrorCodeInvalidToolInput ToolSearchToolResultErrorCode = "invalid_tool_input"`

                  - `const ToolSearchToolResultErrorCodeUnavailable ToolSearchToolResultErrorCode = "unavailable"`

                  - `const ToolSearchToolResultErrorCodeTooManyRequests ToolSearchToolResultErrorCode = "too_many_requests"`

                  - `const ToolSearchToolResultErrorCodeExecutionTimeExceeded ToolSearchToolResultErrorCode = "execution_time_exceeded"`

                - `ErrorMessage string Optional`

              - `type ToolSearchToolSearchResultBlockParam`

                - `Type ToolSearchToolSearchResult`

                - `ToolReferences []ToolReferenceBlockParam`

                  - `Type ToolReference`

                  - `ToolName string`

                    minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                  - `CacheControl CacheControlEphemeralParam Optional`

                    Create a cache control breakpoint at this content block.

            - `ToolUseID string`

              pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

          - `type ContainerUploadBlockParam`

            A content block that represents a file to be uploaded to the container
            Files uploaded via this block will be available in the container's input directory.

            - `Type ContainerUpload`

            - `FileID string`

            - `CacheControl CacheControlEphemeralParam Optional`

              Create a cache control breakpoint at this content block.

      - `Role User`

    - `type AssistantMessageParam`

      - `Content []ContentBlockParamUnion`

      - `Role Assistant`

    - `type SystemMessageParam`

      - `Content []TextBlockParam`

        - `[]TextBlockParam`

          - `Type Text`

          - `Text string`

            minLength: 1

          - `CacheControl CacheControlEphemeralParam Optional`

            Create a cache control breakpoint at this content block.

          - `Citations []TextCitationParamUnion Optional`

      - `Role System`

  - `Model Model`

    The model that will complete your prompt.

    See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

  - `CacheControl CacheControlEphemeralParam Optional`

    Top-level cache control automatically applies a cache_control marker to the last cacheable block in the request.

  - `OutputConfig OutputConfigParam Optional`

    Configuration options for the model's output, such as the output format.

  - `Speed MessageCountTokensParamsSpeed Optional`

    The inference speed mode for this request. `"fast"` enables high output-tokens-per-second inference.

    Some models require the `fast-mode-2026-02-01` beta header when `speed` is `"fast"`. See [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode?sdk_languages=go) for which models.

    - `const MessageCountTokensParamsSpeedStandard MessageCountTokensParamsSpeed = "standard"`

    - `const MessageCountTokensParamsSpeedFast MessageCountTokensParamsSpeed = "fast"`

  - `System MessageCountTokensParamsSystemUnion Optional`

    System prompt.

    A system prompt is a way of providing context and instructions to Claude, such as specifying a particular goal or role. See our [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=go#give-claude-a-role).

    - `string`

    - `[]TextBlockParam`

      - `Type Text`

      - `Text string`

        minLength: 1

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Citations []TextCitationParamUnion Optional`

  - `Thinking ThinkingConfigParamUnion Optional`

    Configuration for Claude's thinking.

    With `{"type": "adaptive"}`, Claude decides when and how much to think. With `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of at least 1,024. Thinking tokens count toward your `max_tokens` limit.

    Which `type` values are accepted, and what happens when you omit `thinking`, depend on the model. See [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=go#configuring-thinking) for each model's behavior.

  - `ToolChoice ToolChoiceUnionParam Optional`

    How the model should use the provided tools. The model can use a specific tool, any available tool, decide by itself, or not use tools at all.

  - `Tools []MessageCountTokensToolUnionParam Optional`

    Definitions of tools that the model may use.

    If you include `tools` in your API request, the model may return `tool_use` content blocks that represent the model's use of those tools. You can then run those tools using the tool input generated by the model and then optionally return results back to the model using `tool_result` content blocks.

    There are two types of tools: **client tools** and **server tools**. The behavior described below applies to client tools. For [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools?sdk_languages=go), see their individual documentation as each has its own behavior (e.g., the [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool?sdk_languages=go)).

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

    See our [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview?sdk_languages=go) for more details.

    - `type ToolParam`

      - `Type ToolType Optional`

      - `InputSchema ToolInputSchemaParam`

        [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

        This defines the shape of the `input` that your tool accepts and that the model will produce.

        - `Type Object`

        - `Properties map[string]any Optional`

        - `Required []string Optional`

      - `Name string`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

        minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Description string Optional`

        Description of what this tool does.

        Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

      - `EagerInputStreaming bool Optional`

        Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

      - `InputExamples []map[string]any Optional`

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type ToolBash20250124Param`

      - `Type Bash20250124`

      - `Name Bash`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `InputExamples []map[string]any Optional`

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type CodeExecutionTool20250522Param`

      - `Type CodeExecution20250522`

      - `Name CodeExecution`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type CodeExecutionTool20250825Param`

      - `Type CodeExecution20250825`

      - `Name CodeExecution`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type CodeExecutionTool20260120Param`

      A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

      REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

      See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=go#tool-versions) to learn what each tool version adds.

      - `Type CodeExecution20260120`

      - `Name CodeExecution`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type CodeExecutionTool20260521Param`

      Code execution tool with REPL state persistence.

      - `Type CodeExecution20260521`

      - `Name CodeExecution`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type BrowserToolset20260801Param`

      The browser toolset: a single `tools[]` entry (carrying no
      `name`) that declares the browser tool family. The model is served
      the family's tool with any members disabled via `configs` removed
      from its schema.

      - `Type BrowserToolset20260801`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Configs BrowserToolsetConfigsParam Optional`

        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

        - `Type BrowserTypeConfigParam Optional`

          `type`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `CloseTab BrowserCloseTabConfigParam Optional`

          `close_tab`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `DoubleClick BrowserDoubleClickConfigParam Optional`

          `double_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `FileUpload BrowserFileUploadConfigParam Optional`

          `file_upload`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Find BrowserFindConfigParam Optional`

          `find`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `FormInput BrowserFormInputConfigParam Optional`

          `form_input`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `GetPageText BrowserGetPageTextConfigParam Optional`

          `get_page_text`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `HoldKey BrowserHoldKeyConfigParam Optional`

          `hold_key`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Hover BrowserHoverConfigParam Optional`

          `hover`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `JavascriptExec BrowserJavascriptExecConfigParam Optional`

          `javascript_exec`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Key BrowserKeyConfigParam Optional`

          `key`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftClick BrowserLeftClickConfigParam Optional`

          `left_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftClickDrag BrowserLeftClickDragConfigParam Optional`

          `left_click_drag`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftMouseDown BrowserLeftMouseDownConfigParam Optional`

          `left_mouse_down`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftMouseUp BrowserLeftMouseUpConfigParam Optional`

          `left_mouse_up`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `ListTabs BrowserListTabsConfigParam Optional`

          `list_tabs`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `MiddleClick BrowserMiddleClickConfigParam Optional`

          `middle_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `MouseMove BrowserMouseMoveConfigParam Optional`

          `mouse_move`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Navigate BrowserNavigateConfigParam Optional`

          `navigate`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `NewTab BrowserNewTabConfigParam Optional`

          `new_tab`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `ReadConsole BrowserReadConsoleConfigParam Optional`

          `read_console`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `ReadNetwork BrowserReadNetworkConfigParam Optional`

          `read_network`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `ReadPage BrowserReadPageConfigParam Optional`

          `read_page`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `RightClick BrowserRightClickConfigParam Optional`

          `right_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Screenshot BrowserScreenshotConfigParam Optional`

          `screenshot`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Scroll BrowserScrollConfigParam Optional`

          `scroll`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `ScrollTo BrowserScrollToConfigParam Optional`

          `scroll_to`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `SwitchTab BrowserSwitchTabConfigParam Optional`

          `switch_tab`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `TripleClick BrowserTripleClickConfigParam Optional`

          `triple_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Wait BrowserWaitConfigParam Optional`

          `wait`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Zoom BrowserZoomConfigParam Optional`

          `zoom`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

    - `type MemoryTool20250818Param`

      - `Type Memory20250818`

      - `Name Memory`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `InputExamples []map[string]any Optional`

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type ComputerToolset20260801Param`

      The computer toolset: a single `tools[]` entry (carrying no
      `name`) that declares the computer tool family. The model is
      served the family's tool with any members disabled via `configs`
      removed from its schema. Every member is enabled by default, zoom
      included. The single-tool options `display_number` and
      `enable_zoom` are not fields of a toolset entry — it carries only
      `type`, `configs`, and `cache_control`; zoom is controlled
      via `configs.zoom.enabled`.

      - `Type ComputerToolset20260801`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Configs ComputerToolsetConfigsParam Optional`

        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

        - `Type ComputerTypeConfigParam Optional`

          `type`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `CursorPosition ComputerCursorPositionConfigParam Optional`

          `cursor_position`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `DoubleClick ComputerDoubleClickConfigParam Optional`

          `double_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `HoldKey ComputerHoldKeyConfigParam Optional`

          `hold_key`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Key ComputerKeyConfigParam Optional`

          `key`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftClick ComputerLeftClickConfigParam Optional`

          `left_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftClickDrag ComputerLeftClickDragConfigParam Optional`

          `left_click_drag`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftMouseDown ComputerLeftMouseDownConfigParam Optional`

          `left_mouse_down`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `LeftMouseUp ComputerLeftMouseUpConfigParam Optional`

          `left_mouse_up`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `MiddleClick ComputerMiddleClickConfigParam Optional`

          `middle_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `MouseMove ComputerMouseMoveConfigParam Optional`

          `mouse_move`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `RightClick ComputerRightClickConfigParam Optional`

          `right_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Screenshot ComputerScreenshotConfigParam Optional`

          `screenshot`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Scroll ComputerScrollConfigParam Optional`

          `scroll`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `TripleClick ComputerTripleClickConfigParam Optional`

          `triple_click`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Wait ComputerWaitConfigParam Optional`

          `wait`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

        - `Zoom ComputerZoomConfigParam Optional`

          `zoom`'s config overrides.

          - `DeferLoading bool Optional`

            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

          - `Enabled bool Optional`

            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

    - `type ToolTextEditor20250124Param`

      - `Type TextEditor20250124`

      - `Name StrReplaceEditor`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `InputExamples []map[string]any Optional`

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type ToolTextEditor20250429Param`

      - `Type TextEditor20250429`

      - `Name StrReplaceBasedEditTool`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `InputExamples []map[string]any Optional`

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type ToolTextEditor20250728Param`

      - `Type TextEditor20250728`

      - `Name StrReplaceBasedEditTool`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `InputExamples []map[string]any Optional`

      - `MaxCharacters int64 Optional`

        Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

        minimum: 1

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type WebSearchTool20250305Param`

      - `Type WebSearch20250305`

      - `Name WebSearch`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `AllowedDomains []string Optional`

        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

      - `BlockedDomains []string Optional`

        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `MaxUses int64 Optional`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

      - `UserLocation UserLocationParam Optional`

        Parameters for the user's location. Used to provide more relevant search results.

        - `Type Approximate`

        - `City string Optional`

          The city of the user.

          minLength: 1, maxLength: 255

        - `Country string Optional`

          The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

          minLength: 2, maxLength: 2

        - `Region string Optional`

          The region of the user.

          minLength: 1, maxLength: 255

        - `Timezone string Optional`

          The [IANA timezone](https://nodatime.org/TimeZones) of the user.

          minLength: 1, maxLength: 255

    - `type WebFetchTool20250910Param`

      - `Type WebFetch20250910`

      - `Name WebFetch`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `AllowedDomains []string Optional`

        List of domains to allow fetching from

      - `BlockedDomains []string Optional`

        List of domains to block fetching from

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Citations CitationsConfigParam Optional`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `MaxContentTokens int64 Optional`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `MaxUses int64 Optional`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

      - `URLSources WebFetchURLSourcesParam Optional`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

        - `ClientToolResults WebFetchURLSourcesClientToolResultsUnionParam Optional`

          Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

          - `type WebFetchURLSourceAllParam`

            The `url_sources` variant under which a source contributes in
            full: every result of the tool filter's source, or all user input.

            - `Type All`

          - `type WebFetchURLSourceNoneParam`

            The `url_sources` variant under which a source contributes nothing:
            no result of the tool filter's source, or no user input.

            - `Type None`

          - `type WebFetchURLSourceOnlyParam`

            The tool filter variant under which only the named tools' results
            contribute.

            - `Type Only`

            - `Tools []WebFetchURLSourceToolReferenceParam`

              - `Type ToolReference`

              - `Name string`

          - `type WebFetchURLSourceExceptParam`

            The tool filter variant under which every result but the named
            tools' contributes.

            - `Type Except`

            - `Tools []WebFetchURLSourceToolReferenceParam`

              - `Type ToolReference`

              - `Name string`

        - `ServerToolResults WebFetchURLSourcesServerToolResultsUnionParam Optional`

          Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

          - `type WebFetchURLSourceAllParam`

            The `url_sources` variant under which a source contributes in
            full: every result of the tool filter's source, or all user input.

          - `type WebFetchURLSourceNoneParam`

            The `url_sources` variant under which a source contributes nothing:
            no result of the tool filter's source, or no user input.

          - `type WebFetchURLSourceOnlyParam`

            The tool filter variant under which only the named tools' results
            contribute.

          - `type WebFetchURLSourceExceptParam`

            The tool filter variant under which every result but the named
            tools' contributes.

        - `UserInput WebFetchURLSourcesUserInputUnionParam Optional`

          Whether URLs in user messages are fetchable: "all" or "none".

          - `type WebFetchURLSourceAllParam`

            The `url_sources` variant under which a source contributes in
            full: every result of the tool filter's source, or all user input.

          - `type WebFetchURLSourceNoneParam`

            The `url_sources` variant under which a source contributes nothing:
            no result of the tool filter's source, or no user input.

    - `type WebSearchTool20260209Param`

      - `Type WebSearch20260209`

      - `Name WebSearch`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `AllowedDomains []string Optional`

        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

      - `BlockedDomains []string Optional`

        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `MaxUses int64 Optional`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

      - `UserLocation UserLocationParam Optional`

        Parameters for the user's location. Used to provide more relevant search results.

    - `type WebFetchTool20260209Param`

      - `Type WebFetch20260209`

      - `Name WebFetch`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `AllowedDomains []string Optional`

        List of domains to allow fetching from

      - `BlockedDomains []string Optional`

        List of domains to block fetching from

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Citations CitationsConfigParam Optional`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `MaxContentTokens int64 Optional`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `MaxUses int64 Optional`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

      - `URLSources WebFetchURLSourcesParam Optional`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

    - `type WebFetchTool20260309Param`

      Web fetch tool with use_cache parameter for bypassing cached content.

      - `Type WebFetch20260309`

      - `Name WebFetch`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `AllowedDomains []string Optional`

        List of domains to allow fetching from

      - `BlockedDomains []string Optional`

        List of domains to block fetching from

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Citations CitationsConfigParam Optional`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `MaxContentTokens int64 Optional`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `MaxUses int64 Optional`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

      - `URLSources WebFetchURLSourcesParam Optional`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

      - `UseCache bool Optional`

        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

    - `type WebSearchTool20260318Param`

      - `Type WebSearch20260318`

      - `Name WebSearch`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `AllowedDomains []string Optional`

        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

      - `BlockedDomains []string Optional`

        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `MaxUses int64 Optional`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `ResponseInclusion WebSearchTool20260318ResponseInclusion Optional`

        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

        - `const WebSearchTool20260318ResponseInclusionFull WebSearchTool20260318ResponseInclusion = "full"`

        - `const WebSearchTool20260318ResponseInclusionExcluded WebSearchTool20260318ResponseInclusion = "excluded"`

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

      - `UserLocation UserLocationParam Optional`

        Parameters for the user's location. Used to provide more relevant search results.

    - `type WebFetchTool20260318Param`

      - `Type WebFetch20260318`

      - `Name WebFetch`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `AllowedDomains []string Optional`

        List of domains to allow fetching from

      - `BlockedDomains []string Optional`

        List of domains to block fetching from

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `Citations CitationsConfigParam Optional`

        Citations configuration for fetched documents. Citations are disabled by default.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `MaxContentTokens int64 Optional`

        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

        minimum: 1

      - `MaxUses int64 Optional`

        Maximum number of times the tool can be used in the API request.

        minimum: 1

      - `ResponseInclusion WebFetchTool20260318ResponseInclusion Optional`

        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

        - `const WebFetchTool20260318ResponseInclusionFull WebFetchTool20260318ResponseInclusion = "full"`

        - `const WebFetchTool20260318ResponseInclusionExcluded WebFetchTool20260318ResponseInclusion = "excluded"`

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

      - `URLSources WebFetchURLSourcesParam Optional`

        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

      - `UseCache bool Optional`

        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

    - `type ToolSearchToolBm25_20251119Param`

      - `Type ToolSearchToolBm25_20251119Type`

        - `const ToolSearchToolBm25_20251119TypeToolSearchToolBm25_20251119 ToolSearchToolBm25_20251119Type = "tool_search_tool_bm25_20251119"`

        - `const ToolSearchToolBm25_20251119TypeToolSearchToolBm25 ToolSearchToolBm25_20251119Type = "tool_search_tool_bm25"`

      - `Name ToolSearchToolBm25`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type ToolSearchToolRegex20251119Param`

      - `Type ToolSearchToolRegex20251119Type`

        - `const ToolSearchToolRegex20251119TypeToolSearchToolRegex20251119 ToolSearchToolRegex20251119Type = "tool_search_tool_regex_20251119"`

        - `const ToolSearchToolRegex20251119TypeToolSearchToolRegex ToolSearchToolRegex20251119Type = "tool_search_tool_regex"`

      - `Name ToolSearchToolRegex`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `AllowedCallers []string Optional`

        - `"direct"`

        - `"code_execution_20250825"`

        - `"code_execution_20260120"`

        - `"code_execution_20260521"`

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `DeferLoading bool Optional`

        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

      - `Strict bool Optional`

        When true, guarantees schema validation on tool names and inputs

    - `type WaitTool20261101Param`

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

      - `Type Wait20261101`

      - `Name Wait`

        Name of the tool.

        This is how the tool will be called by the model and in `tool_use` blocks.

      - `CacheControl CacheControlEphemeralParam Optional`

        Create a cache control breakpoint at this content block.

      - `MaxWaitSeconds int64 Optional`

        The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

        minimum: 1, maximum: 86400

  - `UserProfileID param.Opt[string] Optional` (header parameter)

    The user profile ID to attribute this request to. Use when acting on behalf of a party other than your organization.

  - `WorkspaceID param.Opt[string] Optional` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

## Returns

- `type MessageTokensCount`

  - `InputTokens int64`

    The total number of tokens across the provided list of messages, system prompt, and tools.

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=go).

- `ErrorCodeAvailableToolsLimitExceeded` (HTTP status 400, error code `available_tools_limit_exceeded`)

  The tools available after a message exceed a limit on their number or their size.

- `ErrorCodeClaudeCodeKeyCreatorNotMember` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `ErrorCodeCompactionBlockAmbiguous` (HTTP status 400, error code `compaction_block_ambiguous`)

  `messages` holds more than one `compaction` block with content. Send only the block the conversation returned last.

- `ErrorCodeCompactionBlockMisplaced` (HTTP status 400, error code `compaction_block_misplaced`)

  The `compaction` block is not the first block of the conversation, or is in a `system` message.

- `ErrorCodeCompactionContentMismatch` (HTTP status 400, error code `compaction_content_mismatch`)

  The `compaction` block's `content` differs from the text its `signature` recorded.

- `ErrorCodeCompactionNothingToSummarize` (HTTP status 400, error code `compaction_nothing_to_summarize`)

  `messages` holds no `user` or `assistant` content to summarize or adopt.

- `ErrorCodeCompactionSignatureInvalid` (HTTP status 400, error code `compaction_signature_invalid`)

  The `compaction` block's `signature` does not verify.

- `ErrorCodeCompactionToolChangesMismatch` (HTTP status 400, error code `compaction_tool_changes_mismatch`)

  The `compaction` block's `tool_changes` differs from what was returned with the block.

- `ErrorCodeDocumentTextLimitExceeded` (HTTP status 400, error code `document_text_limit_exceeded`)

  The request's PDFs hold too much text, or its cited documents and web search results could be split into too many sentences. Send less text.

- `ErrorCodeMediaProcessingFailed` (HTTP status 400, error code `media_processing_failed`)

  The content of one or more images or documents in the request is corrupt, is not the kind of file that the block takes, or cannot be rendered. Replace or remove each block in `paths`, then retry. Token counting stops at the first PDF that fails, and then lists only that block.

- `ErrorCodeOrganizationOnHold` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

- `ErrorCodeOrganizationURLFetchDisabled` (HTTP status 400, error code `organization_url_fetch_disabled`)

  Anthropic has turned off URL image and document sources, the `web_fetch` tool and `mcp_servers` for the organization, so the request cannot use them.

- `ErrorCodeRequestBodyEncodingInvalid` (HTTP status 400, error code `request_body_encoding_invalid`)

  The request body is not valid for its `Content-Encoding`.

- `ErrorCodeRequestBodyEncodingUnsupported` (HTTP status 400, error code `request_body_encoding_unsupported`)

  The request's `Content-Encoding` is not supported.

- `ErrorCodeRequestJSONValuesLimitExceeded` (HTTP status 400, error code `request_json_values_limit_exceeded`)

  The request body holds more JSON values than the limit. Each string, number, boolean, null, array and object counts, at any depth; object keys do not. Send a request with fewer values.

- `ErrorCodeToolNameConflict` (HTTP status 400, error code `tool_name_conflict`)

  A tool made available in `messages` takes a name that an available tool of another kind, or of another MCP server, already holds.

- `ErrorCodeToolReferenceUnresolved` (HTTP status 400, error code `tool_reference_unresolved`)

  A tool change or MCP tool listing references a tool or MCP server that is not defined at that position in the conversation.

- `ErrorCodeOrganizationMediaURLsDisabled` (HTTP status 403, error code `organization_media_urls_disabled`)

  An admin of the organization has turned off URL sources in the Console, so the request cannot give an image or document by URL.

- `ErrorCodeRequestBodyTooLargeAfterDecoding` (HTTP status 413, error code `request_body_too_large_after_decoding`)

  The compressed request body exceeds the request size limit once decoded.

- `ErrorCodeEnforcedSpendLimitReached` (HTTP status 429, error code `enforced_spend_limit_reached`)

  The organization has crossed the monthly API usage threshold of its API tier.

- `ErrorCodeCompactionUnavailable` (HTTP status 529, error code `compaction_unavailable`)

  The compaction could not be completed for a transient server reason. Retry the request.

## Example

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/option"
)

func main() {
	client := anthropic.NewClient(
		option.WithAPIKey("my-anthropic-api-key"),
	)
	messageTokensCount, err := client.Messages.CountTokens(context.TODO(), anthropic.MessageCountTokensParams{
		Messages: []anthropic.MessageParam{{
			OfUser: &anthropic.UserMessageParam{
				Content: []anthropic.ContentBlockParamUnion{{
					OfText: &anthropic.TextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", messageTokensCount.InputTokens)
}
```

### Response (200)

```json
{
  "input_tokens": 2095
}
```

## Example (Amazon Bedrock)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/bedrock"
)

func main() {
	client, err := bedrock.NewMantleClient(context.TODO(), bedrock.MantleClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	messageTokensCount, err := client.Messages.CountTokens(context.TODO(), anthropic.MessageCountTokensParams{
		Messages: []anthropic.MessageParam{{
			OfUser: &anthropic.UserMessageParam{
				Content: []anthropic.ContentBlockParamUnion{{
					OfText: &anthropic.TextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.Model("anthropic.claude-opus-5-5"),
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", messageTokensCount.InputTokens)
}
```

## Example (Claude Platform on AWS)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/aws"
)

func main() {
	client, err := aws.NewClient(context.TODO(), aws.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	messageTokensCount, err := client.Messages.CountTokens(context.TODO(), anthropic.MessageCountTokensParams{
		Messages: []anthropic.MessageParam{{
			OfUser: &anthropic.UserMessageParam{
				Content: []anthropic.ContentBlockParamUnion{{
					OfText: &anthropic.TextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", messageTokensCount.InputTokens)
}
```

## Example (Google Cloud, Anthropic managed)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/googlecloud"
)

func main() {
	client, err := googlecloud.NewClient(context.TODO(), googlecloud.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	messageTokensCount, err := client.Messages.CountTokens(context.TODO(), anthropic.MessageCountTokensParams{
		Messages: []anthropic.MessageParam{{
			OfUser: &anthropic.UserMessageParam{
				Content: []anthropic.ContentBlockParamUnion{{
					OfText: &anthropic.TextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", messageTokensCount.InputTokens)
}
```

## Example (Microsoft Foundry)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/foundry"
)

func main() {
	client, err := foundry.NewClient(foundry.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	messageTokensCount, err := client.Messages.CountTokens(context.TODO(), anthropic.MessageCountTokensParams{
		Messages: []anthropic.MessageParam{{
			OfUser: &anthropic.UserMessageParam{
				Content: []anthropic.ContentBlockParamUnion{{
					OfText: &anthropic.TextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", messageTokensCount.InputTokens)
}
```

## Example (Google Cloud, Google managed)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/vertex"
)

func main() {
	client, err := vertex.NewClient(context.TODO(), vertex.ClientConfig{Region: "global", ProjectID: "MY_PROJECT_ID"})
	if err != nil {
		panic(err.Error())
	}
	messageTokensCount, err := client.Messages.CountTokens(context.TODO(), anthropic.MessageCountTokensParams{
		Messages: []anthropic.MessageParam{{
			OfUser: &anthropic.UserMessageParam{
				Content: []anthropic.ContentBlockParamUnion{{
					OfText: &anthropic.TextBlockParam{
						Text: "x",
					},
				}},
			},
		}},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", messageTokensCount.InputTokens)
}
```
