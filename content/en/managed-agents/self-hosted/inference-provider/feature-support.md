---
title: Feature support by inference provider
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider/feature-support
description: Check which inference providers support web tools, inference regions, model fallback, and fast mode in self-hosted Claude Managed Agents.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

Some features of self-hosted Claude Managed Agents depend on the [inference provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider) that answers your server’s model calls. Check them before you choose or switch providers, because a missing feature doesn’t always cause an error.

This page names providers by their `inference.provider` value: `anthropic` (the Claude API), `bedrock`, `vertex`, `foundry`, or `gateway` (your own model gateway, which also has a [`format` setting](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#model-gateway)). Support can also vary by model and region, so check your provider’s documentation too.

## Web tools

After you [turn on web tools](https://platform.claude.com/docs/en/managed-agents/self-hosted/web-tools#turn-on-web-tools), each tool is available with these providers:

| Tool | Supported providers |
| ----- | ----- |
| `web_search` | `anthropic`, `vertex`, `foundry`, and `gateway` with the `anthropic-messages` format |
| `web_fetch` | `anthropic`, `foundry`, and `gateway` with the `anthropic-messages` format |

With any other provider or format, agents run without the tool. You get no error, and the agent’s definition still lists the tool. To give those agents web access, use a [custom tool](https://platform.claude.com/docs/en/managed-agents/tools#custom-tools) or an [MCP server](https://platform.claude.com/docs/en/managed-agents/self-hosted/mcp-servers).

## Inference region

With `anthropic`, an agent can [pin the region where inference runs](https://platform.claude.com/docs/en/managed-agents/agent-setup#pin-the-inference-geo) by setting `inference_geo` (java, php: `inferenceGeo`; csharp, go: `InferenceGeo`). With any other provider, your server refuses requests that set the field.

<Warning>
  Before you switch from `anthropic`, check that the new provider runs in the region that your agents pin. Existing agents keep running and still show their region, but your server ignores it without warning.
</Warning>

## Model fallback

With `anthropic`, another Claude model can answer a request that a safety classifier declines. Your server requests this [server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) by default, except for agents that pin a region. Anthropic chooses the fallback model, which might be less capable than the agent’s own.

No event reports a fallback. If a fallback model wrote the latest reply, retrieving the session shows that model’s ID in place of the agent’s own.

To allow only the models that your agents name, set `inference.model_fallback` to `false` and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file). A declined request then ends the turn with a refusal, as it does with every other provider. Remove the setting before you switch providers, because only `anthropic` accepts it.

## Fast mode

An agent requests [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) by setting `speed` (csharp, go: `Speed`) to `"fast"`. Leave the field out unless both of these are true:

* **Your server accepts fast mode for the model:** Otherwise, saving the agent fails with `fast speed not supported for model`. If your server stops accepting it, such as after a provider switch, existing agents run at standard speed with no error.
* **Your provider serves the model in fast mode:** Otherwise, you can save the agent, but its turns can fail.

### Models that accept fast mode

With `anthropic` or a model gateway that uses the `anthropic-messages` format, your server accepts fast mode for these models by default:

* Claude Fable 5.2
* Claude Opus 5.5
* Claude Opus 5

Claude Opus 4.6 also accepts the setting but [runs at standard speed](https://platform.claude.com/docs/en/build-with-claude/fast-mode#checking-which-speed-was-used). Your server refuses it for Claude Opus 4.8, as the Claude API does.

With `bedrock` or with a model gateway in any other format, fast mode is off by default. If your provider serves it for a model, set `fast_supported` to `true` in that [model’s entry](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#model-entries). Fast mode is not available with `vertex`.

### Fast mode on Microsoft Foundry

With `foundry`, fast mode is a separate model. Every request to that model runs in fast mode and costs more than the standard price. Don’t set `fast_supported` on the standard `claude-opus-5-5` model, or every turn fails for agents that request fast mode.

To run Claude Opus 5.5 in fast mode, follow these steps:

1. In Microsoft Foundry, deploy the `claude-opus-5-5-fast` model under that name.

2. Add the model’s ID to your [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go) and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file):

   ```yaml
   models:
     settings:
       claude-opus-5-5-fast: {}
   ```

3. Set each agent’s model to `claude-opus-5-5-fast` and leave out `speed` (csharp, go: `Speed`).

## Other features

Custom tools, MCP tools, and the tools that your workers run are available with every provider.

[Async tools](https://platform.claude.com/docs/en/managed-agents/async-tools) are available with `anthropic`, `bedrock`, `vertex`, and `foundry`. With `gateway` or in AWS GovCloud, leave out `async_tools` (java, php: `asyncTools`; csharp, go: `AsyncTools`) when you create a session.

If you plan to use risk detection, check your provider against the [risk detection availability details](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#availability-details).

## Next steps

<CardGroup cols={2}>
  <Card title="Inference provider" icon="cloud" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider">
    Connect your server to a cloud provider or model gateway.
  </Card>
</CardGroup>
