---
title: Webhooks
url: https://platform.claude.com/docs/en/api/php/beta/webhooks
---

# Webhooks

## Unwrap

`$client->beta->webhooks->unwrap(string body, array<string,string | list<string>> headers, ?string secret): BetaWebhookEvent`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

### Parameters

- `body: string`

  The body of the incoming webhook request, exactly as received: the signature is computed over these bytes.

- `headers: array<string,string | list<string>>`

  The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.

- `secret: optional string`

  The webhook signing key. Defaults to the client's `webhookKey` option.

### Returns

- `class BetaWebhookEvent`

  - `"event" type`

    Object type. Always `event` for webhook payloads.

  - `string id`

    Unique event identifier for idempotency.

  - `\Datetime createdAt`

    RFC 3339 timestamp when the event occurred.

  - `BetaWebhookEventData data`

### Example

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Client;

$client = new Client(apiKey: 'my-anthropic-api-key');

// Replace these with the raw body and the HTTP headers of the incoming webhook request.
$body = '{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}';
$headers = [
  'webhook-id' => 'msg_0123456789',
  'webhook-timestamp' => '1773568800',
  'webhook-signature' => 'v1,ZmFrZS1zaWduYXR1cmU=',
];
$event = $client->beta->webhooks->unwrap($body, $headers);

var_dump($event);
```

## Parse Unverified

`$client->beta->webhooks->parseUnverified(string body): BetaWebhookEvent`

Parses a webhook payload into an event without verifying its signature. Prefer `unwrap()` unless
you have already verified the signature yourself.

### Parameters

- `body: string`

  The raw JSON body of the incoming webhook request.

### Returns

- `class BetaWebhookEvent`

  - `"event" type`

    Object type. Always `event` for webhook payloads.

  - `string id`

    Unique event identifier for idempotency.

  - `\Datetime createdAt`

    RFC 3339 timestamp when the event occurred.

  - `BetaWebhookEventData data`

### Example

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Client;

$client = new Client(apiKey: 'my-anthropic-api-key');

// Replace this with the raw body of the incoming webhook request.
$body = '{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}';
$event = $client->beta->webhooks->parseUnverified($body);

var_dump($event);
```

## Domain types

### Beta Webhook Agent Archived Event Data

- `class BetaWebhookAgentArchivedEventData`

  - `"agent.archived" type`

  - `string agentID`

    ID of the agent that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Created Event Data

- `class BetaWebhookAgentCreatedEventData`

  - `"agent.created" type`

  - `string agentID`

    ID of the agent that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Deleted Event Data

- `class BetaWebhookAgentDeletedEventData`

  - `"agent.deleted" type`

  - `string agentID`

    ID of the agent that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Updated Event Data

- `class BetaWebhookAgentUpdatedEventData`

  - `"agent.updated" type`

  - `string agentID`

    ID of the agent that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Archived Event Data

- `class BetaWebhookDeploymentArchivedEventData`

  - `"deployment.archived" type`

  - `string deploymentID`

    ID of the deployment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Created Event Data

- `class BetaWebhookDeploymentCreatedEventData`

  - `"deployment.created" type`

  - `string deploymentID`

    ID of the deployment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Deleted Event Data

- `class BetaWebhookDeploymentDeletedEventData`

  - `"deployment.deleted" type`

  - `string deploymentID`

    ID of the deployment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Paused Event Data

- `class BetaWebhookDeploymentPausedEventData`

  - `"deployment.paused" type`

  - `string deploymentID`

    ID of the deployment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Failed Event Data

- `class BetaWebhookDeploymentRunFailedEventData`

  - `"deployment_run.failed" type`

  - `string deploymentRunID`

    ID of the deployment run that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Started Event Data

- `class BetaWebhookDeploymentRunStartedEventData`

  - `"deployment_run.started" type`

  - `string deploymentRunID`

    ID of the deployment run that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Succeeded Event Data

- `class BetaWebhookDeploymentRunSucceededEventData`

  - `"deployment_run.succeeded" type`

  - `string deploymentRunID`

    ID of the deployment run that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Unpaused Event Data

- `class BetaWebhookDeploymentUnpausedEventData`

  - `"deployment.unpaused" type`

  - `string deploymentID`

    ID of the deployment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Updated Event Data

- `class BetaWebhookDeploymentUpdatedEventData`

  - `"deployment.updated" type`

  - `string deploymentID`

    ID of the deployment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Archived Event Data

- `class BetaWebhookEnvironmentArchivedEventData`

  - `"environment.archived" type`

  - `string environmentID`

    ID of the environment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Created Event Data

- `class BetaWebhookEnvironmentCreatedEventData`

  - `"environment.created" type`

  - `string environmentID`

    ID of the environment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Deleted Event Data

- `class BetaWebhookEnvironmentDeletedEventData`

  - `"environment.deleted" type`

  - `string environmentID`

    ID of the environment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Updated Event Data

- `class BetaWebhookEnvironmentUpdatedEventData`

  - `"environment.updated" type`

  - `string environmentID`

    ID of the environment that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Event

- `class BetaWebhookEvent`

  - `"event" type`

    Object type. Always `event` for webhook payloads.

  - `string id`

    Unique event identifier for idempotency.

  - `\Datetime createdAt`

    RFC 3339 timestamp when the event occurred.

  - `BetaWebhookEventData data`

### Beta Webhook Event Data

- `class BetaWebhookEventData`

  - `class BetaWebhookSessionCreatedEventData`

    - `"session.created" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionPendingEventData`

    - `"session.pending" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionRunningEventData`

    - `"session.running" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionIdledEventData`

    - `"session.idled" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionRequiresActionEventData`

    - `"session.requires_action" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionArchivedEventData`

    - `"session.archived" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionDeletedEventData`

    - `"session.deleted" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusRescheduledEventData`

    - `"session.status_rescheduled" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusRunStartedEventData`

    - `"session.status_run_started" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusIdledEventData`

    - `"session.status_idled" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusTerminatedEventData`

    - `"session.status_terminated" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionThreadCreatedEventData`

    - `"session.thread_created" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string sessionThreadID`

      ID of the session thread this event refers to.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionThreadIdledEventData`

    - `"session.thread_idled" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string sessionThreadID`

      ID of the session thread this event refers to.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionThreadTerminatedEventData`

    - `"session.thread_terminated" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string sessionThreadID`

      ID of the session thread this event refers to.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

    - `"session.outcome_evaluation_ended" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCreatedEventData`

    - `"vault.created" type`

    - `string organizationID`

    - `string vaultID`

      ID of the vault that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultArchivedEventData`

    - `"vault.archived" type`

    - `string organizationID`

    - `string vaultID`

      ID of the vault that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultDeletedEventData`

    - `"vault.deleted" type`

    - `string organizationID`

    - `string vaultID`

      ID of the vault that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialCreatedEventData`

    - `"vault_credential.created" type`

    - `string organizationID`

    - `string vaultCredentialID`

      ID of the vault credential that triggered the event.

    - `string vaultID`

      ID of the vault that owns this credential.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialArchivedEventData`

    - `"vault_credential.archived" type`

    - `string organizationID`

    - `string vaultCredentialID`

      ID of the vault credential that triggered the event.

    - `string vaultID`

      ID of the vault that owns this credential.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialDeletedEventData`

    - `"vault_credential.deleted" type`

    - `string organizationID`

    - `string vaultCredentialID`

      ID of the vault credential that triggered the event.

    - `string vaultID`

      ID of the vault that owns this credential.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialRefreshFailedEventData`

    - `"vault_credential.refresh_failed" type`

    - `string organizationID`

    - `string vaultCredentialID`

      ID of the vault credential that triggered the event.

    - `string vaultID`

      ID of the vault that owns this credential.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionUpdatedEventData`

    - `"session.updated" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentCreatedEventData`

    - `"agent.created" type`

    - `string agentID`

      ID of the agent that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentArchivedEventData`

    - `"agent.archived" type`

    - `string agentID`

      ID of the agent that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentDeletedEventData`

    - `"agent.deleted" type`

    - `string agentID`

      ID of the agent that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentPausedEventData`

    - `"deployment.paused" type`

    - `string deploymentID`

      ID of the deployment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentRunFailedEventData`

    - `"deployment_run.failed" type`

    - `string deploymentRunID`

      ID of the deployment run that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentCreatedEventData`

    - `"deployment.created" type`

    - `string deploymentID`

      ID of the deployment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentUpdatedEventData`

    - `"deployment.updated" type`

    - `string deploymentID`

      ID of the deployment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentUnpausedEventData`

    - `"deployment.unpaused" type`

    - `string deploymentID`

      ID of the deployment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentUpdatedEventData`

    - `"agent.updated" type`

    - `string agentID`

      ID of the agent that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentArchivedEventData`

    - `"deployment.archived" type`

    - `string deploymentID`

      ID of the deployment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentRunStartedEventData`

    - `"deployment_run.started" type`

    - `string deploymentRunID`

      ID of the deployment run that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentDeletedEventData`

    - `"deployment.deleted" type`

    - `string deploymentID`

      ID of the deployment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentRunSucceededEventData`

    - `"deployment_run.succeeded" type`

    - `string deploymentRunID`

      ID of the deployment run that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentCreatedEventData`

    - `"environment.created" type`

    - `string environmentID`

      ID of the environment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentUpdatedEventData`

    - `"environment.updated" type`

    - `string environmentID`

      ID of the environment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentArchivedEventData`

    - `"environment.archived" type`

    - `string environmentID`

      ID of the environment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentDeletedEventData`

    - `"environment.deleted" type`

    - `string environmentID`

      ID of the environment that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookMemoryStoreCreatedEventData`

    - `"memory_store.created" type`

    - `string memoryStoreID`

      ID of the memory store that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookMemoryStoreArchivedEventData`

    - `"memory_store.archived" type`

    - `string memoryStoreID`

      ID of the memory store that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookMemoryStoreDeletedEventData`

    - `"memory_store.deleted" type`

    - `string memoryStoreID`

      ID of the memory store that triggered the event.

    - `string organizationID`

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionBudgetReachedEventData`

    - `"session.budget_reached" type`

    - `string organizationID`

    - `string sessionID`

      ID of the session that triggered the event.

    - `string workspaceID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

    - `"user_profile.enforcement_action_opened" type`

    - `string enforcementActionID`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `string organizationID`

    - `string userProfileID`

      ID of the user profile the enforcement action is on.

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

    - `"user_profile.enforcement_action_resolved" type`

    - `string enforcementActionID`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `string organizationID`

    - `string userProfileID`

      ID of the user profile the enforcement action is on.

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

    - `"user_profile.program_status_updated" type`

    - `string organizationID`

    - `string userProfileID`

      ID of the user profile that triggered the event.

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalKeyFailedEventData`

    - `"external_key.failed" type`

    - `string externalKeyID`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `string organizationID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalKeyRecoveredEventData`

    - `"external_key.recovered" type`

    - `string externalKeyID`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `string organizationID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalStorageFailedEventData`

    - `"external_storage.failed" type`

    - `string externalStorageID`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `string organizationID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalStorageRecoveredEventData`

    - `"external_storage.recovered" type`

    - `string externalStorageID`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `string organizationID`

    - `string id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Failed Event Data

- `class BetaWebhookExternalKeyFailedEventData`

  - `"external_key.failed" type`

  - `string externalKeyID`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `string organizationID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Recovered Event Data

- `class BetaWebhookExternalKeyRecoveredEventData`

  - `"external_key.recovered" type`

  - `string externalKeyID`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `string organizationID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Failed Event Data

- `class BetaWebhookExternalStorageFailedEventData`

  - `"external_storage.failed" type`

  - `string externalStorageID`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `string organizationID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Recovered Event Data

- `class BetaWebhookExternalStorageRecoveredEventData`

  - `"external_storage.recovered" type`

  - `string externalStorageID`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `string organizationID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Archived Event Data

- `class BetaWebhookMemoryStoreArchivedEventData`

  - `"memory_store.archived" type`

  - `string memoryStoreID`

    ID of the memory store that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Created Event Data

- `class BetaWebhookMemoryStoreCreatedEventData`

  - `"memory_store.created" type`

  - `string memoryStoreID`

    ID of the memory store that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Deleted Event Data

- `class BetaWebhookMemoryStoreDeletedEventData`

  - `"memory_store.deleted" type`

  - `string memoryStoreID`

    ID of the memory store that triggered the event.

  - `string organizationID`

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Archived Event Data

- `class BetaWebhookSessionArchivedEventData`

  - `"session.archived" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Budget Reached Event Data

- `class BetaWebhookSessionBudgetReachedEventData`

  - `"session.budget_reached" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Created Event Data

- `class BetaWebhookSessionCreatedEventData`

  - `"session.created" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Deleted Event Data

- `class BetaWebhookSessionDeletedEventData`

  - `"session.deleted" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Idled Event Data

- `class BetaWebhookSessionIdledEventData`

  - `"session.idled" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Outcome Evaluation Ended Event Data

- `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

  - `"session.outcome_evaluation_ended" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Pending Event Data

- `class BetaWebhookSessionPendingEventData`

  - `"session.pending" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Requires Action Event Data

- `class BetaWebhookSessionRequiresActionEventData`

  - `"session.requires_action" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Running Event Data

- `class BetaWebhookSessionRunningEventData`

  - `"session.running" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Idled Event Data

- `class BetaWebhookSessionStatusIdledEventData`

  - `"session.status_idled" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Rescheduled Event Data

- `class BetaWebhookSessionStatusRescheduledEventData`

  - `"session.status_rescheduled" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Run Started Event Data

- `class BetaWebhookSessionStatusRunStartedEventData`

  - `"session.status_run_started" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Terminated Event Data

- `class BetaWebhookSessionStatusTerminatedEventData`

  - `"session.status_terminated" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Created Event Data

- `class BetaWebhookSessionThreadCreatedEventData`

  - `"session.thread_created" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string sessionThreadID`

    ID of the session thread this event refers to.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Idled Event Data

- `class BetaWebhookSessionThreadIdledEventData`

  - `"session.thread_idled" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string sessionThreadID`

    ID of the session thread this event refers to.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Terminated Event Data

- `class BetaWebhookSessionThreadTerminatedEventData`

  - `"session.thread_terminated" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string sessionThreadID`

    ID of the session thread this event refers to.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Updated Event Data

- `class BetaWebhookSessionUpdatedEventData`

  - `"session.updated" type`

  - `string organizationID`

  - `string sessionID`

    ID of the session that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Opened Event Data

- `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

  - `"user_profile.enforcement_action_opened" type`

  - `string enforcementActionID`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `string organizationID`

  - `string userProfileID`

    ID of the user profile the enforcement action is on.

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Resolved Event Data

- `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

  - `"user_profile.enforcement_action_resolved" type`

  - `string enforcementActionID`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `string organizationID`

  - `string userProfileID`

    ID of the user profile the enforcement action is on.

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Program Status Updated Event Data

- `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

  - `"user_profile.program_status_updated" type`

  - `string organizationID`

  - `string userProfileID`

    ID of the user profile that triggered the event.

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Archived Event Data

- `class BetaWebhookVaultArchivedEventData`

  - `"vault.archived" type`

  - `string organizationID`

  - `string vaultID`

    ID of the vault that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Created Event Data

- `class BetaWebhookVaultCreatedEventData`

  - `"vault.created" type`

  - `string organizationID`

  - `string vaultID`

    ID of the vault that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Archived Event Data

- `class BetaWebhookVaultCredentialArchivedEventData`

  - `"vault_credential.archived" type`

  - `string organizationID`

  - `string vaultCredentialID`

    ID of the vault credential that triggered the event.

  - `string vaultID`

    ID of the vault that owns this credential.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Created Event Data

- `class BetaWebhookVaultCredentialCreatedEventData`

  - `"vault_credential.created" type`

  - `string organizationID`

  - `string vaultCredentialID`

    ID of the vault credential that triggered the event.

  - `string vaultID`

    ID of the vault that owns this credential.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Deleted Event Data

- `class BetaWebhookVaultCredentialDeletedEventData`

  - `"vault_credential.deleted" type`

  - `string organizationID`

  - `string vaultCredentialID`

    ID of the vault credential that triggered the event.

  - `string vaultID`

    ID of the vault that owns this credential.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Refresh Failed Event Data

- `class BetaWebhookVaultCredentialRefreshFailedEventData`

  - `"vault_credential.refresh_failed" type`

  - `string organizationID`

  - `string vaultCredentialID`

    ID of the vault credential that triggered the event.

  - `string vaultID`

    ID of the vault that owns this credential.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Deleted Event Data

- `class BetaWebhookVaultDeletedEventData`

  - `"vault.deleted" type`

  - `string organizationID`

  - `string vaultID`

    ID of the vault that triggered the event.

  - `string workspaceID`

  - `string id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.
