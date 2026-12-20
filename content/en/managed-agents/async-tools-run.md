---
title: Run a session with async tools
url: https://platform.claude.com/docs/en/managed-agents/async-tools-run
description: Turn on async tools when you create a session, and answer each tool call when its event arrives.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

Suppose your agent goes quiet for minutes each time it calls a slow tool. Your users can’t ask it anything until the tool returns.

With [async tools](https://platform.claude.com/docs/en/managed-agents/async-tools), the agent can keep working and respond to your messages while its tool calls run. It makes those calls from short scripts that it writes. Turn async tools on when you create a session, and then answer each tool call when its event arrives.

## Before you begin

To use async tools, you need the following:

* A [configured agent](https://platform.claude.com/docs/en/managed-agents/agent-setup) whose model [supports async tools](https://platform.claude.com/docs/en/managed-agents/async-tools#availability-feature-support)
* A supported model on each [predefined agent](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#predefined-and-inline-agents) that the agent lists for subagents or workflows
* An [agent environment](https://platform.claude.com/docs/en/managed-agents/environments)
* The [latest version](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions) of the SDK or the CLI

## Turn on async tools

Set `async_tools` (java, php: `asyncTools`; csharp, go: `AsyncTools`) to `{"type": "enabled"}` when you create the session. You can’t change this setting afterward, and it can add [runtime and token costs](https://platform.claude.com/docs/en/managed-agents/async-tools-run#cost-and-budgets). To limit the cost, set a [session budget](https://platform.claude.com/docs/en/managed-agents/budgets) in the same request because you can’t add one later. The following example sets no budget:

<CodeGroup>
  <CodeGroupItem>
    This request sends the access token from your [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/authentication#sign-in-with-the-cli). A workload, such as a CI job, uses a token from [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead. If you have a Developer API key, [send the key in place of the token](https://platform.claude.com/docs/en/manage-claude/api-keys#run-the-docs-samples-with-a-key).

    ```bash cURL
    curl -sS --fail-with-body https://api.anthropic.com/v1/sessions \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -H "anthropic-beta: managed-agents-2026-04-01" \
      -H "content-type: application/json" \
      -d '{
        "agent": "'"$AGENT_ID"'",
        "environment_id": "'"$ENVIRONMENT_ID"'",
        "async_tools": {"type": "enabled"}
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant beta:sessions create \
    --agent "$AGENT_ID" \
    --environment-id "$ENVIRONMENT_ID" \
    --async-tools '{type: enabled}'
  ```

  ```python Python
  session = client.beta.sessions.create(
      agent=agent.id,
      environment_id=environment.id,
      async_tools={"type": "enabled"},
  )
  print(session.id, session.async_tools.type)  # sesn_01... enabled
  ```

  ```typescript TypeScript
  const session = await client.beta.sessions.create({
    agent: agent.id,
    environment_id: environment.id,
    async_tools: { type: "enabled" }
  });
  console.log(session.id, session.async_tools.type); // sesn_01... enabled
  ```

  ```csharp C#
  var session = await client.Beta.Sessions.Create(new()
  {
      Agent = agent.ID,
      EnvironmentID = environment.ID,
      AsyncTools = new BetaManagedAgentsSessionAsyncToolsEnabledParams(),
  });
  Console.WriteLine($"{session.ID} {session.AsyncTools.Type.Raw()}");  // sesn_01... enabled
  ```

  ```go Go
  session, err := client.Beta.Sessions.New(ctx, anthropic.BetaSessionNewParams{
  	Agent: anthropic.BetaSessionNewParamsAgentUnion{
  		OfString: anthropic.String(agent.ID),
  	},
  	EnvironmentID: environment.ID,
  	AsyncTools: anthropic.BetaManagedAgentsSessionAsyncToolsParamsUnion{
  		OfEnabled: &anthropic.BetaManagedAgentsSessionAsyncToolsEnabledParams{},
  	},
  })
  if err != nil {
  	panic(err)
  }
  fmt.Println(session.ID, session.AsyncTools.Type) // sesn_01... enabled
  ```

  ```java Java
  var session = client.beta().sessions().create(SessionCreateParams.builder()
      .agent(agent.id())
      .environmentId(environment.id())
      .asyncTools(BetaManagedAgentsSessionAsyncToolsEnabledParams.builder().build())
      .build());
  IO.println(session.id() + " " + session.asyncTools().type().asString());  // sesn_01... enabled
  ```

  ```php PHP
  $session = $client->beta->sessions->create(
      agent: $agent->id,
      environmentID: $environment->id,
      asyncTools: ['type' => 'enabled'],
  );
  echo "{$session->id} {$session->asyncTools->type}\n"; // sesn_01... enabled
  ```

  ```ruby Ruby
  session = client.beta.sessions.create(
    agent: agent.id,
    environment_id: environment.id,
    async_tools: { type: :enabled }
  )
  puts "#{session.id} #{session.async_tools.type}" # sesn_01... enabled
  ```

  ```rust Rust
  let params = SessionCreateParams::builder()
      .agent(&agent.id)
      .environment_id(&environment.id)
      .async_tools(BetaManagedAgentsSessionAsyncToolsParams::enabled())
      .build();
  let session = client.beta().sessions().create(params).await?;
  let kind = session.async_tools.as_ref().map(|tools| tools.kind());
  println!("{} {}", session.id, kind.unwrap_or_default()); // sesn_01... enabled
  ```
</CodeGroup>

The setting covers the [primary thread and subagents](https://platform.claude.com/docs/en/managed-agents/session-threads#primary-thread-and-session-threads) and the threads of [workflow runs](https://platform.claude.com/docs/en/managed-agents/workflow-runs).

If the request returns a 400 error, see the [errors for creating a session](https://platform.claude.com/docs/en/managed-agents/async-tools-errors#while-you-create-a-session).

## Answer tool calls as they arrive

Keep an [event stream](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#stream-events) open, and act on each tool call’s own event. Don’t wait for `session.status_idle`. The session stays `running` while other work continues, so an idle event or a webhook for the call might never come. When an idle event does come, it can list a call that you already started, so run each call only once.

| Event | What to do |
| ----- | ----- |
| `agent.custom_tool_use` | If the [call is allowed](https://platform.claude.com/docs/en/managed-agents/permission-policies#act-on-the-outcome-of-each-call), start the tool and keep reading the stream. Send a [`user.custom_tool_result` event](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#return-a-custom-tool-result) when the tool completes. |
| `agent.tool_use`, `agent.mcp_tool_use`, or `agent.custom_tool_use` whose `evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`) is `ask` | Review the call and keep reading the stream. Send a [`user.tool_confirmation` event](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#confirm-a-tool-call) with your decision. |

You can send these answers while the session is `running` and in any order. The exception is a custom tool call that needs confirmation: send the confirmation before the result. Otherwise, the request gets a 400 error. The server can hold back a call until you answer others, so answer each call without waiting for more calls.

<Warning>
  A call that [waits on you](https://platform.claude.com/docs/en/managed-agents/async-tools#terms) doesn’t stop the agent’s other work. If you rely on an approval to hold back an action, read [Approvals hold one call](https://platform.claude.com/docs/en/managed-agents/async-tools-safety#approvals-hold-one-call) first.
</Warning>

Handle every custom tool that the agent has, and every call that can need confirmation. For a complete program that answers a custom tool call this way, see [Build a client for async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-tutorial).

## Check the result

Send a message while a call is open. The agent can respond to it before the call’s result arrives. This is one possible order of the main events on the stream after you ask for a deploy. You send the two `user` events, and `E1` is the ID of the call’s event:

```text wrap
agent.custom_tool_use      E1, deploy
session.status_idle        requires_action, event_ids: [E1]
session.status_running
user.message               "While that runs, draft the release note."
agent.message              the draft
session.status_idle        requires_action, event_ids: [E1]
session.status_running
user.custom_tool_result    E1
agent.message              the outcome of the deploy
session.status_idle        end_turn
```

The session goes idle with `requires_action` here because nothing else runs while your tool works. Your client can ignore both of those idle events because it already started `E1`.

Other orders are also correct, so don’t rely on a response coming before a call’s result.

## Handle failures

Your client also has to handle these cases:

* **A result that fails to send:** If the request fails with a network error, a 429, or a 5xx status, send the result again. The call keeps waiting until it has a result, and a second result has no effect on the call.
* **A stream that ends early:** A stream can drop, and the server can end it with no error after several minutes with no event. In storage that outlives your client, record each call’s ID before you start it and its result before you send it. Then, follow [Reconnect to a session](https://platform.claude.com/docs/en/managed-agents/async-tools-manage#reconnect-to-a-session).
* **A model refusal or an error:** The agent can stop while its [scripts stay open](https://platform.claude.com/docs/en/managed-agents/async-tools#terms), and those scripts can keep the session `running`. See [If a turn stops while scripts are open](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-a-turn-stops-while-scripts-are-open).
* **A call that the server closes:** The server can [close a call](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-the-server-closes-a-call) while your code runs it, such as at an interrupt. It ignores your result, but your code keeps running, so [watch for the server’s error result](https://platform.claude.com/docs/en/managed-agents/async-tools-errors#a-call-has-an-error-result-that-you-didnt-send). A self-hosted worker can also still run the call. For a subagent’s call, see [where its result appears](https://platform.claude.com/docs/en/managed-agents/async-tools-features#subagents-workflow-runs-and-advisors).

## Update an existing client

Check a client that you wrote for sessions without async tools against each row:

| If your client | In a session with async tools |
| ----- | ----- |
| Runs the calls that an idle event lists | Act on each call’s event. Several idle events can list the same call, so run each call only once. |
| Waits for a webhook to find calls | Keep a stream open, or list the events of `running` sessions too. |
| Expects a call’s result event right after the call’s event | Match each result to its call by ID because other events can come between them. |
| Treats each `user.custom_tool_result` on the stream as its own | Don’t assume that you sent it. The server also writes this event when it [closes a call](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-the-server-closes-a-call), and a [script can send it](https://platform.claude.com/docs/en/managed-agents/async-tools-safety#put-an-approval-on-the-action-itself). |
| Assumes that nothing runs at `requires_action` until every call has an answer | Expect the thread to go `running` after only some of your answers or with no input from you. See [When the session goes idle](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#when-the-session-goes-idle). |
| Serves calls with `EnvironmentWorker` or the session tool runner | Update to the latest version before you use async tools. For how many calls run at the same time, see their [`max_concurrent_calls` (typescript: `maxConcurrentCalls`; go: `MaxConcurrentCalls`) option](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-reference#environment-worker). |
| Delays messages at `requires_action` | Send the message. See [Send a message while calls are open](https://platform.claude.com/docs/en/managed-agents/async-tools-manage#send-a-message-while-calls-are-open). |
| Confirms `bash` calls | Expect the shell’s state to change while the call waits. See [Approvals hold one call](https://platform.claude.com/docs/en/managed-agents/async-tools-safety#approvals-hold-one-call). |
| Reads a refusal or a failed turn from `stop_reason` (java, php: `stopReason`; csharp, go: `StopReason`) | Also, read `stop_details` (java, php: `stopDetails`; csharp, go: `StopDetails`) on idle events, and read `session.error` events. See [How a thread goes idle after a stop](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-a-thread-goes-idle-after-a-stop). |
| Expects an `agent.message` for all of the agent’s text | Don’t depend on that event. See [Get a report from the agent](https://platform.claude.com/docs/en/managed-agents/async-tools-manage#get-a-report-from-the-agent). |
| Skips earlier events when it reconnects | Answer the calls that the agent made while your client was away. See [Reconnect to a session](https://platform.claude.com/docs/en/managed-agents/async-tools-manage#reconnect-to-a-session). |

A call has at most one result event on the stream of the thread that made the call. If a custom tool call’s result appears before you send yours, it isn’t yours. If it appears afterward, the call ID doesn’t show who wrote it.

## Cost and budgets

[Session runtime](https://platform.claude.com/docs/en/about-claude/pricing#session-runtime) accrues while the session is `running`. That includes time in which the agent only waits for a script or for a call that the server runs. A call that waits on you accrues no runtime once nothing else runs and the session is idle. After a refusal or an error [stops the agent](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-a-turn-stops-while-scripts-are-open), runtime accrues for as long as open scripts work. It can also accrue while the [server has paused the scripts](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-a-thread-goes-idle-after-a-stop).

The agent uses two tools that the server provides, one to start scripts and one to wait. Their definitions count toward the input tokens of each model request. Each time a script gives output, the agent can read it in a new model request.

If a [session budget](https://platform.claude.com/docs/en/managed-agents/budgets) is set, the server checks it before each model request and when a script makes a call. Open work can continue at the cap, so the session’s [list cost](https://platform.claude.com/docs/en/managed-agents/budgets#how-list-cost-is-measured) can pass the budget. For the rules at the cap, see [Session budgets with async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-features#session-budgets).

## Rules

For how scripts run and when a thread goes idle, see [Script and thread rules for async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-rules).

### For agents

* When your code handles a session that it didn’t create, check `async_tools` (java, php: `asyncTools`; csharp, go: `AsyncTools`) on the session response to select how it answers calls.
* Tolerate a `type` (csharp, go: `Type`) or a field in `async_tools` (java, php: `asyncTools`; csharp, go: `AsyncTools`) that your code doesn’t recognize.

## Next steps

<CardGroup cols={2}>
  <Card title="Inspect sessions and track usage" icon="book" href="https://platform.claude.com/docs/en/managed-agents/session-observability">
    See what a session did and what it used.
  </Card>

  <Card title="Secure your Managed Agents deployment" icon="lock" href="https://platform.claude.com/docs/en/managed-agents/secure-deployment">
    Limit what your agent can reach and do.
  </Card>
</CardGroup>
