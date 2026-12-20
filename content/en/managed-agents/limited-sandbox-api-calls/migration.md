---
title: Move Claude API calls out of limited sandboxes
url: https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/migration
description: Find the keys and Claude API calls in your limited cloud sandboxes, move the calls out, and remove other organizations' keys.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

## Who needs to migrate

Follow these steps if code in your `limited` cloud sandbox calls the Claude API, which rejects some of those calls. Before December 14, 2026, it accepts many of the [Claude API calls that fail from limited sandboxes](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls), so move them before that date.

Include Claude API access tokens and other Claude credentials when you follow the steps. [Credentials other than API keys](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls#credentials-other-than-api-keys) can also fail on the listed calls.

## Find and move the calls

<Steps>
  <Step title="Find the keys and the code that uses them">
    Search the files, repositories, agent prompts, and deployments that your sessions use:

    | Credential | Search for |
    | ----- | ----- |
    | API keys and Claude Code routine tokens | `ANTHROPIC_API_KEY`, `sk-ant-`, `claude_code/routines` |
    | Claude API access tokens | `ANTHROPIC_AUTH_TOKEN`, `ANTHROPIC_PROFILE`, `fdrl_` |
    | Self-hosted worker credentials | `ANTHROPIC_ENVIRONMENT_KEY`, `ANTHROPIC_WORK_SECRET` |

    For where the SDK reads access tokens, see [Credential precedence](https://platform.claude.com/docs/en/manage-claude/wif-reference#credential-precedence).

    Also, check your [vault credentials](https://platform.claude.com/docs/en/managed-agents/vaults) for API keys from any Claude organization. Then, find the code that calls the Claude API from the sandbox with each key.
  </Step>

  <Step title="Check which organization owns each key">
    <Warning>
      Do not test a token that your code sends to a `/v1/claude_code/routines/` URL. It is a Claude Code routine token, and a valid request starts a run.
    </Warning>

    Find the ID of the organization that owns each key:

    * **A routine token:** It belongs to the claude.ai organization that owns the routine. Switch to that organization and find the **Organization ID** in [claude.ai > Settings > Account](https://claude.ai/settings/account), or ask the routine’s owner.
    * **Any other key:** Call the Claude API from outside the sandbox and read the `anthropic-organization-id` [response header](https://platform.claude.com/docs/en/api/overview#response-headers).

    In the Claude Console, find the **Organization ID** of the session’s organization, which is the one that runs the session, in [Organization settings](https://platform.claude.com/settings/organization). If the two values differ, another organization owns the key.
  </Step>

  <Step title="List the calls to move">
    Include these calls from the sandbox, even if they still work:

    * Each call that uses another organization’s key
    * Each call in [Calls that fail with a key from any organization](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls#calls-that-fail-with-a-key-from-any-organization)
  </Step>

  <Step title="Move the calls out of the sandbox">
    <Warning>
      Do not replace another organization’s key with an API key or access token from the session’s organization. The agent’s tool settings, approvals, and budget do not apply to calls that sandbox code makes with such a credential.
    </Warning>

    How you replace a call depends on what it does:

    * **Calls whose result the agent needs during the session:** Make them from a narrow [custom tool](https://platform.claude.com/docs/en/managed-agents/tools#custom-tools) that your application runs and whose input it checks. For more on such tools, see the security guide’s [Keep untrusted input away from powerful tools](https://platform.claude.com/docs/en/managed-agents/secure-deployment#keep-untrusted-input-away-from-powerful-tools) section.
    * **Calls that pass work between agents:** You can use [multiagent orchestration](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#how-it-works) instead if the agents can run in the session’s organization and safely share one sandbox, its files, and its vault credentials. Otherwise, use another option in this list.
    * **Calls from a self-hosted worker:** Run the [self-hosted worker](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-workers) on your own infrastructure.
    * **All other calls, including calls that save vault credentials:** Make them from your own machine, CI, or servers. From the sandbox, do not archive or delete a vault or a vault credential to replace it. If that call succeeds, the old vault credential can’t be used again, even if the call that saves its replacement fails.
  </Step>

  <Step title="Remove other organizations’ keys">
    From the places you checked in step 1, remove each API key that another organization owns.
  </Step>

  <Step title="Check the result">
    Repeat the search from step 1. Confirm that no sandbox code makes a call from your list and that no other organization’s API key remains.
  </Step>
</Steps>

## Remove the session organization’s keys

The steps leave keys from the session’s organization in place. As a separate job, move their remaining calls out and remove these keys too, even if they are in a vault. For the reasons, see the security guide’s [Keep credentials in vaults](https://platform.claude.com/docs/en/managed-agents/secure-deployment#keep-credentials-in-vaults) section.

## More on Claude API restrictions

<CardGroup cols={3}>
  <Card title="Claude API restrictions in limited sandboxes" icon="shield" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls">
    Check whether the restrictions affect your sandbox code
  </Card>

  <Card title="Troubleshoot Claude API calls from limited sandboxes" icon="wrench" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/troubleshooting">
    Match an error to its cause and fix
  </Card>

  <Card title="Claude API calls that fail from limited sandboxes" icon="list" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls">
    Look up calls that fail, their errors, and when the errors apply
  </Card>
</CardGroup>
