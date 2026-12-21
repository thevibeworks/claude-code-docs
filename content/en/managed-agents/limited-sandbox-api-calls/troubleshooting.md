---
title: Troubleshoot Claude API calls from limited sandboxes
url: https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/troubleshooting
description: Match an error from a Claude API call in a limited cloud sandbox to its cause and fix.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

These fixes apply to calls that code in a `limited` cloud sandbox makes to the Claude API. [How the Claude API restrictions work](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls#how-the-claude-api-restrictions-work) says what counts as another organization.

## A call with a valid key returns a 400 or 403 error

If the message is in [Error messages](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/troubleshooting#error-messages), follow [Move Claude API calls out of limited sandboxes](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/migration). These errors come from the Claude API, so adding hostnames to `allowed_hosts` (java, php: `allowedHosts`; csharp, go: `AllowedHosts`) does not fix them.

<Warning>
  Do not switch to `unrestricted` networking to fix these errors, even if the message ends by suggesting a sandbox with full or unrestricted network access. Move the calls out of the sandbox instead. With `unrestricted` networking, anything in the sandbox can leave it, as [Risks of unrestricted networking](https://platform.claude.com/docs/en/managed-agents/environments#risks-of-unrestricted-networking) explains.
</Warning>

## A file upload or download returns a 404 error

Check which organization owns the key, as in step 2 of [Find and move the calls](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/migration#find-and-move-the-calls). If another organization owns it, move the call out of the sandbox. The message does not name the cause, so this error can look like a missing file.

## A Messages API request can’t redeem a fallback credit

Move the call out of the sandbox. After the 400 fallback credit error, you can also retry without the credit. For the retry steps, see [Recovering from a rejected fallback credit retry](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/recovering-from-a-rejected-fallback-credit-retry). Claude Code and the Claude Agent SDK retry without the credit for you.

In [best-effort mode](https://platform.claude.com/docs/en/api/beta/messages#beta_fallback_credit_token_param.mode), the API does not return this 400 error, and a retry without an appended assistant message runs at the normal price.

## A 403 error names a blocked host

Check which hosts the environment allows, as [Networking in Cloud environment setup](https://platform.claude.com/docs/en/managed-agents/environments#networking) describes. This error is different from the ones in [Error messages](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/troubleshooting#error-messages).

## Error messages

The [Claude API calls that fail from limited sandboxes](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls) return these messages:

| Status | Message | Call |
| ----- | ----- | ----- |
| 400 | Includes `cannot be redeemed from a sandbox with restricted network access; retry without it` | Messages API requests that redeem a fallback credit |
| 400 | Starts with `Requests sent from a sandbox with restricted network access are not allowed to validate a credential.` | Requests that validate an `mcp_oauth` vault credential |
| 400 | Starts with `Requests sent from a sandbox with restricted network access are not allowed to use this endpoint.` | Other calls listed with 400 |
| 403 | Starts with `The organization that sent this request is not allowed from this sandbox.` | Vault or vault credential requests that fail because another organization owns the key |
| 403 | Starts with `Requests sent from a sandbox with restricted network access are not allowed to set` | Vault credential requests that fail because of what they set in `auth` (csharp, go: `Auth`) |
| 403 | Starts with `Requests sent from a sandbox with restricted network access are not allowed to use this endpoint.` | Requests that create or update a vault or vault credential |
| 403 | Starts with `This credential's organization is not allowed from this sandbox or network.` | Memory store, memory, or memory version requests that fail because another organization owns the key |
| 403 | Starts with `Requests sent from a sandbox with restricted network access are not allowed to create, change or delete memory stores or memories.` | Other memory store, memory, or memory version requests that make a change |
| 403 | `Access restricted by network policy. Contact IT Administrator.` | Other calls listed with 403 |
| 404 | Does not name the cause | File upload and download requests |

## More on Claude API restrictions

<CardGroup cols={3}>
  <Card title="Claude API restrictions in limited sandboxes" icon="shield" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls">
    Check whether the restrictions affect your sandbox code
  </Card>

  <Card title="Move Claude API calls out of limited sandboxes" icon="arrow-right" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/migration">
    Find the calls in your sandbox code and move them
  </Card>

  <Card title="Claude API calls that fail from limited sandboxes" icon="list" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls">
    Look up calls that fail, their errors, and when the errors apply
  </Card>
</CardGroup>
