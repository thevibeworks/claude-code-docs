---
title: Use async tools safely
url: https://platform.claude.com/docs/en/managed-agents/async-tools-safety
description: Keep a risky step from running before its approval in a session with async tools.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

Suppose your agent asks a person to approve a refund, and it keeps working while that call waits. If nothing else holds the refund back, the money can go out before anyone answers.

With [async tools](https://platform.claude.com/docs/en/managed-agents/async-tools), the agent calls its tools from scripts. This page shows what else can run while a call [waits on you](https://platform.claude.com/docs/en/managed-agents/async-tools#terms) and how to protect a risky step.

## Approvals hold one call

[Permission policies](https://platform.claude.com/docs/en/managed-agents/permission-policies) apply to each call that a script makes. A call that needs confirmation doesn’t start until you allow it, and only the code that needs its result has to wait. For a custom tool, hold the call in your client until you allow it. The agent, its other scripts, and the script’s other calls can continue, although the server can delay a call. See [How scripts run](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-scripts-run).

While a call waits for your confirmation, plan for the following:

* **Expect any order:** A call that you allow can start while an earlier call still waits.
* **Expect files and the shell to change while a call waits:** In the meantime, other calls can change files, the shell’s working directory, and its environment variables. A confirmation covers the call’s input, not the files or the shell state that the call reads.
* **Expect other ways to the same goal:** Before you answer, the agent can reach the waiting call’s goal in another way.

## Put an approval on the action itself

A custom tool that asks a person for approval doesn’t stop the agent’s other work. Set `always_ask` on the tool that performs the action, or check the approval in your code that performs it.

If a custom tool takes the risky step, fill your approval records from the approver, not from anything that the agent sends. Take the step’s values from your own records too. For example, have a refund tool accept only the refund’s ID and look up the payee. For a sample of such a check, see [Enforce risky steps in your own code](https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-async-tool-output-safely#enforce-risky-steps-in-your-own-code) in the Messages API docs.

Don’t treat a custom tool’s result as proof of approval. A script can send that result itself. In any environment, it needs a call that can use a credential that the API accepts for `user.custom_tool_result`. In a self-hosted sandbox, any code that can use the worker’s credential can do the same.

## Keep credentials away from scripts

A script can act with any credential that its calls can use. Follow these guidelines:

* **Don’t give the agent a Developer API key or a Claude API access token:** A script whose calls can use one can confirm its own call. See [Keep credentials in vaults](https://platform.claude.com/docs/en/managed-agents/secure-deployment#keep-credentials-in-vaults).
* **Keep a worker’s cloud credentials out of reach of tool calls:** A script whose calls can use a self-hosted worker’s AWS or Google Cloud credentials can also confirm its own call. Run tool calls where they can’t reach those credentials or the cloud metadata server. See [Worker credentials on cloud platforms](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-security#worker-credentials-on-cloud-platforms).

## Treat tool output as untrusted

A tool’s result can carry text from outside your control, such as a ticket, an email, or a fetched page, and a script can pass that text to the agent. An attacker who can influence the text might try to redirect the agent (indirect prompt injection). While a call is open, the agent might also mistake such text for that call’s result.

Don’t rely on the agent’s reading of a result to hold back a risky step. For further hardening, see [Keep untrusted input away from powerful tools](https://platform.claude.com/docs/en/managed-agents/secure-deployment#keep-untrusted-input-away-from-powerful-tools).

## Check what you send in messages

Outside text can also reach the agent in a `user.message` event, such as a message that your application relays. When you relay such text, say where it came from. That lowers the risk but doesn’t remove it, and the `auto` policy can still [treat the text as your instruction](https://platform.claude.com/docs/en/managed-agents/secure-deployment#approve-risky-actions).
