---
title: Claude API calls that fail from limited sandboxes
url: https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls
description: The Claude API calls that fail from limited cloud sandboxes, their errors, when the errors apply, and related calls that are not affected.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

The calls in the following tables fail from a `limited` cloud sandbox. The tables do not list every call that the API rejects. [How the Claude API restrictions work](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls#how-the-claude-api-restrictions-work) defines the session’s organization and another organization.

## When the errors apply

Before December 14, 2026, only the errors marked “already fails” apply. The other errors reach sandboxes in stages from that date, so move a listed call even if it still works.

## Calls that fail with a key from any organization

Where a cell lists two errors, the call can return either one.

| What the call does | Error with a key from the session’s organization | Error with a key from another organization |
| ----- | ----- | ----- |
| Redeems a [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) (some Messages API requests) | 400 | 400 or 403 |
| Creates or updates agents, sessions, environments, or [deployments](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments) | 400 | 400 or 403 |
| Sends session events, or runs or unpauses a deployment | 400 | 400 or 403 |
| [Adds a file](https://platform.claude.com/docs/en/managed-agents/files#managing-files-on-a-running-session) to a session or [rotates a repository’s token](https://platform.claude.com/docs/en/managed-agents/github#managing-repositories-on-a-running-session) | 400 | 400 or 403 |
| Creates or updates an `mcp_oauth` [vault credential](https://platform.claude.com/docs/en/managed-agents/vaults) and includes a `refresh` (csharp, go: `Refresh`) block | 403 (already fails) | 403 (already fails) |
| Creates an `mcp_oauth` or `static_bearer` vault credential or updates its `auth` (csharp, go: `Auth`), with no `refresh` (csharp, go: `Refresh`) block | 403 (starts at a later date) | 403 |
| Creates an `environment_variable` vault credential or updates its `auth` (csharp, go: `Auth`) | 403 (starts at a later date) | 403 |
| Creates or updates a vault, or creates or updates a vault credential in any other way, such as a change to only its `display_name` (java, php: `displayName`; csharp, go: `DisplayName`) or `metadata` (csharp, go: `Metadata`) | 403 (starts at a later date) | 403 |
| [Validates an `mcp_oauth` vault credential](https://platform.claude.com/docs/en/managed-agents/vaults#diagnose-an-o-auth-refresh-failure) | 400 (already fails) | 400 or 403 (already fails) |
| Creates, updates, or deletes [memory stores](https://platform.claude.com/docs/en/managed-agents/memory) or memories, archives a memory store, or redacts a memory version | 403 (already fails) | 403 (already fails) |

## Calls that fail with a key from another organization

These calls also fail when another organization owns the key. “Other” means calls that no earlier row lists.

| Call from the sandbox | Error |
| ----- | ----- |
| File upload and download requests | 404 |
| Other Files API requests, and Messages API, Message Batches API, Models API, and similar requests | 403 |
| Other requests for agents, sessions, environments, or deployments, including reads | 403 |
| Requests that read or archive vaults or vault credentials | 403 |
| Requests that read memory stores, memories, or memory versions | 403 |
| Requests that [trigger a Claude Code routine](https://platform.claude.com/docs/en/api/claude-code/routines-fire) (the routine’s token counts as the key) | 403 |

## Calls that these errors do not affect

With a key from the session’s organization, the calls that the errors in the tables do not affect include:

* Requests that read or archive agents, sessions, environments, or deployments
* Requests that delete sessions or environments
* Requests that read or delete session resources
* Requests that read, archive, or delete vaults or vault credentials

<Warning>
  From the sandbox, do not archive or delete a vault or a vault credential to replace it. After that call, the credential, or each credential in the vault, can’t be used again, and creating the replacement [can fail with any key](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls#calls-that-fail-with-a-key-from-any-organization). Make both calls from your own machine, CI, or servers.
</Warning>

The memory store rows in the tables apply only to Claude API calls. The agent can still read and write files in the memory stores mounted under `/mnt/memory/`, as each store’s access mode allows. For how mounts work, see [How the agent accesses memory](https://platform.claude.com/docs/en/managed-agents/memory#how-the-agent-accesses-memory).

## Credentials other than API keys

The result for the calls in the tables depends on the kind of credential:

* **Claude API access tokens:** These fail in the same cases as API keys.
* **Self-hosted worker credentials:** A [self-hosted worker](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-workers) that runs inside a `limited` cloud sandbox sends its tool results as session events. These calls fail as the session events row of [Calls that fail with a key from any organization](https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/rejected-calls#calls-that-fail-with-a-key-from-any-organization) shows.
* **Other Claude credentials from another organization:** These also fail on every call in the tables.

## More on Claude API restrictions

<CardGroup cols={3}>
  <Card title="Claude API restrictions in limited sandboxes" icon="shield" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls">
    Check whether the restrictions affect your sandbox code
  </Card>

  <Card title="Move Claude API calls out of limited sandboxes" icon="arrow-right" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/migration">
    Find the calls in your sandbox code and move them
  </Card>

  <Card title="Troubleshoot Claude API calls from limited sandboxes" icon="wrench" href="https://platform.claude.com/docs/en/managed-agents/limited-sandbox-api-calls/troubleshooting">
    Match an error to its cause and fix
  </Card>
</CardGroup>
