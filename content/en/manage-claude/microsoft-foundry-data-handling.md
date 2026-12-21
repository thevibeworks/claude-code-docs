---
title: Data handling on Claude in Microsoft Foundry
url: https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling
description: Data use terms, account identifiers, retention settings, legacy zero data retention, and HIPAA readiness for calls to Claude through Microsoft Foundry.
---

This page covers calls to Claude through [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry), under both hosting options: Hosted on Azure and Hosted on Anthropic. For where inference runs under each one, and where Hosted on Azure stores data, see [Hosting options for Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options).

For the data handling arrangements that Anthropic offers, such as legacy zero data retention (Legacy ZDR), and the features each one covers, see [API and data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention).

## Data use terms

Anthropic’s [data use terms](https://www.anthropic.com/legal) apply to these calls, and Microsoft’s terms also apply to your use of Foundry.

For Anthropic’s data use terms, see the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms) and the [Data Processing Addendum](https://www.anthropic.com/legal/data-processing-addendum). If you negotiated an agreement with Anthropic that covers Foundry, see that agreement instead.

## Account identifiers

On each Microsoft Foundry call, Anthropic receives identifiers for your Azure account from Microsoft. They include the tenant, subscription, and Foundry resource that the call went to.

## Retention settings

For each Azure subscription, Anthropic configures what it retains from these calls. To ask about a subscription’s retention settings, contact either your Anthropic account team or your Microsoft seller.

If you also have a Claude Console organization, its data retention settings, including any kind of ZDR, don’t apply to these calls.

For what Anthropic can retain under any arrangement, see [Retention regardless of arrangement](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#retention-regardless-of-arrangement).

## Legacy zero data retention

On Foundry, [Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope) is available under both hosting options to eligible customers, on request and subject to Anthropic’s approval. To request it, contact either your Anthropic account team or your Microsoft seller. Here’s how Legacy ZDR applies to these calls:

* **Where it’s enabled:** On Foundry, Legacy ZDR is off unless Anthropic has enabled it for your Azure subscription. ZDR on a Claude Console organization or on another Azure subscription doesn’t carry over.
* **What it covers:** Legacy ZDR covers the features that the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) marks as eligible. To check which of them Microsoft Foundry offers, see [Feature support on Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#feature-support). For exclusions, see [What Legacy ZDR does not cover](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#what-zdr-does-not-cover).
* **[Self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted):** If Legacy ZDR is enabled for the subscription that holds your Foundry resource, it covers your server’s model calls in the same way as other Foundry calls.
* **[Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements):** These models require 30-day data retention unless you qualify to use them with zero data retention. Even if your subscription has Legacy ZDR, ask your Anthropic account team whether you qualify. To use these models on Foundry with 30-day retention, follow the [Data retention practices for Covered Models](https://support.claude.com/en/articles/15425996-data-retention-practices-for-covered-models) support article, not the [Claude Console steps](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#enable-30-day-retention-for-a-workspace).

## HIPAA readiness

If your organization handles protected health information (PHI), [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) is the arrangement to use. You don’t also need Legacy ZDR.

Claude in Microsoft Foundry is an eligible service for HIPAA readiness under either hosting option if you have the following:

* A Business Associate Agreement (BAA) with Anthropic
* The HIPAA configuration enabled on the Azure subscription
* For deployments hosted on Azure, a BAA with Microsoft

Request the HIPAA configuration through your Anthropic account team. For requirements and covered features, see the [HIPAA Implementation Guide](https://trust.anthropic.com/resources).

HIPAA readiness doesn’t cover Claude Code through Microsoft Foundry, so keep PHI out of those sessions. Before you send PHI, check [What HIPAA readiness does not cover](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#what-hipaa-readiness-does-not-cover) for other exclusions.
