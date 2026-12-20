---
title: Unwrap
url: https://platform.claude.com/docs/en/api/go/beta/webhooks/unwrap
---

# Unwrap

`client.Beta.Webhooks.Unwrap(payload, headers) (*UnwrapWebhookEvent, error)`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

## Parameters

- `payload []byte`

  The body of the incoming webhook request, exactly as received: the signature is computed over these bytes.

- `headers http.Header`

  The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.

## Returns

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

## Example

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
