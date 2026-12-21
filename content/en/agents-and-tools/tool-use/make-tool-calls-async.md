---
title: Make tool calls async
url: https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async
description: Declare the wait tool, answer a slow tool call with a running result, and send the tool's result when it's ready.
---

One of your tools takes 5 minutes, and your agent goes silent each time Claude calls it. With [async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools), your application answers a slow tool call right away and sends the tool’s result when it’s ready. Use them for custom tools that take minutes. This page gives the changes that every tool loop needs. To send progress updates or end a call early, see [Manage async tool calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls).

[How async tools work](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#how-async-tools-work) shows how a call runs and what your application does meanwhile. It also defines [the terms that this page uses](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#terms). Some features have limits with async tools or aren’t available: see [Async tools with other features](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features).

## Before you begin

You need a model that [supports async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#availability-feature-support) and a tool loop of your own. To send requests with the SDK or the CLI, use the [latest version](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions).

## Declare the wait tool

The wait tool gives Claude a way to wait for a result. Without it, Claude could only check on the work again and again or end its turn with nothing to say.

Add the wait tool to `tools` on the first request of the conversation and keep it on every later request that sends `tools`:

```json
{ "type": "wait_20261101", "name": "wait", "max_wait_seconds": 600 }
```

The API tells Claude the value of `max_wait_seconds` and doesn’t enforce it, so your application applies the limit. [The wait tool’s fields](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#the-wait-tools-fields) describes each field.

A request whose `messages` contain a running result or a late result must have an entry for the wait tool. This applies even after every call has ended. Adding the entry later changes `tools`, which affects [prompt caching](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#prompt-caching) and [preserved thinking](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#preserved-thinking).

With the wait tool in `tools`, Claude can call `wait` in any response even when no call is running. Your application has to [answer wait calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-wait-call). The wait tool counts as one of the request’s tools. So where [forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use) is allowed, a `tool_choice` of `any` can pick it, and one of `tool` can name it.

A custom tool named `wait` doesn’t count as the wait tool, and `tools` can’t have both. Give such a tool another name.

## Answer a call with a running result

While a call runs, Claude can call a risky tool, such as a deploy or a payment, before an approval or a check has passed. [Enforce any such approval or check in your own code](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-async-tool-output-safely#enforce-risky-steps-in-your-own-code).

To make a call async, send a running result as its first result:

```json
{
  "type": "tool_result",
  "tool_use_id": "toolu_01",
  "content": "Started job 12. The tests are still running.",
  "status": "running"
}
```

As usual, answer the response’s other calls in the same message. Only a call to a custom tool can be async: see [Which calls can be async](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#which-calls-can-be-async). For what else `status` can be, see [The values of `status`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#the-values-of-status).

In a running result’s `content`, say that the work is still running. Include what identifies the work, such as a job ID. Claude needs that ID if another of your tools accepts one. For example, a tool might use it to cancel the work. With several calls running at once, repeat the ID in each late result. That can help Claude tell which call the output belongs to.

Keep a call’s first running result short because content that reads like a final outcome can lead Claude to treat the call as finished. Send the work’s output in [late results](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#send-a-late-result). Leave [text from sources outside your control](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-async-tool-output-safely#treat-tool-output-as-untrusted) out of that first result.

Nothing in a tool’s definition marks it as async, so you choose for each call whether to answer it this way. For example:

* Answer every call of a slow tool with a running result.
* Answer with a running result only if the tool hasn’t finished after a few seconds.
* Let Claude choose through a tool input of your own, such as `run_in_background`.

## Answer a wait call

Claude calls the wait tool like any tool that your application runs. The response has a `stop_reason` of `tool_use` and a `tool_use` block:

```json
{ "type": "tool_use", "id": "toolu_02", "name": "wait", "input": { "timeout_seconds": 120 } }
```

`timeout_seconds` is optional. Claude sets it to limit this one wait, and the API doesn’t act on it.

You can hold a wait call, which means leaving it unanswered for a while. First, decide whether to hold it:

* If no call is running, don’t hold it: no result can arrive.
* If the response also calls another tool, don’t hold it. One message answers every call of a response, so holding would delay that tool’s first result. That includes a server tool call or an MCP connector call with no result: see [With server tools in the request](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#with-server-tools-in-the-request).
* Otherwise, hold it until a running call has a result to send, the user sends a message, or the time limit passes, whichever comes first.

The time limit is the smaller of `timeout_seconds` and `max_wait_seconds`. With neither set, there’s no limit, so consider one of your own. The limit covers one wait, and Claude can call `wait` again. To give up on a call that never finishes, [end the call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#end-a-call-early). A wait that outlasts the cache’s lifetime loses the cache: see [what affects the cache](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#prompt-caching).

Then, answer the wait call with an ordinary `tool_result` block in the next `user` message and put the late results in the same message. The answer can’t be a running result.

Anthropic recommends this wording for the answer, which tells Claude how the wait ended. The API doesn’t check it.

| The message with the answer | `content` |
| ----- | ----- |
| Has a late result, running or final | `A result arrived.` |
| Has none, and leaves a call running | `No news. The wait ended after {seconds} seconds.` |
| Has none, and leaves no call running | `No call is running.` |

`{seconds}` is the number of whole seconds that you held the wait call. If you didn’t hold it, that’s `0`.

If the user sends a message while you hold a wait call, stop holding it. Answer it and put the user’s own text last in the same message, after any late results. If a call stays running, Anthropic recommends that you add a space and then this text to the end of the answer’s `content`:

```text wrap
If a message from the user follows that you have not answered and it needs a tool call, make that call now. Otherwise write your reply in a response with no call, even if you can only say that the work is still running. Do not call wait in that response.
```

The user’s message can also arrive while Claude is calling other tools. With no wait call to answer, this text has no place to go, and Claude’s reply often doesn’t reach you. If the message can wait, keep it until Claude calls only `wait` or ends its turn.

Claude’s text before a `wait` call doesn’t always reach you as a `text` block: see [Show Claude’s text to the user](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#show-claudes-text-to-the-user).

## Send a late result

To send a late result, add a `tool_result` block with the `tool_use_id` of the earlier call to your next `user` message. The following message answers the wait call and then sends the late result. A final result doesn’t need a `status`, so this one has none:

```json
{
  "role": "user",
  "content": [
    { "type": "tool_result", "tool_use_id": "toolu_02", "content": "A result arrived." },
    {
      "type": "tool_result",
      "tool_use_id": "toolu_01",
      "content": "227 passed, 1 failed: test_login"
    }
  ]
}
```

Follow these rules when you send a late result:

* **Wait for a response from Claude.** Two results for one call need a response from Claude between them. If a result is ready while a request is in flight, send it in the message after the response to that request. The API merges consecutive `user` messages, so a second `user` message doesn’t separate two results.
* **Send one result for each call in a message.** If a call has several late outputs to send, join them into one block with the `status` of the newest. To join text, put a line break between the outputs. Don’t join a late output to the call’s first running result: see [After a response that you leave out](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#after-a-response-that-you-leave-out).
* **Use the same `content` as any tool result.** A running result or a late result follows the [rules for any `tool_result` block](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-tool-calls#handling-results-from-client-tools). One rule differs: a running result or a late result can’t contain [`tool_reference` blocks](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool#custom-tool-search-implementation). Send those blocks in one final result as the call’s first result, once the tool has finished.
* **Put results before any text.** As in every `user` message, `tool_result` blocks come first. Among themselves, they can be in any order.
* **Send nothing after the final result.** Drop any output that arrives later.
* **Keep the call in `messages`.** Keep the call and all its results while the call is running. After the call has ended, keep the call and its first result for as long as `messages` contain a later result of that call.
* **Keep the tool defined.** Keep the tool’s definition in every later request of the conversation even after the call has ended. Otherwise, the request returns a 400 error. To stop Claude from calling the tool, see [Mid-conversation tool changes](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#mid-conversation-tool-changes).

What else goes in the message with the late result depends on Claude’s last response:

* After a response with tool calls, the late result goes in the message that answers them.
* After a response that ended the turn, the late result can be the whole message unless [the response was empty](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#if-the-response-is-empty).
* After a response with a server tool call or an MCP connector call that has no result yet, see [With server tools in the request](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#with-server-tools-in-the-request).

A late result is tool output even when it repeats the job ID, so [handle late results as untrusted](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-async-tool-output-safely#treat-tool-output-as-untrusted).

## Continue after Claude ends its turn

Claude can end its turn while a call is running. For example, it can do so to report on one call while another runs or to answer the user. Ending its turn is a normal part of the conversation, not the end of the work. The response has a `stop_reason` of `end_turn` and no tool call. A loop that stops there never sends the call’s result, so keep going until no call is running:

1. Wait until one of the running calls has a result to send. There’s no wait call to answer here.
2. Send a `user` message with the late results. Claude’s response can call tools or end the turn again. [Don’t count that message as the user’s approval](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-async-tool-output-safely#check-what-arrives-in-user-messages) of a risky call.

Set your own limit on how long to wait. Make it longer than your slowest tool takes. When it passes, [end the calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#end-a-call-early).

In rare cases, Claude calls the same tool again and doesn’t use the late result. If a second run would cost money or change something, make a repeat call safe. For example, return the job that’s already running or its stored result, and don’t start the work again.

If the user sends a message while you wait, what you send depends on the results:

* If no result is ready, send the user’s message as usual. The call stays running.
* If a result is ready, put it before the user’s text in the same message.

On Claude Haiku 5.5, send a ready result in a request of its own, and send the user’s text after Claude’s response. This model disregards a late result more often when the user’s text is in the same message.

[Build an async tool loop](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-loop) has a complete program and a table of what the loop does after each kind of response. [Async tool errors](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors) lists the errors.

### If the response is empty

The response that ended the turn can be empty: its `content` has no blocks. A loop that stores every response needs a check for this. Leave an empty response out of `messages`. When a result is ready, follow [After a response that you leave out](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#after-a-response-that-you-leave-out).

The API accepts an empty response in `messages` with the late result after it, but Claude might then call `wait` and not report the result.

## Text that the API adds

The API adds short text of its own to running results and late results. This text counts toward input tokens. In a late result, the API adds one or two tokens for each line of your output. With the wait tool in `tools`, it might also add a short paragraph to the system prompt. That paragraph doesn’t count toward input tokens, but it uses some of the context window. You don’t write or parse any of this text.

The text that the API adds to results gives each async call a short reference. Only Claude uses the reference: it isn’t the call’s `id`, and you don’t send or parse it. It can still appear in Claude’s responses or thinking. Anyone who can read them, such as your users, can see it. It doesn’t prove that a result is real.

## Technical details and rules

### The wait tool’s fields

The wait tool’s entry has these fields:

| Field | Description |
| ----- | ----- |
| `type` | Always `wait_20261101`. |
| `name` | Always `wait`. |
| `max_wait_seconds` | Optional. The longest that one wait can last, as an integer number of seconds from `1` to `86400`. |
| `cache_control` | Optional, as on any tool. |

### The values of `status`

`status` can have one of three values:

| Value | Meaning |
| ----- | ----- |
| `running` | The call is still running and accepts more results. |
| `completed` | The call has ended. A block with neither `status` nor `is_error` means the same. |
| `failed` | The call has ended with an error. It means the same as `is_error: true`. |

Whatever their values, a block can’t have both `status` and `is_error`. As with `is_error: true`, the `content` of a `failed` result must be text and can’t be empty.

Whatever its `content` says, a first result with no `status` is a final result, so the call accepts no late results. The first result of any tool that your application runs can carry `completed` or `failed`, and such a call doesn’t need the wait tool.

### Which calls can be async

A call can be async only if its tool is a custom tool that the request defines. These calls can’t be async:

* A call to a [server tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools) or to a tool of the [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector)
* A call to an [Anthropic-schema client tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/how-tool-use-works#anthropic-schema-tools-client-executed), such as the bash, text editor, memory, or computer use tool
* A call to the wait tool
* A call that Claude’s code made ([programmatic tool calling](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling))
* A call whose tool the request no longer defines (see “Keep the tool defined” in [Send a late result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#send-a-late-result))
* A call whose result has [`tool_reference` blocks](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool#custom-tool-search-implementation)

If your agent runs slow commands through an Anthropic-schema client tool, such as the bash tool, give it a custom tool for them.

### The whole conversation in one request

In this example, a coding agent has a `run_tests` tool that takes 4 minutes. The conversation needs three requests:

| Request | What your application adds to `messages` | How Claude responds |
| ----- | ----- | ----- |
| 1 | The user’s task | Calls `run_tests` |
| 2 | Right away, a result for `run_tests` with `status: "running"` | Says that the tests are running and then calls `wait` |
| 3 | When the tests finish 4 minutes later, a result for `wait` and a second result for `run_tests` that has the outcome | Reports which test failed |

Between requests 2 and 3, your application leaves the `wait` call unanswered until the tests finish.

The following request is request 3 and contains the whole conversation. Your loop builds this history one request at a time as in [Build an async tool loop](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-loop).

<CodeGroup>
  <CodeGroupItem>
    This request sends the access token from your [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli). A workload, such as a CI job, uses a token from [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead. If you have a Developer API key, [send the key in place of the token](https://platform.claude.com/docs/en/manage-claude/api-keys#run-the-docs-samples-with-a-key). [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication) lists other credentials.

    ```bash cURL
    curl https://api.anthropic.com/v1/messages \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -H "content-type: application/json" \
      -d '{
        "model": "claude-opus-5-6",
        "max_tokens": 1024,
        "tools": [
          {
            "name": "run_tests",
            "description": "Run the test suite of one package. A run takes minutes.",
            "input_schema": {
              "type": "object",
              "properties": {"package": {"type": "string"}},
              "required": ["package"]
            }
          },
          {"type": "wait_20261101", "name": "wait"}
        ],
        "messages": [
          {"role": "user", "content": "Run the tests of the api package and tell me what failed."},
          {"role": "assistant", "content": [
            {"type": "tool_use", "id": "toolu_01", "name": "run_tests", "input": {"package": "api"}}
          ]},
          {"role": "user", "content": [
            {
              "type": "tool_result",
              "tool_use_id": "toolu_01",
              "content": "Started job 12. The tests are still running.",
              "status": "running"
            }
          ]},
          {"role": "assistant", "content": [
            {"type": "text", "text": "The tests are running."},
            {"type": "tool_use", "id": "toolu_02", "name": "wait", "input": {}}
          ]},
          {"role": "user", "content": [
            {"type": "tool_result", "tool_use_id": "toolu_02", "content": "A result arrived."},
            {
              "type": "tool_result",
              "tool_use_id": "toolu_01",
              "content": "227 passed, 1 failed: test_login"
            }
          ]}
        ]
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant messages create <<'YAML'
  model: claude-opus-5-6
  max_tokens: 1024
  tools:
    - name: run_tests
      description: Run the test suite of one package. A run takes minutes.
      input_schema:
        type: object
        properties:
          package:
            type: string
        required:
          - package
    - type: wait_20261101
      name: wait
  messages:
    - role: user
      content: Run the tests of the api package and tell me what failed.
    - role: assistant
      content:
        - type: tool_use
          id: toolu_01
          name: run_tests
          input:
            package: api
    - role: user
      content:
        - type: tool_result
          tool_use_id: toolu_01
          content: Started job 12. The tests are still running.
          status: running
    - role: assistant
      content:
        - type: text
          text: The tests are running.
        - type: tool_use
          id: toolu_02
          name: wait
          input: {}
    - role: user
      content:
        - type: tool_result
          tool_use_id: toolu_02
          content: A result arrived.
        - type: tool_result
          tool_use_id: toolu_01
          content: "227 passed, 1 failed: test_login"
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  response = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      tools=[
          {
              "name": "run_tests",
              "description": "Run the test suite of one package. A run takes minutes.",
              "input_schema": {
                  "type": "object",
                  "properties": {"package": {"type": "string"}},
                  "required": ["package"],
              },
          },
          {"type": "wait_20261101", "name": "wait"},
      ],
      messages=[
          {
              "role": "user",
              "content": "Run the tests of the api package and tell me what failed.",
          },
          {
              "role": "assistant",
              "content": [
                  {
                      "type": "tool_use",
                      "id": "toolu_01",
                      "name": "run_tests",
                      "input": {"package": "api"},
                  }
              ],
          },
          # The first result, sent at once: the call is running
          {
              "role": "user",
              "content": [
                  {
                      "type": "tool_result",
                      "tool_use_id": "toolu_01",
                      "content": "Started job 12. The tests are still running.",
                      "status": "running",
                  }
              ],
          },
          {
              "role": "assistant",
              "content": [
                  {"type": "text", "text": "The tests are running."},
                  {"type": "tool_use", "id": "toolu_02", "name": "wait", "input": {}},
              ],
          },
          # Sent when the tests finished: the answer to wait and the late result
          {
              "role": "user",
              "content": [
                  {
                      "type": "tool_result",
                      "tool_use_id": "toolu_02",
                      "content": "A result arrived.",
                  },
                  {
                      "type": "tool_result",
                      "tool_use_id": "toolu_01",
                      "content": "227 passed, 1 failed: test_login",
                  },
              ],
          },
      ],
  )

  for block in response.content:
      if block.type == "text":
          print(block.text)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const response = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    tools: [
      {
        name: "run_tests",
        description: "Run the test suite of one package. A run takes minutes.",
        input_schema: {
          type: "object",
          properties: { package: { type: "string" } },
          required: ["package"]
        }
      },
      { type: "wait_20261101", name: "wait" }
    ],
    messages: [
      { role: "user", content: "Run the tests of the api package and tell me what failed." },
      {
        role: "assistant",
        content: [
          { type: "tool_use", id: "toolu_01", name: "run_tests", input: { package: "api" } }
        ]
      },
      // The first result, sent at once: the call is running
      {
        role: "user",
        content: [
          {
            type: "tool_result",
            tool_use_id: "toolu_01",
            content: "Started job 12. The tests are still running.",
            status: "running"
          }
        ]
      },
      {
        role: "assistant",
        content: [
          { type: "text", text: "The tests are running." },
          { type: "tool_use", id: "toolu_02", name: "wait", input: {} }
        ]
      },
      // Sent when the tests finished: the answer to wait and the late result
      {
        role: "user",
        content: [
          { type: "tool_result", tool_use_id: "toolu_02", content: "A result arrived." },
          {
            type: "tool_result",
            tool_use_id: "toolu_01",
            content: "227 passed, 1 failed: test_login"
          }
        ]
      }
    ]
  });

  for (const block of response.content) {
    if (block.type === "text") {
      console.log(block.text);
    }
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var response = await client.Messages.Create(
      new MessageCreateParams
      {
          Model = Model.ClaudeOpus5_6,
          MaxTokens = 1024,
          Tools =
          [
              new Tool
              {
                  Name = "run_tests",
                  Description = "Run the test suite of one package. A run takes minutes.",
                  InputSchema = new()
                  {
                      Properties = new Dictionary<string, JsonElement>
                      {
                          ["package"] = JsonSerializer.SerializeToElement(new { type = "string" }),
                      },
                      Required = ["package"],
                  },
              },
              new WaitTool20261101(),
          ],
          Messages =
          [
              new UserMessageParam
              {
                  Content = "Run the tests of the api package and tell me what failed.",
              },
              new AssistantMessageParam
              {
                  Content = new List<ContentBlockParam>
                  {
                      new ToolUseBlockParam
                      {
                          ID = "toolu_01",
                          Name = "run_tests",
                          Input = new Dictionary<string, JsonElement>
                          {
                              ["package"] = JsonSerializer.SerializeToElement("api"),
                          },
                      },
                  },
              },
              // The first result, sent at once: the call is running
              new UserMessageParam
              {
                  Content = new List<ContentBlockParam>
                  {
                      new ToolResultBlockParam("toolu_01")
                      {
                          Content = "Started job 12. The tests are still running.",
                          Status = ToolResultBlockParamStatus.Running,
                      },
                  },
              },
              new AssistantMessageParam
              {
                  Content = new List<ContentBlockParam>
                  {
                      new TextBlockParam("The tests are running."),
                      new ToolUseBlockParam
                      {
                          ID = "toolu_02",
                          Name = "wait",
                          Input = new Dictionary<string, JsonElement>(),
                      },
                  },
              },
              // Sent when the tests finished: the answer to wait and the late result
              new UserMessageParam
              {
                  Content = new List<ContentBlockParam>
                  {
                      new ToolResultBlockParam("toolu_02") { Content = "A result arrived." },
                      new ToolResultBlockParam("toolu_01")
                      {
                          Content = "227 passed, 1 failed: test_login",
                      },
                  },
              },
          ],
      }
  );

  foreach (var block in response.Content)
  {
      if (block.TryPickText(out var textBlock))
      {
          Console.WriteLine(textBlock.Text);
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  response, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 1024,
  	Tools: []anthropic.ToolUnionParam{
  		{OfTool: &anthropic.ToolParam{
  			Name:        "run_tests",
  			Description: anthropic.String("Run the test suite of one package. A run takes minutes."),
  			InputSchema: anthropic.ToolInputSchemaParam{
  				Properties: map[string]any{"package": map[string]any{"type": "string"}},
  				Required:   []string{"package"},
  			},
  		}},
  		{OfWaitTool20261101: &anthropic.WaitTool20261101Param{}},
  	},
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(
  			anthropic.NewTextBlock("Run the tests of the api package and tell me what failed."),
  		),
  		anthropic.NewAssistantMessage(
  			anthropic.NewToolUseBlock("toolu_01", map[string]any{"package": "api"}, "run_tests"),
  		),
  		// The first result, sent at once: the call is running
  		anthropic.NewUserMessage(
  			anthropic.ContentBlockParamUnion{OfToolResult: &anthropic.ToolResultBlockParam{
  				ToolUseID: "toolu_01",
  				Content: []anthropic.ToolResultBlockParamContentUnion{
  					{OfText: &anthropic.TextBlockParam{Text: "Started job 12. The tests are still running."}},
  				},
  				Status: anthropic.ToolResultBlockParamStatusRunning,
  			}},
  		),
  		anthropic.NewAssistantMessage(
  			anthropic.NewTextBlock("The tests are running."),
  			anthropic.NewToolUseBlock("toolu_02", map[string]any{}, "wait"),
  		),
  		// Sent when the tests finished: the answer to wait and the late result
  		anthropic.NewUserMessage(
  			anthropic.ContentBlockParamUnion{OfToolResult: &anthropic.ToolResultBlockParam{
  				ToolUseID: "toolu_02",
  				Content: []anthropic.ToolResultBlockParamContentUnion{
  					{OfText: &anthropic.TextBlockParam{Text: "A result arrived."}},
  				},
  			}},
  			anthropic.ContentBlockParamUnion{OfToolResult: &anthropic.ToolResultBlockParam{
  				ToolUseID: "toolu_01",
  				Content: []anthropic.ToolResultBlockParamContentUnion{
  					{OfText: &anthropic.TextBlockParam{Text: "227 passed, 1 failed: test_login"}},
  				},
  			}},
  		),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }

  for _, block := range response.Content {
  	if textBlock, ok := block.AsAny().(anthropic.TextBlock); ok {
  		fmt.Println(textBlock.Text)
  	}
  }
  ```

  ```java Java
  import com.anthropic.models.messages.ContentBlockParam;
  // ...
  import com.anthropic.models.messages.Tool;
  import com.anthropic.models.messages.ToolResultBlockParam;
  import com.anthropic.models.messages.ToolUseBlockParam;
  import com.anthropic.models.messages.WaitTool20261101;
  // ...

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      Message response = client.messages().create(MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_6)
          .maxTokens(1024)
          .addTool(Tool.builder()
              .name("run_tests")
              .description("Run the test suite of one package. A run takes minutes.")
              .inputSchema(Tool.InputSchema.builder()
                  .properties(Tool.InputSchema.Properties.builder()
                      .putAdditionalProperty("package", JsonValue.from(Map.of("type", "string")))
                      .build())
                  .addRequired("package")
                  .build())
              .build())
          .addTool(WaitTool20261101.builder().build())
          .addUserMessage("Run the tests of the api package and tell me what failed.")
          .addAssistantMessageOfContentBlockParams(List.of(
              ContentBlockParam.ofToolUse(ToolUseBlockParam.builder()
                  .id("toolu_01")
                  .name("run_tests")
                  .input(ToolUseBlockParam.Input.builder()
                      .putAdditionalProperty("package", JsonValue.from("api"))
                      .build())
                  .build())))
          // The first result, sent at once: the call is running
          .addUserMessageOfContentBlockParams(List.of(
              ContentBlockParam.ofToolResult(ToolResultBlockParam.builder()
                  .toolUseId("toolu_01")
                  .content("Started job 12. The tests are still running.")
                  .status(ToolResultBlockParam.Status.RUNNING)
                  .build())))
          .addAssistantMessageOfContentBlockParams(List.of(
              ContentBlockParam.ofText("The tests are running."),
              ContentBlockParam.ofToolUse(ToolUseBlockParam.builder()
                  .id("toolu_02")
                  .name("wait")
                  .input(ToolUseBlockParam.Input.builder().build())
                  .build())))
          // Sent when the tests finished: the answer to wait and the late result
          .addUserMessageOfContentBlockParams(List.of(
              ContentBlockParam.ofToolResult(ToolResultBlockParam.builder()
                  .toolUseId("toolu_02")
                  .content("A result arrived.")
                  .build()),
              ContentBlockParam.ofToolResult(ToolResultBlockParam.builder()
                  .toolUseId("toolu_01")
                  .content("227 passed, 1 failed: test_login")
                  .build())))
          .build());

      response.content().stream()
          .flatMap(block -> block.text().stream())
          .forEach(textBlock -> IO.println(textBlock.text()));
  }
  ```

  ```php PHP
  use Anthropic\Messages\Model;
  use Anthropic\Messages\TextBlock;
  use Anthropic\Messages\TextBlockParam;
  use Anthropic\Messages\Tool;
  use Anthropic\Messages\ToolResultBlockParam;
  use Anthropic\Messages\ToolResultBlockParam\Status;
  use Anthropic\Messages\ToolUseBlockParam;
  use Anthropic\Messages\WaitTool20261101;

  $client = new Client();

  $response = $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 1024,
      tools: [
          Tool::with(
              name: 'run_tests',
              description: 'Run the test suite of one package. A run takes minutes.',
              inputSchema: [
                  'type' => 'object',
                  'properties' => ['package' => ['type' => 'string']],
                  'required' => ['package'],
              ],
          ),
          WaitTool20261101::with(),
      ],
      messages: [
          ['role' => 'user', 'content' => 'Run the tests of the api package and tell me what failed.'],
          [
              'role' => 'assistant',
              'content' => [
                  ToolUseBlockParam::with(id: 'toolu_01', name: 'run_tests', input: ['package' => 'api']),
              ],
          ],
          // The first result, sent at once: the call is running
          [
              'role' => 'user',
              'content' => [
                  ToolResultBlockParam::with(
                      toolUseID: 'toolu_01',
                      content: 'Started job 12. The tests are still running.',
                      status: Status::RUNNING,
                  ),
              ],
          ],
          [
              'role' => 'assistant',
              'content' => [
                  TextBlockParam::with(text: 'The tests are running.'),
                  ToolUseBlockParam::with(id: 'toolu_02', name: 'wait', input: []),
              ],
          ],
          // Sent when the tests finished: the answer to wait and the late result
          [
              'role' => 'user',
              'content' => [
                  ToolResultBlockParam::with(toolUseID: 'toolu_02', content: 'A result arrived.'),
                  ToolResultBlockParam::with(toolUseID: 'toolu_01', content: '227 passed, 1 failed: test_login'),
              ],
          ],
      ],
  );

  foreach ($response->content as $block) {
      if ($block instanceof TextBlock) {
          echo $block->text, PHP_EOL;
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  response = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    tools: [
      {
        name: "run_tests",
        description: "Run the test suite of one package. A run takes minutes.",
        input_schema: {
          type: "object",
          properties: {package: {type: "string"}},
          required: ["package"]
        }
      },
      {type: "wait_20261101", name: "wait"}
    ],
    messages: [
      {role: "user", content: "Run the tests of the api package and tell me what failed."},
      {
        role: "assistant",
        content: [
          {type: "tool_use", id: "toolu_01", name: "run_tests", input: {package: "api"}}
        ]
      },
      # The first result, sent at once: the call is running
      {
        role: "user",
        content: [
          {
            type: "tool_result",
            tool_use_id: "toolu_01",
            content: "Started job 12. The tests are still running.",
            status: "running"
          }
        ]
      },
      {
        role: "assistant",
        content: [
          {type: "text", text: "The tests are running."},
          {type: "tool_use", id: "toolu_02", name: "wait", input: {}}
        ]
      },
      # Sent when the tests finished: the answer to wait and the late result
      {
        role: "user",
        content: [
          {type: "tool_result", tool_use_id: "toolu_02", content: "A result arrived."},
          {
            type: "tool_result",
            tool_use_id: "toolu_01",
            content: "227 passed, 1 failed: test_login"
          }
        ]
      }
    ]
  )

  response.content.each do |block|
    puts block.text if block.is_a?(Anthropic::Models::TextBlock)
  end
  ```

  ```rust Rust
  // cargo add anthropic schemars --features anthropic/schemars
  #[derive(JsonSchema)]
  struct RunTests {
      package: String,
  }

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let run_tests = Tool::for_type::<RunTests>("run_tests")
          .description("Run the test suite of one package. A run takes minutes.");
      let tools: [ToolUnion; 2] = [run_tests.into(), WaitTool20261101::new().into()];

      let run_tests_call = ToolUseBlockParam::builder()
          .id("toolu_01")
          .name("run_tests")
          .input(json!({ "package": "api" }))
          .build();
      // The first result, sent at once: the call is running
      let first_result = ToolResultBlockParam::new("toolu_01")
          .content("Started job 12. The tests are still running.")
          .status(ToolResultBlockParamStatus::Running);
      let wait_call = ToolUseBlockParam::builder()
          .id("toolu_02")
          .name("wait")
          .input(json!({}))
          .build();
      let wait_turn: [ContentBlockParam; 2] = [
          TextBlockParam::new("The tests are running.").into(),
          wait_call.into(),
      ];
      // Sent when the tests finished: the answer to wait and the late result
      let late_results = [
          ToolResultBlockParam::new("toolu_02").content("A result arrived."),
          ToolResultBlockParam::new("toolu_01").content("227 passed, 1 failed: test_login"),
      ];

      let messages = [
          MessageParam::user("Run the tests of the api package and tell me what failed."),
          MessageParam::assistant([run_tests_call]),
          MessageParam::user([first_result]),
          MessageParam::assistant(wait_turn),
          MessageParam::user(late_results),
      ];
      let params = MessageCreateParams::builder()
          .model(Model::ClaudeOpus5_6)
          .max_tokens(1024)
          .messages(messages)
          .tools(tools)
          .build();
      let response = client.messages().create(params).await?;

      println!("{}", response.text());
      Ok(())
  }
  ```
</CodeGroup>

Claude’s response reports which test failed.

## Next steps

<CardGroup cols={3}>
  <Card title="Troubleshooting tool use" icon="wrench" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/troubleshooting-tool-use">
    Fix tool-use errors that aren’t specific to async tools.
  </Card>

  <Card title="Parallel tool use" icon="grid" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/parallel-tool-use">
    Handle responses in which Claude calls several tools, some of which can be async.
  </Card>

  <Card title="Manage tool context" icon="hammer" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-tool-context">
    Choose how to keep tools from filling the context window in a long conversation.
  </Card>
</CardGroup>
