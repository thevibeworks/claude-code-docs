---
title: Webhooks
url: https://platform.claude.com/docs/en/api/go/beta/webhooks
---

# Webhooks

## Unwrap

`client.Beta.Webhooks.Unwrap(payload, headers) (*UnwrapWebhookEvent, error)`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

### Parameters

- `payload []byte`

  The body of the incoming webhook request, exactly as received: the signature is computed over these bytes.

- `headers http.Header`

  The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.

### Returns

- `type UnwrapWebhookEvent`

  - `Type Event`

    Object type. Always `event` for webhook payloads.

  - `ID string`

    Unique event identifier for idempotency.

  - `CreatedAt Time`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `Data BetaWebhookEventDataUnion`

    - `type BetaWebhookSessionCreatedEventData`

      - `Type SessionCreated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionPendingEventData`

      - `Type SessionPending`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionRunningEventData`

      - `Type SessionRunning`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionIdledEventData`

      - `Type SessionIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionRequiresActionEventData`

      - `Type SessionRequiresAction`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionArchivedEventData`

      - `Type SessionArchived`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionDeletedEventData`

      - `Type SessionDeleted`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusRescheduledEventData`

      - `Type SessionStatusRescheduled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusRunStartedEventData`

      - `Type SessionStatusRunStarted`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusIdledEventData`

      - `Type SessionStatusIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusTerminatedEventData`

      - `Type SessionStatusTerminated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadCreatedEventData`

      - `Type SessionThreadCreated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadIdledEventData`

      - `Type SessionThreadIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadTerminatedEventData`

      - `Type SessionThreadTerminated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `Type SessionOutcomeEvaluationEnded`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCreatedEventData`

      - `Type VaultCreated`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultArchivedEventData`

      - `Type VaultArchived`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultDeletedEventData`

      - `Type VaultDeleted`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialCreatedEventData`

      - `Type VaultCredentialCreated`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialArchivedEventData`

      - `Type VaultCredentialArchived`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialDeletedEventData`

      - `Type VaultCredentialDeleted`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialRefreshFailedEventData`

      - `Type VaultCredentialRefreshFailed`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionUpdatedEventData`

      - `Type SessionUpdated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentCreatedEventData`

      - `Type AgentCreated`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentArchivedEventData`

      - `Type AgentArchived`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentDeletedEventData`

      - `Type AgentDeleted`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentPausedEventData`

      - `Type DeploymentPaused`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunFailedEventData`

      - `Type DeploymentRunFailed`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentCreatedEventData`

      - `Type DeploymentCreated`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentUpdatedEventData`

      - `Type DeploymentUpdated`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentUnpausedEventData`

      - `Type DeploymentUnpaused`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentUpdatedEventData`

      - `Type AgentUpdated`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentArchivedEventData`

      - `Type DeploymentArchived`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunStartedEventData`

      - `Type DeploymentRunStarted`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentDeletedEventData`

      - `Type DeploymentDeleted`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunSucceededEventData`

      - `Type DeploymentRunSucceeded`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentCreatedEventData`

      - `Type EnvironmentCreated`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentUpdatedEventData`

      - `Type EnvironmentUpdated`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentArchivedEventData`

      - `Type EnvironmentArchived`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentDeletedEventData`

      - `Type EnvironmentDeleted`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreCreatedEventData`

      - `Type MemoryStoreCreated`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreArchivedEventData`

      - `Type MemoryStoreArchived`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreDeletedEventData`

      - `Type MemoryStoreDeleted`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionBudgetReachedEventData`

      - `Type SessionBudgetReached`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `Type UserProfileEnforcementActionOpened`

      - `EnforcementActionID string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile the enforcement action is on.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `Type UserProfileEnforcementActionResolved`

      - `EnforcementActionID string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile the enforcement action is on.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `Type UserProfileProgramStatusUpdated`

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile that triggered the event.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalKeyFailedEventData`

      - `Type ExternalKeyFailed`

      - `ExternalKeyID string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalKeyRecoveredEventData`

      - `Type ExternalKeyRecovered`

      - `ExternalKeyID string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalStorageFailedEventData`

      - `Type ExternalStorageFailed`

      - `ExternalStorageID string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalStorageRecoveredEventData`

      - `Type ExternalStorageRecovered`

      - `ExternalStorageID string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Example

```go
package main

import (
	"fmt"
	"net/http"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/option"
)

func main() {
	client := anthropic.NewClient(
		option.WithAPIKey("my-anthropic-api-key"),
	)
	// Replace these with the raw body and the HTTP headers of the incoming webhook request.
	payload := []byte(`{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}`)
	headers := http.Header{}
	headers.Set("webhook-id", "msg_0123456789")
	headers.Set("webhook-timestamp", "1773568800")
	headers.Set("webhook-signature", "v1,ZmFrZS1zaWduYXR1cmU=")
	event, err := client.Beta.Webhooks.Unwrap(payload, headers)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", event)
}
```

## Parse Unverified

`client.Beta.Webhooks.ParseUnverified(payload) (*UnwrapWebhookEvent, error)`

Parses a webhook payload into an event without verifying its signature. Prefer `unwrap()` unless
you have already verified the signature yourself.

### Parameters

- `payload []byte`

  The raw JSON body of the incoming webhook request.

### Returns

- `type UnwrapWebhookEvent`

  - `Type Event`

    Object type. Always `event` for webhook payloads.

  - `ID string`

    Unique event identifier for idempotency.

  - `CreatedAt Time`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `Data BetaWebhookEventDataUnion`

    - `type BetaWebhookSessionCreatedEventData`

      - `Type SessionCreated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionPendingEventData`

      - `Type SessionPending`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionRunningEventData`

      - `Type SessionRunning`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionIdledEventData`

      - `Type SessionIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionRequiresActionEventData`

      - `Type SessionRequiresAction`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionArchivedEventData`

      - `Type SessionArchived`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionDeletedEventData`

      - `Type SessionDeleted`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusRescheduledEventData`

      - `Type SessionStatusRescheduled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusRunStartedEventData`

      - `Type SessionStatusRunStarted`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusIdledEventData`

      - `Type SessionStatusIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusTerminatedEventData`

      - `Type SessionStatusTerminated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadCreatedEventData`

      - `Type SessionThreadCreated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadIdledEventData`

      - `Type SessionThreadIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadTerminatedEventData`

      - `Type SessionThreadTerminated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `Type SessionOutcomeEvaluationEnded`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCreatedEventData`

      - `Type VaultCreated`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultArchivedEventData`

      - `Type VaultArchived`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultDeletedEventData`

      - `Type VaultDeleted`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialCreatedEventData`

      - `Type VaultCredentialCreated`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialArchivedEventData`

      - `Type VaultCredentialArchived`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialDeletedEventData`

      - `Type VaultCredentialDeleted`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialRefreshFailedEventData`

      - `Type VaultCredentialRefreshFailed`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionUpdatedEventData`

      - `Type SessionUpdated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentCreatedEventData`

      - `Type AgentCreated`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentArchivedEventData`

      - `Type AgentArchived`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentDeletedEventData`

      - `Type AgentDeleted`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentPausedEventData`

      - `Type DeploymentPaused`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunFailedEventData`

      - `Type DeploymentRunFailed`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentCreatedEventData`

      - `Type DeploymentCreated`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentUpdatedEventData`

      - `Type DeploymentUpdated`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentUnpausedEventData`

      - `Type DeploymentUnpaused`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentUpdatedEventData`

      - `Type AgentUpdated`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentArchivedEventData`

      - `Type DeploymentArchived`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunStartedEventData`

      - `Type DeploymentRunStarted`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentDeletedEventData`

      - `Type DeploymentDeleted`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunSucceededEventData`

      - `Type DeploymentRunSucceeded`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentCreatedEventData`

      - `Type EnvironmentCreated`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentUpdatedEventData`

      - `Type EnvironmentUpdated`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentArchivedEventData`

      - `Type EnvironmentArchived`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentDeletedEventData`

      - `Type EnvironmentDeleted`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreCreatedEventData`

      - `Type MemoryStoreCreated`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreArchivedEventData`

      - `Type MemoryStoreArchived`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreDeletedEventData`

      - `Type MemoryStoreDeleted`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionBudgetReachedEventData`

      - `Type SessionBudgetReached`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `Type UserProfileEnforcementActionOpened`

      - `EnforcementActionID string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile the enforcement action is on.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `Type UserProfileEnforcementActionResolved`

      - `EnforcementActionID string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile the enforcement action is on.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `Type UserProfileProgramStatusUpdated`

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile that triggered the event.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalKeyFailedEventData`

      - `Type ExternalKeyFailed`

      - `ExternalKeyID string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalKeyRecoveredEventData`

      - `Type ExternalKeyRecovered`

      - `ExternalKeyID string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalStorageFailedEventData`

      - `Type ExternalStorageFailed`

      - `ExternalStorageID string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalStorageRecoveredEventData`

      - `Type ExternalStorageRecovered`

      - `ExternalStorageID string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Example

```go
package main

import (
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/option"
)

func main() {
	client := anthropic.NewClient(
		option.WithAPIKey("my-anthropic-api-key"),
	)
	// Replace this with the raw body of the incoming webhook request.
	payload := []byte(`{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}`)
	event, err := client.Beta.Webhooks.ParseUnverified(payload)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", event)
}
```

## Domain types

### Beta Webhook Agent Archived Event Data

- `type BetaWebhookAgentArchivedEventData`

  - `Type AgentArchived`

  - `AgentID string`

    ID of the agent that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Created Event Data

- `type BetaWebhookAgentCreatedEventData`

  - `Type AgentCreated`

  - `AgentID string`

    ID of the agent that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Deleted Event Data

- `type BetaWebhookAgentDeletedEventData`

  - `Type AgentDeleted`

  - `AgentID string`

    ID of the agent that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Updated Event Data

- `type BetaWebhookAgentUpdatedEventData`

  - `Type AgentUpdated`

  - `AgentID string`

    ID of the agent that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Archived Event Data

- `type BetaWebhookDeploymentArchivedEventData`

  - `Type DeploymentArchived`

  - `DeploymentID string`

    ID of the deployment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Created Event Data

- `type BetaWebhookDeploymentCreatedEventData`

  - `Type DeploymentCreated`

  - `DeploymentID string`

    ID of the deployment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Deleted Event Data

- `type BetaWebhookDeploymentDeletedEventData`

  - `Type DeploymentDeleted`

  - `DeploymentID string`

    ID of the deployment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Paused Event Data

- `type BetaWebhookDeploymentPausedEventData`

  - `Type DeploymentPaused`

  - `DeploymentID string`

    ID of the deployment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Failed Event Data

- `type BetaWebhookDeploymentRunFailedEventData`

  - `Type DeploymentRunFailed`

  - `DeploymentRunID string`

    ID of the deployment run that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Started Event Data

- `type BetaWebhookDeploymentRunStartedEventData`

  - `Type DeploymentRunStarted`

  - `DeploymentRunID string`

    ID of the deployment run that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Succeeded Event Data

- `type BetaWebhookDeploymentRunSucceededEventData`

  - `Type DeploymentRunSucceeded`

  - `DeploymentRunID string`

    ID of the deployment run that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Unpaused Event Data

- `type BetaWebhookDeploymentUnpausedEventData`

  - `Type DeploymentUnpaused`

  - `DeploymentID string`

    ID of the deployment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Updated Event Data

- `type BetaWebhookDeploymentUpdatedEventData`

  - `Type DeploymentUpdated`

  - `DeploymentID string`

    ID of the deployment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Archived Event Data

- `type BetaWebhookEnvironmentArchivedEventData`

  - `Type EnvironmentArchived`

  - `EnvironmentID string`

    ID of the environment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Created Event Data

- `type BetaWebhookEnvironmentCreatedEventData`

  - `Type EnvironmentCreated`

  - `EnvironmentID string`

    ID of the environment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Deleted Event Data

- `type BetaWebhookEnvironmentDeletedEventData`

  - `Type EnvironmentDeleted`

  - `EnvironmentID string`

    ID of the environment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Updated Event Data

- `type BetaWebhookEnvironmentUpdatedEventData`

  - `Type EnvironmentUpdated`

  - `EnvironmentID string`

    ID of the environment that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Event

- `type UnwrapWebhookEvent`

  - `Type Event`

    Object type. Always `event` for webhook payloads.

  - `ID string`

    Unique event identifier for idempotency.

  - `CreatedAt Time`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `Data BetaWebhookEventDataUnion`

    - `type BetaWebhookSessionCreatedEventData`

      - `Type SessionCreated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionPendingEventData`

      - `Type SessionPending`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionRunningEventData`

      - `Type SessionRunning`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionIdledEventData`

      - `Type SessionIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionRequiresActionEventData`

      - `Type SessionRequiresAction`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionArchivedEventData`

      - `Type SessionArchived`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionDeletedEventData`

      - `Type SessionDeleted`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusRescheduledEventData`

      - `Type SessionStatusRescheduled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusRunStartedEventData`

      - `Type SessionStatusRunStarted`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusIdledEventData`

      - `Type SessionStatusIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionStatusTerminatedEventData`

      - `Type SessionStatusTerminated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadCreatedEventData`

      - `Type SessionThreadCreated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadIdledEventData`

      - `Type SessionThreadIdled`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionThreadTerminatedEventData`

      - `Type SessionThreadTerminated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `SessionThreadID string`

        ID of the session thread this event refers to.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `Type SessionOutcomeEvaluationEnded`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCreatedEventData`

      - `Type VaultCreated`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultArchivedEventData`

      - `Type VaultArchived`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultDeletedEventData`

      - `Type VaultDeleted`

      - `OrganizationID string`

      - `VaultID string`

        ID of the vault that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialCreatedEventData`

      - `Type VaultCredentialCreated`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialArchivedEventData`

      - `Type VaultCredentialArchived`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialDeletedEventData`

      - `Type VaultCredentialDeleted`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookVaultCredentialRefreshFailedEventData`

      - `Type VaultCredentialRefreshFailed`

      - `OrganizationID string`

      - `VaultCredentialID string`

        ID of the vault credential that triggered the event.

      - `VaultID string`

        ID of the vault that owns this credential.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionUpdatedEventData`

      - `Type SessionUpdated`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentCreatedEventData`

      - `Type AgentCreated`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentArchivedEventData`

      - `Type AgentArchived`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentDeletedEventData`

      - `Type AgentDeleted`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentPausedEventData`

      - `Type DeploymentPaused`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunFailedEventData`

      - `Type DeploymentRunFailed`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentCreatedEventData`

      - `Type DeploymentCreated`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentUpdatedEventData`

      - `Type DeploymentUpdated`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentUnpausedEventData`

      - `Type DeploymentUnpaused`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookAgentUpdatedEventData`

      - `Type AgentUpdated`

      - `AgentID string`

        ID of the agent that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentArchivedEventData`

      - `Type DeploymentArchived`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunStartedEventData`

      - `Type DeploymentRunStarted`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentDeletedEventData`

      - `Type DeploymentDeleted`

      - `DeploymentID string`

        ID of the deployment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookDeploymentRunSucceededEventData`

      - `Type DeploymentRunSucceeded`

      - `DeploymentRunID string`

        ID of the deployment run that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentCreatedEventData`

      - `Type EnvironmentCreated`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentUpdatedEventData`

      - `Type EnvironmentUpdated`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentArchivedEventData`

      - `Type EnvironmentArchived`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookEnvironmentDeletedEventData`

      - `Type EnvironmentDeleted`

      - `EnvironmentID string`

        ID of the environment that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreCreatedEventData`

      - `Type MemoryStoreCreated`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreArchivedEventData`

      - `Type MemoryStoreArchived`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookMemoryStoreDeletedEventData`

      - `Type MemoryStoreDeleted`

      - `MemoryStoreID string`

        ID of the memory store that triggered the event.

      - `OrganizationID string`

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookSessionBudgetReachedEventData`

      - `Type SessionBudgetReached`

      - `OrganizationID string`

      - `SessionID string`

        ID of the session that triggered the event.

      - `WorkspaceID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `Type UserProfileEnforcementActionOpened`

      - `EnforcementActionID string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile the enforcement action is on.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `Type UserProfileEnforcementActionResolved`

      - `EnforcementActionID string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile the enforcement action is on.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `Type UserProfileProgramStatusUpdated`

      - `OrganizationID string`

      - `UserProfileID string`

        ID of the user profile that triggered the event.

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalKeyFailedEventData`

      - `Type ExternalKeyFailed`

      - `ExternalKeyID string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalKeyRecoveredEventData`

      - `Type ExternalKeyRecovered`

      - `ExternalKeyID string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalStorageFailedEventData`

      - `Type ExternalStorageFailed`

      - `ExternalStorageID string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `type BetaWebhookExternalStorageRecoveredEventData`

      - `Type ExternalStorageRecovered`

      - `ExternalStorageID string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `OrganizationID string`

      - `ID string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Beta Webhook Event Data

- `type BetaWebhookEventDataUnion interface{…}`

  - `type BetaWebhookSessionCreatedEventData`

    - `Type SessionCreated`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionPendingEventData`

    - `Type SessionPending`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionRunningEventData`

    - `Type SessionRunning`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionIdledEventData`

    - `Type SessionIdled`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionRequiresActionEventData`

    - `Type SessionRequiresAction`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionArchivedEventData`

    - `Type SessionArchived`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionDeletedEventData`

    - `Type SessionDeleted`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionStatusRescheduledEventData`

    - `Type SessionStatusRescheduled`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionStatusRunStartedEventData`

    - `Type SessionStatusRunStarted`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionStatusIdledEventData`

    - `Type SessionStatusIdled`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionStatusTerminatedEventData`

    - `Type SessionStatusTerminated`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionThreadCreatedEventData`

    - `Type SessionThreadCreated`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `SessionThreadID string`

      ID of the session thread this event refers to.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionThreadIdledEventData`

    - `Type SessionThreadIdled`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `SessionThreadID string`

      ID of the session thread this event refers to.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionThreadTerminatedEventData`

    - `Type SessionThreadTerminated`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `SessionThreadID string`

      ID of the session thread this event refers to.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionOutcomeEvaluationEndedEventData`

    - `Type SessionOutcomeEvaluationEnded`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookVaultCreatedEventData`

    - `Type VaultCreated`

    - `OrganizationID string`

    - `VaultID string`

      ID of the vault that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookVaultArchivedEventData`

    - `Type VaultArchived`

    - `OrganizationID string`

    - `VaultID string`

      ID of the vault that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookVaultDeletedEventData`

    - `Type VaultDeleted`

    - `OrganizationID string`

    - `VaultID string`

      ID of the vault that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookVaultCredentialCreatedEventData`

    - `Type VaultCredentialCreated`

    - `OrganizationID string`

    - `VaultCredentialID string`

      ID of the vault credential that triggered the event.

    - `VaultID string`

      ID of the vault that owns this credential.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookVaultCredentialArchivedEventData`

    - `Type VaultCredentialArchived`

    - `OrganizationID string`

    - `VaultCredentialID string`

      ID of the vault credential that triggered the event.

    - `VaultID string`

      ID of the vault that owns this credential.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookVaultCredentialDeletedEventData`

    - `Type VaultCredentialDeleted`

    - `OrganizationID string`

    - `VaultCredentialID string`

      ID of the vault credential that triggered the event.

    - `VaultID string`

      ID of the vault that owns this credential.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookVaultCredentialRefreshFailedEventData`

    - `Type VaultCredentialRefreshFailed`

    - `OrganizationID string`

    - `VaultCredentialID string`

      ID of the vault credential that triggered the event.

    - `VaultID string`

      ID of the vault that owns this credential.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionUpdatedEventData`

    - `Type SessionUpdated`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookAgentCreatedEventData`

    - `Type AgentCreated`

    - `AgentID string`

      ID of the agent that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookAgentArchivedEventData`

    - `Type AgentArchived`

    - `AgentID string`

      ID of the agent that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookAgentDeletedEventData`

    - `Type AgentDeleted`

    - `AgentID string`

      ID of the agent that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentPausedEventData`

    - `Type DeploymentPaused`

    - `DeploymentID string`

      ID of the deployment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentRunFailedEventData`

    - `Type DeploymentRunFailed`

    - `DeploymentRunID string`

      ID of the deployment run that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentCreatedEventData`

    - `Type DeploymentCreated`

    - `DeploymentID string`

      ID of the deployment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentUpdatedEventData`

    - `Type DeploymentUpdated`

    - `DeploymentID string`

      ID of the deployment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentUnpausedEventData`

    - `Type DeploymentUnpaused`

    - `DeploymentID string`

      ID of the deployment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookAgentUpdatedEventData`

    - `Type AgentUpdated`

    - `AgentID string`

      ID of the agent that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentArchivedEventData`

    - `Type DeploymentArchived`

    - `DeploymentID string`

      ID of the deployment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentRunStartedEventData`

    - `Type DeploymentRunStarted`

    - `DeploymentRunID string`

      ID of the deployment run that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentDeletedEventData`

    - `Type DeploymentDeleted`

    - `DeploymentID string`

      ID of the deployment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookDeploymentRunSucceededEventData`

    - `Type DeploymentRunSucceeded`

    - `DeploymentRunID string`

      ID of the deployment run that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookEnvironmentCreatedEventData`

    - `Type EnvironmentCreated`

    - `EnvironmentID string`

      ID of the environment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookEnvironmentUpdatedEventData`

    - `Type EnvironmentUpdated`

    - `EnvironmentID string`

      ID of the environment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookEnvironmentArchivedEventData`

    - `Type EnvironmentArchived`

    - `EnvironmentID string`

      ID of the environment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookEnvironmentDeletedEventData`

    - `Type EnvironmentDeleted`

    - `EnvironmentID string`

      ID of the environment that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookMemoryStoreCreatedEventData`

    - `Type MemoryStoreCreated`

    - `MemoryStoreID string`

      ID of the memory store that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookMemoryStoreArchivedEventData`

    - `Type MemoryStoreArchived`

    - `MemoryStoreID string`

      ID of the memory store that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookMemoryStoreDeletedEventData`

    - `Type MemoryStoreDeleted`

    - `MemoryStoreID string`

      ID of the memory store that triggered the event.

    - `OrganizationID string`

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookSessionBudgetReachedEventData`

    - `Type SessionBudgetReached`

    - `OrganizationID string`

    - `SessionID string`

      ID of the session that triggered the event.

    - `WorkspaceID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookUserProfileEnforcementActionOpenedEventData`

    - `Type UserProfileEnforcementActionOpened`

    - `EnforcementActionID string`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `OrganizationID string`

    - `UserProfileID string`

      ID of the user profile the enforcement action is on.

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookUserProfileEnforcementActionResolvedEventData`

    - `Type UserProfileEnforcementActionResolved`

    - `EnforcementActionID string`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `OrganizationID string`

    - `UserProfileID string`

      ID of the user profile the enforcement action is on.

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookUserProfileProgramStatusUpdatedEventData`

    - `Type UserProfileProgramStatusUpdated`

    - `OrganizationID string`

    - `UserProfileID string`

      ID of the user profile that triggered the event.

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookExternalKeyFailedEventData`

    - `Type ExternalKeyFailed`

    - `ExternalKeyID string`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `OrganizationID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookExternalKeyRecoveredEventData`

    - `Type ExternalKeyRecovered`

    - `ExternalKeyID string`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `OrganizationID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookExternalStorageFailedEventData`

    - `Type ExternalStorageFailed`

    - `ExternalStorageID string`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `OrganizationID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `type BetaWebhookExternalStorageRecoveredEventData`

    - `Type ExternalStorageRecovered`

    - `ExternalStorageID string`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `OrganizationID string`

    - `ID string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Failed Event Data

- `type BetaWebhookExternalKeyFailedEventData`

  - `Type ExternalKeyFailed`

  - `ExternalKeyID string`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `OrganizationID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Recovered Event Data

- `type BetaWebhookExternalKeyRecoveredEventData`

  - `Type ExternalKeyRecovered`

  - `ExternalKeyID string`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `OrganizationID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Failed Event Data

- `type BetaWebhookExternalStorageFailedEventData`

  - `Type ExternalStorageFailed`

  - `ExternalStorageID string`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `OrganizationID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Recovered Event Data

- `type BetaWebhookExternalStorageRecoveredEventData`

  - `Type ExternalStorageRecovered`

  - `ExternalStorageID string`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `OrganizationID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Archived Event Data

- `type BetaWebhookMemoryStoreArchivedEventData`

  - `Type MemoryStoreArchived`

  - `MemoryStoreID string`

    ID of the memory store that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Created Event Data

- `type BetaWebhookMemoryStoreCreatedEventData`

  - `Type MemoryStoreCreated`

  - `MemoryStoreID string`

    ID of the memory store that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Deleted Event Data

- `type BetaWebhookMemoryStoreDeletedEventData`

  - `Type MemoryStoreDeleted`

  - `MemoryStoreID string`

    ID of the memory store that triggered the event.

  - `OrganizationID string`

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Archived Event Data

- `type BetaWebhookSessionArchivedEventData`

  - `Type SessionArchived`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Budget Reached Event Data

- `type BetaWebhookSessionBudgetReachedEventData`

  - `Type SessionBudgetReached`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Created Event Data

- `type BetaWebhookSessionCreatedEventData`

  - `Type SessionCreated`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Deleted Event Data

- `type BetaWebhookSessionDeletedEventData`

  - `Type SessionDeleted`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Idled Event Data

- `type BetaWebhookSessionIdledEventData`

  - `Type SessionIdled`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Outcome Evaluation Ended Event Data

- `type BetaWebhookSessionOutcomeEvaluationEndedEventData`

  - `Type SessionOutcomeEvaluationEnded`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Pending Event Data

- `type BetaWebhookSessionPendingEventData`

  - `Type SessionPending`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Requires Action Event Data

- `type BetaWebhookSessionRequiresActionEventData`

  - `Type SessionRequiresAction`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Running Event Data

- `type BetaWebhookSessionRunningEventData`

  - `Type SessionRunning`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Idled Event Data

- `type BetaWebhookSessionStatusIdledEventData`

  - `Type SessionStatusIdled`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Rescheduled Event Data

- `type BetaWebhookSessionStatusRescheduledEventData`

  - `Type SessionStatusRescheduled`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Run Started Event Data

- `type BetaWebhookSessionStatusRunStartedEventData`

  - `Type SessionStatusRunStarted`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Terminated Event Data

- `type BetaWebhookSessionStatusTerminatedEventData`

  - `Type SessionStatusTerminated`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Created Event Data

- `type BetaWebhookSessionThreadCreatedEventData`

  - `Type SessionThreadCreated`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `SessionThreadID string`

    ID of the session thread this event refers to.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Idled Event Data

- `type BetaWebhookSessionThreadIdledEventData`

  - `Type SessionThreadIdled`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `SessionThreadID string`

    ID of the session thread this event refers to.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Terminated Event Data

- `type BetaWebhookSessionThreadTerminatedEventData`

  - `Type SessionThreadTerminated`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `SessionThreadID string`

    ID of the session thread this event refers to.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Updated Event Data

- `type BetaWebhookSessionUpdatedEventData`

  - `Type SessionUpdated`

  - `OrganizationID string`

  - `SessionID string`

    ID of the session that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Opened Event Data

- `type BetaWebhookUserProfileEnforcementActionOpenedEventData`

  - `Type UserProfileEnforcementActionOpened`

  - `EnforcementActionID string`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `OrganizationID string`

  - `UserProfileID string`

    ID of the user profile the enforcement action is on.

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Resolved Event Data

- `type BetaWebhookUserProfileEnforcementActionResolvedEventData`

  - `Type UserProfileEnforcementActionResolved`

  - `EnforcementActionID string`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `OrganizationID string`

  - `UserProfileID string`

    ID of the user profile the enforcement action is on.

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Program Status Updated Event Data

- `type BetaWebhookUserProfileProgramStatusUpdatedEventData`

  - `Type UserProfileProgramStatusUpdated`

  - `OrganizationID string`

  - `UserProfileID string`

    ID of the user profile that triggered the event.

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Archived Event Data

- `type BetaWebhookVaultArchivedEventData`

  - `Type VaultArchived`

  - `OrganizationID string`

  - `VaultID string`

    ID of the vault that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Created Event Data

- `type BetaWebhookVaultCreatedEventData`

  - `Type VaultCreated`

  - `OrganizationID string`

  - `VaultID string`

    ID of the vault that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Archived Event Data

- `type BetaWebhookVaultCredentialArchivedEventData`

  - `Type VaultCredentialArchived`

  - `OrganizationID string`

  - `VaultCredentialID string`

    ID of the vault credential that triggered the event.

  - `VaultID string`

    ID of the vault that owns this credential.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Created Event Data

- `type BetaWebhookVaultCredentialCreatedEventData`

  - `Type VaultCredentialCreated`

  - `OrganizationID string`

  - `VaultCredentialID string`

    ID of the vault credential that triggered the event.

  - `VaultID string`

    ID of the vault that owns this credential.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Deleted Event Data

- `type BetaWebhookVaultCredentialDeletedEventData`

  - `Type VaultCredentialDeleted`

  - `OrganizationID string`

  - `VaultCredentialID string`

    ID of the vault credential that triggered the event.

  - `VaultID string`

    ID of the vault that owns this credential.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Refresh Failed Event Data

- `type BetaWebhookVaultCredentialRefreshFailedEventData`

  - `Type VaultCredentialRefreshFailed`

  - `OrganizationID string`

  - `VaultCredentialID string`

    ID of the vault credential that triggered the event.

  - `VaultID string`

    ID of the vault that owns this credential.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Deleted Event Data

- `type BetaWebhookVaultDeletedEventData`

  - `Type VaultDeleted`

  - `OrganizationID string`

  - `VaultID string`

    ID of the vault that triggered the event.

  - `WorkspaceID string`

  - `ID string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.
