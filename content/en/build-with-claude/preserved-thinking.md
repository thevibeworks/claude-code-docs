---
title: Preserved thinking
url: https://platform.claude.com/docs/en/build-with-claude/preserved-thinking
description: On Claude models that run the prefix check, preserved thinking determines whether the model can use a thinking block you send back from an earlier turn.
featureMetadata:
  status: stable
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-haiku-5-5
  supportedPlatforms:
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

Claude can build on its reasoning from earlier turns when your code sends the thinking blocks back. *Preserved thinking* determines which of those blocks it can use. On [models with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes), usable blocks stay in context and are billed as input. [Send assistant turns back exactly](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions#append-assistant-turns-exactly-as-returned) as the API returned them.

If a request already failed with `The block is bound to a different conversation`, start at [Fix a thinking block bound to a different conversation](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation).

## What a thinking block is tied to

On these models, a thinking block is tied to the following:

* **What came before it:** `system`, `tools`, and every earlier message. If any of them changes, the block fails the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check), and the request can get a 400 error. So only add to a conversation (see [Change tools or instructions without failing the prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions)).
* **The model:** a model reads only some other models’ thinking blocks (see [Which model switches keep the reasoning](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#which-model-switches-keep-reasoning)).
* **The account:** blocks from some models are tied to an account (see [Accounts and cloud platforms](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#account-bound-thinking)).

[`prefix_mismatch_behavior`](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#preserved-thinking-controls) chooses whether a request that fails the prefix check gets a 400 error or the API drops the failing blocks. The response’s [`input_transformations`](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#input-transformations) lists thinking blocks the API dropped or let through. Dropping thinking has a cost (see [What dropping thinking costs](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#drop-block-cost)).

## Switch models and back

Change the model ID and keep sending the whole conversation. Don’t remove thinking, and don’t keep a separate history for each model.

A thinking block that the new model can’t use never causes an error. The API drops it for that request and doesn’t bill it, and Claude answers without that reasoning. For example, Claude Opus 5.5 can’t read Claude Fable 5.1’s blocks:

<Frame>
  ![One history sent to Claude Fable 5.1, Claude Opus 5.5, then Claude Fable 5.1: its blocks are dropped once, then read again](https://platform.claude.com/docs/images/preserved-thinking-switch-and-back.svg)

  * Three requests
    * On Claude Fable 5.1
      * On Claude Fable 5.1
        * message 1
          * thinking 1, read
        * message 2
          * thinking 2, new
    * Switch to Claude Opus 5.5
      * Switch to Claude Opus 5.5
        * message 1
          * thinking 1, not read
        * message 2
          * thinking 2, not read
        * message 3
          * thinking 3, new
      * not read, no error
    * Back on Claude Fable 5.1
      * Back on Claude Fable 5.1
        * message 1
          * thinking 1, read
        * message 2
          * thinking 2, read
        * message 3
          * thinking 3, read
        * message 4
          * thinking 4, new
      * read again
  * Key
    * your message
    * thinking, read
    * new on this turn
    * thinking, not read
</Frame>

When you switch back, Claude Fable 5.1 reads its blocks again, because the API never changes your messages. A dropped block doesn’t count as a change to the conversation, so both models’ blocks stay valid. A switch loses reasoning permanently only if your code removes it.

When you plan a switch, do the following:

* **Look up the two models.** Even a switch to a more capable model can drop the reasoning, so check the [table of model switches](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#which-model-switches-keep-reasoning).
* **Check your thinking setting.** A [thinking type that the new model doesn’t accept](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#thinking-type-on-switch) causes a 400 error.
* **Keep the system prompt, tools, and earlier messages the same.** The exception is a [model that doesn’t accept system messages](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#unchosen-switches-details). On a [model with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes), a request that fails the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check) can get a 400 error.

## Switches your code doesn’t make

A router, [a fallback after a refusal](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#after-a-refusal), or a server-side fallback can switch models for you, and [another provider’s model can take a turn](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#other-provider-turns). Keep sending the whole conversation. A turn that holds a `fallback` block has its own rule. For which blocks to leave out, see [Send the turn back](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#send-the-turn-back).

Any switch can pick a model that doesn’t accept system messages. See [When a model doesn’t accept system messages](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#unchosen-switches-details).

## Accounts and cloud platforms

A move to another account or cloud platform works like a model switch: keep sending the full history. In Claude Code and the Claude Agent SDK, a conversation from another organization [can get a 403 error](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#another-organization-403).

Thinking blocks from the following models work only in the account that produced them or a linked one:

* Claude Fable 5.2
* Claude Mythos 5.2
* Claude Opus 5.6
* Claude Sonnet 5.6
* Claude Sonnet 5.5
* Claude Haiku 5.5

In any other account, the API drops those blocks and doesn’t bill them. The drop doesn’t fail the request. [What counts as your account](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#accounts-by-platform) depends on the platform.

The API can also drop [blocks from an account that isn’t in good standing](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#good-standing).

## Secrets and untrusted text

Send [a file your user wouldn’t expect Claude to trust](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions#untrusted-text) only in a `tool_result` block. When you [remove secrets, personal data, or injected text](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions#remove-sensitive-content) from your history, also remove every thinking block after the first place they appear. Claude then works without that reasoning.

## Have an agent check your code

In Claude Code, run `claude update`, then this prompt in the repository that builds your requests:

Let Claude Code check your code for you

```text
/claude-api preserved-thinking-migration
```

With another agent, give it [Change tools or instructions without failing the prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions), and ask it to fix every place where your code changes `system`, `tools`, or an earlier message between requests.

## Technical details

### Which model switches keep the reasoning

Model switches work the same way on every platform. In the following table, a checkmark means the model you move to reads the blocks, and a dash means it can’t. After several switches, read one row for each model in your history.

| From Claude model | To Claude model | To Claude model | To Claude model | To Claude model | To Claude model | To Claude model | To Claude model |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| From Claude model | Fable 5.2,<br />Mythos 5.2 | Fable 5.1,<br />Mythos 5.1 | Opus<br />5.6 | Opus<br />5.5 | Sonnet<br />5.6 | Sonnet<br />5.5 | Haiku<br />5.5 |
| Fable 5.2, Mythos 5.2 | ✅ | — | ✅ | — | — | — | — |
| Fable 5.1, Mythos 5.1 | ✅ | ✅ | — | — | — | — | — |
| Fable 5, Mythos 5 | ✅ | ✅ | — | — | — | — | — |
| Opus 5.6 | — | — | ✅ | — | — | — | — |
| Opus 5.5 | ✅ | ✅ | ✅ | ✅ | ✅ | — | — |
| Opus 5 | ✅ | ✅ | ✅ | ✅ | ✅ | — | — |
| Sonnet 5.6 | — | — | ✅ | — | ✅ | — | — |
| Sonnet 5.5 | ✅ | — | ✅ | ✅ | ✅ | ✅ | — |
| Haiku 5.5 | ✅ | — | ✅ | ✅ | ✅ | ✅ | ✅ |

If a model has no row or no column, use [Earlier models](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#earlier-models). To move a conversation between platforms, see [Accounts and cloud platforms](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#account-bound-thinking).

### Earlier models, such as Claude Opus 5 and Claude Sonnet 5

Every Claude model reads blocks from Claude Opus 4.8, Claude Sonnet 5, Claude Haiku 4.5, and earlier Claude Opus, Claude Sonnet, and Claude Haiku models.

For a switch to an earlier model, use the following table:

| To Claude model | Reads blocks only from |
| ----- | ----- |
| Opus 4.8, Sonnet 5, Haiku 4.5, and earlier Opus, Sonnet, and Haiku models | Each other |
| Opus 5 | Itself, and the models in the first row |
| Fable 5 and Mythos 5 | Each other, Mythos Preview, Opus 5, and the models in the first row |

A switch from Claude Mythos Preview keeps the reasoning only if you move to Claude Fable 5 or Claude Mythos 5.

### Thinking settings on the new model

[Models with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes) reject `thinking: {"type": "enabled"}` with a 400 error. When you move a conversation to one of them from a model whose requests set `"enabled"`, send `"adaptive"` instead. Leaving `thinking` out gives adaptive thinking on these models too.

If your requests set `"disabled"` or `"between_tools"`, check [which thinking types the new model accepts](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#thinking-types-by-model).

### When a model doesn’t accept system messages

Only [select models](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#feature-availability) accept `role: "system"` messages. Claude Opus 4.7, for example, rejects them with a 400 error. Keep the messages in your stored history, and build each request in the code that picks the model, such as your router:

* **On a model that doesn’t accept them:** Leave them out. Move any instructions or tool changes the model needs to that request’s top-level system prompt and tools.
* **Back on a model that accepts them:** Send the full stored history again, with the original system prompt and tools. Otherwise, the request can fail the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check) and get a 400 error.

On the Claude API, these temporary changes are safe on models without preserved thinking, because the check [skips those models and their blocks](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#enforcement).

### After a refusal

None of the [permitted fallback models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models) can read the refusing model’s thinking, so the fallback model answers without it. Back on the model you asked for, Claude reads both models’ thinking.

### A turn from another provider’s model

A turn from another provider’s model goes at the end, as `text` and `tool_use` content. Claude’s earlier thinking stays valid.

### What counts as your account on each platform

| Where you call Claude | Your account |
| ----- | ----- |
| Claude API, Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), or Microsoft Foundry | Your organization |
| Amazon Bedrock | Your AWS account |
| Claude Models on Google Cloud (Google managed) | Your Google Cloud project |

### A 403 error for a conversation from another organization

In Claude Code and the Claude Agent SDK, continuing a conversation from another organization can cause a 403 error on any model. To continue it, use a credential from the organization it came from.

First, unset any key or token from another organization, because it can override your other credentials (see [Authentication precedence](https://code.claude.com/docs/en/authentication#authentication-precedence)). Then use one of these:

* **On your own machine:** [Sign in](https://code.claude.com/docs/en/authentication#log-in-to-claude-code) to that organization.
* **In a workload, such as a CI job or a server:** Use that organization’s [Workload Identity Federation](https://code.claude.com/docs/en/authentication#anthropic-profiles-and-federation-credentials) settings.
* **With no sign-in or federation settings for that organization:** Use one of its [Developer API keys](https://platform.claude.com/docs/en/manage-claude/api-keys).

If you can’t access the organization the conversation came from, start a new conversation.

### Blocks from an account that isn’t in good standing

The API can drop a thinking block that another account produced if that account is no longer in good standing. The drop doesn’t fail the request, and the model answers without that block’s reasoning.

This rule applies to requests to the following models:

* Claude Fable and Claude Mythos models
* Claude Opus 5.6
* Claude Opus 5.5
* Claude Opus 5
* Claude Sonnet 5.6
* Claude Sonnet 5.5
* Claude Haiku 5.5

## Availability

Preserved thinking is available on select models.

### API support

The models with preserved thinking are in [What each model does when the prefix check fails](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes).

* **[Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages)**: Always on.
* **[Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)**: Always on.

#### Claude API, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Opus 5.6](https://platform.claude.com/docs/en/models/opus-5-6/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Sonnet 5.6](https://platform.claude.com/docs/en/models/sonnet-5-6/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview) |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.1, Claude Opus 5.5, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Amazon Bedrock (bedrock-runtime)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed), [Microsoft Foundry (hosted on Anthropic)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Mythos 5.2, Claude Fable 5.1, Claude Mythos 5.1, Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Fable 5.2, Claude Fable 5.1, Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |
| [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | Available | Claude Fable 5.2, Claude Fable 5.1, Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

#### [Microsoft Foundry (hosted on Azure)](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Available | Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5, Claude Haiku 5.5 |

## Next steps

<CardGroup cols={2}>
  <Card title="Prefix checks on thinking blocks" icon="shield" href="https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks">
    What the prefix check compares, what happens when a request fails it, and how to handle both cases.
  </Card>

  <Card title="Change tools or instructions without failing the prefix check" icon="edit" href="https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions">
    What to send instead of each change your code makes to a conversation.
  </Card>

  <Card title="Fix a thinking block bound to a different conversation" icon="wrench" href="https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation">
    Recover a failing conversation, and see what dropping thinking costs.
  </Card>
</CardGroup>
