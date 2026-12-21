---
title: Client-side fallback reference
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/reference
description: The middleware's names and options in each SDK, its retry rules, and how it differs by language.
featureMetadata:
  status: beta
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-haiku-5-5
  supportedPlatforms:
    Claude API: beta
    Amazon Bedrock: beta
    Amazon Bedrock (bedrock-runtime): beta
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed): beta
    Microsoft Foundry: beta
---

## Names

| SDK | Middleware | State | Pass the state with |
| ----- | ----- | ----- | ----- |
| Python | `BetaRefusalFallbackMiddleware` | `BetaFallbackState()` | `with state:` |
| TypeScript | `betaRefusalFallbackMiddleware()` | `new BetaFallbackState()` | The `fallbackState` request option |
| C# | `BetaRefusalFallbackHandler` | `BetaFallbackState.Create()` | `using (state.Use())` |
| Go | `betafallback.BetaRefusalFallbackMiddleware()` | `&betafallback.BetaFallbackState{}` | `betafallback.WithBetaFallbackState(state)` |
| Java | `BetaRefusalFallbackInterceptor` | `BetaFallbackState.create()` | `RequestOptions.builder().fallbackState(state)` |
| PHP | `RefusalFallbackMiddleware` | `new BetaFallbackState()` | The `fallbackState` request option or the constructor’s `state` |
| Ruby | `Anthropic::BetaRefusalFallbackMiddleware` | `Anthropic::BetaFallbackState.new` | `request_options: {fallback_state: state}` |

The Rust SDK and the `ant` CLI don’t have the middleware.

## Options

| Option | SDKs | Default | Description |
| ----- | ----- | ----- | ----- |
| Fallback list | All | None | Entries in the shape of a [`fallbacks` entry](https://platform.claude.com/docs/en/api/beta/messages/create#create.fallbacks), tried in order. An empty list turns the middleware off |
| `betas` | Python, TypeScript, C#, Java, Ruby | `fallback-credit-2026-07-01` | Betas added to every request that the middleware handles. An empty list sends none, and refusals then have no credit token |
| `onError` | TypeScript | Logs the error | Called when a streamed refusal reaches your code, with `kind` set to `no_credit_token`, `chain_exhausted`, or `request_failed` |
| `onFallback` | PHP | None | Called before each retry, with the refused message, the entry, and its index |

The Go and PHP SDKs always send `fallback-credit-2026-07-01`.

## Requests that it handles

* It handles Create a Message calls through the beta namespace, with or without streaming. Other calls pass through untouched. The PHP clients for Amazon Bedrock (`bedrock-mantle`) and Microsoft Foundry have no beta namespace, so write the retry yourself there.
* It retries only on `stop_reason: "refusal"`, in any category. An error on the first request comes back as usual.
* A request that sets `fallbacks` raises an SDK error before anything is sent.
* A retry passes through only the middleware that’s registered after this one. Register it on the client so that it gets the request before a cloud platform’s client rewrites it.

## Entries

Each retry starts from your original request and applies one entry. Entries never build on each other.

| In the entry | In the retry |
| ----- | ----- |
| A field with a value | Replaces the request’s value |
| A field set to `null` | Removed |
| A field left out | The request’s value |
| `output_config` | The same three rules, for each subfield |

* The list has no length limit and can name any model. A model outside the [permitted fallback models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models) answers at the normal price, with no credit.
* The middleware doesn’t adjust settings for the fallback model, so an unsupported effort level or `speed` returns that model’s 400 error. Set them on the entry.
* `thinking: {"type": "between_tools"}` is the exception. It’s sent as `disabled`, unless the entry’s own `thinking` [applies](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/reference#streaming).
* A request that leaves out `thinking` gets the fallback model’s default, which is no thinking on Claude Opus 4.8. To keep thinking, send `{"type": "adaptive"}` on the request.
* The credit token is sent with `mode: "best_effort"`, so a token that fails doesn’t fail the retry.

## Non-streaming

The middleware retries every refusal, with or without a token. The message that you get starts with one `fallback` block for each handover, and its `usage` is the last request’s. When the list ends, you get the last refusal unchanged.

| When a retry returns an error | SDKs |
| ----- | ----- |
| The error is raised | Python, TypeScript, Java |
| The error is raised. After a 400 error, a retry that had a token is first sent once more without it | Go, PHP |
| The next entry runs, and the last entry’s error is raised. After a 400 error, a retry with a token and entry fields other than `model` is first sent once more without the token | C# |
| The next entry runs, and you get the refusal if the last entry fails | Ruby |

The PHP SDK adds a `fallback` block only for a retry that carried a token, and it then also fills `usage.iterations`.

## Streaming

The middleware adds the fallback model’s events to the open stream: one `message_start`, a `fallback` block at each handover, and `usage.iterations` in the final `message_delta`. When the refusal allows it, the fallback model continues the partial output. If the API rejects that form, the middleware sends the retry once without it.

| Case | Python, Go, PHP | TypeScript, C#, Java, Ruby |
| ----- | ----- | ----- |
| Refusal with a credit token | Retried | Retried |
| Refusal with no token, before any output | Retried | Returned to you |
| Refusal with no token, partway through | Returned to you | Returned to you |
| Entry fields that apply | All | `model` and `speed` only |

[When a refusal has a token](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#when-a-refusal-has-a-token) lists the conditions. A fallback request that fails is skipped, and the token moves to the next entry. If every entry fails, you get the refusal.

## History

The middleware removes `fallback` blocks from the history before it sends a request, so you can store responses unchanged. A client with no middleware sends them as they are, and the API then needs a `server-side-fallback` beta.

| SDKs | Other blocks removed from a turn that has a `fallback` block |
| ----- | ----- |
| C#, Go, Java | Before the last `fallback` block: thinking blocks, `connector_text`, every `tool_use`, and each `server_tool_use` with no result |
| Python, TypeScript, Ruby | Nothing. After a fallback partway through a stream, [leave out those blocks](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#send-the-turn-back) yourself |
| PHP | Unanswered `tool_use` blocks, on streaming requests. Leave out the other blocks yourself |

Thinking blocks in other turns pass through unchanged, and the API drops the ones that the fallback model can’t read, as [Which model switches keep the reasoning](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#which-model-switches-keep-reasoning) lists.

## Message threads

The middleware changes `model` and keeps `thread`. A [message thread](https://platform.claude.com/docs/en/build-with-claude/message-threads) keeps one model, so the retry of a continue request fails with `thread_fingerprint_mismatch`. Send requests without `thread`. The [tool runner](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) uses a thread by default, so [turn off the thread](https://platform.claude.com/docs/en/build-with-claude/message-threads#sdk-helper-more).

## State

* The state holds the position of the entry that took over. Requests that share it start at that entry.
* Use one state for each conversation or for any wider scope that should move together.
* With no state, every request starts at the model that you requested. Every SDK but Go logs one warning.
* The state is in memory. To keep it across processes, store its index and set it on a new state. It’s `index` in Python, TypeScript, PHP, and Ruby, `Index` in C#, `Index()` and `SetIndex()` in Go, and `index()` in Java.
* The index is a position, so a state used with a shorter list raises an error.

## More on client-side fallback

<CardGroup cols={2}>
  <Card title="Client-side fallback" icon="code" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback">
    Have the SDK retry a refused request on the models that you list.
  </Card>

  <Card title="Client-side fallback troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/troubleshooting">
    Fixes for refusals that the middleware didn’t retry and for errors on the retry.
  </Card>
</CardGroup>
