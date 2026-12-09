---
title: Risk detection pricing
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/pricing
description: See how risk detection is billed, which sessions a check reviews, and how to control spend.
---

This page lists how [risk detection](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection) is billed and what limits its spend.

## Rates

Each review calls Claude Haiku 5.5 through your server’s [inference provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider), which bills you for the calls. For the model’s rates on the Claude API, see [Model pricing](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing).

## How usage is counted

The first check reviews [sessions from the last 28 days](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#what-a-check-covers). Then, the daily check reviews new and changed sessions since the last check.

Administrators see the last completed check’s cost on the **Risk detection** page.

## Controlling spend

* **Agents:** An administrator can [select fewer agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/setup#turn-on-risk-detection) to review.
* **Daily limit:** Checks stop at a daily spend limit of $2,000 USD at [list prices](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing).
