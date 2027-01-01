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

# Models and effort levels

> Which models Claude Desktop on 3P offers, the default model and its starting effort level, per-model effort caps, display names, and 1M-context variants

Claude Desktop on third-party (3P) builds the model picker in the Claude and Code tabs from your configuration. Your configuration decides which models the picker offers, which model and effort level each new conversation starts with, and which effort levels users can choose. You control all three with the keys under **Models** in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md). The [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#models) lists every field.

## Model list and default model

[`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels) lists the models the picker offers. Write each entry with the exact model ID your provider expects, such as `us.anthropic.claude-sonnet-5` on Amazon Bedrock or `claude-sonnet-5` on Google Cloud's Agent Platform. The first entry is the default model. New chats, tasks, and Code sessions start on the default model until a user picks another model. To control whether a user's choice carries over to later conversations and sessions, see [Start every conversation on the default model](#start-every-conversation-on-the-default-model).

In Claude Desktop 20.10192.0 or later, you can add entries without typing the IDs if your provider and credential kind support model discovery. In the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), click **Test model discovery**, and then add the models that the test found from the **Choose a model** menu under the model list. In Claude Desktop 20.12914.0 or later, the menu lists Claude models by name before you run the test, except on Amazon Bedrock Mantle, in AWS GovCloud Regions, and in a single region of Google Cloud's Agent Platform. If your gateway uses names of its own, add the models that the test found instead. Microsoft Foundry has no such test, so if your deployments have names of their own, enter those names. On Amazon Bedrock outside the US, a model marked **(global)** has a `global.` ID, so AWS can process its requests in any Region. To keep requests in your geography, enter an ID with that geography's prefix, such as `eu.`.

If you leave `inferenceModels` unset and your provider and credential kind support [model discovery](https://claude.com/docs/third-party/claude-desktop/configuration.md#modeldiscoveryenabled), Claude Desktop fills the picker from the provider's model list at launch. The default model then differs by provider:

* **The [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md), Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed)**: the default model is Claude Code's default model, and the picker lists that model first. Anthropic's [model catalog](https://claude.com/docs/third-party/claude-desktop/configuration.md#modelcatalogenabled) names that model, and where the app [doesn't fetch the catalog](https://claude.com/docs/third-party/claude-desktop/telemetry.md#model-catalog), the copy that ships with the app does. Before Claude Desktop 19.28495.1, a device that the Enterprise Admin Console managed used the first discovered model.
* **Other providers**: the first discovered model is the default model

Each entry is either a model ID string or an object. In an object, `name` holds the model ID and every other field is optional. These optional fields change how the picker shows the model:

* `labelOverride` sets the display name for an ID the picker can't turn into a readable name, such as a gateway routing alias or an Amazon Bedrock application inference profile ARN. Claude Desktop still sends `name` to your provider.
* `supports1m: true` adds a second entry, whose name ends in **1M**, with **1M context window** beneath it. Set it only when your deployment accepts 1M-token requests for that model. Otherwise, requests from the 1M entry fail at the provider.
* `prefer1m: true`, with `supports1m: true`, shows the model as one entry. New conversations with it use the 1M context window. To do this for every entry that sets `supports1m`, set [`modelPrefer1mContext`](https://claude.com/docs/third-party/claude-desktop/configuration#modelprefer1mcontext) to `true`. When discovery fills the picker from a gateway, that key applies to every model the gateway [marks as supporting 1M](https://claude.com/docs/third-party/claude-desktop/gateway.md#optional-fields-in-the-model-list).
* `behavesAs` names the Claude model behind an ID that Claude Desktop can't identify, such as a gateway routing alias. The picker then shows that model's **Effort** control. See [Map an unrecognized model ID to a Claude model](#map-an-unrecognized-model-id-to-a-claude-model).
* `supportsFastMode: true` lets users turn on fast mode for the model in Code sessions. See [Offer fast mode in Code](#offer-fast-mode-in-code).

On any provider, a chat, task, or Code session on an entry without `supports1m` assumes a context window that depends on the model ID:

* **An ID recognized as a model with a native 1M context window**, such as `us.anthropic.claude-opus-5`: you don't need `supports1m` or `prefer1m`. Setting them doesn't change the assumed window. For the size at which a Code session on the model compacts, see [Compaction in Code sessions on 1M models](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#compaction-in-code-sessions-on-1m-models). For Claude Desktop versions earlier than 2.19675.0, see [The context window that a session assumes](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#the-context-window-that-a-session-assumes) on an LLM gateway. To check whether a model has a native 1M context window, see [Extended context](https://code.claude.com/docs/en/model-config#extended-context) in the Claude Code documentation, which lists the models that run with the 1M window by default.
* **An ID for a model without a native 1M context window, or an unrecognized ID whose entry doesn't set `behavesAs`**, such as `us.anthropic.claude-opus-4-6-v1` or a gateway routing alias: the assumed window is 200K tokens. If your deployment accepts 1M-token requests for the model, [set a larger context window for it](#set-a-larger-context-window-for-a-model).
* **An unrecognized ID whose entry sets [`behavesAs`](#map-an-unrecognized-model-id-to-a-claude-model)**, when sessions reach the model through an LLM gateway: the assumed window is the window of the model that `behavesAs` names.

### Turn off single models

In Claude Desktop 20.10192.0 or later, you can turn off single Claude models and leave all others available, including the ones that your provider adds later. Update your devices first, because an [earlier version doesn't recognize the key](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). Then list the models in [`deniedModels`](https://claude.com/docs/third-party/claude-desktop/configuration#deniedmodels). This example turns off every Opus model:

```json theme={null}
{
  "deniedModels": ["opus"]
}
```

The picker leaves these models out, even if `inferenceModels` lists them, and Claude Desktop starts no chat, task, or Code session on them. If the first model of your list is off, the next model that isn't off is the default model.

Each entry turns off the following:

* **`opus`, `sonnet`, `haiku`, or `fable`**: every model of that family, including later ones
* **An ID with a full version, such as `claude-opus-5-5`**: that version, with any date or provider prefix in its ID
* **An ID with only the main version, such as `claude-opus-5`**: every 5.x version of that model family
* **Any other text, such as a gateway routing alias**: only the model with exactly that ID. The name that the picker shows, such as `Opus 5.5`, therefore turns off no Claude model.

An entry that turns off a Claude model also turns off each ID in `inferenceModels` whose [`behavesAs`](#map-an-unrecognized-model-id-to-a-claude-model) names that model. If the value of `deniedModels` isn't a list, every Claude model is off until you correct the value.

`deniedModels` doesn't cover the following:

* The Claude add-in for Microsoft 365
* Claude Code in a terminal
* Subagents on an SSH host where a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts Claude Code

### Set a larger context window for a model

A session compacts a long conversation to stay within the context window that it assumes for the model, even when your provider accepts more. If your deployment accepts 1M-token requests for a model that sessions assume 200K tokens for, declare the larger window on the model's `inferenceModels` entry:

* **A gateway routing alias for a Claude model with a native 1M context window**, such as Claude Sonnet 5: set [`behavesAs`](#map-an-unrecognized-model-id-to-a-claude-model) to that model's ID. New sessions on the alias assume that model's window.
* **Any other model that your deployment serves with a 1M context window**: set `supports1m` and `prefer1m`. New chats, tasks, and Code sessions on the model request the 1M context window from your provider. With `supports1m` alone, only sessions that a user starts on the **1M context window** entry get the larger window.

The following configuration declares a larger window for two gateway routing aliases:

```json theme={null}
{
  "inferenceModels": [
    {
      "name": "acme-claude-sonnet",
      "behavesAs": "claude-sonnet-5"
    },
    {
      "name": "acme-claude-large",
      "supports1m": true,
      "prefer1m": true
    }
  ]
}
```

After users [relaunch Claude Desktop](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect) and start a new session on either alias, the session goes past 200K tokens without compacting. To confirm it in your gateway's logs, see [Use the 1M context window](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#use-the-1m-context-window).

Declare a larger window only for a model that accepts the larger requests. If the model accepts less, requests past its real limit fail at your provider. Through a gateway, the session then compacts only if the gateway forwards the provider's too-long error unchanged.

## Effort levels

An effort level sets how much thinking Claude puts into each response. Higher levels give more thorough answers but take longer and use more tokens. Users choose the level with the **Effort** control in the model picker.

Each model starts at Anthropic's recommended level unless you configure otherwise. The **Effort** control marks the starting level: **Recommended** for Anthropic's recommended level, or **Default** where your `defaultModelEffort` or `maxEffort` sets the level. Before Claude Desktop 19.28495.1, the mark is always **Default**. For a model that Claude Desktop can't identify from its ID, see [Map an unrecognized model ID to a Claude model](#map-an-unrecognized-model-id-to-a-claude-model).

### Per-model effort cap

[`maxEffort`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels) on an `inferenceModels` entry sets the highest effort level Claude Desktop offers for that model in the Claude and Code tabs. Set it to `low`, `medium`, `high`, `xhigh`, or `max`. The picker shows `xhigh` as **Extra**. The **Effort** control doesn't offer levels above the cap.

In Code sessions, the cap also limits Claude Code's own effort settings, such as a `CLAUDE_CODE_EFFORT_LEVEL` environment variable or the `/effort` command. If a model's recommended level is above its cap, the model starts at the cap. If Claude Desktop doesn't recognize the `maxEffort` value, it caps the model at low.

### Starting effort level for the default model

[`defaultModelEffort`](https://claude.com/docs/third-party/claude-desktop/configuration#defaultmodeleffort) sets the effort level the default model starts at, in place of its recommended level. Other models keep their recommended level. If you set a level the default model doesn't offer, or one above its `maxEffort`, the default model starts at the nearest lower level it offers.

In Code, the `CLAUDE_CODE_EFFORT_LEVEL` environment variable or `effortLevel` in Claude Code's settings takes priority over `defaultModelEffort`.

`defaultModelEffort` also applies when [model discovery](https://claude.com/docs/third-party/claude-desktop/configuration.md#modeldiscoveryenabled) fills the picker instead of an `inferenceModels` list.

### Map an unrecognized model ID to a Claude model

Some model IDs, such as a gateway routing alias, don't name a specific Claude model, so the picker shows no **Effort** control for them. To give such an ID the controls of the Claude model behind it, set [`behavesAs`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels) on its `inferenceModels` entry to that model's ID. In the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), enter that ID in the model's **Claude model behind this ID** field. Requires Claude Desktop 4.29.0 or later.

```json theme={null}
{
  "inferenceModels": [
    {
      "name": "acme-claude-sonnet",
      "behavesAs": "claude-sonnet-5"
    }
  ]
}
```

With this entry, the picker shows `acme-claude-sonnet` with the controls of Claude Sonnet 5: its effort levels in the Claude and Code tabs, and its **Thinking** switch in the Claude tab. The model starts at Claude Sonnet 5's recommended level, and `defaultModelEffort` and `maxEffort` still apply. Claude Desktop still sends `name` to your provider. Through an LLM gateway, sessions also assume Claude Sonnet 5's [context window](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md).

If the ID contains a Claude model version, set `behavesAs` to that same model. If the ID routes to a different model, use an ID without a version. Whatever `behavesAs` says, sessions treat both `acme-claude-sonnet-4-6` and `acme-claude-sonnet-4.6` as Claude Sonnet 4.6. Before Claude Desktop 4.16336.0, sessions treat `acme-claude-sonnet-4.6` as Claude Sonnet 4 and send no effort level. Until every device runs Claude Desktop 4.16336.0 or later, write the model version with hyphens, such as `acme-claude-sonnet-4-6`.

To check a value, go to **Help > Troubleshooting > Generate Diagnostic Report**, click **Export to file**, and open the saved `.zip` file:

* **`model-selection.txt`**: the entry's `behavesAs` line says whether the picker uses the value. `(the picker offers that model's options)` means it does.
* **`managed-config.txt`**: `behavesAs dropped: not an accepted value` under `Parse errors` means the value isn't a model ID. Enter a full ID such as `claude-sonnet-5`, not a family name such as `sonnet`.

Without `behavesAs`, users can't change an unrecognized model's effort level. What `maxEffort` and [`defaultModelEffort`](https://claude.com/docs/third-party/claude-desktop/configuration#defaultmodeleffort) do for the model differs by provider:

* **Amazon Bedrock and Google Cloud's Agent Platform**: Claude Desktop might not send an effort level for the model, and then neither setting has any effect. To make both settings apply, set `behavesAs`.
* **Other providers**: the model's conversations and sessions never run above the `maxEffort` on its entry. When it's the default model, its new conversations and sessions start at `defaultModelEffort`, up to that cap. With only `maxEffort` set, they run at that cap.

## Start every conversation on the default model

Set [`alwaysStartWithDefaultModel`](https://claude.com/docs/third-party/claude-desktop/configuration#alwaysstartwithdefaultmodel) to `true` to start every new chat, task, and Code session on the [default model](#model-list-and-default-model) at its [starting effort level](#effort-levels), not on the user's last choice. When the user picks another model, or another effort level for the default model, the choice applies only to that conversation or session. In Claude Desktop 19.56994.0 or later, Claude Desktop remembers the effort level that the user picks for any other model, and uses it when the user next picks that model.

If you leave `alwaysStartWithDefaultModel` unset, the default model and its starting effort level apply until a user picks a different model or effort level. Claude Desktop remembers that choice and starts the user's new conversations and sessions from it. In Claude Desktop 20.12914.0 or later, a model that the user picks on a project's page applies only to the chats and tasks that the user starts there. In Claude Desktop 19.28495.1 or later, a new [project chat](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats) starts on the model that the user saved for new projects in **Settings**, if it is on your list, and on the default model if the user saved none. If the saved model has left your list, the project chat starts on the default model. In Claude Desktop 20.10192.0 or later, it starts on [the model that replaces it](#when-a-model-leaves-your-list) if there is one.

When you turn the setting on, Claude Desktop keeps the choices users saved earlier. If you later turn it off, those choices apply again.

`alwaysStartWithDefaultModel` also applies when [model discovery](https://claude.com/docs/third-party/claude-desktop/configuration.md#modeldiscoveryenabled) fills the picker instead of an `inferenceModels` list.

### When you change the default model

In Claude Desktop 20.12914.0 or later, when you put another model first in `inferenceModels`, that model replaces users' earlier choices once, at the latest when they next start Claude Desktop. Users can then pick another model again. A change that reaches a device before the user has started that version replaces nothing.

The change doesn't replace these choices:

* **Models of another family**: if the new default model is in the same family as the earlier one, such as a newer Sonnet model, users who picked an Opus or Haiku model keep it
* **Models in another region or on another gateway route**: a user who picked an `eu.anthropic.` model keeps it when a `global.anthropic.` model becomes the default
* **Models with names of your own**: a user who picked a gateway alias such as `claude-smart`, or an application inference profile, keeps it
* **Projects, and folders in Code**: new work there starts on the model that the user last picked on the project's page or in the folder. The model that a user saved for new projects in **Settings** also stays.

A scheduled task saved with **Default model** can use the new default model from its next run, which can cost more. In the Claude tab, such a task follows the user's own choice of model unless `alwaysStartWithDefaultModel` is `true`, so the task keeps its model if the change doesn't replace that choice. To keep a task on one model, have the user pick that model in the task.

## Offer fast mode in Code

[Fast mode](https://code.claude.com/docs/en/fast-mode) makes some Claude models answer significantly faster at the same quality, and costs more per token. In Claude Desktop 20.10192.0 or later, users can turn on fast mode in Code sessions for the models that you mark. Set `supportsFastMode` to `true` on each of those models in `inferenceModels`:

```json theme={null}
{
  "inferenceModels": [
    { "name": "claude-opus-5", "supportsFastMode": true },
    "claude-sonnet-5"
  ]
}
```

Before you mark a model, check these points:

* **Your provider offers fast mode for the model**: the setting works on the Claude API, on Google Cloud's Agent Platform, and through an LLM gateway. Where the Claude Console organization doesn't allow fast mode, or Google Cloud refuses a fast request, the session continues at standard speed. Where the Claude API or your gateway refuses fast mode for the model, the user's message can fail until the user turns fast mode off.
* **Google Cloud's Agent Platform**: the setting works for Claude Fable 5.2, with `inferenceVertexRegion` set to `global`, `us`, or `eu`.
* **Claude API with an API key**: the Claude Console organization that owns the key must also allow fast mode.
* **Several entries for one Claude model**: mark all of them. Otherwise, users can't turn on fast mode for any of them.
* **A model ID that ends in a hyphen and a date (`-YYYYMMDD`)**: users can't turn on fast mode for that entry.
* **Where fast mode stays off**: users can't turn on fast mode in sessions that start through a [corporate launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md), or on devices that a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) configures, because that gateway supplies the model list and can't mark models in it.

## Models that Claude Desktop switches to

In Claude Desktop 20.10192.0 or later, Claude Desktop can continue work on another model of your list when a model is overloaded or fails, or has left your list. Claude Desktop doesn't ask the user before it switches.

### When a model is overloaded

If your provider reports that the model is overloaded, returns a server error, or says that the model doesn't exist or isn't allowed, a run of a [scheduled task](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) continues on another model. So does a [project chat](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats), and so do the other chats and tasks of a project that has a project chat. Claude Desktop picks up to two other Opus models and one Sonnet model from your list. It prefers entries that you mark with `isFamilyDefault`, and then the newest models. Claude Desktop leaves out models whose context window is smaller than the one that the work uses. In other chats, tasks, and Code sessions, the model stays the same.

### When a model leaves your list

If the model of a chat, a task, a scheduled task, a project, or a Code session is no longer on your list, the work continues on a model of the same family, such as Opus, that is the same version or newer. Claude Desktop uses the entry that you mark with `isFamilyDefault`, or else the newest one. If no such model is on your list, or if [`alwaysStartWithDefaultModel`](#start-every-conversation-on-the-default-model) is `true`, the work continues on the default model. A scheduled task returns to its own model if you list that model again.

### Regions and gateway routes when the model changes

Claude Desktop reads the region or route from the parts of the model ID around the model's name, such as `eu.anthropic.` in `eu.anthropic.claude-opus-5`.

* **When a model is overloaded**: Claude Desktop switches only to IDs with the same parts, so work on `eu.anthropic.claude-opus-5` continues only on other `eu.anthropic.` models. Work on a `global.anthropic.` model can continue on any ID in your list.
* **When a model leaves your list**: Claude Desktop prefers IDs with the same parts. It can also switch to an ID with the same parts as the first entry in your list, and from a `global.anthropic.` model to any ID in your list. If no model replaces the one that left, the work continues on the default model, wherever that runs.

To keep work in one region, list only model IDs for that region.

## Example configuration

The following configuration offers Claude Sonnet 5 and Claude Opus 5. It makes Claude Sonnet 5 the default model at medium effort, caps both models at high effort, and starts every new conversation and session from those defaults:

```json theme={null}
{
  "inferenceModels": [
    { "name": "claude-sonnet-5", "maxEffort": "high" },
    { "name": "claude-opus-5", "maxEffort": "high" }
  ],
  "defaultModelEffort": "medium",
  "alwaysStartWithDefaultModel": true
}
```

With this configuration, a user who starts a new task sees Claude Sonnet 5 selected at medium effort. The **Effort** control offers low, medium, and high for every entry.

The example is plain JSON, which is the form a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) response and the Linux managed file use. For a macOS profile or the Windows registry, encode the same values as the [Value types](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types) section describes.
