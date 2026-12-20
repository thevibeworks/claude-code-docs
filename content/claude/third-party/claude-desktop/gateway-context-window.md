---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Context window and compaction on an LLM gateway

> Let Claude Desktop sessions use a model's full context window through an LLM gateway, and control when long conversations compact

Sessions in the Claude and Code tabs keep a long conversation within the model's context window by compacting it. To compact, the session sends one request that asks the model to summarize the conversation so far, then continues from the summary.

For compaction to work through your [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md), the gateway needs to [stream responses](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#streaming-and-timeouts), [return the provider's `usage` object](https://claude.com/docs/third-party/claude-desktop/gateway-requirements#usage-fields), and [forward errors unchanged](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#error-forwarding).

## The context window that a session assumes

Through a gateway, a session can't read the model's real context window from the provider, so it assumes one from the model ID and the entry that the user picked in the model picker.

| Entry in the model picker | Model ID | Window that the session assumes |
| - | - | - |
| Standard entry | A model that the session recognizes as having a [native 1M context window](https://code.claude.com/docs/en/model-config#context-window-behind-a-gateway) | 1M tokens |
| Standard entry | Any other model ID without `behavesAs`, including an ID the session doesn't recognize | 200K tokens |
| **1M context window** entry, or the single entry from [`prefer1m`](https://claude.com/docs/third-party/claude-desktop/models#set-a-larger-context-window-for-a-model) or [`modelPrefer1mContext`](https://claude.com/docs/third-party/claude-desktop/configuration#modelprefer1mcontext) | Any model ID | 1M tokens |

For an `inferenceModels` entry that sets `behavesAs`, see [Map an unrecognized model ID to a Claude model](https://claude.com/docs/third-party/claude-desktop/models.md#map-an-unrecognized-model-id-to-a-claude-model). On Claude Desktop versions earlier than 2.19675.0, a session assumes 200K tokens on the standard entry for every model.

If the gateway or the provider accepts less than the window a session assumes, requests past that limit fail. The session then compacts and retries only when the provider's too-long error reaches it unchanged. To make sessions compact earlier, for example when your provider serves a natively 1M model with only a 200K window, see [Set the auto-compact window](https://code.claude.com/docs/en/model-config#set-the-auto-compact-window).

## Use the 1M context window

Follow these steps for each model that your provider serves with a 1M-token context window but a session assumes 200K tokens for.

1. Declare the larger window:
   * **If you list the models in `inferenceModels`**: [set a larger context window](https://claude.com/docs/third-party/claude-desktop/models.md#set-a-larger-context-window-for-a-model) for the model
   * **If the app discovers the models from your gateway**: [mark the model](https://claude.com/docs/third-party/claude-desktop/gateway.md#optional-fields-in-the-model-list) as supporting 1M tokens in your gateway's model list, and set `modelPrefer1mContext`
2. Where you use `supports1m` or mark the model, have your gateway accept the `context-1m-2025-08-07` value in the `anthropic-beta` request header.
3. From a new session that uses the 1M window, confirm in the gateway's logs that requests above 200K input tokens succeed. Where you use `supports1m` or mark the model, also confirm that requests carry the header value.

If the gateway rejects the header value, check the error that the gateway returns:

* **A `400` whose message contains `context-1m-2025-08-07`**: the session sends the request again without the value and assumes a 200K-token window.
* **A `400` with only your gateway's own text, such as `upstream rejected the request`**: the session doesn't remove the value, and the user's first message fails.

A [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) doesn't accept `inferenceModels` in its policy's `desktop` block, so you can't set `behavesAs` or `prefer1m` on a model there. See [Extended context in Claude Desktop](https://code.claude.com/docs/en/claude-apps-gateway-config#extended-context-in-claude-desktop) instead.

## Compaction in Code sessions on 1M models

By default, a Code session compacts at an auto-compact window that Anthropic tunes per model. On a model ID that contains the name of a current model with a native 1M context window, such as `bedrock/us.anthropic.claude-opus-5`, a Code session compacts near 400K tokens. For the sessions that compact at a larger size, such as scheduled tasks, see [Sessions that run past 400K by default](https://code.claude.com/docs/en/model-config#sessions-that-run-past-400k-on-auto).

To let Code sessions use the full 1M tokens, add a `modelSettings` entry for each model version to [Claude Code managed settings](https://code.claude.com/docs/en/settings#settings-files) on each device. For the entry's format, see [Compaction near 400K on a 1M model](https://code.claude.com/docs/en/model-config#compaction-near-400k-on-a-1m-model).

* **The device already has Claude Code managed settings**: add the entries to those settings, and leave [`parentSettingsBehavior`](https://claude.com/docs/third-party/claude-desktop/code#interaction-with-claude-code%E2%80%99s-own-managed-settings) as it is, set or unset.
* **The device has no Claude Code managed settings yet**: also set `parentSettingsBehavior` to `"merge"` in the settings that you create, so that the policy from Claude Desktop still applies.

On Claude Desktop versions earlier than 18.19841.1, a Code session on these models compacts near the [context window that the session assumes](#the-context-window-that-a-session-assumes).

## Context window for unrecognized model IDs

On a model ID that it doesn't recognize, such as a routing alias whose `inferenceModels` entry doesn't set `behavesAs`, a session compacts near 200K tokens, even when your provider accepts more. If the summary request fails, the turn stops with `Prompt is too long`. The session doesn't send the request for Claude's reply to your gateway, even when your provider would accept it. See [`Your context window is full`](https://claude.com/docs/third-party/claude-desktop/gateway-troubleshooting#your-context-window-is-full).

If the model behind the ID accepts 1M-token requests, follow [Use the 1M context window](#use-the-1m-context-window).

### Declare a window other than 1M tokens

On each device, set [`CLAUDE_CODE_MAX_CONTEXT_TOKENS`](https://code.claude.com/docs/en/model-config#which-ids-claude_code_max_context_tokens-applies-to) to the window in tokens, such as `500000`, in the `env` block of [Claude Code managed settings](https://code.claude.com/docs/en/settings#settings-files). The variable changes the window only where a session would assume 200K tokens for an ID that the session doesn't recognize. The variable does that for every ID of that kind on the device, so use the smallest window among the models behind those IDs.

* **The device already has Claude Code managed settings**: add the variable to those settings, and leave [`parentSettingsBehavior`](https://claude.com/docs/third-party/claude-desktop/code#interaction-with-claude-code%E2%80%99s-own-managed-settings) as it is, set or unset.
* **The device has no Claude Code managed settings yet**: also set `parentSettingsBehavior` to `"merge"` in the settings that you create, so that the policy from Claude Desktop still applies.
