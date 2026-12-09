---
title: What happens when you rotate, disable, or delete your encryption key
url: https://platform.claude.com/docs/en/manage-claude/cmek-key-lifecycle
description: What each action on your key does to your data, how soon, and whether you can undo it.
---

With customer-managed encryption keys (CMEK), your key lives in your key management service (KMS), and Claude keeps a record that points to it. Deleting the key and deleting the record are different actions.

## What each action does

<Frame>
  ![Key states: attaching is one-way, a disabled key can be re-enabled, and Anthropic can't recover data once the key is deleted.](https://platform.claude.com/docs/images/cmek/key-states.svg)

  * Key states
    * Not attached
    * In use Claude reads and writes your data
    * Unavailable Requests fail
    * Deleted Anthropic can't recover your data
  * What moves a key between states
    * Attach
      * From Not attached to In use: attach
    * Disable the key or remove access (within 1 hour)
      * From In use to Unavailable: disable the key or remove access (within 1 hour)
    * Re-enable the key or restore access
      * From Unavailable to In use: re-enable the key or restore access
    * Delete the key
      * From In use to Deleted: delete the key
    * Delete the key
      * From Unavailable to Deleted: delete the key
</Frame>

| Action | What happens | Can you undo it? |
| ----- | ----- | ----- |
| Attach the key to a workspace (on Claude Enterprise, add it to the organization) | Your key protects data written [after it takes effect](https://platform.claude.com/docs/en/manage-claude/cmek-how-it-works#when-your-key-takes-effect). On Claude Platform, attaching also locks the workspace’s [data retention setting](https://platform.claude.com/docs/en/manage-claude/cmek-data-retention#data-retention). | No. The key can’t be removed or replaced. |
| Rotate the key material within the same key | You rotate it in your KMS, on your own schedule. Rotation needs no action in Claude. | Nothing to undo. Keep earlier key versions enabled. |
| Disable the key, or remove (revoke) Anthropic’s access to it | The change can take up to 1 hour to apply, and requests in flight during that hour might still succeed. After that, requests fail. Within about an hour of disabling your key, Anthropic can no longer decrypt data your key protects. | Re-enable the key or restore Anthropic’s access. Two limits apply. See [What disabling does, and what comes back](https://platform.claude.com/docs/en/manage-claude/cmek-key-lifecycle#restore-access). |
| Delete the key in your KMS, schedule it for deletion, or destroy its key material | Anthropic can’t recover the data the key protects. | Not by Anthropic. It keeps no copy of your key. |
| Delete the key’s record in Claude (**Delete encryption key** in the Claude Console) | You can do this only while no workspace, including an archived one, uses the key. | No. |

## What disabling does, and what comes back

While the key is disabled, Messages API requests in a workspace that uses it return [a 400 error with the code `cmek_key_disabled`](https://platform.claude.com/docs/en/manage-claude/cmek-troubleshooting#cmek-key-disabled).

Re-enabling the key, or restoring Anthropic’s access to it, brings back access to the data the key protects. Two limits apply. Requests that failed while the key was disabled aren’t retried. Disabling the key doesn’t pause retention periods.

On the Claude API, an organization with [organization webhooks](https://platform.claude.com/docs/en/manage-claude/organization-webhooks#encryption-key-events) (beta) can get an event after someone disables a key or removes Anthropic’s access. It gets another when the key works again. For the cases that send no event, see [When an encryption key event might not arrive](https://platform.claude.com/docs/en/manage-claude/organization-webhooks#when-an-encryption-key-event-might-not-arrive).

## If Anthropic can’t reach your key

An outage of your KMS, for example, can stop Anthropic from reaching your key. When that happens, requests that store data under your key might still succeed for up to 1 hour. After that, they fail until Anthropic can reach your key again. On Claude Enterprise, these requests include messages in chat and in voice mode.

On the Messages API, requests that fail this way return a 503 error with the code `cmek_key_unreachable`, and you can retry them. The Message Batches API retries them for you until your key is available or the batch expires.

## Change keys or stop using CMEK

A workspace or organization can’t switch to a different key or go back to having none. On Claude Platform, you can create a new workspace with a different key, or with no key, and move your traffic to it. On Claude Enterprise, there’s no way to change keys or stop using CMEK within the organization.
