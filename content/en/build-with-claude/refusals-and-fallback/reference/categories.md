---
title: Refusal categories
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories
description: What each value of the refusal category covers, which models return it, and how to handle it.
featureMetadata:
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
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

## Values

(See `refusal_stop_details.category` on `messages` in [the API reference](https://platform.claude.com/docs/en/api/messages#refusal_stop_details.category).)

The same values appear in `trigger.category` on a `fallback` block and in `stop_details.category` on a Managed Agents idle event. More values can be added.

## Handling by category

| Category | For a benign request |
| ----- | ----- |
| `cyber`, `cryptanalysis`, `bio`, `frontier_llm` | Retry on a fallback model |
| `reasoning_extraction` | Change the prompt. No fallback model is recommended |
| `null` | Retry on a fallback model and show your own message |

A fallback model has its own safeguards and can decline too. With `fallbacks: "default"`, a category with no recommended model stays refused, as [Default routing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests#default-routing) describes. On Claude Opus 5.6 and Claude Sonnet 5.6, server-side fallback never retries a `general_harms` or `reasoning_extraction` refusal, even when you name fallback models. [Refusals and fallback pricing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing#rates) lists which categories are billed.

## Categories by model

Each model has its own safeguards. Handle every value, including ones that you haven’t seen from your model.

| Model | Categories |
| ----- | ----- |
| Claude Fable 5.2 | All six |
| Claude Opus 5.6 | `cyber`, `cryptanalysis`, `bio`, `frontier_llm`, and `reasoning_extraction`, among others |
| Claude Opus 5.5 | `cyber`, `cryptanalysis`, `bio`, and `reasoning_extraction`, among others |
| Claude Opus 5 | Fewer than Claude Opus 5.5 |
| Claude Sonnet 5.6 | All six |
| Claude Sonnet 5.5, Claude Haiku 5.5 | All but `cryptanalysis` |

Claude Opus 5.6 might decline some biology requests that Claude Opus 5.5 answers, and it declines more requests about specific aspects of LLM development, such as pretraining research. [Handle safeguard refusals](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#safeguard-refusals) in Prompting Claude Opus 5.6 has the areas.

Claude Sonnet 5.6 can decline more biology requests than Claude Sonnet 5.5 does.

## Security and life sciences work

Finding vulnerabilities in source code is allowed, and high-risk dual-use cybersecurity work isn’t. You can still ask everyday health and educational questions, but on Claude Opus 5.6, the safeguards might flag harmless ones. If refusals block your organization’s legitimate work, apply to the program for that category.

| Category | Program |
| ----- | ----- |
| `cyber` | [Cyber Verification Program](https://support.claude.com/en/articles/14604842) |
| `bio` | [Life Sciences Verification Program](https://www.anthropic.com/news/life-sciences-verification-program) |

The Life Sciences Verification Program is not available on [cloud platforms](https://platform.claude.com/docs/en/api/overview#claude-api-vs-cloud-platforms).

## Cryptography research

On Claude Fable 5.2, Claude Mythos 5.2, and Claude Opus 5.5, a refusal for research aimed at breaking widely used cryptography can have the `cryptanalysis` category. Benign math and cybersecurity work can also trigger it. The safeguard isn’t meant to decline using cryptography in software. The Cyber Verification Program doesn’t lift these refusals.

Claude Opus 5.6 and Claude Sonnet 5.6 can also refuse research aimed at breaking widely used cryptography. The Cyber Verification Program doesn’t lift these refusals.

## Math research refusals

Claude Opus 5.6 and Claude Sonnet 5.6 can refuse research in cryptography, math, and theoretical computer science that might indirectly help break deployed cryptography. This includes some benign research that seems unrelated to cryptography. What to expect depends on the field:

* **Often refused:** Research in cryptography, number theory, complexity theory, and quantum algorithms
* **Sometimes refused:** Research in fields such as algebraic geometry and combinatorics, and possibly others that modern cryptography relies on
* **Should work as usual:** Math coursework, applied math, and routine cryptography engineering

Math research refusals have the `"cryptanalysis"` category. You can [retry them on another model](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#picking-a-fallback-approach). Claude Opus 5.5 and Claude Sonnet 5.5 refuse less of this research. With [`fallbacks: "default"`](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests#default-routing), this category routes from Claude Opus 5.6 to Claude Opus 5.5 and from Claude Sonnet 5.6 to Claude Sonnet 5.5.

## Reasoning extraction

A `reasoning_extraction` refusal usually comes from a prompt that asks Claude to put its thinking or reasoning in the output, word for word or in a fixed format:

* A `<thinking>`, `<reasoning>`, or scratchpad section that Claude fills in before it answers
* A `reasoning`, `thinking`, or `trace` field in JSON output or in a tool input
* Claude’s private notes, or a running log of its reasoning
* Reasoning asked for verbatim or in full

The wording can be in a system prompt, a Skill, or a tool description. Earlier assistant turns and examples that show reasoning in tags might also trigger it.

| To get | Ask for |
| ----- | ----- |
| Why Claude gave an answer | A short explanation or the evidence behind the result |
| What Claude did | A summary of the actions that it took |
| A view of the reasoning | Adaptive thinking with `thinking: {"type": "adaptive", "display": "summarized"}`, then read the [thinking blocks](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks) |

These models might return the category:

* Claude Fable 5.2, Claude Fable 5.1, and Claude Fable 5
* Claude Mythos 5.2, Claude Mythos 5.1, and Claude Mythos 5
* Claude Opus 5.6, Claude Opus 5.5, and Claude Opus 5
* Claude Sonnet 5.6 and Claude Sonnet 5.5
* Claude Haiku 5.5

If a reworded request is still declined, [contact support](https://support.claude.com/en/articles/9015913-how-to-get-support) and include the [request ID](https://platform.claude.com/docs/en/api/errors#request-id).

## More on refusals and fallback

<CardGroup cols={2}>
  <Card title="Refusals and fallback" icon="shield" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback">
    What a declined request looks like, and how to get an answer from another model.
  </Card>

  <Card title="Refusals and fallback pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing">
    Which refusals are billed, and what a retry on another model adds.
  </Card>

  <Card title="Refusals and fallback troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/troubleshooting">
    Fixes for empty responses, repeated refusals, and refusals that no fallback retried.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={2}>
  <Card title="Refusal responses" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/responses">
    The fields of a refusal, when it arrives, and how it shows in batches, threads, compaction, and Managed Agents.
  </Card>

  <Card title="Fallback models" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models">
    Which models can take over a refused request, and what to change in the request when they do.
  </Card>

  <Card title="Fallback with fast mode" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fast-mode">
    Which speed a fallback attempt runs at, and what to set for each way of falling back.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Retrying a refused request on another model" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model">
    Detect a refusal in your own code, send the request to a second model, and keep the conversation there.
  </Card>
</CardGroup>
