---
title: Count tokens in a Message
url: https://platform.claude.com/docs/en/api/ruby/beta/messages/count_tokens
---

# Count tokens in a Message

`beta.messages.count_tokens(**kwargs) -> BetaMessageTokensCount`

**POST** `/v1/messages/count_tokens`

Count the number of tokens in a Message.

The Token Count API can be used to count the number of tokens in a Message, including tools, images, and documents, without creating it.

Learn more about token counting in our [user guide](https://platform.claude.com/docs/en/build-with-claude/token-counting?sdk_languages=ruby)

## Parameters

- `messages: Array[BetaMessageParam]`

  Input messages.

  Our models are trained to operate on alternating `user` and `assistant` conversational turns. When creating a new `Message`, you specify the prior conversational turns with the `messages` parameter, and the model then generates the next `Message` in the conversation. Consecutive `user` or `assistant` turns in your request will be combined into a single turn.

  Each input message must be an object with a `role` and `content`. You can specify a single `user`-role message, or you can include multiple `user` and `assistant` messages.

  If the final message uses the `assistant` role, the response content will continue immediately from the content in that message. This can be used to constrain part of the model's response. This is called prefill. On models that don't support prefill, creating a message that ends with a partial `assistant` response returns a 400 error. See [Prefill not supported](https://platform.claude.com/docs/en/api/errors?sdk_languages=ruby#prefill-not-supported).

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

  See [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages?sdk_languages=ruby).

  Note that if you want to include a [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=ruby#give-claude-a-role), you can use the top-level `system` parameter.

  There is a limit of 100,000 messages in a single request.

  - `class BetaUserMessageParam`

    - `content: BetaMessageContentParam`

      - `String = String`

      - `UnionMember1 = Array[BetaContentBlockParam]`

        - `class BetaTextBlockParam`

          - `type: :text`

          - `text: String`

            minLength: 1

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

            - `type: :ephemeral`

            - `ttl: optional :"5m" | :"1h"`

              The time-to-live for the cache control breakpoint.

              This may be one the following values:

              - `5m`: 5 minutes
              - `1h`: 1 hour

              Defaults to `5m`. See [prompt caching pricing](https://platform.claude.com/docs/en/build-with-claude/prompt-caching?sdk_languages=ruby) for details.

              - `:"5m"`

              - `:"1h"`

          - `citations: optional Array[BetaTextCitationParam] | nil`

            - `class BetaCitationCharLocationParam`

              - `type: :char_location`

              - `cited_text: String`

              - `document_index: Integer`

                minimum: 0

              - `document_title: String | nil`

                minLength: 1, maxLength: 500

              - `end_char_index: Integer`

              - `start_char_index: Integer`

                minimum: 0

            - `class BetaCitationPageLocationParam`

              - `type: :page_location`

              - `cited_text: String`

              - `document_index: Integer`

                minimum: 0

              - `document_title: String | nil`

                minLength: 1, maxLength: 500

              - `end_page_number: Integer`

              - `start_page_number: Integer`

                minimum: 1

            - `class BetaCitationContentBlockLocationParam`

              - `type: :content_block_location`

              - `cited_text: String`

                The full text of the cited block range, concatenated.

                Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

              - `document_index: Integer`

                minimum: 0

              - `document_title: String | nil`

                minLength: 1, maxLength: 500

              - `end_block_index: Integer`

                Exclusive 0-based end index of the cited block range in the source's `content` array.

                Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

              - `start_block_index: Integer`

                0-based index of the first cited block in the source's `content` array.

                minimum: 0

            - `class BetaCitationWebSearchResultLocationParam`

              - `type: :web_search_result_location`

              - `cited_text: String`

              - `encrypted_index: String`

              - `title: String | nil`

                minLength: 1, maxLength: 512

              - `url: String`

                minLength: 1

            - `class BetaCitationSearchResultLocationParam`

              - `type: :search_result_location`

              - `cited_text: String`

                The full text of the cited block range, concatenated.

                Always equals the contents of `content[start_block_index:end_block_index]` joined together. The text block is the minimal citable unit; this field is never a substring of a single block. Not counted toward output tokens, and not counted toward input tokens when sent back in subsequent turns.

              - `end_block_index: Integer`

                Exclusive 0-based end index of the cited block range in the source's `content` array.

                Always greater than `start_block_index`; a single-block citation has `end_block_index = start_block_index + 1`.

              - `search_result_index: Integer`

                0-based index of the cited search result among all `search_result` content blocks in the request, in the order they appear across messages and tool results.

                Counted separately from `document_index`; server-side web search results are not included in this count.

                minimum: 0

              - `source: String`

              - `start_block_index: Integer`

                0-based index of the first cited block in the source's `content` array.

                minimum: 0

              - `title: String | nil`

        - `class BetaImageBlockParam`

          - `type: :image`

          - `source: BetaBase64ImageSource | BetaURLImageSource | BetaFileImageSource`

            - `class BetaBase64ImageSource`

              - `type: :base64`

              - `data: String`

                format: byte

              - `media_type: :"image/jpeg" | :"image/png" | :"image/gif" | :"image/webp"`

                - `:"image/jpeg"`

                - `:"image/png"`

                - `:"image/gif"`

                - `:"image/webp"`

            - `class BetaURLImageSource`

              - `type: :url`

              - `url: String`

            - `class BetaFileImageSource`

              - `type: :file`

              - `file_id: String`

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `transformations: optional BetaImageTransformationsParam | nil`

            Configures the transformations the server applies to this image before the model observes it. Each key names a condition the server transforms images for; its value selects the transformation applied. Omitted keys keep their default behavior, and an empty object is equivalent to omitting the field.

            - `oversized_image: optional :downsize | :error`

              What the server does when this image exceeds the model's maximum image size. `"downsize"` (the default) scales the image down to fit, which changes the dimensions the model observes without telling you. `"error"` instead rejects the request with a 400 error naming the image's dimensions and the largest dimensions that fit, so you can scale the image deliberately — your image is never silently scaled down.

              - `:downsize`

              - `:error`

        - `class BetaRequestDocumentBlock`

          - `type: :document`

          - `source: BetaBase64PDFSource | BetaPlainTextSource | BetaContentBlockSource | 2 more`

            - `class BetaBase64PDFSource`

              - `type: :base64`

              - `data: String`

                format: byte

              - `media_type: :"application/pdf"`

            - `class BetaPlainTextSource`

              - `type: :text`

              - `data: String`

              - `media_type: :"text/plain"`

            - `class BetaContentBlockSource`

              - `type: :content`

              - `content: String | Array[BetaContentBlockSourceContent]`

                - `String = String`

                - `BetaContentBlockSourceContent = Array[BetaContentBlockSourceContent]`

                  - `class BetaTextBlockParam`

                  - `class BetaImageBlockParam`

            - `class BetaURLPDFSource`

              - `type: :url`

              - `url: String`

            - `class BetaFileDocumentSource`

              - `type: :file`

              - `file_id: String`

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `citations: optional BetaCitationsConfigParam | nil`

            - `enabled: optional bool`

          - `context: optional String | nil`

            minLength: 1

          - `title: optional String | nil`

            minLength: 1, maxLength: 500

        - `class BetaSearchResultBlockParam`

          - `type: :search_result`

          - `content: Array[BetaTextBlockParam]`

            - `type: :text`

            - `text: String`

              minLength: 1

            - `cache_control: optional BetaCacheControlEphemeral | nil`

              Create a cache control breakpoint at this content block.

            - `citations: optional Array[BetaTextCitationParam] | nil`

          - `source: String`

          - `title: String`

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `citations: optional BetaCitationsConfigParam`

        - `class BetaThinkingBlockParam`

          - `type: :thinking`

          - `signature: String`

            The `signature` value of this thinking block, exactly as returned by the API in a previous response. Used to verify that the block was generated by Claude.

            Thinking blocks must be passed back unmodified and in their original order; a modified block results in a 400 `invalid_request_error`.

          - `thinking: String`

            The `thinking` text of this block as returned by the API.

        - `class BetaRedactedThinkingBlockParam`

          - `type: :redacted_thinking`

          - `data: String`

            The `data` value of this redacted thinking block, exactly as returned by the API in a previous response. Opaque and encrypted; pass it back unchanged.

        - `class BetaToolUseBlockParam`

          - `type: :tool_use`

          - `id: String`

            pattern: ^[a-zA-Z0-9_-]+$

          - `input: Hash[Symbol, untyped]`

          - `name: String`

            minLength: 1, maxLength: 200

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `caller_: optional BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

              - `type: :direct`

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

              - `type: :code_execution_20250825`

              - `tool_id: String`

                pattern: ^srvtoolu_[a-zA-Z0-9_]+$

            - `class BetaServerToolCaller20260120`

              - `type: :code_execution_20260120`

              - `tool_id: String`

                pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `toolset_name: optional String | nil`

            For a toolset member tool_use, the toolset family this member belongs to.

            minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

        - `class BetaToolResultBlockParam`

          - `type: :tool_result`

          - `tool_use_id: String`

            pattern: ^[a-zA-Z0-9_-]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `content: optional String | Array[BetaTextBlockParam | BetaImageBlockParam | BetaSearchResultBlockParam | 3 more]`

            - `String = String`

            - `Content = Array[BetaTextBlockParam | BetaImageBlockParam | BetaSearchResultBlockParam | 3 more]`

              - `class BetaTextBlockParam`

              - `class BetaImageBlockParam`

              - `class BetaSearchResultBlockParam`

              - `class BetaRequestDocumentBlock`

              - `class BetaToolReferenceBlockParam`

                Tool reference block that can be included in tool_result content.

                - `type: :tool_reference`

                - `tool_name: String`

                  minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                - `cache_control: optional BetaCacheControlEphemeral | nil`

                  Create a cache control breakpoint at this content block.

              - `class BetaBrowserStateBlockParam`

                The caller's browser state after a browser toolset member call —
                the full inventory of open tabs, which tab is active, and any side
                effects (tabs opened, download state changes) the call produced.

                At most one per `tool_result`, only on a non-error result answering a
                browser toolset member `tool_use`. The server renders the
                model-visible text from it; the model never sees the raw fields.

                - `type: :browser_state`

                - `tabs: Array[BetaBrowserStateTabEntry]`

                  All tabs open in the browser after this call — the full inventory, not a delta. May be empty. Whenever non-empty, exactly one entry carries `active: true`.

                  maxItems: 100

                  - `tab_id: String`

                    The caller-assigned identifier for this tab, unique within the inventory.

                    minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                  - `title: String`

                    The title of the page the tab is showing. May be empty.

                    maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                  - `url: String`

                    The URL of the page the tab is showing. May be empty.

                    maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                  - `active: optional bool`

                    Whether this tab is the active tab after this call. Whenever `tabs` is non-empty, exactly one entry is marked `active: true`.

                - `cache_control: optional BetaCacheControlEphemeral | nil`

                  Create a cache control breakpoint at this content block.

                - `state_changes: optional Array[BetaBrowserStateChange] | nil`

                  Tabs opened and download state changes during this call. "Nothing to report" is expressed by omitting the field, never by an empty list.

                  minItems: 1, maxItems: 200

                  - `class BetaBrowserStateChangeTabOpened`

                    A tab this call's execution opened that remains open at its end —
                    the creation delta of the `tabs` inventory, not an event log.

                    Carries only the `tab_id`; the tab's `title` and `url` live on its
                    `tabs` entry, which must include the same `tab_id`. A tab opened
                    during a failed call gets no deferred `tab_opened`; it simply appears
                    in the next result's `tabs` inventory.

                    - `type: :tab_opened`

                    - `tab_id: String`

                      The `tab_id` of the opened tab, present in `tabs`.

                      minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                  - `class BetaBrowserStateChangeDownloadStarted`

                    A file download that started during this call.

                    - `type: :download_started`

                    - `download_id: String`

                      The caller-assigned identifier for this download, stable across the state changes reporting it.

                      minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `url: String`

                      The final post-redirect URL the download was served from.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                  - `class BetaBrowserStateChangeDownloadCompleted`

                    A file download that finished during this call, reported with the
                    same `download_id` as its `download_started` — or without a prior
                    `download_started`, when the download finished during the call that
                    started it (at most one state change per `download_id` per result).

                    - `type: :download_completed`

                    - `download_id: String`

                      The caller-assigned identifier for this download, stable across the state changes reporting it.

                      minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `url: String`

                      The final post-redirect URL the download was served from.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `path: optional String | nil`

                      Where the executor saved the file, on the executor's filesystem. Only included when another tool in the same environment can read the file at that path.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `size_bytes: optional Integer | nil`

                      The completed download's size.

                      minimum: 0

                  - `class BetaBrowserStateChangeDownloadFailed`

                    A file download that failed — or was cancelled — during this call.

                    - `type: :download_failed`

                    - `download_id: String`

                      The caller-assigned identifier for this download, stable across the state changes reporting it.

                      minLength: 1, maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `url: String`

                      The final post-redirect URL the download was served from.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

                    - `error: optional String | nil`

                      The failure or cancellation detail, when known.

                      maxLength: 4096, pattern: ^[^\x00-\x1f\x7f-\x9f\u2028\u2029]*$

          - `is_error: optional bool`

          - `status: optional :running | :completed | :failed`

            The state of the tool call after this result. `running` keeps the call open, so that later `user` messages can send more results for it. `running` works only for a call to a custom tool that the request defines, and only when the model made that call directly, not from code execution. The request must then declare the `wait_20261101` tool. `completed` and `failed` end the call, and `failed` means the same as `is_error: true`. `status` and `is_error` cannot be sent together. Without `status`, the call ends as `failed` if `is_error` is true, and as `completed` otherwise.

            - `:running`

            - `:completed`

            - `:failed`

          - `toolset_name: optional String | nil`

            For a toolset member tool_result, the toolset family of the paired tool_use.

            minLength: 1, maxLength: 64, pattern: ^[a-zA-Z0-9_-]+$

        - `class BetaServerToolUseBlockParam`

          - `type: :server_tool_use`

          - `id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `input: Hash[Symbol, untyped]`

          - `name: :advisor | :web_search | :web_fetch | 5 more`

            - `:advisor`

            - `:web_search`

            - `:web_fetch`

            - `:code_execution`

            - `:bash_code_execution`

            - `:text_editor_code_execution`

            - `:tool_search_tool_regex`

            - `:tool_search_tool_bm25`

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `caller_: optional BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class BetaServerToolCaller20260120`

        - `class BetaWebSearchToolResultBlockParam`

          - `type: :web_search_tool_result`

          - `content: BetaWebSearchToolResultBlockParamContent`

            - `ResultBlock = Array[BetaWebSearchResultBlockParam]`

              - `type: :web_search_result`

              - `encrypted_content: String`

              - `title: String`

              - `url: String`

              - `page_age: optional String | nil`

            - `class BetaWebSearchToolRequestErrorObject`

              - `type: :web_search_tool_result_error`

              - `error_code: BetaWebSearchToolResultErrorCode`

                - `:invalid_tool_input`

                - `:unavailable`

                - `:max_uses_exceeded`

                - `:too_many_requests`

                - `:query_too_long`

                - `:request_too_large`

          - `tool_use_id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `caller_: optional BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class BetaServerToolCaller20260120`

        - `class BetaWebFetchToolResultBlockParam`

          - `type: :web_fetch_tool_result`

          - `content: BetaWebFetchToolResultErrorBlockParam | BetaWebFetchBlockParam`

            - `class BetaWebFetchToolResultErrorBlockParam`

              - `type: :web_fetch_tool_result_error`

              - `error_code: BetaWebFetchToolResultErrorCode`

                - `:invalid_tool_input`

                - `:url_too_long`

                - `:url_not_allowed`

                - `:url_not_in_prior_context`

                - `:url_not_accessible`

                - `:unsupported_content_type`

                - `:too_many_requests`

                - `:max_uses_exceeded`

                - `:unavailable`

                - `:content_too_large`

            - `class BetaWebFetchBlockParam`

              - `type: :web_fetch_result`

              - `content: BetaRequestDocumentBlock`

              - `url: String`

                Fetched content URL

              - `retrieved_at: optional String | nil`

                ISO 8601 timestamp when the content was retrieved

          - `tool_use_id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `caller_: optional BetaDirectCaller | BetaServerToolCaller | BetaServerToolCaller20260120`

            - `class BetaDirectCaller`

              Tool invocation directly from the model.

            - `class BetaServerToolCaller`

              Tool invocation generated by a server-side tool.

            - `class BetaServerToolCaller20260120`

        - `class BetaAdvisorToolResultBlockParam`

          - `type: :advisor_tool_result`

          - `content: BetaAdvisorToolResultErrorParam | BetaAdvisorResultBlockParam | BetaAdvisorRedactedResultBlockParam`

            - `class BetaAdvisorToolResultErrorParam`

              - `type: :advisor_tool_result_error`

              - `error_code: :max_uses_exceeded | :prompt_too_long | :too_many_requests | 4 more`

                - `:max_uses_exceeded`

                - `:prompt_too_long`

                - `:too_many_requests`

                - `:overloaded`

                - `:unavailable`

                - `:execution_time_exceeded`

                - `:model_not_found`

            - `class BetaAdvisorResultBlockParam`

              - `type: :advisor_result`

              - `text: String`

              - `stop_reason: optional String | nil`

            - `class BetaAdvisorRedactedResultBlockParam`

              - `type: :advisor_redacted_result`

              - `encrypted_content: String`

                Opaque blob produced by a prior response; must be round-tripped verbatim.

              - `stop_reason: optional String | nil`

          - `tool_use_id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

        - `class BetaCodeExecutionToolResultBlockParam`

          - `type: :code_execution_tool_result`

          - `content: BetaCodeExecutionToolResultBlockParamContent`

            - `class BetaCodeExecutionToolResultErrorParam`

              - `type: :code_execution_tool_result_error`

              - `error_code: BetaCodeExecutionToolResultErrorCode`

                - `:invalid_tool_input`

                - `:unavailable`

                - `:too_many_requests`

                - `:execution_time_exceeded`

            - `class BetaCodeExecutionResultBlockParam`

              - `type: :code_execution_result`

              - `content: Array[BetaCodeExecutionOutputBlockParam]`

                - `type: :code_execution_output`

                - `file_id: String`

              - `return_code: Integer`

              - `stderr: String`

              - `stdout: String`

            - `class BetaEncryptedCodeExecutionResultBlockParam`

              The output and exit code of Python code that Claude ran with the code execution tool, with standard output in encrypted form, sent back in a later request.

              - `type: :encrypted_code_execution_result`

              - `content: Array[BetaCodeExecutionOutputBlockParam]`

                - `type: :code_execution_output`

                - `file_id: String`

              - `encrypted_stdout: String`

              - `return_code: Integer`

              - `stderr: String`

          - `tool_use_id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

        - `class BetaBashCodeExecutionToolResultBlockParam`

          - `type: :bash_code_execution_tool_result`

          - `content: BetaBashCodeExecutionToolResultErrorParam | BetaBashCodeExecutionResultBlockParam`

            - `class BetaBashCodeExecutionToolResultErrorParam`

              - `type: :bash_code_execution_tool_result_error`

              - `error_code: :invalid_tool_input | :unavailable | :too_many_requests | 2 more`

                - `:invalid_tool_input`

                - `:unavailable`

                - `:too_many_requests`

                - `:execution_time_exceeded`

                - `:output_file_too_large`

            - `class BetaBashCodeExecutionResultBlockParam`

              - `type: :bash_code_execution_result`

              - `content: Array[BetaBashCodeExecutionOutputBlockParam]`

                - `type: :bash_code_execution_output`

                - `file_id: String`

              - `return_code: Integer`

              - `stderr: String`

              - `stdout: String`

          - `tool_use_id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

        - `class BetaTextEditorCodeExecutionToolResultBlockParam`

          - `type: :text_editor_code_execution_tool_result`

          - `content: BetaTextEditorCodeExecutionToolResultErrorParam | BetaTextEditorCodeExecutionViewResultBlockParam | BetaTextEditorCodeExecutionCreateResultBlockParam | BetaTextEditorCodeExecutionStrReplaceResultBlockParam`

            - `class BetaTextEditorCodeExecutionToolResultErrorParam`

              - `type: :text_editor_code_execution_tool_result_error`

              - `error_code: :invalid_tool_input | :unavailable | :too_many_requests | 2 more`

                - `:invalid_tool_input`

                - `:unavailable`

                - `:too_many_requests`

                - `:execution_time_exceeded`

                - `:file_not_found`

              - `error_message: optional String | nil`

            - `class BetaTextEditorCodeExecutionViewResultBlockParam`

              - `type: :text_editor_code_execution_view_result`

              - `content: String`

              - `file_type: :text | :image | :pdf`

                - `:text`

                - `:image`

                - `:pdf`

              - `num_lines: optional Integer | nil`

              - `start_line: optional Integer | nil`

              - `total_lines: optional Integer | nil`

            - `class BetaTextEditorCodeExecutionCreateResultBlockParam`

              - `type: :text_editor_code_execution_create_result`

              - `is_file_update: bool`

            - `class BetaTextEditorCodeExecutionStrReplaceResultBlockParam`

              - `type: :text_editor_code_execution_str_replace_result`

              - `lines: optional Array[String] | nil`

              - `new_lines: optional Integer | nil`

              - `new_start: optional Integer | nil`

              - `old_lines: optional Integer | nil`

              - `old_start: optional Integer | nil`

          - `tool_use_id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

        - `class BetaToolSearchToolResultBlockParam`

          - `type: :tool_search_tool_result`

          - `content: BetaToolSearchToolResultErrorParam | BetaToolSearchToolSearchResultBlockParam`

            - `class BetaToolSearchToolResultErrorParam`

              - `type: :tool_search_tool_result_error`

              - `error_code: :invalid_tool_input | :unavailable | :too_many_requests | :execution_time_exceeded`

                - `:invalid_tool_input`

                - `:unavailable`

                - `:too_many_requests`

                - `:execution_time_exceeded`

              - `error_message: optional String | nil`

            - `class BetaToolSearchToolSearchResultBlockParam`

              - `type: :tool_search_tool_search_result`

              - `tool_references: Array[BetaToolReferenceBlockParam]`

                - `type: :tool_reference`

                - `tool_name: String`

                  minLength: 1, maxLength: 256, pattern: ^[a-zA-Z0-9_-]{1,256}$

                - `cache_control: optional BetaCacheControlEphemeral | nil`

                  Create a cache control breakpoint at this content block.

          - `tool_use_id: String`

            pattern: ^srvtoolu_[a-zA-Z0-9_]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

        - `class BetaMCPToolUseBlockParam`

          - `type: :mcp_tool_use`

          - `id: String`

            pattern: ^[a-zA-Z0-9_-]+$

          - `input: Hash[Symbol, untyped]`

          - `name: String`

          - `server_name: String`

            The name of the MCP server

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

        - `class BetaRequestMCPToolResultBlockParam`

          - `type: :mcp_tool_result`

          - `tool_use_id: String`

            pattern: ^[a-zA-Z0-9_-]+$

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `content: optional String | Array[BetaMCPToolResultContentParam]`

            - `String = String`

            - `BetaMCPToolResultBlockParamContent = Array[BetaMCPToolResultContentParam]`

              - `class BetaTextBlockParam`

              - `class BetaMCPToolResultImageBlockParam`

                An image from an MCP tool's result, sent back from an earlier response.

                - `type: :image`

                - `source: BetaBase64ImageSource`

                  The image's media type and base64 data.

                - `transformations: optional BetaImageTransformationsParam | nil`

                  Configures the transformations the server applies to this image before the model observes it.

          - `is_error: optional bool`

        - `class BetaContainerUploadBlockParam`

          A content block that represents a file to be uploaded to the container
          Files uploaded via this block will be available in the container's input directory.

          - `type: :container_upload`

          - `file_id: String`

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

        - `class BetaCompactionBlockParam`

          A compaction block containing summary of previous context.

          Users should round-trip these blocks from responses to subsequent requests
          to maintain context across compaction boundaries.

          When content is None, the block represents a failed compaction. The server
          treats these as no-ops. Empty string content is not allowed.

          - `type: :compaction`

          - `cache_control: optional BetaCacheControlEphemeral | nil`

            Create a cache control breakpoint at this content block.

          - `content: optional String | nil`

            Summary of previously compacted content, or null if compaction failed

          - `encrypted_content: optional String | nil`

            Opaque metadata from prior compaction, to be round-tripped verbatim

          - `signature: optional String | nil`

            The block's signature as returned, to be sent back verbatim

          - `tool_changes: optional Array[BetaRequestToolAdditionBlock | BetaRequestToolRemovalBlock] | nil`

            The tool changes of the compacted range, as the server returned them on this block: the `tool_addition` and `tool_removal` entries that take the request's `tools` to the tool set in effect at the end of the range. Send them back unchanged with the block.

            - `class BetaRequestToolAdditionBlock`

              Mid-conversation directive to make a tool available.

              `tool` is a reference to a tool (or MCP toolset) declared in the
              request's `tools`. Under the `inline-tools-2026-09-15` beta it may
              instead be a reference to a tool defined earlier in `messages`, or a
              `tool_definition` object that carries an inline tool definition in
              `definition` (the same object a `tools` entry holds). An `mcp_toolset`
              definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
              offered to the model from this point in the conversation onward.

              - `type: :tool_addition`

              - `tool: BetaToolChangeToolReference | BetaToolChangeMCPToolReference | BetaToolChangeMCPToolsetReference | BetaToolChangeToolDefinitionParam`

                - `class BetaToolChangeToolReference`

                  Reference to a single tool, by the name the model uses to call it: a
                  tool declared in `tools` or defined by an earlier `tool_addition`
                  block. Does not accept the composed `{server}_{name}` form the server
                  assigns to MCP-resolved tools; use `mcp_tool_reference` or
                  `mcp_toolset_reference` for those.

                  - `type: :tool_reference`

                  - `name: String`

                    pattern: ^[a-zA-Z0-9_-]{1,128}$

                - `class BetaToolChangeMCPToolReference`

                  Reference to a single MCP tool by its server and remote name; the
                  same `server_name`/`name` pair `mcp_tool_use` carries.

                  - `type: :mcp_tool_reference`

                  - `name: String`

                  - `server_name: String`

                - `class BetaToolChangeMCPToolsetReference`

                  Reference to every tool in the named MCP server's toolset.

                  - `type: :mcp_toolset_reference`

                  - `server_name: String`

                - `class BetaToolChangeToolDefinitionParam`

                  A tool defined by value: `definition` is a `tools` entry (any kind
                  `tools` accepts, an MCP toolset included). An `mcp_toolset` given here
                  also requires `mcp-client-2026-09-15` or a later MCP beta.

                  - `type: :tool_definition`

                  - `definition: BetaToolUnion`

                    - `class BetaTool`

                      - `type: optional :custom | nil`

                      - `input_schema: InputSchema`

                        [JSON schema](https://json-schema.org/draft/2020-12) for this tool's input.

                        This defines the shape of the `input` that your tool accepts and that the model will produce.

                        - `type: :object`

                        - `properties: optional Hash[Symbol, untyped] | nil`

                        - `required: optional Array[String] | nil`

                      - `name: String`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                        minLength: 1, maxLength: 128, pattern: ^[a-zA-Z0-9_-]{1,128}$

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `description: optional String`

                        Description of what this tool does.

                        Tool descriptions should be as detailed as possible. The more information that the model has about what the tool is and how to use it, the better it will perform. You can use natural language descriptions to reinforce important aspects of the tool input JSON schema.

                      - `eager_input_streaming: optional bool | nil`

                        Enable eager input streaming for this tool. When true, tool input parameters will be streamed incrementally as they are generated, and types will be inferred on-the-fly rather than buffering the full JSON output. When false, streaming is disabled for this tool even if the fine-grained-tool-streaming beta is active. When null (default), uses the default behavior based on beta headers.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolBash20241022`

                      - `type: :bash_20241022`

                      - `name: :bash`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolBash20250124`

                      - `type: :bash_20250124`

                      - `name: :bash`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20250522`

                      - `type: :code_execution_20250522`

                      - `name: :code_execution`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20250825`

                      - `type: :code_execution_20250825`

                      - `name: :code_execution`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20260120`

                      A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

                      REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

                      See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=ruby#tool-versions) to learn what each tool version adds.

                      - `type: :code_execution_20260120`

                      - `name: :code_execution`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaCodeExecutionTool20260521`

                      Code execution tool with REPL state persistence.

                      - `type: :code_execution_20260521`

                      - `name: :code_execution`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaBrowserToolset20260801`

                      The browser toolset: a single `tools[]` entry (carrying no
                      `name`) that declares the browser tool family. The model is served
                      the family's tool with any members disabled via `configs` removed
                      from its schema.

                      - `type: :browser_toolset_20260801`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `configs: optional BetaBrowserToolsetConfigs | nil`

                        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                        - `type: optional BetaBrowserTypeConfig | nil`

                          `type`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `close_tab: optional BetaBrowserCloseTabConfig | nil`

                          `close_tab`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `double_click: optional BetaBrowserDoubleClickConfig | nil`

                          `double_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `file_upload: optional BetaBrowserFileUploadConfig | nil`

                          `file_upload`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `find: optional BetaBrowserFindConfig | nil`

                          `find`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `form_input: optional BetaBrowserFormInputConfig | nil`

                          `form_input`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `get_page_text: optional BetaBrowserGetPageTextConfig | nil`

                          `get_page_text`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `hold_key: optional BetaBrowserHoldKeyConfig | nil`

                          `hold_key`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `hover: optional BetaBrowserHoverConfig | nil`

                          `hover`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `javascript_exec: optional BetaBrowserJavascriptExecConfig | nil`

                          `javascript_exec`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `key: optional BetaBrowserKeyConfig | nil`

                          `key`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_click: optional BetaBrowserLeftClickConfig | nil`

                          `left_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_click_drag: optional BetaBrowserLeftClickDragConfig | nil`

                          `left_click_drag`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_mouse_down: optional BetaBrowserLeftMouseDownConfig | nil`

                          `left_mouse_down`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_mouse_up: optional BetaBrowserLeftMouseUpConfig | nil`

                          `left_mouse_up`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `list_tabs: optional BetaBrowserListTabsConfig | nil`

                          `list_tabs`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `middle_click: optional BetaBrowserMiddleClickConfig | nil`

                          `middle_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `mouse_move: optional BetaBrowserMouseMoveConfig | nil`

                          `mouse_move`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `navigate: optional BetaBrowserNavigateConfig | nil`

                          `navigate`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `new_tab: optional BetaBrowserNewTabConfig | nil`

                          `new_tab`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `read_console: optional BetaBrowserReadConsoleConfig | nil`

                          `read_console`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `read_network: optional BetaBrowserReadNetworkConfig | nil`

                          `read_network`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `read_page: optional BetaBrowserReadPageConfig | nil`

                          `read_page`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `right_click: optional BetaBrowserRightClickConfig | nil`

                          `right_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `screenshot: optional BetaBrowserScreenshotConfig | nil`

                          `screenshot`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `scroll: optional BetaBrowserScrollConfig | nil`

                          `scroll`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `scroll_to: optional BetaBrowserScrollToConfig | nil`

                          `scroll_to`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `switch_tab: optional BetaBrowserSwitchTabConfig | nil`

                          `switch_tab`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `triple_click: optional BetaBrowserTripleClickConfig | nil`

                          `triple_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `wait: optional BetaBrowserWaitConfig | nil`

                          `wait`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `zoom: optional BetaBrowserZoomConfig | nil`

                          `zoom`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `class BetaToolComputerUse20241022`

                      - `type: :computer_20241022`

                      - `display_height_px: Integer`

                        The height of the display in pixels.

                        minimum: 1

                      - `display_width_px: Integer`

                        The width of the display in pixels.

                        minimum: 1

                      - `name: :computer`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `display_number: optional Integer | nil`

                        The X11 display number (e.g. 0, 1) for the display.

                        minimum: 0

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaMemoryTool20250818`

                      - `type: :memory_20250818`

                      - `name: :memory`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolComputerUse20250124`

                      - `type: :computer_20250124`

                      - `display_height_px: Integer`

                        The height of the display in pixels.

                        minimum: 1

                      - `display_width_px: Integer`

                        The width of the display in pixels.

                        minimum: 1

                      - `name: :computer`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `display_number: optional Integer | nil`

                        The X11 display number (e.g. 0, 1) for the display.

                        minimum: 0

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolTextEditor20241022`

                      - `type: :text_editor_20241022`

                      - `name: :str_replace_editor`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolComputerUse20251124`

                      - `type: :computer_20251124`

                      - `display_height_px: Integer`

                        The height of the display in pixels.

                        minimum: 1

                      - `display_width_px: Integer`

                        The width of the display in pixels.

                        minimum: 1

                      - `name: :computer`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `display_number: optional Integer | nil`

                        The X11 display number (e.g. 0, 1) for the display.

                        minimum: 0

                      - `enable_zoom: optional bool`

                        Whether to enable an action to take a zoomed-in screenshot of the screen.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaComputerToolset20260801`

                      The computer toolset: a single `tools[]` entry (carrying no
                      `name`) that declares the computer tool family. The model is
                      served the family's tool with any members disabled via `configs`
                      removed from its schema. Every member is enabled by default, zoom
                      included. The single-tool options `display_number` and
                      `enable_zoom` are not fields of a toolset entry — it carries only
                      `type`, `configs`, and `cache_control`; zoom is controlled
                      via `configs.zoom.enabled`.

                      - `type: :computer_toolset_20260801`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `configs: optional BetaComputerToolsetConfigs | nil`

                        Sparse per-member overrides, keyed by member name. Absent, null, and {} are equivalent; a member's defaults apply wherever its key is absent.

                        - `type: optional BetaComputerTypeConfig | nil`

                          `type`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `cursor_position: optional BetaComputerCursorPositionConfig | nil`

                          `cursor_position`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `double_click: optional BetaComputerDoubleClickConfig | nil`

                          `double_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `hold_key: optional BetaComputerHoldKeyConfig | nil`

                          `hold_key`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `key: optional BetaComputerKeyConfig | nil`

                          `key`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_click: optional BetaComputerLeftClickConfig | nil`

                          `left_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_click_drag: optional BetaComputerLeftClickDragConfig | nil`

                          `left_click_drag`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_mouse_down: optional BetaComputerLeftMouseDownConfig | nil`

                          `left_mouse_down`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `left_mouse_up: optional BetaComputerLeftMouseUpConfig | nil`

                          `left_mouse_up`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `middle_click: optional BetaComputerMiddleClickConfig | nil`

                          `middle_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `mouse_move: optional BetaComputerMouseMoveConfig | nil`

                          `mouse_move`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `right_click: optional BetaComputerRightClickConfig | nil`

                          `right_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `screenshot: optional BetaComputerScreenshotConfig | nil`

                          `screenshot`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `scroll: optional BetaComputerScrollConfig | nil`

                          `scroll`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `triple_click: optional BetaComputerTripleClickConfig | nil`

                          `triple_click`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `wait: optional BetaComputerWaitConfig | nil`

                          `wait`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                        - `zoom: optional BetaComputerZoomConfig | nil`

                          `zoom`'s config overrides.

                          - `defer_loading: optional bool | nil`

                            Defer loading for this member. Must resolve to the same value on every enabled member of the toolset.

                          - `enabled: optional bool | nil`

                            Whether this member is offered to the model. Default is per member, per the toolset's documentation. A member whose enabled resolves false is withheld from the served schema.

                    - `class BetaToolTextEditor20250124`

                      - `type: :text_editor_20250124`

                      - `name: :str_replace_editor`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolTextEditor20250429`

                      - `type: :text_editor_20250429`

                      - `name: :str_replace_based_edit_tool`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolTextEditor20250728`

                      - `type: :text_editor_20250728`

                      - `name: :str_replace_based_edit_tool`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `input_examples: optional Array[Hash[Symbol, untyped]]`

                      - `max_characters: optional Integer | nil`

                        Maximum number of characters to display when viewing a file. If not specified, defaults to displaying the full file.

                        minimum: 1

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaWebSearchTool20250305`

                      - `type: :web_search_20250305`

                      - `name: :web_search`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `allowed_domains: optional Array[String] | nil`

                        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                      - `blocked_domains: optional Array[String] | nil`

                        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                      - `user_location: optional BetaUserLocation | nil`

                        Parameters for the user's location. Used to provide more relevant search results.

                        - `type: :approximate`

                        - `city: optional String | nil`

                          The city of the user.

                          minLength: 1, maxLength: 255

                        - `country: optional String | nil`

                          The two letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) of the user.

                          minLength: 2, maxLength: 2

                        - `region: optional String | nil`

                          The region of the user.

                          minLength: 1, maxLength: 255

                        - `timezone: optional String | nil`

                          The [IANA timezone](https://nodatime.org/TimeZones) of the user.

                          minLength: 1, maxLength: 255

                    - `class BetaWebFetchTool20250910`

                      - `type: :web_fetch_20250910`

                      - `name: :web_fetch`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `allowed_domains: optional Array[String] | nil`

                        List of domains to allow fetching from

                      - `blocked_domains: optional Array[String] | nil`

                        List of domains to block fetching from

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `citations: optional BetaCitationsConfigParam | nil`

                        Citations configuration for fetched documents. Citations are disabled by default.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_content_tokens: optional Integer | nil`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                      - `url_sources: optional BetaWebFetchURLSources | nil`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                        - `client_tool_results: optional BetaWebFetchURLSourceAll | BetaWebFetchURLSourceNone | BetaWebFetchURLSourceOnly | BetaWebFetchURLSourceExcept`

                          Which client tools' results contribute fetchable URLs: "all", "none", or an only or except list of client tool names from tools[].

                          - `class BetaWebFetchURLSourceAll`

                            The `url_sources` variant under which a source contributes in
                            full: every result of the tool filter's source, or all user input.

                            - `type: :all`

                          - `class BetaWebFetchURLSourceNone`

                            The `url_sources` variant under which a source contributes nothing:
                            no result of the tool filter's source, or no user input.

                            - `type: :none`

                          - `class BetaWebFetchURLSourceOnly`

                            The tool filter variant under which only the named tools' results
                            contribute.

                            - `type: :only`

                            - `tools: Array[BetaWebFetchURLSourceToolReference]`

                              - `type: :tool_reference`

                              - `name: String`

                          - `class BetaWebFetchURLSourceExcept`

                            The tool filter variant under which every result but the named
                            tools' contributes.

                            - `type: :except`

                            - `tools: Array[BetaWebFetchURLSourceToolReference]`

                              - `type: :tool_reference`

                              - `name: String`

                        - `server_tool_results: optional BetaWebFetchURLSourceAll | BetaWebFetchURLSourceNone | BetaWebFetchURLSourceOnly | BetaWebFetchURLSourceExcept`

                          Which server tools' results contribute fetchable URLs: "all", "none", or an only or except list of server tool names from tools[]; only web_search and web_fetch results ever contribute.

                          - `class BetaWebFetchURLSourceAll`

                            The `url_sources` variant under which a source contributes in
                            full: every result of the tool filter's source, or all user input.

                          - `class BetaWebFetchURLSourceNone`

                            The `url_sources` variant under which a source contributes nothing:
                            no result of the tool filter's source, or no user input.

                          - `class BetaWebFetchURLSourceOnly`

                            The tool filter variant under which only the named tools' results
                            contribute.

                          - `class BetaWebFetchURLSourceExcept`

                            The tool filter variant under which every result but the named
                            tools' contributes.

                        - `user_input: optional BetaWebFetchURLSourceAll | BetaWebFetchURLSourceNone`

                          Whether URLs in user messages are fetchable: "all" or "none".

                          - `class BetaWebFetchURLSourceAll`

                            The `url_sources` variant under which a source contributes in
                            full: every result of the tool filter's source, or all user input.

                          - `class BetaWebFetchURLSourceNone`

                            The `url_sources` variant under which a source contributes nothing:
                            no result of the tool filter's source, or no user input.

                    - `class BetaWebSearchTool20260209`

                      - `type: :web_search_20260209`

                      - `name: :web_search`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `allowed_domains: optional Array[String] | nil`

                        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                      - `blocked_domains: optional Array[String] | nil`

                        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                      - `user_location: optional BetaUserLocation | nil`

                        Parameters for the user's location. Used to provide more relevant search results.

                    - `class BetaWebFetchTool20260209`

                      - `type: :web_fetch_20260209`

                      - `name: :web_fetch`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `allowed_domains: optional Array[String] | nil`

                        List of domains to allow fetching from

                      - `blocked_domains: optional Array[String] | nil`

                        List of domains to block fetching from

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `citations: optional BetaCitationsConfigParam | nil`

                        Citations configuration for fetched documents. Citations are disabled by default.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_content_tokens: optional Integer | nil`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                      - `url_sources: optional BetaWebFetchURLSources | nil`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                    - `class BetaWebFetchTool20260309`

                      Web fetch tool with use_cache parameter for bypassing cached content.

                      - `type: :web_fetch_20260309`

                      - `name: :web_fetch`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `allowed_domains: optional Array[String] | nil`

                        List of domains to allow fetching from

                      - `blocked_domains: optional Array[String] | nil`

                        List of domains to block fetching from

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `citations: optional BetaCitationsConfigParam | nil`

                        Citations configuration for fetched documents. Citations are disabled by default.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_content_tokens: optional Integer | nil`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                      - `url_sources: optional BetaWebFetchURLSources | nil`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `use_cache: optional bool`

                        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                    - `class BetaWebSearchTool20260318`

                      - `type: :web_search_20260318`

                      - `name: :web_search`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `allowed_domains: optional Array[String] | nil`

                        If provided, only these domains will be included in results. Cannot be used alongside `blocked_domains`.

                      - `blocked_domains: optional Array[String] | nil`

                        If provided, these domains will never appear in results. Cannot be used alongside `allowed_domains`.

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `response_inclusion: optional :full | :excluded`

                        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                        - `:full`

                        - `:excluded`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                      - `user_location: optional BetaUserLocation | nil`

                        Parameters for the user's location. Used to provide more relevant search results.

                    - `class BetaWebFetchTool20260318`

                      - `type: :web_fetch_20260318`

                      - `name: :web_fetch`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `allowed_domains: optional Array[String] | nil`

                        List of domains to allow fetching from

                      - `blocked_domains: optional Array[String] | nil`

                        List of domains to block fetching from

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `citations: optional BetaCitationsConfigParam | nil`

                        Citations configuration for fetched documents. Citations are disabled by default.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_content_tokens: optional Integer | nil`

                        Maximum number of tokens used by including web page text content in the context. The limit is approximate and does not apply to binary content such as PDFs.

                        minimum: 1

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `response_inclusion: optional :full | :excluded`

                        How this tool's result blocks appear in the API response when the result was consumed by a completed code_execution call in the same turn. 'full' returns the complete content (default). 'excluded' drops the nested server_tool_use and result block pair entirely. Results from direct calls, or from code_execution calls that paused before completing, are always returned in full so they can be sent back on the next turn.

                        - `:full`

                        - `:excluded`

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                      - `url_sources: optional BetaWebFetchURLSources | nil`

                        Which sources contribute to the set of URLs the tool may fetch. Omitted means every source.

                      - `use_cache: optional bool`

                        Whether to use cached content. Set to false to bypass the cache and fetch fresh content. Only set to false when the user explicitly requests fresh content or when fetching rapidly-changing sources.

                    - `class BetaAdvisorTool20260301`

                      - `type: :advisor_20260301`

                      - `model: Model`

                        The model that will complete your prompt.

                        See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

                        - `:"claude-opus-5-6"`

                          Powerful intelligence for coding, knowledge work, and long-running agents

                        - `:"claude-sonnet-5-6"`

                          Efficient model for coding and agents

                        - `:"claude-fable-5-2"`

                          Built for the most ambitious work in coding, enterprise workflows, and the sciences

                        - `:"claude-mythos-5-2"`

                          Built for the most demanding cybersecurity and life sciences research, available through verification programs

                        - `:"claude-haiku-5-5"`

                          Fastest model for high-volume, real-time tasks

                        - `:"claude-sonnet-5-5"`

                          Efficient model for coding and agents

                        - `:"claude-fable-5-1"`

                          Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

                        - `:"claude-opus-5-5"`

                          Powerful intelligence for coding, knowledge work, and long-running agents

                        - `:"claude-mythos-5-1"`

                          Our most capable model for cybersecurity and biology research, available through trusted access programs

                        - `:"claude-sonnet-5"`

                          Efficient model for coding and agents

                        - `:"claude-fable-5"`

                          Next generation of intelligence for the hardest knowledge work and coding problems

                        - `:"claude-mythos-5"`

                          Most capable model for cybersecurity and biology research

                        - `:"claude-opus-5"`

                          Powerful intelligence for long-running agents and coding

                        - `:"claude-opus-4-8"`

                          Powerful intelligence for long-running agents and coding

                        - `:"claude-opus-4-7"`

                          Powerful intelligence for long-running agents and coding

                        - `:"claude-opus-4-6"`

                          Powerful intelligence for long-running agents and coding

                        - `:"claude-sonnet-4-6"`

                          Best combination of speed and intelligence

                        - `:"claude-haiku-4-5"`

                        - `:"claude-haiku-4-5-20251001"`

                        - `:"claude-opus-4-5"`

                          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                          Powerful intelligence for long-running agents and coding

                        - `:"claude-opus-4-5-20251101"`

                          **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

                          Powerful intelligence for long-running agents and coding

                        - `String = String`

                      - `name: :advisor`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `caching: optional BetaCacheControlEphemeral | nil`

                        Caching for the advisor's own prompt. When set, each advisor call writes a cache entry at the given TTL so subsequent calls in the same conversation read the stable prefix. When omitted, the advisor prompt is not cached.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `max_tokens: optional Integer | nil`

                        Bounds the advisor's total output (thinking + text) per call. When the advisor hits this cap, the returned advisor_result or advisor_redacted_result block carries stop_reason='max_tokens', and a truncation note is appended to the advice text the worker model sees (inside the encrypted blob in redacted mode). When set, the API also passes the advisor its remaining-token budget, so the advisor shapes its output toward the cap. When omitted, the advisor model's default output cap applies and the API doesn't pass a budget.

                        minimum: 1024

                      - `max_uses: optional Integer | nil`

                        Maximum number of times the tool can be used in the API request.

                        minimum: 1

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolSearchToolBm25_20251119`

                      - `type: :tool_search_tool_bm25_20251119 | :tool_search_tool_bm25`

                        - `:tool_search_tool_bm25_20251119`

                        - `:tool_search_tool_bm25`

                      - `name: :tool_search_tool_bm25`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaToolSearchToolRegex20251119`

                      - `type: :tool_search_tool_regex_20251119 | :tool_search_tool_regex`

                        - `:tool_search_tool_regex_20251119`

                        - `:tool_search_tool_regex`

                      - `name: :tool_search_tool_regex`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `allowed_callers: optional Array[:direct | :code_execution_20250825 | :code_execution_20260120 | :code_execution_20260521]`

                        - `:direct`

                        - `:code_execution_20250825`

                        - `:code_execution_20260120`

                        - `:code_execution_20260521`

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `defer_loading: optional bool`

                        If true, tool will not be included in initial system prompt. Only loaded when returned via tool_reference from tool search.

                      - `strict: optional bool`

                        When true, guarantees schema validation on tool names and inputs

                    - `class BetaMCPToolset`

                      Configuration for a group of tools from an MCP server.

                      Allows configuring enabled status and defer_loading for all tools
                      from an MCP server, with optional per-tool overrides.

                      - `type: :mcp_toolset`

                      - `mcp_server_name: String`

                        Name of the MCP server to configure tools for

                        minLength: 1, maxLength: 255

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `configs: optional Hash[Symbol, BetaMCPToolConfig] | nil`

                        Configuration overrides for specific tools, keyed by tool name

                        - `defer_loading: optional bool`

                        - `enabled: optional bool`

                      - `default_config: optional BetaMCPToolDefaultConfig`

                        Default configuration applied to all tools from this server

                        - `defer_loading: optional bool`

                        - `enabled: optional bool`

                      - `tools: optional Array[BetaMCPToolParam] | nil`

                        The server's tool listing, pinned: when present, the server is not asked for its tools before sampling and exactly these entries, with `default_config` and `configs` applied, are the toolset's tools. Copy it from the `mcp_tool_listing` block of an earlier response.

                        - `input_schema: Hash[Symbol, untyped]`

                          The tool's input schema as the MCP server lists it, verbatim.

                        - `name: String`

                          The tool's name as the MCP server lists it (not prefixed with the server name).

                          minLength: 1

                        - `description: optional String | nil`

                          The tool's description as the MCP server lists it.

                    - `class BetaWaitTool20261101`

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

                      - `type: :wait_20261101`

                      - `name: :wait`

                        Name of the tool.

                        This is how the tool will be called by the model and in `tool_use` blocks.

                      - `cache_control: optional BetaCacheControlEphemeral | nil`

                        Create a cache control breakpoint at this content block.

                      - `max_wait_seconds: optional Integer`

                        The longest that one wait may last, in seconds. The model is told this limit. The API does not enforce it, so your code must end the wait.

                        minimum: 1, maximum: 86400

              - `cache_control: optional BetaCacheControlEphemeral | nil`

                Create a cache control breakpoint at this content block.

            - `class BetaRequestToolRemovalBlock`

              Mid-conversation directive to withdraw a tool.

              `tool` references a tool (or MCP toolset) by name: one declared in the
              request's `tools` or defined earlier in `messages`. It is no longer
              offered to the model from this point in the conversation onward.

              - `type: :tool_removal`

              - `tool: BetaToolChangeToolReference | BetaToolChangeMCPToolReference | BetaToolChangeMCPToolsetReference`

                - `class BetaToolChangeToolReference`

                  Reference to a single tool, by the name the model uses to call it: a
                  tool declared in `tools` or defined by an earlier `tool_addition`
                  block. Does not accept the composed `{server}_{name}` form the server
                  assigns to MCP-resolved tools; use `mcp_tool_reference` or
                  `mcp_toolset_reference` for those.

                - `class BetaToolChangeMCPToolReference`

                  Reference to a single MCP tool by its server and remote name; the
                  same `server_name`/`name` pair `mcp_tool_use` carries.

                - `class BetaToolChangeMCPToolsetReference`

                  Reference to every tool in the named MCP server's toolset.

              - `cache_control: optional BetaCacheControlEphemeral | nil`

                Create a cache control breakpoint at this content block.

        - `class BetaRequestToolAdditionBlock`

          Mid-conversation directive to make a tool available.

          `tool` is a reference to a tool (or MCP toolset) declared in the
          request's `tools`. Under the `inline-tools-2026-09-15` beta it may
          instead be a reference to a tool defined earlier in `messages`, or a
          `tool_definition` object that carries an inline tool definition in
          `definition` (the same object a `tools` entry holds). An `mcp_toolset`
          definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
          offered to the model from this point in the conversation onward.

        - `class BetaRequestToolRemovalBlock`

          Mid-conversation directive to withdraw a tool.

          `tool` references a tool (or MCP toolset) by name: one declared in the
          request's `tools` or defined earlier in `messages`. It is no longer
          offered to the model from this point in the conversation onward.

        - `class BetaMCPToolListingBlockParam`

          The tool listing an MCP server returned while an earlier response was
          produced, as that response carried it. Send the assistant message back
          unchanged, this block included, and the server uses this listing for the
          matching `mcp_toolset` instead of asking the MCP server again.

          - `type: :mcp_tool_listing`

          - `mcp_server_name: String`

            The name of the MCP server this listing came from, as `mcp_servers` declares it.

            minLength: 1, maxLength: 255

          - `tools: Array[BetaMCPToolParam]`

            The server's tools, exactly as the response listed them.

            - `input_schema: Hash[Symbol, untyped]`

              The tool's input schema as the MCP server lists it, verbatim.

            - `name: String`

              The tool's name as the MCP server lists it (not prefixed with the server name).

              minLength: 1

            - `description: optional String | nil`

              The tool's description as the MCP server lists it.

        - `class BetaFallbackBlockParam`

          A `fallback` block echoed back from a prior response.

          Accepted in `messages[].content` and not rendered into the prompt; not
          validated against the request's `fallbacks` chain or top-level `model`.

          When you send the assistant turn back, keep this block in its
          original position. The block marks the boundary between content produced
          before and after a fallback hop, and the server relies on that boundary
          to validate the turn: when thinking runs flank the boundary, omitting
          the block merges them into one span the server cannot validate (the
          request is rejected), and moving it into the middle of a single run is
          likewise rejected; between non-thinking blocks the block's placement has
          no effect on thinking validation.

          Some blocks from before the turn's final `fallback` block must be left
          out when you send the turn back, and no `tool_result` is sent for a
          `tool_use` block you left out.

          See the [refusals and fallback guide](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback?sdk_languages=ruby#continuing-the-conversation) to learn which blocks to keep.

          - `type: :fallback`

          - `from: BetaFallbackInfoParam`

            Identifies one hop of a fallback transition.

            - `model: Model`

              The model that will complete your prompt.

              See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `to: BetaFallbackInfoParam`

            Identifies one hop of a fallback transition.

          - `trigger: optional untyped`

            The response block's `trigger`, echoed verbatim. Accepted and ignored by the server; any object or `null` is allowed.

    - `role: :user`

  - `class BetaAssistantMessageParam`

    - `content: BetaMessageContentParam`

    - `role: :assistant`

  - `class BetaSystemMessageParam`

    - `role: :system`

    - `clear_at: optional :next_user_message | :never | nil`

      How long this system message's text stays in front of the model. `"never"` (the default) renders it on every request that includes it. `"next_user_message"` renders it only for the user turn it follows: once a later `role: "user"` message exists in `messages` the message stays in the array (send it unchanged) but is no longer shown to the model. Only permitted on `role: "system"` messages.

      - `:next_user_message`

      - `:never`

    - `content: optional String | Array[BetaTextBlockParam | BetaRequestToolAdditionBlock | BetaRequestToolRemovalBlock]`

      - `String = String`

      - `Blocks = Array[BetaTextBlockParam | BetaRequestToolAdditionBlock | BetaRequestToolRemovalBlock]`

        - `class BetaTextBlockParam`

        - `class BetaRequestToolAdditionBlock`

          Mid-conversation directive to make a tool available.

          `tool` is a reference to a tool (or MCP toolset) declared in the
          request's `tools`. Under the `inline-tools-2026-09-15` beta it may
          instead be a reference to a tool defined earlier in `messages`, or a
          `tool_definition` object that carries an inline tool definition in
          `definition` (the same object a `tools` entry holds). An `mcp_toolset`
          definition also requires `mcp-client-2026-09-15` or a later MCP beta. The tool is
          offered to the model from this point in the conversation onward.

        - `class BetaRequestToolRemovalBlock`

          Mid-conversation directive to withdraw a tool.

          `tool` references a tool (or MCP toolset) by name: one declared in the
          request's `tools` or defined earlier in `messages`. It is no longer
          offered to the model from this point in the conversation onward.

    - `output_config: optional BetaSystemMessageOutputConfig | nil`

      Per-message output configuration on a role:"system" input message.

      Fields here apply per-turn; `format` remains top-level only. An
      empty `{}` is accepted on a message that carries content; a message
      with neither content nor output_config fields is rejected.

      - `effort: optional :low | :medium | :high | 2 more | nil`

        How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer.

        Valid values are `low`, `medium`, `high`, `xhigh`, or `max`.

        - `:low`

        - `:medium`

        - `:high`

        - `:xhigh`

        - `:max`

- `model: Model`

  The model that will complete your prompt.

  See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

- `billing_policy: optional BetaBillingPolicy | nil`

  Declares which organization is billed when this body is sent to `/v1/messages`. Accepted here so that you can count the tokens of the exact body you will send, and otherwise ignored: counting tokens bills nobody, so no user profile is required.

  - `type: :billing_policy`

  - `bill_to: optional BetaBillTo`

    Who is billed. `self`, the default, bills your organization, as if `billing_policy` were omitted. `user_profile` bills the customer behind the user profile the request names; if that customer has not linked an Anthropic organization to the profile, or has not allowed your organization to bill it, the request is rejected rather than billed to you.

    - `:self`

    - `:user_profile`

- `cache_control: optional BetaCacheControlEphemeral | nil`

  Top-level cache control automatically applies a cache_control marker to the last cacheable block in the request.

- `compaction: optional BetaCompactionConfig | nil`

  Compaction configuration.

  When set on `POST /v1/messages`, the request is a compaction request: the conversation in `messages` is summarized and the response holds only the resulting `compaction` block (`stop_reason` `"compaction"`), which later requests send first in `messages` in place of the messages it summarizes. `POST /v1/messages/count_tokens` accepts this parameter and ignores it: the count it returns is for the conversation in `messages` as sent. Cannot be combined with `context_management`.

  - `type: :summarize`

  - `instructions: optional String | nil`

    Replaces the server's default summarization prompt for this request. An empty or whitespace-only value counts as absent.

    maxLength: 16384

- `context_management: optional BetaContextManagementConfig | nil`

  Context management configuration.

  This allows you to control how Claude manages context across multiple requests, such as whether to clear function results or not.

  - `edits: optional Array[BetaClearToolUses20250919Edit | BetaClearThinking20251015Edit | BetaCompact20260112Edit]`

    List of context management edits to apply

    - `class BetaClearToolUses20250919Edit`

      - `type: :clear_tool_uses_20250919`

      - `clear_at_least: optional BetaInputTokensClearAtLeast | nil`

        Minimum number of tokens that must be cleared when triggered. Context will only be modified if at least this many tokens can be removed.

        - `type: :input_tokens`

        - `value: Integer`

          minimum: 0

      - `clear_tool_inputs: optional bool | Array[String] | nil`

        Whether to clear all tool inputs (bool) or specific tool inputs to clear (list)

        - `UnionMember0 = bool`

        - `UnionMember1 = Array[String]`

      - `exclude_tools: optional Array[String] | nil`

        Tool names whose uses are preserved from clearing

      - `keep: optional BetaToolUsesKeep`

        Number of tool uses to retain in the conversation

        - `type: :tool_uses`

        - `value: Integer`

          minimum: 0

      - `trigger: optional BetaInputTokensTrigger | BetaToolUsesTrigger`

        Condition that triggers the context management strategy

        - `class BetaInputTokensTrigger`

          - `type: :input_tokens`

          - `value: Integer`

            minimum: 1

        - `class BetaToolUsesTrigger`

          - `type: :tool_uses`

          - `value: Integer`

            minimum: 1

    - `class BetaClearThinking20251015Edit`

      - `type: :clear_thinking_20251015`

      - `keep: optional BetaThinkingTurns | BetaAllThinkingTurns | :all`

        Number of most recent assistant turns to keep thinking blocks for. Older turns will have their thinking blocks removed.

        - `class BetaThinkingTurns`

          - `type: :thinking_turns`

          - `value: Integer`

            minimum: 1

        - `class BetaAllThinkingTurns`

          - `type: :all`

        - `:all`

    - `class BetaCompact20260112Edit`

      Automatically compact older context when reaching the configured trigger threshold.

      - `type: :compact_20260112`

      - `instructions: optional String | nil`

        Additional instructions for summarization.

      - `pause_after_compaction: optional bool`

        Whether to pause after compaction and return the compaction block to the user.

      - `trigger: optional BetaInputTokensTrigger | nil`

        When to trigger compaction. Defaults to 150000 input tokens.

- `mcp_servers: optional Array[BetaRequestMCPServerURLDefinition]`

  MCP servers to be utilized in this request

  maxItems: 20

  - `type: :url`

  - `name: String`

  - `url: String`

  - `authorization_token: optional String | nil`

  - `tool_configuration: optional BetaRequestMCPServerToolConfiguration | nil`

    - `allowed_tools: optional Array[String] | nil`

    - `enabled: optional bool | nil`

- `output_config: optional BetaOutputConfig`

  Configuration options for the model's output, such as the output format.

  - `effort: optional :low | :medium | :high | 2 more | nil`

    How much effort the model should put into its response. Higher effort levels may result in more thorough analysis but take longer.

    Valid values are `low`, `medium`, `high`, `xhigh`, or `max`.

    - `:low`

    - `:medium`

    - `:high`

    - `:xhigh`

    - `:max`

  - `format_: optional BetaJSONOutputFormat | nil`

    A schema to specify Claude's output format in responses. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=ruby)

    - `type: :json_schema`

    - `schema: Hash[Symbol, untyped]`

      The JSON schema of the format

  - `task_budget: optional BetaTokenTaskBudget | nil`

    Configuration for token budget tracking across contexts.

    - `type: :tokens`

      The budget type. Currently only 'tokens' is supported.

    - `total: Integer`

      Total token budget across all contexts in the session.

      minimum: 1024

    - `remaining: optional Integer | nil`

      Remaining tokens in the budget. Use this to track usage across contexts when implementing compaction client-side. Defaults to total if not provided.

      minimum: 0

- `resumption: optional BetaResumptionParam | nil`

  Accepted here so that you can count the request that continues a paused turn. The request must match the paused request in the fields that this endpoint accepts. The block that the token stands for is counted. Counting does not use the token up.

  - `class BetaResumptionEnabled`

    Pause the turn at a limit.

    - `type: :enabled`

    - `token: optional String | nil`

      The token in `stop_details.resumption` of the response that this request continues.

  - `class BetaResumptionDisabled`

    End the response at a limit.

    - `type: :disabled`

- `speed: optional :standard | :fast | nil`

  The inference speed mode for this request. `"fast"` enables high output-tokens-per-second inference.

  Some models require the `fast-mode-2026-02-01` beta header when `speed` is `"fast"`. See [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode?sdk_languages=ruby) for which models.

  - `:standard`

  - `:fast`

- `system_: optional String | Array[BetaTextBlockParam]`

  System prompt.

  A system prompt is a way of providing context and instructions to Claude, such as specifying a particular goal or role. See our [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices?sdk_languages=ruby#give-claude-a-role).

  - `String = String`

  - `UnionMember1 = Array[BetaTextBlockParam]`

    - `type: :text`

    - `text: String`

      minLength: 1

    - `cache_control: optional BetaCacheControlEphemeral | nil`

      Create a cache control breakpoint at this content block.

    - `citations: optional Array[BetaTextCitationParam] | nil`

- `thinking: optional BetaThinkingConfigParam`

  Configuration for Claude's thinking.

  With `{"type": "adaptive"}`, Claude decides when and how much to think. With `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of at least 1,024. Thinking tokens count toward your `max_tokens` limit.

  Which `type` values are accepted, and what happens when you omit `thinking`, depend on the model. See [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=ruby#configuring-thinking) for each model's behavior.

  - `class BetaThinkingConfigEnabled`

    - `type: :enabled`

    - `budget_tokens: Integer`

      Determines how many tokens Claude can use for its internal reasoning process. Larger budgets can enable more thorough analysis for complex problems, improving response quality.

      Must be ≥1024 and less than `max_tokens`.

      See [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking?sdk_languages=ruby) for details.

      minimum: 1024

    - `block_binding: optional BetaThinkingBlockBinding | nil`

      Controls for block binding: what happens when a thinking block this request sends back fails the conversation check. `null`, absent or an empty object means every default.

      - `prefix_mismatch_behavior: optional BetaThinkingPrefixMismatchBehavior | nil`

        "error" (default) | "drop_block". What happens when a thinking block in `messages` fails the conversation check (it was created in a different conversation, or the messages before it have changed since). "error" fails the request with a 400 error. "drop_block" removes the failing blocks and the request proceeds; each removal is reported in `input_transformations`.

        - `:error`

        - `:drop_block`

    - `display_: optional :summarized | :omitted | :updates | :titles | nil`

      Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=ruby#controlling-thinking-display).

      - `:summarized`

      - `:omitted`

      - `:updates`

      - `:titles`

  - `class BetaThinkingConfigDisabled`

    - `type: :disabled`

  - `class BetaThinkingConfigBetweenTools`

    - `type: :between_tools`

  - `class BetaThinkingConfigAdaptive`

    - `type: :adaptive`

    - `block_binding: optional BetaThinkingBlockBinding | nil`

      Controls for block binding: what happens when a thinking block this request sends back fails the conversation check. `null`, absent or an empty object means every default.

    - `display_: optional :summarized | :omitted | :updates | :titles | nil`

      Controls how thinking content appears in the response. When set to `summarized`, thinking is returned normally. When set to `omitted`, thinking content is redacted but a signature is returned for multi-turn continuity. The default depends on the model; see [Controlling thinking display](https://platform.claude.com/docs/en/build-with-claude/thinking?sdk_languages=ruby#controlling-thinking-display).

      - `:summarized`

      - `:omitted`

      - `:updates`

      - `:titles`

- `tool_choice: optional BetaToolChoice`

  How the model should use the provided tools. The model can use a specific tool, any available tool, decide by itself, or not use tools at all.

  - `class BetaToolChoiceAuto`

    The model will automatically decide whether to use tools.

    - `type: :auto`

    - `disable_parallel_tool_use: optional bool`

      Whether to disable parallel tool use.

      Defaults to `false`. If set to `true`, the model will output at most one tool use.

  - `class BetaToolChoiceAny`

    The model will use any available tools.

    - `type: :any`

    - `disable_parallel_tool_use: optional bool`

      Whether to disable parallel tool use.

      Defaults to `false`. If set to `true`, the model will output exactly one tool use.

  - `class BetaToolChoiceTool`

    The model will use the specified tool with `tool_choice.name`.

    - `type: :tool`

    - `name: String`

      The name of the tool to use.

    - `disable_parallel_tool_use: optional bool`

      Whether to disable parallel tool use.

      Defaults to `false`. If set to `true`, the model will output exactly one tool use.

  - `class BetaToolChoiceNone`

    The model will not be allowed to use tools.

    - `type: :none`

- `tools: optional Array[BetaTool | BetaToolBash20241022 | BetaToolBash20250124 | 26 more]`

  Definitions of tools that the model may use.

  If you include `tools` in your API request, the model may return `tool_use` content blocks that represent the model's use of those tools. You can then run those tools using the tool input generated by the model and then optionally return results back to the model using `tool_result` content blocks.

  There are two types of tools: **client tools** and **server tools**. The behavior described below applies to client tools. For [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools?sdk_languages=ruby), see their individual documentation as each has its own behavior (e.g., the [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool?sdk_languages=ruby)).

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

  See our [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview?sdk_languages=ruby) for more details.

  - `class BetaTool`

  - `class BetaToolBash20241022`

  - `class BetaToolBash20250124`

  - `class BetaCodeExecutionTool20250522`

  - `class BetaCodeExecutionTool20250825`

  - `class BetaCodeExecutionTool20260120`

    A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.

    REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.

    See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool?sdk_languages=ruby#tool-versions) to learn what each tool version adds.

  - `class BetaCodeExecutionTool20260521`

    Code execution tool with REPL state persistence.

  - `class BetaBrowserToolset20260801`

    The browser toolset: a single `tools[]` entry (carrying no
    `name`) that declares the browser tool family. The model is served
    the family's tool with any members disabled via `configs` removed
    from its schema.

  - `class BetaToolComputerUse20241022`

  - `class BetaMemoryTool20250818`

  - `class BetaToolComputerUse20250124`

  - `class BetaToolTextEditor20241022`

  - `class BetaToolComputerUse20251124`

  - `class BetaComputerToolset20260801`

    The computer toolset: a single `tools[]` entry (carrying no
    `name`) that declares the computer tool family. The model is
    served the family's tool with any members disabled via `configs`
    removed from its schema. Every member is enabled by default, zoom
    included. The single-tool options `display_number` and
    `enable_zoom` are not fields of a toolset entry — it carries only
    `type`, `configs`, and `cache_control`; zoom is controlled
    via `configs.zoom.enabled`.

  - `class BetaToolTextEditor20250124`

  - `class BetaToolTextEditor20250429`

  - `class BetaToolTextEditor20250728`

  - `class BetaWebSearchTool20250305`

  - `class BetaWebFetchTool20250910`

  - `class BetaWebSearchTool20260209`

  - `class BetaWebFetchTool20260209`

  - `class BetaWebFetchTool20260309`

    Web fetch tool with use_cache parameter for bypassing cached content.

  - `class BetaWebSearchTool20260318`

  - `class BetaWebFetchTool20260318`

  - `class BetaAdvisorTool20260301`

  - `class BetaToolSearchToolBm25_20251119`

  - `class BetaToolSearchToolRegex20251119`

  - `class BetaMCPToolset`

    Configuration for a group of tools from an MCP server.

    Allows configuring enabled status and defer_loading for all tools
    from an MCP server, with optional per-tool overrides.

  - `class BetaWaitTool20261101`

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

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"mcp-client-2026-11-21"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"resumption-2026-10-08"`

  - `:"thinking-display-titles-2026-12-01"`

  - `:"user-profiles-billing-2026-10-01"`

- `user_profile_id: optional String` (header parameter)

  The user profile ID to attribute this request to. Use when acting on behalf of a party other than your organization.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

- `output_format: optional BetaJSONOutputFormat | nil`

  **Deprecated**: Use `output_config.format` instead. This parameter will be removed in a future release.

  A schema to specify Claude's output format in responses. `output_config.format` replaces this parameter. See [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs?sdk_languages=ruby)

## Returns

- `class BetaMessageTokensCount`

  - `context_management: BetaCountTokensContextManagementResponse | nil`

    Information about context management applied to the message.

    - `original_input_tokens: Integer`

      The original token count before context management was applied

  - `input_tokens: Integer`

    The total number of tokens across the provided list of messages, system prompt, and tools.

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=ruby).

- `AvailableToolsLimitExceededError` (HTTP status 400, error code `available_tools_limit_exceeded`)

  The tools available after a message exceed a limit on their number or their size.

- `ClaudeCodeKeyCreatorNotMemberError` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `CompactionBlockAmbiguousError` (HTTP status 400, error code `compaction_block_ambiguous`)

  `messages` holds more than one `compaction` block with content. Send only the block the conversation returned last.

- `CompactionBlockMisplacedError` (HTTP status 400, error code `compaction_block_misplaced`)

  The `compaction` block is not the first block of the conversation, or is in a `system` message.

- `CompactionContentMismatchError` (HTTP status 400, error code `compaction_content_mismatch`)

  The `compaction` block's `content` differs from the text its `signature` recorded.

- `CompactionNothingToSummarizeError` (HTTP status 400, error code `compaction_nothing_to_summarize`)

  `messages` holds no `user` or `assistant` content to summarize or adopt.

- `CompactionSignatureInvalidError` (HTTP status 400, error code `compaction_signature_invalid`)

  The `compaction` block's `signature` does not verify.

- `CompactionToolChangesMismatchError` (HTTP status 400, error code `compaction_tool_changes_mismatch`)

  The `compaction` block's `tool_changes` differs from what was returned with the block.

- `DocumentTextLimitExceededError` (HTTP status 400, error code `document_text_limit_exceeded`)

  The request's PDFs hold too much text, or its cited documents and web search results could be split into too many sentences. Send less text.

- `BetaMCPServerNameInvalidError` (HTTP status 400, error code `mcp_server_name_invalid`)

  The model does not accept the name of an MCP server that the request names, in `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the request names it, then retry.

- `MediaProcessingFailedError` (HTTP status 400, error code `media_processing_failed`)

  The content of one or more images or documents in the request is corrupt, is not the kind of file that the block takes, or cannot be rendered. Replace or remove each block in `paths`, then retry. Token counting stops at the first PDF that fails, and then lists only that block.

- `OrganizationOnHoldError` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

- `OrganizationURLFetchDisabledError` (HTTP status 400, error code `organization_url_fetch_disabled`)

  Anthropic has turned off URL image and document sources, the `web_fetch` tool and `mcp_servers` for the organization, so the request cannot use them.

- `RequestBodyEncodingInvalidError` (HTTP status 400, error code `request_body_encoding_invalid`)

  The request body is not valid for its `Content-Encoding`.

- `RequestBodyEncodingUnsupportedError` (HTTP status 400, error code `request_body_encoding_unsupported`)

  The request's `Content-Encoding` is not supported.

- `RequestJSONValuesLimitExceededError` (HTTP status 400, error code `request_json_values_limit_exceeded`)

  The request body holds more JSON values than the limit. Each string, number, boolean, null, array and object counts, at any depth; object keys do not. Send a request with fewer values.

- `BetaResumptionRequestChangedError` (HTTP status 400, error code `resumption_request_changed`)

  The request differs from the paused request in a field that it must keep, or the blocks you appended are not the complete blocks returned before the pause. The message names the first field that differs. Send the same value, or the complete blocks.

- `BetaResumptionTokenInvalidError` (HTTP status 400, error code `resumption_token_invalid`)

  `resumption.token` is malformed or was not issued by Anthropic. Send the token from the paused response, unchanged.

- `BetaResumptionTokenRequiredError` (HTTP status 400, error code `resumption_token_required`)

  With `resumption` enabled, only a token can continue this response. Send the token from the paused response. If it has no token, start a new turn or disable `resumption`.

- `BetaResumptionTokenUnusableError` (HTTP status 400, error code `resumption_token_unusable`)

  The request could not continue from `resumption.token`. To start a new turn, remove the token and the blocks you appended, or on a Thread, create a new Thread.

- `ToolNameConflictError` (HTTP status 400, error code `tool_name_conflict`)

  A tool made available in `messages` takes a name that an available tool of another kind, or of another MCP server, already holds.

- `ToolReferenceUnresolvedError` (HTTP status 400, error code `tool_reference_unresolved`)

  A tool change or MCP tool listing references a tool or MCP server that is not defined at that position in the conversation.

- `BetaOrganizationMCPServersDisabledError` (HTTP status 403, error code `organization_mcp_servers_disabled`)

  An admin of the organization has turned off MCP servers in the Console, so the request cannot use `mcp_servers`.

- `OrganizationMediaURLsDisabledError` (HTTP status 403, error code `organization_media_urls_disabled`)

  An admin of the organization has turned off URL sources in the Console, so the request cannot give an image or document by URL.

- `RequestBodyTooLargeAfterDecodingError` (HTTP status 413, error code `request_body_too_large_after_decoding`)

  The compressed request body exceeds the request size limit once decoded.

- `EnforcedSpendLimitReachedError` (HTTP status 429, error code `enforced_spend_limit_reached`)

  The organization has crossed the monthly API usage threshold of its API tier.

- `CompactionUnavailableError` (HTTP status 529, error code `compaction_unavailable`)

  The compaction could not be completed for a transient server reason. Retry the request.

- `BetaResumptionTokenCheckUnavailableError` (HTTP status 529, error code `resumption_token_check_unavailable`)

  The server cannot check `resumption.token`, for a temporary reason. The token stays usable. Send the same request again.

## Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_message_tokens_count = anthropic.beta.messages.count_tokens(
  messages: [{content: "Hello, world", role: :user}],
  model: Anthropic::Model::CLAUDE_OPUS_5_5
)

puts(beta_message_tokens_count)
```

### Response (200)

```json
{
  "context_management": {
    "original_input_tokens": 0
  },
  "input_tokens": 2095
}
```

## Example (Amazon Bedrock)

```ruby
require "anthropic"

anthropic = Anthropic::BedrockMantleClient.new

beta_message_tokens_count = anthropic.beta.messages.count_tokens(
  messages: [{content: "Hello, world", role: :user}],
  model: :"anthropic.claude-opus-5-5"
)

puts(beta_message_tokens_count)
```

## Example (Claude Platform on AWS)

```ruby
require "anthropic"

anthropic = Anthropic::AWSClient.new

beta_message_tokens_count = anthropic.beta.messages.count_tokens(
  messages: [{content: "Hello, world", role: :user}],
  model: Anthropic::Model::CLAUDE_OPUS_5_5
)

puts(beta_message_tokens_count)
```

## Example (Google Cloud, Anthropic managed)

```ruby
require "anthropic"

anthropic = Anthropic::GoogleCloudClient.new

beta_message_tokens_count = anthropic.beta.messages.count_tokens(
  messages: [{content: "Hello, world", role: :user}],
  model: Anthropic::Model::CLAUDE_OPUS_5_5
)

puts(beta_message_tokens_count)
```

## Example (Microsoft Foundry)

```ruby
require "anthropic"

anthropic = Anthropic::FoundryClient.new

beta_message_tokens_count = anthropic.beta.messages.count_tokens(
  messages: [{content: "Hello, world", role: :user}],
  model: Anthropic::Model::CLAUDE_OPUS_5_5
)

puts(beta_message_tokens_count)
```

## Example (Google Cloud, Google managed)

```ruby
require "anthropic"

anthropic = Anthropic::VertexClient.new(region: "global")

beta_message_tokens_count = anthropic.beta.messages.count_tokens(
  messages: [{content: "Hello, world", role: :user}],
  model: Anthropic::Model::CLAUDE_OPUS_5_5
)

puts(beta_message_tokens_count)
```
