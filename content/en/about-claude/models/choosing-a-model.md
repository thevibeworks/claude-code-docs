---
title: Choosing the right model
url: https://platform.claude.com/docs/en/about-claude/models/choosing-a-model
description: Choosing a Claude model means balancing capabilities, speed, and cost. This guide covers the questions to ask, two ways to pick a starting model, and how to test the choice.
---

## Establish key criteria

Before you choose a Claude model, weigh these factors:

* **Capabilities:** Which features and capabilities does your application need?
* **Speed:** How quickly does the model need to respond in your application? [Fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) delivers up to 2.5x higher output speed at premium pricing on [supported models](https://platform.claude.com/docs/en/build-with-claude/fast-mode#supported-models).
* **Cost:** What’s your budget for both development and production usage?

[Several Claude models](https://platform.claude.com/docs/en/build-with-claude/effort#feature-availability) support an [effort](https://platform.claude.com/docs/en/build-with-claude/effort) parameter that trades intelligence for speed and cost. Tuning effort often works better than switching models. Start at your model’s [recommended effort level](https://platform.claude.com/docs/en/build-with-claude/effort#recommended-effort-levels), then adjust it based on your evals.

***

## Choose the best model to start with

There are two general approaches you can use to start testing which Claude model best works for your needs.

### Option 1: Start efficiency-first

For many applications, starting with a faster, more cost-effective model such as Claude Haiku 5.5 can be the optimal approach:

1. Start implementation with Claude Haiku 5.5.
2. Test your use case thoroughly.
3. Evaluate if performance meets your requirements.
4. Upgrade only if necessary for specific capability gaps.

This approach allows for quick iteration and lower development costs, and is often sufficient for many common applications. This approach is best for:

* Initial prototyping and development
* Applications with tight latency requirements
* Cost-sensitive implementations
* High-volume, straightforward tasks

### Option 2: Start capability-first

For complex tasks where intelligence matters most, start with a highly capable model, then optimize for efficiency:

1. Implement with Claude Opus 5.6.
2. Optimize your prompts with the guidance in [Prompting Claude Opus 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6).
3. Evaluate if performance meets your requirements.
4. As you refine your workflow, try a lower [effort](https://platform.claude.com/docs/en/build-with-claude/effort) level or a more efficient model.
5. If your evals at `xhigh` or `max` effort still fall short on demanding reasoning or long-horizon agentic work, move to [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview).

This approach is best for:

* Complex reasoning tasks
* Scientific or mathematical applications
* Tasks requiring nuanced understanding
* Applications where accuracy outweighs cost considerations
* Advanced coding and high-autonomy agentic work

The following models suit this approach:

* **Claude Opus 5.6** (`claude-opus-5-6`) is built for long-running agentic coding and knowledge work.
* **Claude Fable 5.2** (`claude-fable-5-2`) is Anthropic’s most capable model open to all customers. It’s built for demanding reasoning and long-horizon agentic work.
* **Claude Mythos 5.2** (`claude-mythos-5-2`) has the same capabilities as Claude Fable 5.2. It’s available only to organizations verified through Anthropic’s verification programs, such as the [Cyber Verification Program](https://support.claude.com/en/articles/14604842).

All three models have [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) always on. For their context windows, output limits, and prices, see the [All models](https://platform.claude.com/docs/en/models/overview#all-models) table.

Before you move existing code to one of these models, check [Migration guides](https://platform.claude.com/docs/en/about-claude/models/migration-guide) for its breaking changes. If your organization has a zero data retention (ZDR) arrangement, check the model’s [data retention requirements](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) before you use it.

## Model selection matrix

Most workloads start with Claude Opus 5.6.

| When you need... | Consider starting with... | Example use cases |
| ----- | ----- | ----- |
| The highest available capability | Claude Fable 5.2 | Agent sessions that run for hours, multistep deep research, analysis carried through to a finished document, spreadsheet, or deck |
| Complex agentic coding and enterprise work | Claude Opus 5.6 | Multihour autonomous coding agents, large-scale refactoring, complex systems engineering, vision-heavy workflows, computer use |
| Speed and capability for well-scoped coding, agent, and enterprise workloads | Claude Sonnet 5.6 | Bug fixes, targeted code generation, data analysis, content creation, visual understanding, agentic tool use |
| The lowest latency and price | Claude Haiku 5.5 | Real-time applications, high-volume intelligent processing, cost-sensitive deployments needing strong reasoning, subagent tasks |

***

## Decide whether to upgrade or change models

To decide whether to upgrade or change models:

1. [Create benchmark tests](https://platform.claude.com/docs/en/test-and-evaluate/develop-tests) specific to your use case. Having a good evaluation set is the most important step in the process.

2. Test with your actual prompts and data.

3. Compare performance across models for:

   * Accuracy of responses
   * Response quality
   * Handling of edge cases

4. Weigh performance and cost tradeoffs.

## Combine models

Multimodel strategies pair a lower-cost model with a frontier model so that most tokens are billed at the lower rate. The two common patterns are an executor that escalates hard decisions to an advisor, and an orchestrator that delegates bulk work to lower-cost workers. See [Optimizing for cost and intelligence](https://platform.claude.com/docs/en/about-claude/models/optimizing-for-cost-and-intelligence) for both strategies, measured examples, and implementation options.

## Next steps

<CardGroup cols={2}>
  <Card title="Model comparison chart" icon="settings" href="https://platform.claude.com/docs/en/models/overview">
    See detailed specifications and pricing for the latest Claude models
  </Card>

  <Card title="What’s new in Claude Fable 5.2" icon="sparkle" href="https://platform.claude.com/docs/en/models/fable-5-2/whats-new-fable-5-2">
    The latest Fable model: breaking changes, feature support, and pricing
  </Card>

  <Card title="What’s new in Claude Opus 5.6" icon="sparkle" href="https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6">
    The latest Opus model: breaking changes, behavior differences, and feature support
  </Card>

  <Card title="What’s new in Claude Sonnet 5.6" icon="sparkle" href="https://platform.claude.com/docs/en/models/sonnet-5-6/whats-new-sonnet-5-6">
    The latest Sonnet model: breaking changes, behavior differences, and feature support
  </Card>

  <Card title="What’s new in Claude Haiku 5.5" icon="sparkle" href="https://platform.claude.com/docs/en/models/haiku-5-5/whats-new-haiku-5-5">
    The latest Haiku model: breaking changes, new features, and behavior differences
  </Card>

  <Card title="Start building" icon="code" href="https://platform.claude.com/docs/en/get-started">
    Get started with your first API call
  </Card>
</CardGroup>
