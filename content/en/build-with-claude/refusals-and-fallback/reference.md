---
title: Refusals and fallback reference
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference
description: Look up the fields, rules, and limits of refusals, fallback, and fallback credit.
---

For what refusals and fallback are and how to handle them, see [Refusals and fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback).

<CardGroup cols={2}>
  <Card title="Refusal responses" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/responses">
    The fields of a refusal, when it arrives, and how it shows in batches, threads, compaction, and Managed Agents.
  </Card>

  <Card title="Refusal categories" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories">
    What each value of the refusal category covers, which models return it, and how to handle it.
  </Card>

  <Card title="Fallback models" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models">
    Which models can take over a refused request, and what to change in the request when they do.
  </Card>

  <Card title="Fallback with fast mode" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fast-mode">
    Which speed a fallback attempt runs at, and what to set for each way of falling back.
  </Card>

  <Card title="Server-side fallback requests" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests">
    The rules for the fallbacks field, how each attempt’s settings resolve, and how it works with other features.
  </Card>

  <Card title="Server-side fallback responses" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses">
    What a response holds after a fallback, with and without streaming, and what to send back on the next turn.
  </Card>

  <Card title="Client-side fallback reference" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/reference">
    The middleware’s names and options in each SDK, its retry rules, and how it differs by language.
  </Card>

  <Card title="Fallback credit redemption" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption">
    When a refusal has a credit token, what a retry must match, and how each mode and platform handles it.
  </Card>
</CardGroup>
